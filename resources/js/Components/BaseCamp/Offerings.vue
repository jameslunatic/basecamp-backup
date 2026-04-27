<script setup>
import { ref } from "vue";

const activeTab = ref("training");

const tabs = [
    { id: "training", label: "Training" },
    { id: "recovery", label: "Recovery" },
    { id: "lifestyle", label: "Lifestyle" },
];

const trainingData = [
    {
        num: "01",
        icon: "🏋️",
        title: "Functional Fitness (CrossFit)",
        desc: "Constantly varied functional movements at high intensity. Competition-grade rigs, platforms, and equipment.",
    },
    {
        num: "02",
        icon: "🏃",
        title: "HYROX Programme",
        desc: "Structured hybrid fitness programming combining functional strength with endurance cardio.",
    },
    {
        num: "03",
        icon: "🌿",
        title: "Outdoor Training Zone",
        desc: "673 sqm of outdoor facility for sprint work, sled pushes, and large-group programming.",
    },
    {
        num: "04",
        icon: "💪",
        title: "Commercial Gym",
        desc: "Dedicated aesthetics and physique training space with traditional strength equipment.",
    },
    {
        num: "05",
        icon: "🧘",
        title: "Yoga & Mobility Studio",
        desc: "Purpose-built space for yoga, mobility work, and mind-body practices.",
    },
    {
        num: "06",
        icon: "🎯",
        title: "Coaching-Led Design",
        desc: "Every programme run by experienced coaches who understand progressive overload.",
    },
];
const recoveryData = [
    {
        num: "01",
        icon: "🧊",
        title: "Cold Plunge Circuits",
        desc: "Multi-station cold immersion for rapid inflammation reduction and neural recovery. Guided rotation protocols available.",
    },
    {
        num: "02",
        icon: "🔥",
        title: "Sauna & Contrast Therapy",
        desc: "Men's and women's dedicated sauna facilities, plus contrast therapy lanes — alternating hot and cold for circulation and lymphatic drainage.",
    },
    {
        num: "03",
        icon: "🫁",
        title: "Hyperbaric Oxygen Therapy",
        desc: "Advanced pressurised oxygen therapy for accelerated healing, cellular reset, and enhanced cognitive performance post-training.",
    },
    {
        num: "04",
        icon: "💡",
        title: "Red Light Therapy",
        desc: "Full-body LED light bed for cellular rejuvenation, improved recovery markers, reduced inflammation, and anti-aging benefits.",
    },
    {
        num: "05",
        icon: "🥾",
        title: "Compression Boots Lounge",
        desc: "Dynamic air compression for enhanced blood flow, reduced muscle soreness, and accelerated post-workout recovery.",
    },
    {
        num: "06",
        icon: "💆",
        title: "Sports Massage & Physio",
        desc: "Multiple professional treatment rooms for massage, bodywork, and recovery treatments. Built for high-volume training camp demand.",
    },
];

const lifestyleData = [
    {
        num: "01",
        icon: "☕",
        title: "Café & Social Hub",
        desc: "Performance nutrition-focused food and beverage, with spaces deliberately designed for connection and community dwell time.",
    },
    {
        num: "02",
        icon: "🏕️",
        title: "Training Camps",
        desc: "Immersive multi-day experiences with accommodation partnerships at Villa Del Rey and CWC. Weekend to week-long programmes.",
    },
    {
        num: "03",
        icon: "🏆",
        title: "Community Competitions",
        desc: "Regular in-house competitions, qualifying events, and flagship annual comps that establish BaseCamp as a legitimate competition venue.",
    },
    {
        num: "04",
        icon: "🏢",
        title: "Corporate Off-sites",
        desc: "Customised team-building and wellness programming for companies seeking transformative experiences beyond standard retreats.",
    },
    {
        num: "05",
        icon: "💻",
        title: "Digital Nomad Stays",
        desc: "Extended-stay packages for remote workers seeking locations that support productivity, fitness, and active community living.",
    },
    {
        num: "06",
        icon: "📅",
        title: "Events & Workshops",
        desc: "Programming calendar featuring skill clinics, nutrition seminars, breathwork workshops, and community gatherings that build belonging.",
    },
];
</script>

<template>
    <section class="section offerings">
        <div class="offerings-header reveal">
            <div>
                <p class="section-label">What We Offer</p>
                <h2 class="section-title">Everything You Need</h2>
            </div>
            <div class="tab-bar">
                <button
                    v-for="tab in tabs"
                    :key="tab.id"
                    @click="activeTab = tab.id"
                    :class="['tab', { active: activeTab === tab.id }]"
                >
                    {{ tab.label }}
                </button>
            </div>
        </div>

        <div v-show="activeTab === 'training'" class="tab-content active">
            <div class="cards-grid reveal">
                <div v-for="item in trainingData" :key="item.num" class="card">
                    <div class="card-num">{{ item.num }}</div>
                    <div class="card-icon">{{ item.icon }}</div>
                    <h3>{{ item.title }}</h3>
                    <p>{{ item.desc }}</p>
                </div>
            </div>
        </div>

        <div v-show="activeTab === 'recovery'" class="tab-content active">
            <div class="cards-grid reveal">
                <div v-for="item in recoveryData" :key="item.num" class="card">
                    <div class="card-num">{{ item.num }}</div>
                    <div class="card-icon">{{ item.icon }}</div>
                    <h3>{{ item.title }}</h3>
                    <p>{{ item.desc }}</p>
                </div>
            </div>
        </div>

        <div v-show="activeTab === 'lifestyle'" class="tab-content active">
            <div class="cards-grid reveal">
                <div v-for="item in lifestyleData" :key="item.num" class="card">
                    <div class="card-num">{{ item.num }}</div>
                    <div class="card-icon">{{ item.icon }}</div>
                    <h3>{{ item.title }}</h3>
                    <p>{{ item.desc }}</p>
                </div>
            </div>
        </div>
    </section>
</template>

<style scoped>
.reveal {
    opacity: 0;
    transform: translateY(30px);
    transition:
        opacity 0.7s ease,
        transform 0.7s ease;
}

.reveal.visible {
    opacity: 1;
    transform: translateY(0);
}

.section-label {
    font-size: 9px;
    letter-spacing: 4px;
    text-transform: uppercase;
    color: var(--gold);
    margin-bottom: 16px;
}

.section-title {
    font-family: "Bebas Neue", sans-serif;
    font-size: clamp(40px, 5vw, 72px);
    letter-spacing: 2px;
    line-height: 1;
    color: var(--off-white);
    margin-bottom: 24px;
}

.offerings {
    background: #111;
    padding: 100px 64px;
}
.offerings-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    margin-bottom: 64px;
}
.tab-bar {
    display: flex;
    border: 1px solid var(--border);
}
.tab {
    padding: 10px 24px;
    font-size: 10px;
    font-weight: 600;
    letter-spacing: 2px;
    text-transform: uppercase;
    cursor: pointer;
    border: none;
    background: transparent;
    color: var(--muted);
    transition: all 0.2s;
    border-right: 1px solid var(--border);
}
.tab.active {
    background: var(--gold);
    color: var(--black);
}
.cards-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 2px;
    background: var(--border);
}

.card {
    background: #111;
    padding: 40px 36px;
    position: relative;
    overflow: hidden;
    transition: background 0.3s;
}

.card:hover {
    background: #151515;
}

.card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 3px;
    height: 0;
    background: var(--gold);
    transition: height 0.35s ease;
}

.card:hover::before {
    height: 100%;
}

.card-num {
    font-family: "Bebas Neue", sans-serif;
    font-size: 52px;
    color: rgba(201, 168, 76, 0.08);
    line-height: 1;
    position: absolute;
    top: 16px;
    right: 20px;
}

.card-icon {
    font-size: 24px;
    margin-bottom: 20px;
}

.card h3 {
    font-size: 13px;
    font-weight: 600;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    color: var(--off-white);
    margin-bottom: 12px;
}

.card p {
    font-size: 12px;
    font-weight: 300;
    line-height: 1.8;
    color: var(--muted);
}
</style>
