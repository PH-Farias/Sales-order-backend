# Alterações e criações — sales-order-backend

Projeto CAP (Node.js, `@sap/cds` ^8, Express, SQLite). O esqueleto existe; modelo, serviço e UI ainda não. Este arquivo é o que o chat Dev deve orientar o Pedro a alterar e a criar. O Pedro escreve; o Dev confere.

## Alterar

### 1. `.cdsrc.json` (raiz do projeto)

A chave está `require`. O CAP lê `requires`. O valor do banco está `memory:`. O SQLite em memória usa `:memory:`, no campo `url`.

Substituir o arquivo por:

```json
{
  "[development]": {
    "requires": {
      "db": {
        "kind": "sqlite",
        "credentials": {
          "url": ":memory:"
        }
      }
    }
  }
}
```

### 2. `srv/.cdsrc.json`

O CAP lê `.cdsrc.json` na raiz do projeto. Este arquivo dentro de `srv/` não configura o banco. Apagar depois que o da raiz estiver corrigido, para ficar uma config só.

### 3. `db/teste.cds`

Arquivo vazio, nome de rascunho. Apagar quando `db/schema.cds` existir.

## Criar

### 1. `db/schema.cds`

Modelo de domínio. Pedido é a raiz; item só existe dentro do pedido (`Composition`).

```cds
namespace sales;

using { cuid, managed, Currency } from '@sap/cds/common';

entity SalesOrders : cuid, managed {
  orderNo     : String(10);
  customer    : String(100);
  currency    : Currency;
  totalAmount : Decimal(15, 2);
  items       : Composition of many SalesOrderItems on items.order;
}

entity SalesOrderItems : cuid {
  order    : Association to SalesOrders;
  product  : String(40);
  quantity : Integer;
  price    : Decimal(15, 2);
  amount   : Decimal(15, 2);
}
```

`cuid` gera `ID`. `managed` gera os campos de criado/alterado. `Currency` é o tipo padrão da SAP para moeda.

### 2. `srv/sales-order-service.cds`

Serviço OData que projeta o modelo. Sem este arquivo o `cds watch` sobe e não publica endpoint.

```cds
using { sales } from '../db/schema';

service SalesOrderService {
  entity SalesOrders as projection on sales.SalesOrders;
}
```

Itens entram pelo pedido (`items`), via `$expand`.

## Fora deste passo

Ainda não criar:

- handler em `srv/*.js`
- CSV em `db/data/`
- conteúdo em `app/`

## Como validar

Na raiz do projeto, com `node_modules` já instalado:

```bash
yarn dev
```

Equivalente: task **cds watch** (`.vscode/tasks.json`) ou launch **cds serve** (`.vscode/launch.json`).

Com o serviço no ar, a raiz responde em `http://localhost:4004` e o metadata do serviço em `http://localhost:4004/odata/v4/sales-order/SalesOrderService/$metadata`.
