using { db.books as db } from '../db/booksdatamodel';

service CatalogService {
    entity Books as projection on db.Books;
    entity HeaderSet as projection on db.Header;
    entity ItemsSet as projection on db.Items;
    entity SalesOrderHeaderSet as projection on db.SalesOrderHeader;
    entity SalesOrderItemsSet as projection on db.SalesOrderItems;
        
}

annotate CatalogService.SalesOrderHeaderSet with @(
    UI:{
        SelectionFields  : [
            ID,customerName
        ],
        LineItem  : [
            {$Type : 'UI.DataField', Value : ID},
            {$Type : 'UI.DataField', Value : customerName},
            {$Type : 'UI.DataField', Value : orderDate}
        ],
    }
);
annotate CatalogService.SalesOrderItemsSet with @(
    UI:{
        SelectionFields  : [
            ID,product
        ],
        LineItem  : [
            {$Type : 'UI.DataField', Value : ID},
            {$Type : 'UI.DataField', Value : product},
            {$Type : 'UI.DataField', Value : quantity}
        ],
    }
);


