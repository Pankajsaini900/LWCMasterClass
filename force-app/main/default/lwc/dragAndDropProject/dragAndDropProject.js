import { LightningElement, track } from 'lwc';

export default class DragAndDropProject extends LightningElement {
    @track leftTiles = [
        { id: '1', text: 'Tile 1: Left Box' },
        { id: '2', text: 'Tile 2: Left Box' }
    ];
    
    @track rightTiles = [
        { id: '3', text: 'Tile 3: Right Box' }
    ];

    draggedTileId;

    handleDragStart(event) {
        this.draggedTileId = event.target.dataset.id;
        event.dataTransfer.effectAllowed = 'move';
        event.dataTransfer.setData('text/plain', this.draggedTileId);
    }

    handleDragOver(event) {
        event.preventDefault(); // Required for drop to fire
        event.dataTransfer.dropEffect = 'move';
    }

    handleDrop(event) {
        event.preventDefault();

        const targetBox = event.currentTarget.dataset.box;
        const tileId = event.dataTransfer.getData('text/plain');

        // Find the tile in either box
        let tile;
        let sourceBox;
        if (this.leftTiles.find(t => t.id === tileId)) {
            tile = this.leftTiles.find(t => t.id === tileId);
            sourceBox = 'left';
            this.leftTiles = this.leftTiles.filter(t => t.id !== tileId);
        } else {
            tile = this.rightTiles.find(t => t.id === tileId);
            sourceBox = 'right';
            this.rightTiles = this.rightTiles.filter(t => t.id !== tileId);
        }

        // Add to the target box if it's not the same one
        if (sourceBox !== targetBox && tile) {
            if (targetBox === 'left') {
                this.leftTiles = [...this.leftTiles, tile];
            } else {
                this.rightTiles = [...this.rightTiles, tile];
            }
        }
    }
}