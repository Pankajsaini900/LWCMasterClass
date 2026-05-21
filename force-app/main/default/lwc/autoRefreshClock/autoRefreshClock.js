import { LightningElement } from 'lwc';

export default class AutoRefreshClock extends LightningElement {
    time;
    intervalId;

    connectedCallback() {
        this.updateTime();
        this.intervalId = setInterval(() => {
            this.updateTime();
        }, 1000);
        console.log('Clock started');
    }

    disconnectedCallback() {
        clearInterval(this.intervalId);
        console.log('Clock stopped');
    }

    updateTime() {
        const now = new Date();
        this.time = now.toLocaleTimeString();
    }
}