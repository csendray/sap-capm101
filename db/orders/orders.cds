using common from '../common';
using { Customers } from '../masters/customers';
using { Currency, } from '@sap/cds/common';



entity Orders : common.BaseEntity {
    customer    : Association to Customers;
    orderDate   : Date;
    totalAmount : common.Amount;
    currency    : Currency;
}