import { LightningElement } from 'lwc';

export default class ZodiacSignmessenger extends LightningElement {

    userProfile = {};
zodiacTraits = [
    {
        sign: "Aries",
        from: "3-21",
        to: "4-19",
        emoji: "🔥",
        trait: "You are bold, fearless, and thrive in high-energy situations. You're a natural leader who charges ahead without hesitation.",
        prediction: "A new challenge will spark your excitement. Trust your gut—it will lead you to success.",
        superpower: "Igniting passion and inspiring others to take bold action."
    },
    {
        sign: "Taurus",
        from: "4-20",
        to: "5-20",
        emoji: "🌿",
        trait: "You are grounded, dependable, and deeply connected to comfort and beauty. People trust your loyalty.",
        prediction: "You’ll find peace in your routine this week. A small act of kindness will return to you unexpectedly.",
        superpower: "Bringing calm and stability in a chaotic world."
    },
    {
        sign: "Gemini",
        from: "5-21",
        to: "6-20",
        emoji: "💨",
        trait: "You are curious, witty, and quick with words. Your mind never stops exploring and you love stimulating conversations.",
        prediction: "An exciting conversation may open doors—stay alert, your words have power.",
        superpower: "Effortlessly connecting ideas, people, and opportunities."
    },
    {
        sign: "Cancer",
        from: "6-21",
        to: "7-22",
        emoji: "🌊",
        trait: "You are sensitive, intuitive, and emotionally deep. Your nurturing nature makes people feel at home around you.",
        prediction: "Your emotional strength will help someone close today—don’t hide your heart.",
        superpower: "Healing others through empathy and deep understanding."
    },
    {
        sign: "Leo",
        from: "7-23",
        to: "8-22",
        emoji: "🌞",
        trait: "You are radiant, proud, and magnetic. Your confidence draws people toward you and you light up every room.",
        prediction: "A spotlight moment is coming. Embrace it—you’re meant to shine.",
        superpower: "Inspiring confidence and joy just by being yourself."
    },
    {
        sign: "Virgo",
        from: "8-23",
        to: "9-22",
        emoji: "🌾",
        trait: "You are detail-oriented, thoughtful, and analytical. You bring clarity and order where there is chaos.",
        prediction: "Organizing your thoughts today will solve a problem you’ve been avoiding.",
        superpower: "Turning precision and care into a force for good."
    },
    {
        sign: "Libra",
        from: "9-23",
        to: "10-22",
        emoji: "⚖️",
        trait: "You value harmony, beauty, and connection. Your diplomatic soul brings people together effortlessly.",
        prediction: "Your charm will ease tension in a tough situation. Speak with grace.",
        superpower: "Balancing people and perspectives with ease and grace."
    },
    {
        sign: "Scorpio",
        from: "10-23",
        to: "11-21",
        emoji: "🦂",
        trait: "You are intense, mysterious, and emotionally powerful. You see beneath the surface and transform pain into strength.",
        prediction: "Secrets may come to light. Trust your intuition—it’s razor sharp.",
        superpower: "Transforming emotional depth into magnetic power."
    },
    {
        sign: "Sagittarius",
        from: "11-22",
        to: "12-21",
        emoji: "🏹",
        trait: "You are adventurous, optimistic, and always seeking truth. The world is your playground for learning and growth.",
        prediction: "An opportunity to travel or learn is coming. Say yes!",
        superpower: "Fueling the fire of freedom, truth, and optimism."
    },
    {
        sign: "Capricorn",
        from: "12-22",
        to: "1-19",
        emoji: "⛰️",
        trait: "You are disciplined, strategic, and wise beyond your years. You build success slowly and surely.",
        prediction: "Your hard work is about to pay off. Keep climbing—you’re almost there.",
        superpower: "Turning ambition into unstoppable achievement."
    },
    {
        sign: "Aquarius",
        from: "1-20",
        to: "2-18",
        emoji: "🌌",
        trait: "You are visionary, original, and fiercely independent. You think ahead of your time and challenge norms.",
        prediction: "An unconventional idea will spark progress. Trust your weirdness—it’s your genius.",
        superpower: "Seeing the future and pushing humanity forward."
    },
    {
        sign: "Pisces",
        from: "2-19",
        to: "3-20",
        emoji: "🐠",
        trait: "You are dreamy, artistic, and deeply intuitive. You often feel the emotions others can't express.",
        prediction: "Your creativity will shine today—don’t hold back your dreams.",
        superpower: "Turning imagination and emotion into soulful magic."
    }
];

    userName;
    userBirthDate;
    resultReceived = false;
    
    handleNameChange(event){
        this.userName = event.target.value;
    }
    handleDateChange(event) {
        this.userBirthDate = event.target.value;
    }

    handleSubmit() {
        const birthDate = new Date(this.userBirthDate);
        const userMonth = birthDate.getMonth()+1;
        const userDay = birthDate.getDate();
        this.userProfile = this.checkZodiacSign(userMonth,userDay);
    }

    checkZodiacSign(month , day) {        
        for(let sign of this.zodiacTraits){
            const[fromMonth , fromDay] = sign.from.split('-').map(Number);
            const[toMonth , toDay] = sign.to.split('-').map(Number);  
            
            if((month === fromMonth && day>=fromDay) || (month === toMonth && day<= toDay)){
                this.resultReceived = true;
                return sign;
            }
        }
    }
}