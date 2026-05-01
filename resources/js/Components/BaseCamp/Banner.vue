<template>
    <section class="banner-section reveal">
        <div class="banner-content">
            <div class="banner-text">
                <span class="tag">Limited Opportunity</span>
                <h2>
                    The Window is Open. <br />
                    The Market is Ready.
                </h2>
                <p>
                    Join Southeast Asia's first integrated sports, fitness, and
                    wellness destination. Be part of a movement — not just a
                    membership.
                </p>
            </div>
            <a href="#pricing" class="btn-gold">Become a Founding Member</a>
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

.banner-section {
    background: var(--gold);
    padding: 80px 64px;
    margin: 0px 0px;
    position: relative;
    z-index: 5;
}

.banner-content {
    display: flex;
    justify-content: space-between;
    align-items: center;
    max-width: 1200px;
    margin: 0 auto;
}

.banner-text h2 {
    font-family: "Bebas Neue", sans-serif;
    font-size: 64px;
    color: var(--black);
    line-height: 1;
    margin: 12px 0;
}

.banner-text .tag {
    font-size: 10px;
    font-weight: 800;
    text-transform: uppercase;
    letter-spacing: 3px;
    color: rgba(13, 13, 13, 0.6);
}

.banner-text p {
    color: var(--black);
    font-size: 15px;
    max-width: 500px;
    line-height: 1.6;
    opacity: 0.8;
}

.btn-gold {
    background: var(--black);
    color: var(--gold);
    padding: 20px 40px;
    text-decoration: none;
    font-family: "Bebas Neue", sans-serif;
    font-size: 18px;
    letter-spacing: 2px;
    transition: transform 0.3s ease;
}

.btn-gold:hover {
    transform: translateY(-5px);
}

@media (max-width: 900px) {
    .banner-content {
        flex-direction: column;
        text-align: center;
        gap: 40px;
    }
    .banner-section {
        margin: 0 20px;
        padding: 60px 40px;
    }
}
</style>
