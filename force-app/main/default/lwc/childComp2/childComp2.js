import { LightningElement } from 'lwc';

export default class ChildComp2 extends LightningElement {
    SelectedEvent;

    handleClick() {
        this.SelectedEvent = 'Siddhu Bhau ';
        const customEvt = new CustomEvent('myevent', {
            detail: this.SelectedEvent
        });
        this.dispatchEvent(customEvt);
    }
}