// Serviço OData MainService: expõe headers, customers e products (itens via composition).
using { sales } from '../db/schema.cds';

service MainService {
    entity SalesOrderHeaders as projection on sales.SalesOrderHeaders;
    entity Customers         as projection on sales.Customers;
    entity Products          as projection on sales.Products;
}
