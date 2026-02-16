// ============================================================
// SERVIDOR MCP PROFESIONAL - LABUREN PRODUCTS
// Usando Cloudflare Agents SDK y mejores prácticas
// ============================================================

import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { McpAgent } from "agents/mcp";
import { z } from "zod";

interface Product {
  id: number;
  name: string;
  type: string;
  size: string;
  color: string;
  stock: number;
  price_50: number;
  price_100: number;
  price_200: number;
  available: string;
  category: string;
  description: string | null;
}

interface Cart {
  id: number;
  conversation_id: string;
  created_at: string;
  updated_at: string;
}

interface CartItem {
  id: number;
  cart_id: number;
  product_id: number;
  qty: number;
}

export class LaburenProductsMCP extends McpAgent<Env> {
  // El servidor MCP se inicializa aquí
  server = new McpServer({
    name: "Laburen Products MCP",
    version: "1.0.0",
  });

  // ============================================================
  // 2. MÉTODO INIT - SE EJECUTA AL INICIAR LA SESIÓN
  // Aquí registras todos tus tools, resources, prompts
  // ============================================================
  async init() {
    // --- TOOL 1: LIST_PRODUCTS ---
    this.server.tool(
      "list_products",
      "Busca y lista productos disponibles. Puede filtrar por tipo, categoria, talla, color, precio o texto.",
      {
        search: z.string().optional().describe("Texto libre para buscar en nombre o descripcion"),
        type: z.string().optional().describe("Tipo de prenda (Camisa, Pantalon, etc)"),
        category: z.string().optional().describe("Categoria (Casual, Deportivo, etc)"),
        size: z.string().optional().describe("Talla: S, M, L, XL, XXL"),
        color: z.string().optional().describe("Color principal"),
        min_price: z.number().optional().describe("Precio minimo (x50 unidades)"),
        max_price: z.number().optional().describe("Precio maximo (x50 unidades)"),
        limit: z.number().optional().describe("Limite de resultados (default 20)")
      },
      async ({ search, type, category, size, color, min_price, max_price, limit }) => {
        let query = "SELECT * FROM products WHERE available = 'Sí'";
        const params: (string | number)[] = [];

        if (search) {
          query += " AND (name LIKE ? OR description LIKE ?)";
          params.push(`%${search}%`, `%${search}%`);
        }
        if (type) {
          query += " AND type LIKE ?";
          params.push(`%${type}%`);
        }
        if (category) {
          query += " AND category LIKE ?";
          params.push(`%${category}%`);
        }
        if (size) {
          query += " AND size = ?";
          params.push(size.toUpperCase());
        }
        if (color) {
          query += " AND color LIKE ?";
          params.push(`%${color}%`);
        }
        if (min_price !== undefined) {
          query += " AND price_50 >= ?";
          params.push(min_price);
        }
        if (max_price !== undefined) {
          query += " AND price_50 <= ?";
          params.push(max_price);
        }

        query += ` LIMIT ${limit || 20}`;

        const { results } = await this.env.DB.prepare(query).bind(...params).all<Product>();

        const formatted = results.map((p) => (
          `[ID:${p.id}] ${p.name} | Tipo: ${p.type} | Talla: ${p.size} | Color: ${p.color} | Stock: ${p.stock} | Precio(50u): $${p.price_50}`
        )).join("\n");

        return {
          content: [{
            type: "text",
            text: results.length > 0
              ? `Se encontraron ${results.length} productos:\n\n${formatted}`
              : "No se encontraron productos con esos filtros."
          }]
        };
      }
    );

    // --- TOOL 2: GET_PRODUCT ---
    this.server.tool(
      "get_product",
      "Obtiene los detalles completos de un producto especifico por su ID.",
      {
        product_id: z.number().describe("ID del producto")
      },
      async ({ product_id }) => {
        const product = await this.env.DB.prepare(
          "SELECT * FROM products WHERE id = ?"
        ).bind(product_id).first<Product>();

        if (!product) {
          return {
            content: [{
              type: "text",
              text: `No se encontro un producto con ID ${product_id}.`
            }]
          };
        }

        const detail = [
          `Producto #${product.id}: ${product.name}`,
          `Tipo: ${product.type}`,
          `Talla: ${product.size}`,
          `Color: ${product.color}`,
          `Categoria: ${product.category}`,
          `Descripcion: ${product.description}`,
          `Stock disponible: ${product.stock} unidades`,
          `Precio por 50 unidades: $${product.price_50}`,
          `Precio por 100 unidades: $${product.price_100}`,
          `Precio por 200 unidades: $${product.price_200}`,
          `Disponible: ${product.available}`
        ].join("\n");

        return {
          content: [{ type: "text", text: detail }]
        };
      }
    );

    // --- TOOL 3: CREATE_CART ---
    this.server.tool(
      "create_cart",
      "Crea un carrito o agrega items a uno existente para una conversacion.",
      {
        conversation_id: z.string().describe("ID de la conversacion/usuario"),
        product_id: z.number().optional().describe("ID del producto a agregar"),
        qty: z.number().optional().describe("Cantidad (default 1)")
      },
      async ({ conversation_id, product_id, qty }) => {
        const existing = await this.env.DB.prepare(
          "SELECT * FROM carts WHERE conversation_id = ? ORDER BY created_at DESC LIMIT 1"
        ).bind(conversation_id).first<Cart>();

        let cartId;

        if (existing) {
          cartId = existing.id;
        } else {
          const result = await this.env.DB.prepare(
            "INSERT INTO carts (conversation_id) VALUES (?)"
          ).bind(conversation_id).run();
          cartId = result.meta.last_row_id;
        }

        let message = `Carrito ${existing ? "recuperado" : "creado"} (ID: ${cartId}).`;

        if (product_id) {
          const product = await this.env.DB.prepare(
            "SELECT * FROM products WHERE id = ?"
          ).bind(product_id).first<Product>();

          if (!product) {
            return {
              content: [{
                type: "text",
                text: `Error: Producto ID ${product_id} no existe.`
              }]
            };
          }

          const quantity = qty || 1;
          if (product.stock < quantity) {
            return {
              content: [{
                type: "text",
                text: `Stock insuficiente para "${product.name}". Disponible: ${product.stock}.`
              }]
            };
          }

          const existingItem = await this.env.DB.prepare(
            "SELECT * FROM cart_items WHERE cart_id = ? AND product_id = ?"
          ).bind(cartId, product_id).first<CartItem>();

          if (existingItem) {
            await this.env.DB.prepare(
              "UPDATE cart_items SET qty = qty + ? WHERE id = ?"
            ).bind(quantity, existingItem.id).run();
          } else {
            await this.env.DB.prepare(
              "INSERT INTO cart_items (cart_id, product_id, qty) VALUES (?, ?, ?)"
            ).bind(cartId, product_id, quantity).run();
          }
          message += `\nAgregado: ${product.name} x${quantity}`;
        }

        const items = await this.env.DB.prepare(`
          SELECT ci.qty, p.name, p.price_50, p.price_100, p.price_200
          FROM cart_items ci JOIN products p ON ci.product_id = p.id
          WHERE ci.cart_id = ?
        `).bind(cartId).all<Pick<CartItem, "qty"> & Pick<Product, "name" | "price_50" | "price_100" | "price_200">>();

        if (items.results.length > 0) {
          let total50 = 0;
          message += "\n\nResumen actual:";
          for (const item of items.results) {
            message += `\n- ${item.name} x${item.qty}`;
            total50 += item.price_50 * item.qty;
          }
          message += `\nTotal estimado (base 50u): $${total50}`;
        }

        return { content: [{ type: "text", text: message }] };
      }
    );

    // --- TOOL 4: GET_CART ---
    this.server.tool(
      "get_cart",
      "Obtiene el contenido actual del carrito.",
      {
        conversation_id: z.string().describe("ID de la conversacion")
      },
      async ({ conversation_id }) => {
        const cart = await this.env.DB.prepare(
          "SELECT * FROM carts WHERE conversation_id = ? ORDER BY created_at DESC LIMIT 1"
        ).bind(conversation_id).first<Cart>();

        if (!cart) {
          return {
            content: [{
              type: "text",
              text: "No hay carrito activo."
            }]
          };
        }

        interface CartItemDetail {
          item_id: number;
          qty: number;
          product_id: number;
          name: string;
          price_50: number;
          size: string;
          color: string;
        }

        const items = await this.env.DB.prepare(`
          SELECT ci.id as item_id, ci.qty, p.id as product_id, p.name, p.price_50, p.size, p.color
          FROM cart_items ci JOIN products p ON ci.product_id = p.id
          WHERE ci.cart_id = ?
        `).bind(cart.id).all<CartItemDetail>();

        if (items.results.length === 0) {
          return {
            content: [{
              type: "text",
              text: "El carrito está vacío."
            }]
          };
        }

        let message = `Carrito (ID: ${cart.id}):\n`;
        let total = 0;
        for (const item of items.results) {
          message += `\n- [ID:${item.product_id}] ${item.name} (${item.size}, ${item.color}) x${item.qty} | $${item.price_50 * item.qty}`;
          total += item.price_50 * item.qty;
        }
        message += `\n\nTotal (base 50u): $${total}`;

        return { content: [{ type: "text", text: message }] };
      }
    );

    // --- TOOL 5: UPDATE_CART ---
    this.server.tool(
      "update_cart",
      "Modifica items del carrito (agregar, actualizar cantidad, eliminar).",
      {
        conversation_id: z.string(),
        product_id: z.number(),
        action: z.enum(["add", "update", "remove"]),
        qty: z.number().optional()
      },
      async ({ conversation_id, product_id, action, qty }) => {
        const cart = await this.env.DB.prepare(
          "SELECT * FROM carts WHERE conversation_id = ? ORDER BY created_at DESC LIMIT 1"
        ).bind(conversation_id).first<Cart>();

        if (!cart) {
          return {
            content: [{
              type: "text",
              text: "No existe un carrito activo."
            }]
          };
        }

        const product = await this.env.DB.prepare(
          "SELECT * FROM products WHERE id = ?"
        ).bind(product_id).first<Product>();

        if (!product) {
          return {
            content: [{
              type: "text",
              text: "Producto no encontrado."
            }]
          };
        }

        const existingItem = await this.env.DB.prepare(
          "SELECT * FROM cart_items WHERE cart_id = ? AND product_id = ?"
        ).bind(cart.id, product_id).first<CartItem>();

        let message = "";

        if (action === "add") {
          const quantity = qty || 1;
          if (existingItem) {
            const newQty = existingItem.qty + quantity;
            if (newQty > product.stock) {
              return {
                content: [{
                  type: "text",
                  text: "Stock insuficiente."
                }]
              };
            }
            await this.env.DB.prepare(
              "UPDATE cart_items SET qty = ? WHERE id = ?"
            ).bind(newQty, existingItem.id).run();
            message = `Cantidad actualizada: ${newQty}`;
          } else {
            if (quantity > product.stock) {
              return {
                content: [{
                  type: "text",
                  text: "Stock insuficiente."
                }]
              };
            }
            await this.env.DB.prepare(
              "INSERT INTO cart_items (cart_id, product_id, qty) VALUES (?, ?, ?)"
            ).bind(cart.id, product_id, quantity).run();
            message = `Producto agregado.`;
          }
        } else if (action === "update") {
          if (!existingItem) {
            return {
              content: [{
                type: "text",
                text: "El producto no está en el carrito."
              }]
            };
          }
          const quantity = qty || 1;
          if (quantity > product.stock) {
            return {
              content: [{
                type: "text",
                text: "Stock insuficiente."
              }]
            };
          }
          await this.env.DB.prepare(
            "UPDATE cart_items SET qty = ? WHERE id = ?"
          ).bind(quantity, existingItem.id).run();
          message = `Cantidad fijada en: ${quantity}`;
        } else if (action === "remove") {
          if (!existingItem) {
            return {
              content: [{
                type: "text",
                text: "El producto no está en el carrito."
              }]
            };
          }
          await this.env.DB.prepare(
            "DELETE FROM cart_items WHERE id = ?"
          ).bind(existingItem.id).run();
          message = `Producto eliminado del carrito.`;
        }

        await this.env.DB.prepare(
          "UPDATE carts SET updated_at = CURRENT_TIMESTAMP WHERE id = ?"
        ).bind(cart.id).run();

        return { content: [{ type: "text", text: message }] };
      }
    );
  }
}

// ============================================================
// 3. WORKER ENTRY POINT
// McpAgent.serve() maneja todo automáticamente:
// - Routing de /mcp (Streamable HTTP) y /sse (legacy)
// - Creación de Durable Object instances
// - Gestión de sesiones
// ============================================================

export default LaburenProductsMCP.serve("/mcp", { binding: "LABUREN_MCP" });