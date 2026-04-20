import { LightningElement } from 'lwc';

export default class HelloSiddharth extends LightningElement {
  greeting = 'World';
  handleChange(event){
    this.greeting = event.target.value;
  }
}