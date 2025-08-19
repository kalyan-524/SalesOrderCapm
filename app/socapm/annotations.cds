// using Catalogservice as service from '../../srv/sales-service';
// annotate service.Salesorder with @(
//     UI.FieldGroup #GeneratedGroup : {
//         $Type : 'UI.FieldGroupType',
//         Data : [
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'SalesorderNo',
//                 Value : SalesorderNo,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'CustomerName',
//                 Value : CustomerName,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'OrderDate',
//                 Value : OrderDate,
//             },
//             {
//                 $Type : 'UI.DataField',
//                 Label : 'TotalAmount',
//                 Value : TotalAmount,
//             },
//         ],
//     },
//     UI.Facets : [
//         {
//             $Type : 'UI.ReferenceFacet',
//             ID : 'GeneratedFacet1',
//             Label : 'General Information',
//             Target : '@UI.FieldGroup#GeneratedGroup',
//         },
//     ],
//     UI.LineItem : [
//         {
//             $Type : 'UI.DataField',
//             Label : 'SalesorderNo',
//             Value : SalesorderNo,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'CustomerName',
//             Value : CustomerName,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'OrderDate',
//             Value : OrderDate,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'TotalAmount',
//             Value : TotalAmount,
//         },
//     ],
// );

using Catalogservice as services from '../../srv/sales-service';
 
annotate services.Salesorder with @(
    UI : {
        HeaderInfo:{
            TypeName:'Sale Order',
            TypeNamePlural:'Sales Orders',
            Title:{Value : SalesorderNo }
        },
        LineItem : [
            {Value : SalesorderNo, Label : 'Order No'},
            {Value : CustomerName, Label : 'Customer Name'},
            {Value : OrderDate, Label : 'Order Date'},
            {Value : TotalAmount, Label : 'Total Amount'},
        ]
    }
);
 
annotate services.Salesorderitem with @(
    UI : {
        LineItem  : [
            {Value:ProductID,Label:'Product ID'},
            {Value:ProductName,Label:'Product'},
            {Value:Quantity,Label:'Quantity'},
            {Value:Price,Label:'Price'}
        ],
    }
);
 
//Navigation
annotate services.Salesorder with @(
    UI.Facets:[{
        $Type:'UI.ReferenceFacet',
        ID : 'ItemsFacet',
        Label : 'Sales Order Items',
        Target:'items/@UI.LineItem'
    }]
);
