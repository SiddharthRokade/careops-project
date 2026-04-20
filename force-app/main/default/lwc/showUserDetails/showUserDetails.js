import { LightningElement } from 'lwc';

export default class ShowUserDetails extends LightningElement {
  ShowUserDetails = true;

  hideUserDetails() {
    this.ShowUserDetails = !this.ShowUserDetails ;}
}