import { LightningElement } from 'lwc';

export default class SimpleListRenderer extends LightningElement {
    fruitsName = ['Apple', 'Banana', 'Mango'];

    get numberedFruits() {
        return this.fruitsName.map((fruit, index) => {
            return { id: index, name: fruit, number: index + 1 };
        });
    }
}