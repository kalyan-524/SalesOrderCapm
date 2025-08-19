 namespace my.salesorder;
 entity Salesorder {
    Key SalesorderID:UUID;
        SalesorderNo : String(20);
        CustomerName : String(50);
        OrderDate :Date;
        TotalAmount : Decimal(15,2);
    items: Association to many SalesorderItem on items.Salesorder= $self
 }
 entity SalesorderItem {
    Key ItemID: UUID;
        ProductID: String(20);
        ProductName: String(50);
        Quantity : Integer;
        Price : Decimal(15,2);
        Salesorder : Association to Salesorder
    
 }
 
 