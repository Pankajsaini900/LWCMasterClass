import { LightningElement } from 'lwc';

const accessToken = "00DdM0000025coO!AQEAQKaPodNKARKO1YfZdQHHFLqaODzgcxbdpJphjZuks5MQGclFr2hD5axy_nHiBMPW1nN9o0S7GGMQG7ITpDgCGBZ2AD3e";
const instanceUrl = "https://ddm0000025coouaq-dev-ed.develop.my.salesforce.com";

export default class WebSiteBooking extends LightningElement {
    bookingName;
    totalAmount;

    handelFieldsValue(event){
        if(event.target.name == 'bookingName'){
            this.bookingName = event.target.value;
        }else{
            this.totalAmount = event.target.value;
        }
    }

    async handelClick(){
      const booking = {
        Name: document.getElementById('BookingName').value.trim(),
        Total_Amount__c: document.getElementById('totalAmount').value.trim()
      };

      if (!booking.Name || !booking.Total_Amount__c) {
        alert("Please fill all fields!");
        return;
      }

      console.log(JSON.stringify(booking));

      try {
        const response = await fetch(`${instanceUrl}/services/data/v61.0/sobjects/Booking__c`, {
          method: 'POST',
          headers: {
            'Authorization': `Bearer ${accessToken}`,
            'Content-Type': 'application/json'
          },
          body: JSON.stringify(booking)
        });

        const text = await response.text();
        alert("Response: " + text);
      } catch (error) {
        console.error(error);
        alert("Error: " + error.message);
      }
    }
}