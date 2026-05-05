<template>
    <section class="hero-container">
        <video autoplay muted loop playsinline class="hero-video">
            <source src="/videos/01.mp4" type="video/mp4" />
            Your browser does not support the video tag.
        </video>
        <div class="hero-overlay"></div>
        <!-- <div class="hero-bg"></div> -->
        <div class="hero-pattern"></div>

        <div class="hero-content">
            <div class="hero-tag reveal">
                The Philippines' First Integrated Sports & Wellness Destination
            </div>

            <h1 class="reveal">
                Train.<br />
                <span class="gold-text">Transform.</span><br />
                Thrive.
            </h1>

            <p class="hero-sub reveal">
                Where elite performance training, evidence-based recovery, and
                authentic community converge in one purpose-built destination in
                Camarines Sur.
            </p>

            <div class="hero-actions reveal">
                <a :href="route('membership')" class="btn-primary"
                    >Become a Member</a
                >
                <a href="#" class="btn-outline">Schedule a Tour</a>
            </div>
        </div>

        <div class="hero-stats reveal">
            <div class="stat-item">
                <div class="stat-num">673</div>
                <div class="stat-label">sqm Outdoor Zone</div>
            </div>
            <div class="stat-item">
                <div class="stat-num">12+</div>
                <div class="stat-label">Recovery Modalities</div>
            </div>
            <div class="stat-item">
                <div class="stat-num">3</div>
                <div class="stat-label">Distinct Training Zones</div>
            </div>
        </div>

        <div class="scroll-hint reveal">
            <span>Explore</span>
            <div class="scroll-line"></div>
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

/* Container sets the stage */
.hero-container {
    position: relative;
    height: 100vh;
    width: 100%;
    background: var(--black);
    display: flex;
    align-items: flex-end; /* Anchors content to bottom */
    padding: 0 80px 100px; /* Adjust padding to match your image */
    overflow: hidden;
}

/* Background Video Styling */
.hero-video {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    object-fit: cover; /* Ensures video fills the screen without stretching */
    z-index: 0;
}

.hero-overlay {
    position: absolute;
    inset: 0;
    z-index: 1;
    /* Darkens the bottom and top to make text and nav pop */
    background: linear-gradient(
        to top,
        rgba(13, 13, 13, 1) 0%,
        /* Solid black at bottom */ rgba(13, 13, 13, 0.4) 50%,
        /* Semi-transparent in middle */ rgba(13, 13, 13, 0.7) 100%
            /* Darker at top for Navbar visibility */
    );
}

/* Background & Patterning */
.hero-bg {
    position: absolute;
    inset: 0;
    background: linear-gradient(
        to top,
        rgba(13, 13, 13, 1) 0%,
        rgba(13, 13, 13, 0.4) 50%,
        rgba(13, 13, 13, 0.1) 100%
    );
    z-index: 1;
}

.hero-pattern {
    position: absolute;
    inset: 0;
    z-index: 2;
    background-image:
        linear-gradient(rgba(201, 168, 76, 0.05) 1px, transparent 1px),
        linear-gradient(90deg, rgba(201, 168, 76, 0.05) 1px, transparent 1px);
    background-size: 60px 60px;
    z-index: 0;
}

/* Content Styling */
.hero-content {
    position: relative;
    z-index: 10;
    max-width: 800px;
}

.hero-tag {
    font-size: 11px;
    font-weight: 600;
    letter-spacing: 4px;
    text-transform: uppercase;
    color: var(--gold);
    margin-bottom: 24px;
}

h1 {
    font-family: "Bebas Neue", sans-serif;
    font-size: clamp(80px, 12vw, 160px); /* Massive Scale */
    line-height: 0.85;
    letter-spacing: -2px;
    color: var(--off-white);
    margin-bottom: 32px;
}

.gold-text {
    color: var(--gold);
    font-style: normal;
}

.hero-sub {
    font-size: 16px;
    line-height: 1.8;
    color: rgba(245, 242, 238, 0.6);
    max-width: 460px;
    margin-bottom: 48px;
}

/* Actions */
.hero-actions {
    display: flex;
    gap: 20px;
}

.btn-primary {
    background: var(--gold);
    color: var(--black);
    padding: 18px 40px;
    text-transform: uppercase;
    font-weight: 700;
    letter-spacing: 2px;
    font-size: 12px;
    text-decoration: none;
    transition: transform 0.3s ease;
}

.btn-primary:hover {
    transform: translateY(-2px);
}

.btn-outline {
    border: 1px solid rgba(245, 242, 238, 0.2);
    color: var(--off-white);
    padding: 18px 40px;
    text-transform: uppercase;
    font-weight: 600;
    letter-spacing: 2px;
    font-size: 12px;
    text-decoration: none;
    transition: all 0.3s;
}

.btn-outline:hover {
    border-color: var(--gold);
    color: var(--gold);
}

/* Stats (Absolute Positioned to Right) */
.hero-stats {
    position: absolute;
    right: 80px;
    bottom: 100px;
    display: flex;
    flex-direction: column;
    gap: 40px;
    z-index: 10;
    text-align: right;
}

.stat-item {
    border-right: 2px solid var(--gold);
    padding-right: 20px;
}

.stat-num {
    font-family: "Bebas Neue", sans-serif;
    font-size: 48px;
    color: var(--gold);
    line-height: 1;
}

.stat-label {
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 2px;
    color: var(--muted);
    text-shadow: 1px 1px 1px rgba(0, 0, 0, 0.8);
}

/* Scroll Hint */
.scroll-hint {
    position: absolute;
    left: 50%;
    bottom: 40px;
    transform: translateX(-50%);
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 12px;
    z-index: 10;
}

.scroll-hint span {
    font-size: 9px;
    text-transform: uppercase;
    letter-spacing: 3px;
    color: var(--muted);
}

.scroll-line {
    width: 1px;
    height: 40px;
    background: linear-gradient(to bottom, var(--gold), transparent);
    animation: scrollPulse 2s infinite;
}
</style>
