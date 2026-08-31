import { LightningElement, api } from 'lwc';
 
export default class DiscountBadge extends LightningElement {
    @api discountPercent = 0;
 
    get discountLabel() {
        return this.discountPercent + '% Volume Discount Applied';
    }
}
