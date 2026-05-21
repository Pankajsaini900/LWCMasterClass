import { LightningElement, track } from 'lwc';

export default class TrailheadProfile extends LightningElement {
  @track trailheadId = '';
  @track profileData;
  @track isLoading = false;
  @track error;

  handleInputChange(event) {
    this.trailheadId = event.target.value;
    this.error = null;
  }

  get hasCommunityTags() {
    return this.profileData?.communityTags?.length > 0;
  }

  async fetchData() {
    if (!this.trailheadId) {
      this.error = 'Please enter a Trailhead ID.';
      return;
    }

    this.isLoading = true;
    this.profileData = undefined;
    this.error = null;

    try {
      const response = await fetch(`http://localhost:3000/scrape?trailheadId=${this.trailheadId}`);
      if (!response.ok) throw new Error(`Server error: ${response.statusText}`);

      const data = await response.json();
      if (!data || data.error) throw new Error(data?.error || 'Empty response');

      // Cert status color style add karo
      this.profileData = {
        ...data,
        certifications: data.certifications.map(c => ({
          ...c,
          statusStyle: `font-size:11px; font-weight:bold; color:${c.statusColor || '#000'}`
        }))
      };

    } catch (err) {
      this.error = 'Error: ' + err.message;
      console.error(err);
    } finally {
      this.isLoading = false;
    }
  }
}