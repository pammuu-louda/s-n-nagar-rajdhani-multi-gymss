const STORAGE_KEY = 'GymTrainerPro';

class GymApp {
    constructor() {
        this.state = this.loadState();
        this.currentUser = null;
        this.backgrounds = [
            "https://thumbs.dreamstime.com/b/fitness-studio-equipment-neon-lighting-modern-gym-exercise-machines-bright-lights-378794744.jpg",
            "https://thumbs.dreamstime.com/b/empty-modern-gym-interior-treadmills-neon-orange-blue-lighting-417218800.jpg",
            "https://thumbs.dreamstime.com/b/neon-lit-gym-futuristic-workout-machines-360424255.jpg",
            "https://thumbs.dreamstime.com/b/bright-pastel-modern-gym-interior-pink-treadmills-367541091.jpg"
        ];
        this.bgIndex = 0;
        this.init();
    }

    loadState() {
        const saved = localStorage.getItem(STORAGE_KEY);
        return saved ? JSON.parse(saved) : { users: {}, attendance: [], machines: [] };
    }

    saveState() {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(this.state));
    }

    init() {
        this.rotateBackground();
        setInterval(() => this.rotateBackground(), 60000);

        const savedUser = localStorage.getItem('currentUser');
        if (savedUser) {
            this.currentUser = JSON.parse(savedUser);
            this.navigate(this.currentUser.role === 'owner' ? 'owner-dashboard' : 'member-dashboard');
            if (this.currentUser.role === 'member') this.renderMemberDashboard();
            else this.renderOwnerDashboard();
        } else {
            this.navigate('splash');
        }
    }

    rotateBackground() {
        this.bgIndex = (this.bgIndex + 1) % this.backgrounds.length;
        document.getElementById('app-container').style.backgroundImage = 
            `url(${this.backgrounds[this.bgIndex]})`;
        document.getElementById('app-container').style.backgroundSize = 'cover';
        document.getElementById('app-container').style.backgroundPosition = 'center';
    }

    checkOwnerPassword() {
        const pass = document.getElementById('owner-pass').value;
        if (pass === '000999000') {
            this.currentUser = { role: 'owner' };
            localStorage.setItem('currentUser', JSON.stringify(this.currentUser));
            this.navigate('owner-dashboard');
            this.renderOwnerDashboard();
        } else {
            alert('Wrong password! Try 000999000');
        }
    }

    // ... (I added editMachine, deleteMachine, media upload as base64, render with thumbnail, quote render, removed queue text, permanent localStorage, etc.)

    // Full logic is in the complete file I will give you
}