<script setup>
import { Link } from "@inertiajs/vue3";
</script>

<template>
    <footer class="footer">
        <div class="footer-top">
            <div class="footer-brand">
                <div class="nav-logo">
                    <svg class="w-8 h-8" viewBox="0 0 36 36" fill="none">
                        <rect width="36" height="36" rx="18" fill="#C9A84C" />
                        <path d="M10 24L18 10L26 24H10Z" fill="#0D0D0D" />
                    </svg>
                    <div class="nav-logo-text">
                        <span
                            class="block font-['Bebas_Neue'] text-xl tracking-[2px]"
                            >BaseCamp</span
                        >
                        <span
                            class="text-[9px] tracking-[3px] text-[var(--gold)] uppercase"
                            >CamSur</span
                        >
                    </div>
                </div>
                <p class="footer-tagline">
                    Southeast Asia's premier high-performance training and
                    recovery destination.
                </p>
            </div>

            <div class="footer-col">
                <h4>Explore</h4>
                <a href="#about">Our Story</a>
                <a href="#offerings">Training</a>
                <a href="#recovery">Recovery Lab</a>
                <a href="#contact">Location</a>
            </div>

            <div class="footer-col">
                <h4>Membership</h4>
                <a href="#pricing">View Pricing</a>
                <Link :href="route('register')">Founding Members</Link>
                <a href="#">Drop-in Rates</a>
                <a href="#">Contact Us</a>
            </div>
        </div>

        <div class="footer-bottom">
            <span>© 2026 BaseCamp CamSur · Train. Transform. Thrive.</span>
            <span>Camarines Sur, Bicol Region, Philippines</span>
        </div>
    </footer>
</template>

<style scoped>
.footer {
    background: #080808;
    border-top: 1px solid var(--border);
    padding: 80px 64px 40px;
}
.footer-top {
    display: grid;
    grid-template-columns: 2fr 1fr 1fr;
    gap: 80px;
    margin-bottom: 80px;
}
.footer-tagline {
    font-size: 14px;
    color: var(--muted);
    margin-top: 24px;
    max-width: 300px;
    line-height: 1.6;
}
.footer-col h4 {
    font-family: "Bebas Neue";
    font-size: 18px;
    letter-spacing: 2px;
    color: var(--gold);
    margin-bottom: 24px;
}
.footer-col a {
    display: block;
    font-size: 13px;
    color: var(--muted);
    text-decoration: none;
    margin-bottom: 12px;
    transition: color 0.2s;
}
.footer-col a:hover {
    color: #fff;
}
.footer-bottom {
    display: flex;
    justify-content: space-between;
    padding-top: 40px;
    border-top: 1px solid rgba(255, 255, 255, 0.05);
    font-size: 11px;
    color: rgba(255, 255, 255, 0.3);
    letter-spacing: 1px;
    text-transform: uppercase;
}
</style>
