<script setup>
import { Link } from "@inertiajs/vue3";
</script>

<template>
    <footer class="footer">
        <div class="footer-top">
            <div class="footer-brand">
                <a href="/" class="flex items-center gap-3 no-underline">
                    <svg class="w-9 h-9" viewBox="0 0 36 44" fill="none">
                        <path
                            d="M18 2L3 8V20C3 29 10 37 18 42C26 37 33 29 33 20V8L18 2Z"
                            stroke="#C9A84C"
                            stroke-width="1.5"
                            fill="rgba(201,168,76,0.07)"
                        />
                        <rect
                            x="10"
                            y="17"
                            width="16"
                            height="2"
                            rx="1"
                            fill="#C9A84C"
                        />
                        <circle
                            cx="18"
                            cy="24"
                            r="3"
                            stroke="#C9A84C"
                            stroke-width="1.2"
                        />
                    </svg>
                    <div class="flex flex-col leading-none">
                        <span
                            class="font-['Bebas_Neue'] text-xl tracking-[2px] text-[#f5f2ee]"
                            >BaseCamp</span
                        >
                        <span
                            class="text-[9px] tracking-[3px] text-[var(--gold)] uppercase"
                            >★ CamSur ★</span
                        >
                    </div>
                </a>
                <p class="footer-tagline">
                    Southeast Asia's premier high-performance training and
                    recovery destination.
                </p>
            </div>

            <div class="footer-col">
                <h4>The Facility</h4>
                <a href="#">Overview</a>
                <a href="#">Training Zones</a>
                <a href="#">Recovery Floor</a>
                <a href="#">Architecture</a>
                <a href="#">Schedule a Tour</a>
            </div>

            <div class="footer-col">
                <h4>Programmes</h4>
                <a href="#">CrossFit Classes</a>
                <a href="#">HYROX Training</a>
                <a href="#">Yoga & Mobility</a>
                <a href="#">Training Camps</a>
                <a href="#">Corporate Groups</a>
            </div>

            <div class="footer-col">
                <h4>Membership</h4>
                <a href="#">View Pricing</a>
                <a href="#">Founding Members</a>
                <a href="#">Drop-in Rates</a>
                <a href="#">Camp Packages</a>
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
    grid-template-columns: 1.5fr 0.5fr 0.5fr 0.5fr;
    gap: 10px;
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

.footer-brand p {
    font-size: 12px;
    color: var(--muted);
    margin-top: 20px;
    line-height: 1.8;
    max-width: 240px;
}
</style>
