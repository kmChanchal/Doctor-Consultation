<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="MediCare.Default" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>MediCare — Expert Doctor Consultations</title>
    <link rel="stylesheet" href="Styles/Site.css" />
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <!-- NAV -->
        <nav>
            <a class="nav-logo" href="#">
                <div class="nav-logo-icon">
                    <svg viewBox="0 0 24 24"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-2h2v2zm0-4h-2V7h2v6z"/></svg>
                </div>
                <span class="nav-logo-text">MediCare</span>
            </a>
            <div class="nav-links">
                <a href="#">Specialties</a>
                <a href="#">Find Doctors</a>
                <a href="#">How It Works</a>
                <a href="#">About</a>
                <a href="#">Sign In</a>
                <a href="#book" class="nav-cta">Book Now</a>
            </div>
        </nav>

        <!-- HERO -->
        <section class="hero">
            <div class="hero-bg"></div>
            <div class="hero-dots"></div>
            <div class="hero-content">
                <div class="hero-badge">
                    <div class="hero-badge-dot"></div>
                    Available 24 / 7 — Consult from anywhere
                </div>
                <h1>Your Health,<br /><em>Expert Care</em><br />One Click Away</h1>
                <p>Connect with board-certified doctors instantly via video, audio, or chat. Get prescriptions, lab orders, and follow-up care — all without leaving home.</p>
                <div class="hero-actions">
                    <a href="#book" class="btn-primary">
                        Book a Consultation
                        <svg width="16" height="16" viewBox="0 0 16 16" fill="none">
                            <path d="M3 8h10M9 4l4 4-4 4" stroke="white" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                    </a>
                    <a href="#how" class="btn-secondary">
                        How it works
                        <svg width="16" height="16" viewBox="0 0 16 16" fill="none">
                            <path d="M3 8h10M9 4l4 4-4 4" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                    </a>
                </div>
                <div class="hero-stats">
                    <div>
                        <div class="hero-stat-num">
                            <asp:Label ID="lblConsultations" runat="server" Text="12K+"></asp:Label>
                        </div>
                        <div class="hero-stat-label">Consultations done</div>
                    </div>
                    <div>
                        <div class="hero-stat-num">
                            <asp:Label ID="lblDoctors" runat="server" Text="380+"></asp:Label>
                        </div>
                        <div class="hero-stat-label">Verified doctors</div>
                    </div>
                    <div>
                        <div class="hero-stat-num">4.9★</div>
                        <div class="hero-stat-label">Average rating</div>
                    </div>
                </div>
            </div>

            <!-- Floating Appointment Card -->
            <div class="hero-card-wrap">
                <div class="hero-card">
                    <div class="hc-top">
                        <div class="hc-avatar">DR</div>
                        <div>
                            <div class="hc-name">Dr. Rina Sharma</div>
                            <div class="hc-spec">Cardiologist · 12 yrs exp</div>
                            <div class="hc-stars">★★★★★ <span style="color:#5a6b7a;font-size:0.7rem;">(128 reviews)</span></div>
                        </div>
                    </div>
                    <div class="hc-divider"></div>
                    <div style="font-size:0.75rem;font-weight:600;color:#5a6b7a;margin-bottom:12px;text-transform:uppercase;letter-spacing:0.06em;">Today's Slots</div>

                    <asp:Repeater ID="rptTimeSlots" runat="server">
                        <ItemTemplate>
                            <div class="hc-slot">
                                <span class="hc-slot-time"><%# Eval("Time") %></span>
                                <span class="hc-slot-badge <%# (bool)Eval("IsAvailable") ? "hc-avail" : "hc-busy" %>">
                                    <%# (bool)Eval("IsAvailable") ? "Available" : "Booked" %>
                                </span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <asp:Button ID="btnBookNow" runat="server" CssClass="hc-book-btn"
                        Text="Book Appointment →" OnClick="btnBookNow_Click" />
                </div>
            </div>
        </section>

        <!-- SPECIALTIES -->
        <section class="specialties-bg reveal" id="specialties">
            <div class="section-label">Browse by Specialty</div>
            <div class="section-title">Find the Right<br />Specialist for You</div>
            <div class="specialties-grid">
                <asp:Repeater ID="rptSpecialties" runat="server">
                    <ItemTemplate>
                        <div class="specialty-card">
                            <div class="specialty-icon"><span class="icon-svg"><%# Eval("Icon") %></span></div>
                            <div class="specialty-name"><%# Eval("Name") %></div>
                            <div class="specialty-count"><%# Eval("DoctorCount") %> doctors</div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <!-- HOW IT WORKS -->
        <section id="how" class="reveal">
            <div class="how-wrap">
                <div>
                    <div class="section-label">The Process</div>
                    <div class="section-title">Healthcare Made<br />Beautifully Simple</div>
                    <div class="how-steps">
                        <div class="how-step">
                            <div class="how-step-num">01</div>
                            <div>
                                <div class="how-step-title">Choose Your Specialist</div>
                                <div class="how-step-desc">Browse hundreds of verified, board-certified doctors across 40+ specialties. Filter by rating, availability, and language.</div>
                            </div>
                        </div>
                        <div class="how-step">
                            <div class="how-step-num">02</div>
                            <div>
                                <div class="how-step-title">Book a Time Slot</div>
                                <div class="how-step-desc">Pick any available slot — including same-day appointments. Receive instant confirmation to your email and phone.</div>
                            </div>
                        </div>
                        <div class="how-step">
                            <div class="how-step-num">03</div>
                            <div>
                                <div class="how-step-title">Consult via Video or Chat</div>
                                <div class="how-step-desc">Join your secure consultation right from our app. Share health records, describe symptoms, get expert advice.</div>
                            </div>
                        </div>
                        <div class="how-step">
                            <div class="how-step-num">04</div>
                            <div>
                                <div class="how-step-title">Receive Your Care Plan</div>
                                <div class="how-step-desc">Get prescriptions, lab orders, or referrals digitally. All notes stored securely in your health record.</div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="how-visual">
                    <div class="how-phone">
                        <div class="how-phone-top">
                            <div class="how-phone-status">9:41 AM · MediCare</div>
                            <div class="how-phone-greet">Hi, Priya 👋</div>
                            <div class="how-phone-sub">Your consultation is in 10 mins</div>
                        </div>
                        <div class="how-phone-body">
                            <div class="how-chat">Hello Priya, I've reviewed your health history. Could you describe your chest symptoms?</div>
                            <div class="how-chat-right">It's a mild pressure on the left side, especially mornings.</div>
                            <div class="how-chat">I'd like to order an ECG to be thorough. Are you okay with that?</div>
                            <div class="how-chat-right">Yes, please go ahead.</div>
                            <div class="how-chat">I'm sending the lab order now. Results in 24 hours. 🩺</div>
                        </div>
                        <div class="how-phone-foot">
                            <div class="how-phone-input">Type a message...</div>
                            <div class="how-phone-send">
                                <svg width="16" height="16" viewBox="0 0 16 16" fill="none"><path d="M2 8l12-6-5 6 5 6-12-6z" fill="white"/></svg>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- DOCTORS -->
        <section class="doctors-bg reveal" id="doctors">
            <div class="doctors-header">
                <div>
                    <div class="section-label">Our Specialists</div>
                    <div class="section-title">Meet Our Top-Rated<br />Doctors</div>
                </div>
                <a href="Doctors.aspx" class="btn-secondary" style="white-space:nowrap;">View all doctors →</a>
            </div>
            <div class="doctors-grid">
                <asp:Repeater ID="rptDoctors" runat="server">
                    <ItemTemplate>
                        <div class="doctor-card">
                            <div class="doctor-card-img" style="background:<%# Eval("CardColor") %>;">
                                <%# Eval("Emoji") %>
                                <asp:Panel runat="server" CssClass="dc-available" Visible='<%# (bool)Eval("IsOnline") %>'>
                                    <div class="dc-dot"></div> Online now
                                </asp:Panel>
                            </div>
                            <div class="doctor-card-body">
                                <div class="dc-name"><%# Eval("Name") %></div>
                                <div class="dc-spec"><%# Eval("Specialty") %></div>
                                <div class="dc-meta">
                                    <span>★ <%# Eval("Rating") %></span>
                                    <span>· <%# Eval("Experience") %> yrs</span>
                                    <span>· <%# Eval("College") %></span>
                                </div>
                                <div class="dc-footer">
                                    <div class="dc-fee">₹<%# Eval("Fee") %> <span>/ session</span></div>
                                    <asp:Button runat="server" CssClass="dc-btn" Text="Book Now"
                                        CommandArgument='<%# Eval("DoctorId") %>'
                                        OnCommand="btnBookDoctor_Command" />
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <!-- BOOKING FORM -->
        <section class="booking-bg reveal" id="book">
            <div class="booking-wrap">
                <div class="booking-form">
                    <div class="form-title">Book Your Consultation</div>
                    <div class="form-sub">Fill in the details below and we'll confirm your slot in minutes.</div>

                    <asp:ValidationSummary ID="valSummary" runat="server" CssClass="val-summary" />

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">First Name</label>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-input" placeholder="Aarav" />
                            <asp:RequiredFieldValidator ID="rfvFirst" runat="server" ControlToValidate="txtFirstName"
                                ErrorMessage="First name is required." Display="None" />
                        </div>
                        <div class="form-group">
                            <label class="form-label">Last Name</label>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-input" placeholder="Singh" />
                            <asp:RequiredFieldValidator ID="rfvLast" runat="server" ControlToValidate="txtLastName"
                                ErrorMessage="Last name is required." Display="None" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" TextMode="Email" placeholder="you@example.com" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Email is required." Display="None" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                            ErrorMessage="Enter a valid email." Display="None" />
                    </div>

                    <div class="form-group">
                        <label class="form-label">Phone Number</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-input" placeholder="+91 98765 43210" />
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone"
                            ErrorMessage="Phone number is required." Display="None" />
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Specialty</label>
                            <asp:DropDownList ID="ddlSpecialty" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Select..." Value="" />
                                <asp:ListItem Text="Cardiology" />
                                <asp:ListItem Text="Neurology" />
                                <asp:ListItem Text="Dermatology" />
                                <asp:ListItem Text="Pediatrics" />
                                <asp:ListItem Text="Orthopedics" />
                                <asp:ListItem Text="General Practice" />
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Preferred Date</label>
                            <asp:TextBox ID="txtDate" runat="server" CssClass="form-input" TextMode="Date" />
                            <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtDate"
                                ErrorMessage="Please select a date." Display="None" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Consultation Type</label>
                        <asp:DropDownList ID="ddlConsultType" runat="server" CssClass="form-select">
                            <asp:ListItem Text="Video Call" />
                            <asp:ListItem Text="Audio Call" />
                            <asp:ListItem Text="Chat" />
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Describe Your Symptoms</label>
                        <asp:TextBox ID="txtSymptoms" runat="server" CssClass="form-textarea" TextMode="MultiLine"
                            placeholder="Brief description of your health concern..." />
                    </div>

                    <asp:Button ID="btnSubmit" runat="server" CssClass="form-submit"
                        Text="Confirm Booking →" OnClick="btnSubmit_Click" />

                    <asp:Label ID="lblConfirmation" runat="server" CssClass="form-confirmation" Visible="false" />
                </div>

                <div class="booking-info">
                    <div class="section-label">Why MediCare</div>
                    <div class="section-title" style="margin-bottom:2rem;">The Smarter Way<br />to See a Doctor</div>
                    <div class="bi-feature">
                        <div class="bi-icon">🔒</div>
                        <div>
                            <div class="bi-title">End-to-End Encrypted</div>
                            <div class="bi-desc">All consultations and health records are secured with 256-bit encryption. Your privacy is our top priority.</div>
                        </div>
                    </div>
                    <div class="bi-feature">
                        <div class="bi-icon">⚡</div>
                        <div>
                            <div class="bi-title">Same-Day Appointments</div>
                            <div class="bi-desc">Hundreds of doctors available today. Book a slot and consult within the hour — no waiting rooms.</div>
                        </div>
                    </div>
                    <div class="bi-feature">
                        <div class="bi-icon">📋</div>
                        <div>
                            <div class="bi-title">Instant Digital Prescriptions</div>
                            <div class="bi-desc">Receive legally valid e-prescriptions and lab orders directly to your phone after every consultation.</div>
                        </div>
                    </div>
                    <div class="bi-feature">
                        <div class="bi-icon">🌐</div>
                        <div>
                            <div class="bi-title">Multi-Language Support</div>
                            <div class="bi-desc">Consult in Hindi, Tamil, Telugu, Bengali, Marathi and more. Healthcare that speaks your language.</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- FOOTER -->
        <footer>
            <div class="footer-grid">
                <div>
                    <div class="footer-brand-name">MediCare</div>
                    <div class="footer-brand-desc">India's most trusted platform for online doctor consultations. Board-certified specialists, available 24/7.</div>
                </div>
                <div>
                    <div class="footer-col-title">Specialties</div>
                    <ul class="footer-links">
                        <li><a href="#">Cardiology</a></li>
                        <li><a href="#">Neurology</a></li>
                        <li><a href="#">Dermatology</a></li>
                        <li><a href="#">Pediatrics</a></li>
                    </ul>
                </div>
                <div>
                    <div class="footer-col-title">Company</div>
                    <ul class="footer-links">
                        <li><a href="#">About Us</a></li>
                        <li><a href="#">For Doctors</a></li>
                        <li><a href="#">Blog</a></li>
                        <li><a href="#">Careers</a></li>
                    </ul>
                </div>
                <div>
                    <div class="footer-col-title">Support</div>
                    <ul class="footer-links">
                        <li><a href="#">Help Center</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                        <li><a href="#">Contact Us</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <div class="footer-copy">© 2026 MediCare Technologies Pvt. Ltd. All rights reserved.</div>
                <div style="font-size:0.8rem;color:rgba(255,255,255,0.4);">Made with care in India 🇮🇳</div>
            </div>
        </footer>

    </form>

    <script src="Scripts/Site.js"></script>
</body>
</html>
