<script setup>
import { Link } from "@inertiajs/vue3";
defineProps({ canLogin: Boolean, canRegister: Boolean });
</script>

<template>
    <nav
        id="navbar"
        class="fixed top-0 inset-x-0 z-[100] flex items-center justify-between px-6 lg:px-12 h-[68px] bg-[#0d0d0d]/85 backdrop-blur-lg border-b border-[var(--border)]"
    >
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

        <ul class="hidden lg:flex items-center gap-9 list-none">
            <li>
                <Link :href="route('home')" class="nav-link">Home</Link>
            </li>
            <!-- <li><a href="#offerings" class="nav-link">Training</a></li>
            <li><a href="#recovery" class="nav-link">Recovery</a></li> -->
            <li>
                <Link :href="route('membership')" class="nav-link"
                    >Membership</Link
                >
            </li>

            <li>
                <Link :href="route('book')" class="nav-link">Book</Link>
            </li>

            <li>
                <Link :href="route('about')" class="nav-link">About</Link>
            </li>
        </ul>

        <div class="flex items-center gap-5">
            <a
                href="#"
                class="bg-[var(--gold)] text-[#0d0d0d] px-6 py-2.5 text-[11px] font-bold tracking-[2px] uppercase transition-transform hover:-translate-y-px"
                >Join Now</a
            >

            <div
                v-if="canLogin"
                class="flex gap-4 border-l border-[var(--border)] pl-5"
            >
                <Link
                    v-if="$page.props.auth.user"
                    :href="route('dashboard')"
                    class="nav-link"
                    >Dashboard</Link
                >
                <template v-else>
                    <Link :href="route('login')" class="nav-link">Log in</Link>
                    <Link
                        v-if="canRegister"
                        :href="route('register')"
                        class="nav-link"
                        >Register</Link
                    >
                </template>
            </div>
        </div>
    </nav>
</template>

<style scoped>
.nav-link {
    font-size: 11px;
    font-weight: 500;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    color: rgba(245, 242, 238, 0.7);
    text-decoration: none;
    transition: color 0.2s;
}
.nav-link:hover {
    color: var(--gold);
}
</style>
