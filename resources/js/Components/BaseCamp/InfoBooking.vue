<template>
    <section class="info-section reveal">
        <div class="info-strip">
            <div class="info-block">
                <p class="info-label">Operation Hours</p>
                <h3 class="info-main">Open Daily</h3>
                <div class="hours-table">
                    <div class="hours-row">
                        <span>Monday — Friday</span>
                        <span>05:00 — 21:00</span>
                    </div>
                    <div class="hours-row">
                        <span>Saturday</span>
                        <span>06:00 — 18:00</span>
                    </div>
                    <div class="hours-row today">
                        <span>Sunday</span>
                        <span>08:00 — 14:00</span>
                    </div>
                </div>
                <!-- <p class="info-sub" style="margin-top: 16px">
                    *Recovery Lab closes 30 mins prior to facility close.
                </p> -->
            </div>

            <div class="info-block">
                <p class="info-label">Our Destination</p>
                <h3 class="info-main">
                    Camarines Sur<br />
                    Philippines
                </h3>
                <p class="info-sub">
                    Naga City area, CamSur, Bicol Region <br />
                    <br />
                    2.5 hrs from Manila (Naga Airport) <br />
                    Near CWC · Pili Grove · CamSur Pickleball Club
                </p>
            </div>

            <div class="info-block">
                <p class="info-label">Contact & Bookings</p>
                <h3 class="info-main">Plan your Visit</h3>
                <p class="info-sub">
                    Tours available daily by appointment. Camp bookings require
                    advance reservation.
                </p>

                <div class="info-actions">
                    <button class="btn-info-outline">Schedule a Tour</button>
                    <button class="btn-info-outline">Book a Camp</button>
                </div>
            </div>
        </div>
    </section>
</template>

<style scoped>
.info-section {
    background: var(--black);
    width: 100%;
}

.info-strip {
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    border-top: 1px solid var(--border);
    border-bottom: 1px solid var(--border); /* Adds the bottom line shown in sample */
}

.info-block {
    padding: 56px 52px;
    border-right: 1px solid var(--border);
    display: flex;
    flex-direction: column;
}

.info-block:last-child {
    border-right: none;
}

.info-label {
    font-size: 9px;
    letter-spacing: 3px;
    text-transform: uppercase;
    color: var(--gold);
    margin-bottom: 24px; /* Increased slightly to match image spacing */
}

.info-main {
    font-family: "DM Serif Display", serif;
    font-size: 22px; /* Adjusted to match the elegance of the image */
    color: var(--off-white);
    line-height: 1.4;
    margin-bottom: 12px;
    font-weight: 400;
}

.info-sub {
    font-size: 12px;
    color: var(--muted);
    line-height: 1.7;
}

.info-actions {
    margin-top: 2px; /* Pushes buttons to the bottom of the block */
    padding-top: 14px;
    display: flex;
    flex-direction: column; /* Stacked for a cleaner look in the narrow column */
    gap: 12px;
}

.btn-info-outline {
    background: transparent;
    border: 1px solid var(--border);
    color: var(--off-white);
    padding: 14px 20px;
    font-family: "Bebas Neue", sans-serif;
    font-size: 14px;
    letter-spacing: 2px;
    text-transform: uppercase;
    cursor: pointer;
    transition: all 0.3s ease;
    text-align: center;
}

.btn-info-outline:hover {
    border-color: var(--gold);
    color: var(--gold);
    background: rgba(201, 168, 76, 0.05);
}

/* Ensure the info-block is a flex container to support margin-top: auto */
.info-block {
    padding: 56px 52px;
    border-right: 1px solid var(--border);
    display: flex;
    flex-direction: column;
    min-height: 380px; /* Adjust height based on your design preference */
}

.hours-table {
    margin-top: 4px;
}

.hours-row {
    display: flex;
    justify-content: space-between;
    padding: 10px 0;
    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
    font-size: 12px;
    color: rgba(245, 242, 238, 0.55);
}

.hours-row:last-child {
    border-bottom: none;
}

.hours-row.today {
    color: var(--gold);
}

/* Mobile Responsiveness */
@media (max-width: 1024px) {
    .info-strip {
        grid-template-columns: 1fr;
    }
    .info-block {
        border-right: none;
        border-bottom: 1px solid var(--border);
        padding: 40px;
    }
    .info-block:last-child {
        border-bottom: none;
    }

    .info-actions {
        flex-direction: row; /* Horizontal on mobile/tablets */
    }
    .btn-info-outline {
        flex: 1;
    }
}
</style>
