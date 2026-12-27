using { sales } from '../db/schema';

service SalesOrderService {
  entity SalesOrders as projection on sales.SalesOrders;
}

