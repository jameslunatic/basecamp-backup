<script setup>
import { onMounted } from "vue";
import { Head } from "@inertiajs/vue3";
import Navbar from "@/Components/BaseCamp/Navbar.vue";
import Pricing from "@/Components/BaseCamp/Pricing.vue";
import FounderOffer from "@/Components/BaseCamp/FounderOffer.vue";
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
    <Head title="About BaseCamp CamSur — Train. Transform. Thrive." />

    <div class="bg-[#0d0d0d] text-[#f5f2ee] font-['DM_Sans'] antialiased">
        <Navbar :canLogin="canLogin" :canRegister="canRegister" />

        <main>
            <About />
            <Pricing />
            <FounderOffer />
        </main>

        <Footer />
    </div>
</template>
