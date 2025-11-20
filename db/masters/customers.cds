using common from '../common';



entity Customers : common.BaseEntity, common.Localized {
    email   : String(100);
    country : String(50);
}
