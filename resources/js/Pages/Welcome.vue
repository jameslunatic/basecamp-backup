<script setup>
import { onMounted } from "vue";
import { Head, Link } from "@inertiajs/vue3";
import Navbar from "@/Components/BaseCamp/Navbar.vue";
import Hero from "@/Components/BaseCamp/Hero.vue";
import Pillars from "@/Components/BaseCamp/Pillars.vue";
import About from "@/Components/BaseCamp/About.vue";
import Offerings from "@/Components/BaseCamp/Offerings.vue";
import Pricing from "@/Components/BaseCamp/Pricing.vue";
import Footer from "@/Components/BaseCamp/Footer.vue";

defineProps({
    canLogin: Boolean,
    canRegister: Boolean,
});

onMounted(() => {
    const reveals = document.querySelectorAll(".reveal");
    const observer = new IntersectionObserver(
        (entries) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add("visible");
                    observer.unobserve(entry.target);
                }
            });
        },
        { threshold: 0.1 },
    );
    reveals.forEach((el) => observer.observe(el));
});
</script>

<template>
    <Head title="BaseCamp CamSur — Train. Transform. Thrive." />

    <div class="bg-[#0d0d0d] text-[#f5f2ee] font-['DM_Sans'] antialiased">
        <Navbar :canLogin="canLogin" :canRegister="canRegister" />

        <main>
            <Hero />
            <Pillars />
            <About />
            <Offerings />
            <Pricing />
        </main>

        <Footer />
    </div>
</template>
