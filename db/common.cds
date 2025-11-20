using { cuid, managed} from '@sap/cds/common';

namespace common;

// tyoes
type Amount : Decimal(9,2);

type InvoiceStatus : String enum {    Open;    Paid;    Cancelled;}


// Aspect for multilingual support
aspect Localized {
    name : localized String(100);
}

// Optional custom audit extension
aspect ExtendedAudit {
    approvedBy : String;
    approvedAt : Timestamp;
}

// Base entity using CAP built-ins
entity BaseEntity : cuid, managed {
    // cuid = UUID key
    // managed = createdAt, createdBy, modifiedAt, modifiedBy
}