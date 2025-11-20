using {Customers} from './masters/customers';
using {Orders} from './orders/orders';
using {Invoices} from './invoices/invoices';

entity CustomerOverview as
    select from Customers {
        ID,
        name,
        email,
        country
    };

entity OrderSummary     as
    select from Orders {
        ID,
        orderDate,
        totalAmount,
        currency,
        customer.name as customerName
    };

entity InvoiceDetail    as
    select from Invoices {
        ID,
        invoiceDate,
        amount,
        currency,
        status,
        order.ID            as orderID,
        order.customer.name as customerName
    };
