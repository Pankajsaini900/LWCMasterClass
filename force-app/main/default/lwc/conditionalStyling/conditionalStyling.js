import { LightningElement } from 'lwc';

export default class ConditionalStyling extends LightningElement {
    cities = ['Delhi', 'Mumbai', 'Kolkata', 'Chennai', 'Bangalore'];

    get styledCities() {
        return this.cities.map((city, index) => {
            return {
                name: city,
                class: index % 2 === 0 ? 'even' : 'odd'
            };
        });
    }
}