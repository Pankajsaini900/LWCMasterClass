import { LightningElement, track } from 'lwc';
import searchWithSpotify from '@salesforce/apex/SpotifyIntegration.searchWithSpotify';

export default class SpotifySearch extends LightningElement {
    @track trackName = '';
    @track searchResults = null;
    @track error = null;

    handleTrackNameChange(event) {
        this.trackName = event.target.value;
        this.error = null;
    }

    handleSearch() {
        if (!this.trackName.trim()) {
            this.error = 'Please enter a track name to search.';
            return;
        }
        this.error = null;
        this.searchResults = null;

        searchWithSpotify({ trackName: this.trackName })
        .then(result => {
            if (result) {
                const parsedResult = JSON.parse(result);
                this.searchResults = parsedResult.tracks.items.map(track => ({
                    trackName: track.name,
                    artistName: track.artists.map(a => a.name).join(', '),
                    albumName: track.album.name,
                    imageUrl: track.album.images[0]?.url,
                    spotifyUrl: track.external_urls.spotify
                }));
                this.error = null;
            } else {
                this.error = 'No results found or error in search.';
                this.searchResults = null;
            }
        })
    }
}