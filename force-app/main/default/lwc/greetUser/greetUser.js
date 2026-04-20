import { LightningElement } from 'lwc';

export default class GreetUser extends LightningElement {
  userName = '';
  greeting = ''; 
  handleNameChange(event) {
    this.userName = event.target.value;
  }
  handleGreet() {
    this.greeting = `Hello, ${this.userName}!`;
  }
 handleReset() {
    this.userName = '';
    this.greeting = '';
    this.showGreeting = false;
  }
  // This method is called when the component is inserted into the DOM
}