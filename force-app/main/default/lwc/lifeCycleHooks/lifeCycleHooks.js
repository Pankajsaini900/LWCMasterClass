import { LightningElement } from 'lwc';

export default class LifeCycleHooks extends LightningElement {
    userName = 'pankaj';
    divColor;
    handelChangeName(){
        this.userName = ' Pankaj Saini';
        this.divColor.style.backgroundColor = 'red';
        if(this.divColor.style.backgroundColor === 'red'){
            console.log('color is change');
        }
    }
    
    constructor() {
        super();
        console.log('construtor is called......');
    }

    connectedCallback() {
        console.log('connectedCallBack is called......');
        this.featchData();
    }

    renderedCallback() {
        console.log('renderedCallback is called......');
        if (!this.divColor) { 
            this.divColor = this.template.querySelector('.changeColor');
        }
    }

    disconnectedCallback() {
        console.log('disconnectedCallback is called......');
    }

    featchData(){
        console.log('fetchingData.......');
    }
}