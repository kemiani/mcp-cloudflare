# Diseño del Agente de IA — Mapa de Flujo

**Challenge:** AI Engineer para Laburen.com
**Autor:** Kevin Miani
**Stack:** Laburen (orquestador) + Cloudflare Workers + Agents SDK (MCP) + D1 (base de datos) + Chatwoot (CRM)

---

## Arquitectura General

```mermaid
flowchart LR
    WA["📱 WhatsApp"] -->|Mensaje| CW["💬 Chatwoot CRM"]
    CW -->|Webhook| LB["🤖 Laburen Agent"]
    LB -->|Streamable HTTP /mcp| MCP["⚙️ MCP Server\n(Cloudflare Worker\n+ Durable Objects)"]
    MCP -->|SQL| DB["🗄️ D1 Database"]
    LB -->|Respuesta| CW
    CW -->|Respuesta| WA
    LB -->|Labels/Handoff| CW
```

---

## Configuracion del MCP Server

### Endpoint de produccion

```
https://laburen-mcp.asistia-mcp.workers.dev/mcp
```

### Transporte

Se usa **Streamable HTTP** (protocolo MCP moderno) en la ruta `/mcp`. El servidor esta implementado con `McpAgent` de Cloudflare Agents SDK, que gestiona automaticamente:

- Transporte Streamable HTTP + SSE legacy
- Sesiones via Durable Objects con hibernacion automatica
- Storage SQLite interno por sesion

### Configuracion en wrangler.jsonc

```jsonc
{
  "name": "laburen-mcp",
  "main": "src/index.ts",
  "compatibility_date": "2025-04-01",
  "compatibility_flags": ["nodejs_compat"],
  "d1_databases": [{
    "binding": "DB",
    "database_name": "laburen-products-db",
    "database_id": "f0e80505-e662-444d-a2e5-588279817560"
  }],
  "durable_objects": {
    "bindings": [{
      "name": "LABUREN_MCP",
      "class_name": "LaburenProductsMCP"
    }]
  },
  "migrations": [
    { "tag": "v1", "new_sqlite_classes": ["LaburenMCP"] },
    { "tag": "v2", "renamed_classes": [{ "from": "LaburenMCP", "to": "LaburenProductsMCP" }] }
  ]
}
```

### Entry point del Worker

```typescript
export default LaburenProductsMCP.serve("/mcp", { binding: "LABUREN_MCP" });
```

El parametro `binding` debe coincidir con el nombre del binding en `durable_objects.bindings`.

---

## Tools MCP Disponibles (5)

| Tool | Parametros | Descripcion |
|------|-----------|-------------|
| `list_products` | search?, type?, category?, size?, color?, min_price?, max_price?, limit? | Busca productos disponibles con filtros opcionales |
| `get_product` | product_id | Detalle completo de un producto por ID |
| `create_cart` | conversation_id, product_id?, qty? | Crea carrito o recupera existente, opcionalmente agrega producto |
| `get_cart` | conversation_id | Contenido actual del carrito |
| `update_cart` | conversation_id, product_id, action (add/update/remove), qty? | Modifica items del carrito |

---

## Flujo 1: Explorar Productos

```mermaid
sequenceDiagram
    participant U as 👤 Cliente (WhatsApp)
    participant CW as 💬 Chatwoot
    participant A as 🤖 Agente IA (Laburen)
    participant MCP as ⚙️ MCP Server
    participant DB as 🗄️ D1 Database

    U->>CW: "Quiero ver camisetas"
    CW->>A: Webhook (nuevo mensaje)
    A->>A: Detecta intencion: explorar productos
    A->>MCP: list_products(type="Camiseta")
    MCP->>DB: SELECT * FROM products WHERE available = 'Sí' AND type LIKE '%Camiseta%'
    DB-->>MCP: Resultados
    MCP-->>A: Lista formateada de productos
    A->>CW: Respuesta con catalogo de camisetas
    CW->>U: "Encontre estas camisetas: ..."

    U->>CW: "Quiero ver el detalle del producto 5"
    CW->>A: Webhook
    A->>MCP: get_product(product_id=5)
    MCP->>DB: SELECT * FROM products WHERE id = 5
    DB-->>MCP: Detalle completo
    MCP-->>A: Info del producto
    A->>CW: Respuesta con detalle del producto
    CW->>U: "Producto #5: Sudadera Verde XL..."
```

---

## Flujo 2: Crear Carrito de Compras

```mermaid
sequenceDiagram
    participant U as 👤 Cliente
    participant CW as 💬 Chatwoot
    participant A as 🤖 Agente IA
    participant MCP as ⚙️ MCP Server
    participant DB as 🗄️ D1 Database

    U->>CW: "Quiero comprar la camiseta azul"
    CW->>A: Webhook
    A->>A: Detecta intencion de compra
    A->>MCP: create_cart(conversation_id="conv_123", product_id=5, qty=1)
    MCP->>DB: INSERT INTO carts + INSERT INTO cart_items
    DB-->>MCP: Cart ID + items
    MCP-->>A: Carrito creado con detalle
    A->>CW: Agrega label "producto:camiseta-azul"
    A->>CW: Respuesta: "Carrito creado con Camiseta Azul x1"
    CW->>U: "Agregue la Camiseta Azul a tu carrito!"

    U->>CW: "Agregame tambien una chaqueta negra"
    CW->>A: Webhook
    A->>MCP: update_cart(conversation_id="conv_123", product_id=12, action="add", qty=1)
    MCP->>DB: INSERT INTO cart_items
    DB-->>MCP: Carrito actualizado
    MCP-->>A: Detalle actualizado
    A->>CW: Agrega label "producto:chaqueta-negra"
    A->>CW: Respuesta con carrito actualizado
    CW->>U: "Agregue Chaqueta Negra x1. Tu carrito tiene 2 items."
```

---

## Flujo 3: Editar Carrito

```mermaid
sequenceDiagram
    participant U as 👤 Cliente
    participant CW as 💬 Chatwoot
    participant A as 🤖 Agente IA
    participant MCP as ⚙️ MCP Server
    participant DB as 🗄️ D1 Database

    U->>CW: "Quiero 3 camisetas en vez de 1"
    CW->>A: Webhook
    A->>A: Detecta intencion de edicion
    A->>MCP: update_cart(conversation_id="conv_123", product_id=5, action="update", qty=3)
    MCP->>DB: UPDATE cart_items SET qty = 3
    DB-->>MCP: OK
    MCP-->>A: Carrito actualizado
    A->>CW: Respuesta con carrito actualizado
    CW->>U: "Actualice la cantidad a 3 unidades."

    U->>CW: "Sacame la chaqueta"
    CW->>A: Webhook
    A->>MCP: update_cart(conversation_id="conv_123", product_id=12, action="remove")
    MCP->>DB: DELETE FROM cart_items WHERE product_id = 12
    DB-->>MCP: OK
    MCP-->>A: Carrito actualizado
    A->>CW: Remueve label "producto:chaqueta-negra"
    A->>CW: Respuesta con carrito actualizado
    CW->>U: "Removi la Chaqueta Negra. Solo queda la Camiseta Azul x3."
```

---

## Flujo 4: Derivacion a Humano

```mermaid
sequenceDiagram
    participant U as 👤 Cliente
    participant CW as 💬 Chatwoot
    participant A as 🤖 Agente IA

    U->>CW: "Necesito hablar con alguien sobre un problema con mi pedido"
    CW->>A: Webhook
    A->>A: Detecta solicitud de asistencia humana
    A->>CW: Agrega labels: "derivacion:soporte", "contexto:problema-pedido"
    A->>CW: Cambia status de conversacion a "open"
    A->>CW: "Te conecto con un agente humano. Un momento..."
    Note over CW: Conversacion visible para agentes humanos
    CW->>U: "Un agente te atendera en breve."
```

---

## Gestion de Etiquetas CRM

| Evento | Labels agregados | Ejemplo |
|--------|-----------------|---------|
| Producto agregado al carrito | `producto:{nombre}` | `producto:camiseta-azul-m` |
| Producto removido | Se remueve el label | — |
| Derivacion a humano | `derivacion:{motivo}`, `contexto:{tema}` | `derivacion:soporte`, `contexto:problema-pedido` |
| Intencion de compra | `intencion:compra` | — |

---

## Modelo de Datos

```mermaid
erDiagram
    PRODUCTS {
        int id PK
        string name
        string type
        string size
        string color
        int stock
        int price_50
        int price_100
        int price_200
        string available
        string category
        string description
    }
    CARTS {
        int id PK
        string conversation_id
        text created_at
        text updated_at
    }
    CART_ITEMS {
        int id PK
        int cart_id FK
        int product_id FK
        int qty
    }
    CARTS ||--o{ CART_ITEMS : contains
    PRODUCTS ||--o{ CART_ITEMS : references
```

---

## Stack Tecnologico

| Componente | Tecnologia | URL/Detalle |
|------------|-----------|-------------|
| Orquestador IA | Laburen.com | dashboard.laburen.com |
| MCP Server | Cloudflare Workers + Agents SDK + Durable Objects | laburen-mcp.asistia-mcp.workers.dev/mcp |
| Base de Datos | Cloudflare D1 (SQLite) | laburen-products-db |
| CRM | Chatwoot | chatwootchallenge.laburen.com |
| Canal | WhatsApp (via Twilio/Meta) | +54 9 11 5146-4280 |
| Transporte MCP | Streamable HTTP | /mcp |

---

## Desarrollo Local

```bash
# Instalar dependencias
npm install

# Generar tipos de Cloudflare
npx wrangler types

# Iniciar servidor local
npx wrangler dev

# Probar con MCP Inspector
npx @modelcontextprotocol/inspector http://localhost:8787/mcp

# Cargar datos en DB local
npx wrangler d1 execute laburen-products-db --local --file=schema.sql

# Cargar datos en DB produccion
npx wrangler d1 execute laburen-products-db --remote --file=schema.sql

# Deploy a produccion
npx wrangler deploy
```

---

## Problemas Conocidos y Soluciones

| Problema | Causa | Solucion |
|----------|-------|----------|
| `Could not find McpAgent binding for MCP_OBJECT` | El binding del DO no coincide con el default | Pasar `{ binding: "LABUREN_MCP" }` a `serve()` |
| `Property 'DB' does not exist on type 'Env'` | Conflicto entre `@cloudflare/workers-types` y `worker-configuration.d.ts` | Quitar `@cloudflare/workers-types` de tsconfig types (el archivo generado ya incluye todo) |
| `list_products` no devuelve resultados | El campo `available` usa `'Sí'` con tilde en la DB | Usar `WHERE available = 'Sí'` en las queries |
| `cpu_ms` error en deploy | `limits.cpu_ms` no disponible en plan Free | Eliminar la seccion `limits` de wrangler.jsonc |
| Error de clase DO en deploy | Clase renombrada sin migracion | Agregar migracion con `renamed_classes` |
