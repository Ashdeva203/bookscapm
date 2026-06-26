namespace db.books;

entity Books {
    key ID   : UUID;
    title    : String;
    author   : String;
    price   : Decimal(10,2);
    publishedDate : DateTime;
    digitalCopy : Boolean;

}
entity Header {
    key ID  : UUID;
    description : String;
    item_details : Association to many Items on item_details.headerID = $self.ID;
}
entity Items {
    key ID  : UUID;
    headerID : UUID;
    product : String;
    quantity : Integer;
}
entity SalesOrderHeader {
    key ID  : UUID;
    orderDate : DateTime;
    customerName : String;
    orderDetails : Composition of many SalesOrderItems on orderDetails.orderID = $self.ID;
}
entity SalesOrderItems {
    key ID  : UUID;
    orderID : UUID;
    product : String;
    quantity : Integer;
}