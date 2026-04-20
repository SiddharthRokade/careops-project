import { LightningElement } from 'lwc';

export default class RevealSecret extends LightningElement {
  get buttonLabel() {
    return this.showSecret ? 'Hide Secret' : 'Reveal Secret';
  }
  toggleSecret() {
    this.showSecret = !this.showSecret;
  }
}