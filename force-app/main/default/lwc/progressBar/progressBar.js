import { LightningElement, track, api } from 'lwc';

export default class ProgressBar extends LightningElement {
  // Use @api decorator to expose properties to Lightning Builder
  @api hoursWorked = '3.45';
  @api breakTime = '1.21 hrs';
  @api overtimeHours = '3 hrs';
  @api progressPercentage = 65;
  @api punchInTime = 'Wed, 11th Mar 2019 10:00 AM';
  @api dateDisplay = '11 Mar 2019';

  // SVG Circle circumference (2 * π * r) where r=85
  circumference = 2 * Math.PI * 85;

  // Use @track for internal reactive properties
  @track animatedProgress = 0;

  get progressStyle() {
    // Calculate stroke-dashoffset based on percentage
    const offset = this.circumference - (this.animatedProgress / 100) * this.circumference;
    return `stroke-dasharray: ${this.circumference}; stroke-dashoffset: ${offset};`;
  }

  handlePunchOut() {
    // Handle punch out logic
    console.log('Punch out clicked');
    
    // Dispatch custom event for parent component
    this.dispatchEvent(new CustomEvent('punchout', {
      detail: { 
        timestamp: new Date(),
        hoursWorked: this.hoursWorked
      }
    }));
  }

  connectedCallback() {
    // Animate the progress on component load
    this.animateProgress();
  }

  animateProgress() {
    let currentProgress = 0;
    const targetProgress = this.progressPercentage;
    
    const interval = setInterval(() => {
      if (currentProgress < targetProgress) {
        currentProgress += 2;
        this.animatedProgress = Math.min(currentProgress, targetProgress);
      } else {
        this.animatedProgress = targetProgress;
        clearInterval(interval);
      }
    }, 30);
  }

  // Method to update progress dynamically (call from parent)
  updateProgress(hoursWorked, maxHours = 8) {
    this.hoursWorked = hoursWorked.toFixed(2);
    this.progressPercentage = Math.round((hoursWorked / maxHours) * 100);
    this.animatedProgress = 0;
    this.animateProgress();
  }
}