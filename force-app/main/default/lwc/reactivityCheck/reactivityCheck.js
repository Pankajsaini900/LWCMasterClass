import { LightningElement, track } from 'lwc';

export default class ReactivityCheck extends LightningElement {
    userAddress = 'ratannagar(Churu),rajasthan.';
    @track  mypersonalDetails = [
  {
    "_id": "6891b1f6155113599c3b251e",
    "index": 0,
    "guid": "14246bba-8d42-4cf2-a8fd-95cf2056d15e",
    "isActive": true,
    "balance": "$1,844.32",
    "picture": "http://placehold.it/32x32",
    "age": 20,
    "eyeColor": "green",
    "name": "Callie Mclean",
    "gender": "female",
    "company": "ACCUPHARM",
    "email": "calliemclean@accupharm.com",
    "phone": "+1 (847) 414-3873",
    "address": "846 Harwood Place, Roland, Marshall Islands, 8843",
    "about": "Consectetur laborum dolore ex aute non. Excepteur cillum eu do est voluptate ea. Sit in elit non voluptate veniam in deserunt do excepteur dolor. Veniam dolore sit sunt adipisicing id eu tempor amet nostrud deserunt.\r\n",
    "registered": "2018-01-17T10:37:04 -06:-30",
    "latitude": -58.115546,
    "longitude": -1.250251,
    "tags": [
      "esse",
      "enim",
      "dolore",
      "eiusmod",
      "elit",
      "enim",
      "deserunt"
    ],
    "friends": [
      {
        "id": 0,
        "name": "Jarvis Bennett"
      },
      {
        "id": 1,
        "name": "Estrada Casey"
      },
      {
        "id": 2,
        "name": "Leona Ware"
      }
    ],
    "greeting": "Hello, Callie Mclean! You have 1 unread messages.",
    "favoriteFruit": "banana"
  }
]
    flag = 0;


    handleChangeAddress() {
        if(this.flag === 0){
            this.userAddress = 'Ajmer shastrinagar.';
            this.flag++;
            this.mypersonalDetails[0].guid = "9834hj45657kj78kjl876jhf5c";
            this.mypersonalDetails[0].friends[0].name = "pankaj saini"
        }else {
            this.flag = 0;
            this.userAddress = 'ratannagar(Churu),rajasthan.';
            this.mypersonalDetails[0].guid = "14246bba-8d42-4cf2-a8fd-95cf2056d15e";
            
        }
    }
}