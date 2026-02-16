# Laburen MCP — AI Sales Agent

MCP Server para el challenge de AI Engineer de Laburen.com. Agente de IA que vende ropa por WhatsApp usando MCP (Model Context Protocol), Cloudflare Workers + Agents SDK, D1 y Chatwoot CRM.

## Stack

| Componente | Tecnologia |
|------------|-----------|
| MCP Server | Cloudflare Workers + Agents SDK + Durable Objects |
| Base de datos | Cloudflare D1 (SQLite) |
| Transporte | Streamable HTTP (`/mcp`) |
| CRM | Chatwoot |
| Orquestador | Laburen.com |
| Canal | WhatsApp |

## MCP Tools

| Tool | Descripcion |
|------|-------------|
| `list_products` | Busca productos con filtros (tipo, categoria, talla, color, precio) |
| `get_product` | Detalle completo de un producto por ID |
| `create_cart` | Crea carrito y opcionalmente agrega primer producto |
| `get_cart` | Consulta contenido del carrito |
| `update_cart` | Agrega, actualiza cantidad o elimina items del carrito |

## Modelo de Datos

```
products:     id, name, type, size, color, stock, price_50, price_100, price_200, available, category, description
carts:        id, conversation_id, created_at, updated_at
cart_items:   id, cart_id (FK), product_id (FK), qty
```

## Deployment

```bash
npm install
npx wrangler deploy
```

**URL:** `https://laburen-mcp.asistia-mcp.workers.dev/mcp`

## Desarrollo Local

```bash
# Instalar dependencias
npm install

# Generar tipos de Cloudflare
npx wrangler types

# Desarrollo local
npx wrangler dev

# Probar con MCP Inspector
npx @modelcontextprotocol/inspector http://localhost:8787/mcp

# Cargar datos en DB local
npx wrangler d1 execute laburen-products-db --local --file=schema.sql

# Cargar datos en DB produccion
npx wrangler d1 execute laburen-products-db --remote --file=schema.sql

# Deploy a Cloudflare
npx wrangler deploy
```

## Documentacion

- [`docs/flujo-agente-ia.md`](docs/flujo-agente-ia.md) — Diagrama de flujo, configuracion del MCP y arquitectura del agente

## Esquema de Base de Datos

El archivo `schema.sql` contiene el esquema completo incluyendo los 100 productos del archivo `products.xlsx`.
