import { LightningElement } from 'lwc';

export default class ColorChangerOnRender extends LightningElement {
    changeColorDiv;

    renderedCallback() {
        if (!this.changeColorDiv) {
            this.changeColorDiv = this.template.querySelector('.changeColor');
            this.changeColorDiv.style.backgroundColor = 'lightblue'; // Default after first render
            console.log('Background color set to lightblue after render');
        }
    }
    handleChangeColor() {
        const colors = ['red', 'green', 'orange', 'purple', 'yellow', 'pink', 'bisque'];
        const randomColor = colors[Math.floor(Math.random() * colors.length)];
        this.changeColorDiv.style.backgroundColor = randomColor;
        console.log(`Background color changed to ${randomColor}`);
    }
}