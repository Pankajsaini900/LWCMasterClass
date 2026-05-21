import { LightningElement } from 'lwc';
import getCalloutResponseContents from '@salesforce/apex/HttpCalloutSample.getCalloutResponseContents';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import myImage from '@salesforce/resourceUrl/WeatherlyBackGroungImg';

export default class WeatherAPIIntegration extends LightningElement {
    inputCityName;
    url;
    icon;
    condition;
    temp;
    city;
    websiteBackground;

    constructor() {
        super();
        this.inputCityName = 'ajmer';
        this.generateURL();
        this.getWeatherReport();
        this.websiteBackground = myImage;

    }

    handleInputName(event) {
        this.inputCityName = event.target.value;
    }

    handleSubmitBtn() {
        this.generateURL();
        this.getWeatherReport();
        console.log('this.url ' + this.url);
    }

    generateURL() {
        this.url = `http://api.weatherapi.com/v1/current.json?key=ad7883a3fa5c4e7f82d45707252909&q=${this.inputCityName}`;
    }

    getWeatherReport() {
        getCalloutResponseContents({ url: this.url })
        .then(result => {
            const data = JSON.parse(result);
            console.log('data: '+ data);

            console.log('stringify' + JSON.stringify(data));
            if (data.error) {
                console.error('Error:', data.error);
                this.showToastMessage('Error', data.error.message, 'error');
            } else {
                this.city = data.location.name;
                this.temp = data.current.temp_c;
                this.condition = data.current.condition.text;
                this.icon = data.current.condition.icon;

                this.showToastMessage('Success', `Weather data fetched for ${this.city}`, 'success');
            }
        })
        .catch(error => {
            console.error('Callout error:', error);
            this.showToastMessage('Error', 'No place found', 'error');
        });
    }

    showToastMessage(title, message, variant) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: title,
                message: message,
                variant: variant
            })
        );
    }
}