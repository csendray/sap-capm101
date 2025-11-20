using common from '../common';
using { Orders } from '../orders/orders';
using { Currency } from '@sap/cds/common';



entity Invoices : common.BaseEntity {
    order       : Association to Orders;
    invoiceDate : Date;
    amount      : common.Amount;
    currency    : Currency;
    status      : common.InvoiceStatus default 'Open'
}