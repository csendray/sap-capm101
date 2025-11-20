using { Customers } from '../db/masters/customers';
using { Orders } from '../db/orders/orders';
using { Invoices } from '../db/invoices/invoices';

service InvoiceService {
    entity Customers as projection on Customers;
    entity Orders    as projection on Orders;
    entity Invoices  as projection on Invoices;
}