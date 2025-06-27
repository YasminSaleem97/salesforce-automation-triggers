/**
 * @description       : 
 * @author            : Yasmin Saleem
 * @group             : 
 * @last modified on  : 02-13-2023
 * @last modified by  : Yasmin Saleem
**/
import { LightningElement } from 'lwc';

export default class HelloQuerySelectorDemo extends LightningElement {
  users = ['mith', 'john', 'nik']
  fetchDetailHandler() {
    const elem = this.template.querySelector('h1')
    elem.style.border = "1px solid red";
    console.log(elem.innerText)

    const userelem = this.template.querySelectorAll('.name')
    Array.from(userelem).forEach(element => {
      console.log(element.innerText)
      element.setattribute("title", element.innerText)
    })
    ///lwc:manual demp
    const childElem = this.template.querySelector('.child')
    childElem.innerHTML = '<p>Hey I am a child element</p>'
    console.log('childElem ', childElem)
  }
}