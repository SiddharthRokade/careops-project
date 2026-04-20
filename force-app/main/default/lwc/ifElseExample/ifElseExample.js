import { LightningElement } from 'lwc';

export default class IfElseExample extends LightningElement {
  name;
  age;
  salary;
  show=true;
  handleNameChange(event){
     this.name=event.target.value;
  }
  handleAgeChange(event){
     this.age=event.target.value;

  }
  handleSalaryChange(event){
     this.salary=event.target.value;

  }
  handleButtonClick(event){
    this.show= false;
  }
}