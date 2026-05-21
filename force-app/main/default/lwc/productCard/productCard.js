import { LightningElement } from 'lwc';

export default class ProductCard extends LightningElement {
    products = [
        {
            id: 1,
            title: "Wireless Headphones",
            price: 2999,
            discountPrice: 2499,
            category: "Electronics",
            rating: 4.5,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?1",
            description: "Noise cancellation wireless headphones."
        },
        {
            id: 2,
            title: "Smart Watch",
            price: 4999,
            discountPrice: 3999,
            category: "Wearables",
            rating: 4.3,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?2",
            description: "Fitness smart watch with heart rate sensor."
        },
        {
            id: 3,
            title: "Running Shoes",
            price: 3599,
            discountPrice: 2999,
            category: "Footwear",
            rating: 4.6,
            stock: false,
            isOutOfStock: true,
            img: "https://picsum.photos/300/300?3",
            description: "Comfortable running shoes."
        },
        {
            id: 4,
            title: "Bluetooth Speaker",
            price: 1999,
            discountPrice: 1599,
            category: "Electronics",
            rating: 4.4,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?4",
            description: "Portable bluetooth speaker."
        },
        {
            id: 5,
            title: "Laptop Backpack",
            price: 1499,
            discountPrice: 999,
            category: "Bags",
            rating: 4.2,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?5",
            description: "Waterproof laptop backpack."
        },
        {
            id: 6,
            title: "Gaming Mouse",
            price: 1299,
            discountPrice: 899,
            category: "Accessories",
            rating: 4.5,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?6",
            description: "RGB gaming mouse."
        },
        {
            id: 7,
            title: "Mechanical Keyboard",
            price: 3499,
            discountPrice: 2999,
            category: "Accessories",
            rating: 4.7,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?7",
            description: "Mechanical keyboard with blue switches."
        },
        {
            id: 8,
            title: "LED Monitor",
            price: 12999,
            discountPrice: 11499,
            category: "Electronics",
            rating: 4.4,
            stock: false,
            isOutOfStock: true,
            img: "https://picsum.photos/300/300?8",
            description: "24-inch Full HD monitor."
        },
        {
            id: 9,
            title: "Power Bank",
            price: 1999,
            discountPrice: 1499,
            category: "Electronics",
            rating: 4.3,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?9",
            description: "10000mAh fast charging power bank."
        },
        {
            id: 10,
            title: "Cotton T-Shirt",
            price: 999,
            discountPrice: 699,
            category: "Clothing",
            rating: 4.1,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?10",
            description: "Premium cotton t-shirt."
        },
        {
            id: 11,
            title: "Denim Jeans",
            price: 2499,
            discountPrice: 1999,
            category: "Clothing",
            rating: 4.4,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?11",
            description: "Slim fit denim jeans."
        },
        {
            id: 12,
            title: "Office Chair",
            price: 8999,
            discountPrice: 7499,
            category: "Furniture",
            rating: 4.6,
            stock: false,
            isOutOfStock: true,
            img: "https://picsum.photos/300/300?12",
            description: "Ergonomic office chair."
        },
        {
            id: 13,
            title: "Sunglasses",
            price: 1499,
            discountPrice: 999,
            category: "Fashion",
            rating: 4.2,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?13",
            description: "UV protected sunglasses."
        },
        {
            id: 14,
            title: "Mobile Tripod",
            price: 899,
            discountPrice: 599,
            category: "Accessories",
            rating: 4.3,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?14",
            description: "Flexible mobile tripod."
        },
        {
            id: 15,
            title: "Air Fryer",
            price: 10999,
            discountPrice: 9499,
            category: "Home Appliances",
            rating: 4.5,
            stock: true,
            isOutOfStock: false,
            img: "https://picsum.photos/300/300?15",
            description: "Oil-free cooking air fryer."
        }
    ];
}