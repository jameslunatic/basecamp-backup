<template>
    <section id="pricing" class="pricing-section reveal">
        <p class="section-label text-center">Membership</p>
        <h2 class="section-title text-center">Choose Your Path</h2>

        <div class="pricing-grid">
            <div class="price-card">
                <div class="popular-badge">Local Basic</div>
                <div class="price-type">Base</div>
                <div class="price-value">₱2,500<span>/mo</span></div>
                <ul class="price-features">
                    <li>Unlimited open gym access during staffed hours</li>
                    <li>Self-directed training</li>
                    <li>Access to commercial gym area</li>
                    <li>Community events access</li>
                </ul>
                <a href="#" class="price-btn">Get Started</a>
            </div>

            <div class="price-card featured">
                <div class="popular-badge">Most Popular</div>
                <div class="price-type">Athlete</div>
                <div class="price-value">₱4,500<span>/mo</span></div>
                <ul class="price-features">
                    <li>All coached CrossFit & group classes</li>
                    <li>Unlimited open gym access</li>
                    <li>HYROX programme inclusion</li>
                    <li>Community competitions & events</li>
                    <li>Priority class booking</li>
                </ul>
                <a href="#" class="price-btn">Join as Founder</a>
            </div>

            <div class="price-card">
                <div class="popular-badge">All Access</div>
                <div class="price-type">Premium</div>
                <div class="price-value">₱7,500<span>/mo</span></div>
                <ul class="price-features">
                    <li>Everything in Athlete tier</li>
                    <li>
                        4 monthly recovery credits (sauna / ice bath / therapy)
                    </li>
                    <li>2 guest passes per month</li>
                    <li>Exclusive member events</li>
                    <li>Yoga add-on included</li>
                </ul>
                <a href="#" class="price-btn">Apply Now</a>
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

.pricing-section {
    padding: 100px 64px;
    background: #0d0d0d;
}
.pricing-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 32px;
    margin-top: 64px;
}
.price-card {
    background: #111;
    border: 1px solid var(--border);
    padding: 48px;
    display: flex;
    flex-direction: column;
    position: relative;
}
.price-card.featured {
    border-top: 4px solid var(--gold);
    background: #2c2c2c;
    transform: scale(1.05);
    z-index: 2;
}
.popular-badge {
    position: absolute;
    top: 0;
    right: 40px;
    background: var(--gold);
    color: #000;
    font-size: 9px;
    font-weight: 800;
    padding: 4px 12px;
    text-transform: uppercase;
    transform: translateY(-50%);
}
.price-type {
    font-family: "Bebas Neue";
    font-size: 24px;
    letter-spacing: 2px;
    margin-bottom: 8px;
}
.price-value {
    font-family: "Bebas Neue";
    font-size: 56px;
    color: var(--gold);
}
.price-value span {
    font-size: 18px;
    color: var(--muted);
}
.price-features {
    list-style: none;
    margin: 32px 0;
    flex-grow: 1;
    flex-direction: column;
}
.price-features li {
    font-size: 14px;
    margin-bottom: 12px;
    color: rgba(245, 242, 238, 0.7);
    align-items: flex-start;
}

.price-features li::before {
    content: "— ";
    color: var(--gold);
    font-size: 10px;
    flex-shrink: 0;
    margin-top: 1px;
    margin-right: 5px;
}

.price-btn {
    text-align: center;
    padding: 16px;
    border: 1px solid var(--border);
    text-decoration: none;
    color: #fff;
    font-size: 11px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 2px;
    transition: all 0.3s;
}

.price-btn:hover {
    border-color: var(--gold);
    color: var(--gold);
}

.featured .price-btn {
    background: var(--gold);
    color: #000;
    border: none;
}

.featured .price-btn:hover {
    transform: translateY(-2px);
}
</style>
