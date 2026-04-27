<template>
    <section class="section about">
        <div class="about-inner">
            <div class="about-visual reveal">
                <video autoplay muted loop playsinline class="about-video">
                    <source src="/videos/01.mp4" type="video/mp4" />
                </video>

                <div class="about-video-overlay"></div>
                <div class="about-badge">
                    <strong>SEA's</strong>
                    <span
                        >Category Leader — Active Wellness + Sports
                        Tourism</span
                    >
                </div>
            </div>
            <div class="reveal">
                <p class="section-label">Our Vision</p>
                <h2 class="section-title">Not a Gym.<br />Not a Resort.</h2>
                <p class="section-body">
                    BaseCamp CamSur pioneers an entirely new category where
                    performance training, recovery science, and lifestyle
                    programming converge. Every space, every programme, every
                    design choice serves the athlete's complete journey — from
                    effort to adaptation to thriving. <br />
                    <br />
                    CamSur's year-round tropical climate, proven adventure
                    tourism track record, and strategic position below Bali's
                    saturation make it the perfect anchor for Southeast Asia's
                    fitness travel movement.
                </p>

                <div class="about-icons">
                    <div
                        class="about-icon-item"
                        v-for="(icon, index) in icons"
                        :key="index"
                    >
                        <div class="icon-circle">{{ icon.emoji }}</div>
                        <div class="icon-text">
                            <div>
                                <strong>{{ icon.title }}</strong>
                            </div>
                            <div>
                                <span>{{ icon.desc }}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>

<script setup>
const icons = [
    {
        emoji: "🌏",
        title: "First-Mover Position",
        desc: "Defining the category, not competing in a crowded one",
    },
    {
        emoji: "☀️",
        title: "365-Day Climate",
        desc: "Year-round outdoor training with no seasonal closures",
    },
    {
        emoji: "🏋️",
        title: "Purpose-Built",
        desc: "Every space designed for its function, not adapted",
    },
    {
        emoji: "🤝",
        title: "Authentic Community",
        desc: "Designed for dwell time, return visits, and belonging",
    },
];
</script>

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
    font-size: 11px;
    font-weight: 600;
    letter-spacing: 4px;
    text-transform: uppercase;
    color: var(--gold);
    margin-bottom: 24px;
}
h2 {
    font-family: "Bebas Neue", sans-serif;
    font-size: clamp(80px, 12vw, 80px); /* Massive Scale */
    line-height: 0.85;
    letter-spacing: -2px;
    color: var(--off-white);
    margin-bottom: 32px;
}

.section-body {
    font-size: 15px;
    font-weight: 300;
    line-height: 1.8;
    color: rgba(245, 242, 238, 0.55);
    max-width: 1000px;
}
.about {
    background: var(--black);
    padding: 100px 64px;
}
.about-inner {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 80px;
    align-items: center;
}
.about-visual {
    position: relative;
    height: 540px;
    overflow: hidden;
    background: linear-gradient(135deg, #1a1510 0%, #0d1206 50%, #0d1a14 100%);
    border: 1px solid var(--border);
}

.about-video {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
    z-index: 0;
    filter: grayscale(20%) brightness(0.8); /* Matches the stealth theme */
}

.about-video-overlay {
    position: absolute;
    inset: 0;
    z-index: 1;
    /* This gradient helps the gold badge "pop" from the bottom left */
    background: linear-gradient(
        225deg,
        rgba(13, 13, 13, 0) 0%,
        rgba(13, 13, 13, 0.4) 100%
    );
}

.about-badge {
    position: absolute;
    bottom: 32px;
    left: 32px;
    background: var(--gold);
    padding: 20px 28px;
    color: var(--black);
    z-index: 2;
    box-shadow: 20px 20px 60px rgba(0, 0, 0, 0.5);
}

.about-badge strong {
    display: block;
    font-family: "Bebas Neue", sans-serif;
    font-size: 42px;
    line-height: 1;
    letter-spacing: 2px;
}

.about-badge span {
    font-size: 9px;
    letter-spacing: 2px;
    text-transform: uppercase;
    opacity: 0.75;
}
.about-icons {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 1px;
    background: var(--border);
    margin-top: 48px;
    border: 1px solid var(--border);
}
.about-icon-item {
    background: var(--black);
    padding: 28px 24px;
    display: flex;
    gap: 16px;
}
.icon-circle {
    width: 38px;
    height: 38px;
    border: 1px solid var(--border);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
}

.icon-text strong {
    display: block;
    font-size: 12px;
    font-weight: 600;
    letter-spacing: 1px;
    color: var(--off-white);
    margin-bottom: 4px;
}

.icon-text span {
    font-size: 12px;
    color: var(--muted);
    line-height: 1.6;
}
</style>
