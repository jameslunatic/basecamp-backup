<template>
    <section class="offer-section reveal">
        <div class="callout-box">
            <div class="callout-content">
                <div class="callout-left">
                    <div class="callout-text">
                        <h2>🔒 FOUNDING MEMBER OFFER</h2>
                        <p>
                            Limited to the first 100 members. Lock in 30% off
                            for 6 months — or secure lifetime alumni rates.
                            Athlete tier from ₱3,200/month.
                        </p>
                    </div>
                </div>
                <button class="claim-btn">CLAIM YOUR SPOT</button>
            </div>
        </div>

        <div class="pricing-box">
            <div class="price-grid">
                <div
                    class="price-item"
                    v-for="item in pricingItems"
                    :key="item.label"
                >
                    <div class="item-top">
                        <span class="price-label">{{ item.label }}</span>
                    </div>

                    <div class="price-group">
                        <p class="price-value">{{ item.value }}</p>
                        <span class="price-detail">{{ item.detail }}</span>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>

<script setup>
const pricingItems = [
    {
        label: "STANDARD DROP-IN",
        value: "₱450–₱600",
        detail: "per session · weekends priced higher",
    },
    {
        label: "DAY PASS (GYM + 1 CLASS)",
        value: "₱650",
        detail: "Weekend premium: ₱800",
    },
    {
        label: "10-CLASS PACK",
        value: "₱3,500",
        detail: "90-day validity · ₱350/class",
    },
    {
        label: "WEEKEND CAMP (ALL-INCL.)",
        value: "₱18K–₱35K",
        detail: "2 days, 1 night · lodging + meals",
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

.offer-section {
    padding: 80px 64px;
    background: var(--black);
}

.callout-box {
    background: rgba(201, 168, 76, 0.03);
    border: 1px solid var(--border); /* Original border */
    padding: 40px 48px;
    margin-bottom: 32px;
}

.callout-content {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 40px;
}

.callout-left {
    display: flex;
    align-items: flex-start;
    gap: 24px;
}

.callout-text h2 {
    font-family: "Bebas Neue", sans-serif;
    font-size: 28px;
    letter-spacing: 2px;
    color: var(--off-white);
    margin-bottom: 8px;
}

.callout-text p {
    color: var(--muted);
    font-size: 13px;
    line-height: 1.6;
    max-width: 580px;
}

.claim-btn {
    background: var(--gold);
    color: var(--black);
    padding: 0 40px;
    height: 54px;
    border: none;
    font-family: "Bebas Neue", sans-serif;
    font-size: 16px;
    letter-spacing: 2px;
    white-space: nowrap;
    flex-shrink: 0;
    cursor: pointer;
    transition: transform 0.3s ease;
}

.claim-btn:hover {
    transform: translateY(-2px);
}

/* Updated Pricing Box to match Callout Box */
.pricing-box {
    background: transparent;
    border: 1px solid var(--border); /* Matches the callout box border width and color */
    padding: 48px; /* Internal padding so text doesn't touch the borders */
}

.price-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 40px;
}

.price-item {
    display: flex;
    flex-direction: column;
    min-height: 70px;
}

.price-label {
    display: block;
    font-size: 9px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 2px;
    color: var(--gold);
    line-height: 1.4;
}

.price-group {
    margin-top: 20px; /* Pushes the group to the bottom for vertical alignment */
}

.price-value {
    font-family: "Bebas Neue", sans-serif;
    font-size: 32px;
    color: var(--off-white);
    line-height: 1;
    margin-bottom: 4px;
}

.price-detail {
    display: block;
    font-size: 11px;
    color: var(--muted);
    line-height: 1.4;
}

@media (max-width: 1000px) {
    .price-grid {
        grid-template-columns: 1fr 1fr;
    }
    .price-item {
        min-height: 120px;
    }
}
</style>
