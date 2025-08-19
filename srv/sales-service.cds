 using my.salesorder as db from '../db/schema';

 service Catalogservice {
    entity  Salesorder as projection on db.Salesorder;
    entity  Salesorderitem as projection on db.SalesorderItem;
    
 
 }
 