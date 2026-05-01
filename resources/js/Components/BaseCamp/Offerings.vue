<script setup>
import { ref, watch, onMounted, nextTick } from "vue";

const activeTab = ref("training");
const transitionKey = ref(0);
const showCards = ref(false); // controls the 'visible' class

const tabs = [
    { id: "training", label: "Training" },
    { id: "recovery", label: "Recovery" },
    { id: "lifestyle", label: "Lifestyle" },
];

onMounted(() => {
    showCards.value = false; //Trigger initial animation on mount
});

watch(activeTab, async () => {
    showCards.value = false; // Reset animation state
    transitionKey.value++; // Force re-render

    // wait fir update, then retrigger animation
    await nextTick();
    setTimeout(() => {
        showCards.value = true;
    }, 50);
});

const trainingData = [
    {
        num: "01",
        icon: "🏋️",
        title: "Functional Fitness (CrossFit)",
        desc: "Constantly varied functional movements at high intensity. Competition-grade rigs, platforms, and equipment.",
        img: "/images/crossfit.jpg",
    },
    {
        num: "02",
        icon: "🏃",
        title: "HYROX Programme",
        desc: "Structured hybrid fitness programming combining functional strength with endurance cardio.",
        img: "/images/hyrox.jpg",
    },
    {
        num: "03",
        icon: "🌿",
        title: "Outdoor Training Zone",
        desc: "673 sqm of outdoor facility for sprint work, sled pushes, and large-group programming.",
        img: "/images/otz.jpg",
    },
    {
        num: "04",
        icon: "💪",
        title: "Commercial Gym",
        desc: "Dedicated aesthetics and physique training space with traditional strength equipment.",
        img: "/images/comgym.webp",
    },
    {
        num: "05",
        icon: "🧘",
        title: "Yoga & Mobility Studio",
        desc: "Purpose-built space for yoga, mobility work, and mind-body practices.",
        img: "/images/yoga.jpg",
    },
    {
        num: "06",
        icon: "🎯",
        title: "Coaching-Led Design",
        desc: "Every programme run by experienced coaches who understand progressive overload.",
        img: "/images/coach.png",
    },
];
const recoveryData = [
    {
        num: "01",
        icon: "🧊",
        title: "Cold Plunge Circuits",
        desc: "Multi-station cold immersion for rapid inflammation reduction and neural recovery. Guided rotation protocols available.",
        img: "/images/coldplunge.jpg",
    },
    {
        num: "02",
        icon: "🔥",
        title: "Sauna & Contrast Therapy",
        desc: "Men's and women's dedicated sauna facilities, plus contrast therapy lanes — alternating hot and cold for circulation and lymphatic drainage.",
        img: "/images/sauna.jpg",
    },
    {
        num: "03",
        icon: "🫁",
        title: "Hyperbaric Oxygen Therapy",
        desc: "Advanced pressurised oxygen therapy for accelerated healing, cellular reset, and enhanced cognitive performance post-training.",
        img: "/images/hyperbaric.png",
    },
    {
        num: "04",
        icon: "💡",
        title: "Red Light Therapy",
        desc: "Full-body LED light bed for cellular rejuvenation, improved recovery markers, reduced inflammation, and anti-aging benefits.",
        img: "/images/redlight.jpg",
    },
    {
        num: "05",
        icon: "🥾",
        title: "Compression Boots Lounge",
        desc: "Dynamic air compression for enhanced blood flow, reduced muscle soreness, and accelerated post-workout recovery.",
        img: "/images/compboots.png",
    },
    {
        num: "06",
        icon: "💆",
        title: "Sports Massage & Physio",
        desc: "Multiple professional treatment rooms for massage, bodywork, and recovery treatments. Built for high-volume training camp demand.",
        img: "/images/sportsmassage.webp",
    },
];

const lifestyleData = [
    {
        num: "01",
        icon: "☕",
        title: "Café & Social Hub",
        desc: "Performance nutrition-focused food and beverage, with spaces deliberately designed for connection and community dwell time.",
        img: "/images/socialhub.jpg",
    },
    {
        num: "02",
        icon: "🏕️",
        title: "Training Camps",
        desc: "Immersive multi-day experiences with accommodation partnerships at Villa Del Rey and CWC. Weekend to week-long programmes.",
        img: "/images/trainingcamps.jpg",
    },
    {
        num: "03",
        icon: "🏆",
        title: "Community Competitions",
        desc: "Regular in-house competitions, qualifying events, and flagship annual comps that establish BaseCamp as a legitimate competition venue.",
        img: "/images/community.jpeg",
    },
    {
        num: "04",
        icon: "🏢",
        title: "Corporate Off-sites",
        desc: "Customised team-building and wellness programming for companies seeking transformative experiences beyond standard retreats.",
        img: "/images/corpoffsite.jpg",
    },
    {
        num: "05",
        icon: "💻",
        title: "Digital Nomad Stays",
        desc: "Extended-stay packages for remote workers seeking locations that support productivity, fitness, and active community living.",
        img: "/images/digitalnomad.webp",
    },
    {
        num: "06",
        icon: "📅",
        title: "Events & Workshops",
        desc: "Programming calendar featuring skill clinics, nutrition seminars, breathwork workshops, and community gatherings that build belonging.",
        img: "/images/workshop.jpg",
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

        <div v-for="tab in tabs" :key="tab.id">
            <div v-show="activeTab === tab.id" class="tab-content active">
                <div
                    :key="transitionKey"
                    class="cards-grid reveal"
                    :class="{ visible: showCards }"
                >
                    <div
                        v-for="item in tab.id === 'training'
                            ? trainingData
                            : tab.id === 'recovery'
                              ? recoveryData
                              : lifestyleData"
                        :key="item.num"
                        class="card"
                    >
                        <div
                            class="card-bg"
                            :style="{ backgroundImage: `url(${item.img})` }"
                        ></div>
                        <div class="card-overlay"></div>

                        <div class="card-content">
                            <div class="card-num">{{ item.num }}</div>
                            <div class="card-icon"></div>
                            <!-- <div class="card-icon">{{ item.icon }}</div> -->
                            <h3>{{ item.title }}</h3>
                            <p>{{ item.desc }}</p>
                            <div class="info-actions">
                                <button class="btn-info-outline">
                                    Book Now
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- <div v-show="activeTab === 'training'" class="tab-content active">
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
        </div> -->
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
    position: relative;
    padding: 40px 36px;
    min-height: 300px;
    background-size: cover;
    background-position: center;
    overflow: hidden;
    transition: all 0.5s ease;
}

.card-bg {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-size: cover;
    background-position: center; /* Ensures it zooms to center */
    transition: transform 0.6s cubic-bezier(0.4, 0, 0.2, 1);
    transform: scale(1); /* Base state */
    z-index: 0;
}

.card:hover .card-bg {
    transform: scale(1.1); /* Slight zoom to center */
}

.card:hover {
    background: #151515;
}

.card:hover .card-num {
    color: var(--gold);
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
    z-index: 4;
}

.card:hover::before {
    height: 100%;
}

.card-overlay {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.6);
    backdrop-filter: grayscale(100%);
    transition: all 0.5s ease;
    z-index: 1;
}

.card:hover .card-overlay {
    background: rgba(0, 0, 0, 0.3);
    backdrop-filter: grayscale(0%);
}

.card-content {
    position: relative;
    z-index: 3;
    display: flex;
    flex-direction: column;
    height: 100%;
}

.card-num {
    font-family: "Bebas Neue", sans-serif;
    font-size: 52px;
    line-height: 1;
    position: absolute;
    top: -20px;
    right: -10px;

    color: rgb(66, 66, 66);
    transition: color 0.35s ease;
    text-shadow: 1px 2px 1px rgba(0, 0, 0, 1);
    z-index: 2;
}

.card-icon {
    font-size: 24px;
    margin-bottom: 20px;
    text-shadow: 1px 2px 1px rgba(0, 0, 0, 1);
}

.card h3 {
    font-size: 13px;
    font-weight: 600;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    color: var(--off-white);
    padding-top: 35px;
    margin-bottom: 12px;
    text-shadow: 1px 2px 1px rgba(0, 0, 0, 1);
}

.card p {
    font-size: 12px;
    font-weight: 300;
    line-height: 1.8;
    margin-bottom: 0;
    color: var(--off-white);
    text-shadow: 1px 2px 1px rgba(0, 0, 0, 1);
}

.info-actions {
    margin-top: auto;
    padding-top: 24px;
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.btn-info-outline {
    background: transparent;
    border: 3px solid var(--border);
    color: var(--off-white);
    padding: 14px 20px;
    font-family: "Bebas Neue", sans-serif;
    font-size: 14px;
    letter-spacing: 4px;
    text-transform: uppercase;
    cursor: pointer;
    transition: all 0.3s ease;
    text-align: center;
}

.btn-info-outline:hover {
    border-color: var(--gold);
    color: var(--gold);
    background: rgba(0, 0, 0, 0.3);
}
</style>
