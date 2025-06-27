/**
 * @description       : 
 * @author            : Yasmin Saleem
 * @group             : 
 * @last modified on  : 02-12-2023
 * @last modified by  : Yasmin Saleem
**/
import { LightningElement } from 'lwc';

export default class HelloConditionalRendering extends LightningElement {
  isVisible = false
  name
  handleClick() {
    this.isVisible = true
  }
  changeHandler(event) {
    console.log('Hi')
    console.log(this.name)
    this.name = event.target.value
  }

  get helloMethod() {
    console.log('I came inside this method')
    console.log(this.name)
    return this.name === 'hello'
  }

  //falsy values 
  //x=0, false, undefined, null, ""
}