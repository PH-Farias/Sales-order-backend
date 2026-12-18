namespace sales;

using { cuid, managed, Currency } from '@sap/cds/common';

entity SalesOrders : cuid, managed {
  orderNo     : String(10);
  customer    : String(100);
  currency    : Currency;
  totalAmount : Decimal(15, 2);
  items       : Composition of many SalesOrderItems on items.order = $self;
}

entity SalesOrderItems : cuid {
  order    : Association to SalesOrders;
  product  : String(40);
  quantity : Integer;
  price    : Decimal(15, 2);
  amount   : Decimal(15, 2);
}
