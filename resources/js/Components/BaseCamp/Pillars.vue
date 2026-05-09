<template>
    <div class="pillars">
        <div class="pillar-item reveal">
            <div class="pillar-num">01</div>
            <div class="pillar-title">Train</div>
            <p class="pillar-desc">
                Purpose-built performance zones combining CrossFit, HYROX,
                functional fitness, and endurance programming under tropical
                skies.
            </p>
        </div>
        <div class="pillar-item reveal">
            <div class="pillar-num">02</div>
            <div class="pillar-title">Transform</div>
            <p class="pillar-desc">
                Comprehensive recovery infrastructure — cold plunge, sauna,
                hyperbaric oxygen, red light therapy — built for serious volume.
            </p>
        </div>
        <div class="pillar-item reveal">
            <div class="pillar-num">03</div>
            <div class="pillar-title">Thrive</div>
            <p class="pillar-desc">
                A thriving community ecosystem where athletes connect, grow, and
                belong. Designed for long stays and lasting transformation.
            </p>
        </div>
    </div>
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

.pillars {
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    border-top: 1px solid var(--border);
    border-bottom: 1px solid var(--border);
}

.pillar-item {
    padding: 52px 48px;
    border-right: 1px solid var(--border);
    transition: background 0.3s;
    cursor: pointer;
}

.pillar-item:last-child {
    border-right: none;
}
.pillar-item:hover {
    background: rgba(201, 168, 76, 0.04);
}

.pillar-num {
    font-family: "Bebas Neue", sans-serif;
    font-size: 64px;
    color: rgba(201, 168, 76, 0.12);
    line-height: 1;
    margin-bottom: 8px;
    transition: color 0.3s;
}

.pillar-item:hover .pillar-num {
    color: var(--gold);
}

.pillar-title {
    font-family: "Bebas Neue", sans-serif;
    font-size: 28px;
    letter-spacing: 3px;
    color: var(--gold);
    margin-bottom: 12px;
}

.pillar-desc {
    font-size: 13px;
    font-weight: 300;
    line-height: 1.8;
    color: rgba(245, 242, 238, 0.55);
    max-width: 260px;
}

@media (max-width: 900px) {
    .pillars {
        grid-template-columns: 1fr;
    }
    .pillar-item {
        border-right: none;
        border-bottom: 1px solid var(--border);
    }
}
</style>
