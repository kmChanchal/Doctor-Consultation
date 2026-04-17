using System;
using System.Collections.Generic;
using System.Web.UI;

namespace MediCare
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindSpecialties();
                BindDoctors();
                BindTimeSlots();
            }
        }

        // ── Data Models ──────────────────────────────────────────────
        public class Specialty
        {
            public string Icon { get; set; }
            public string Name { get; set; }
            public int DoctorCount { get; set; }
        }

        public class Doctor
        {
            public int DoctorId { get; set; }
            public string Name { get; set; }
            public string Specialty { get; set; }
            public decimal Rating { get; set; }
            public int Experience { get; set; }
            public string College { get; set; }
            public int Fee { get; set; }
            public string CardColor { get; set; }
            public string Emoji { get; set; }
            public bool IsOnline { get; set; }
        }

        public class TimeSlot
        {
            public string Time { get; set; }
            public bool IsAvailable { get; set; }
        }

        // ── Data Binding ─────────────────────────────────────────────
        private void BindSpecialties()
        {
            var specialties = new List<Specialty>
            {
                new Specialty { Icon = "🫀", Name = "Cardiology",      DoctorCount = 42 },
                new Specialty { Icon = "🧠", Name = "Neurology",       DoctorCount = 28 },
                new Specialty { Icon = "🦴", Name = "Orthopedics",     DoctorCount = 35 },
                new Specialty { Icon = "👁",  Name = "Ophthalmology",   DoctorCount = 22 },
                new Specialty { Icon = "🦷", Name = "Dentistry",       DoctorCount = 56 },
                new Specialty { Icon = "🍼", Name = "Pediatrics",      DoctorCount = 38 },
                new Specialty { Icon = "🧬", Name = "Dermatology",     DoctorCount = 31 },
                new Specialty { Icon = "🩺", Name = "General Practice", DoctorCount = 74 },
            };
            rptSpecialties.DataSource = specialties;
            rptSpecialties.DataBind();
        }

        private void BindDoctors()
        {
            var doctors = new List<Doctor>
            {
                new Doctor {
                    DoctorId = 1, Name = "Dr. Arjun Mehta", Specialty = "Cardiologist",
                    Rating = 4.9m, Experience = 15, College = "AIIMS Delhi",
                    Fee = 800, CardColor = "linear-gradient(135deg,#e1f5ee,#c5eadc)",
                    Emoji = "🧑‍⚕️", IsOnline = true
                },
                new Doctor {
                    DoctorId = 2, Name = "Dr. Priya Iyer", Specialty = "Neurologist",
                    Rating = 4.8m, Experience = 11, College = "CMC Vellore",
                    Fee = 700, CardColor = "linear-gradient(135deg,#fef3c7,#fde68a)",
                    Emoji = "👩‍⚕️", IsOnline = true
                },
                new Doctor {
                    DoctorId = 3, Name = "Dr. Rohan Gupta", Specialty = "Dermatologist",
                    Rating = 4.9m, Experience = 9, College = "KEM Mumbai",
                    Fee = 600, CardColor = "linear-gradient(135deg,#ede9fe,#c4b5fd)",
                    Emoji = "🧑‍⚕️", IsOnline = false
                },
                new Doctor {
                    DoctorId = 4, Name = "Dr. Sneha Kapoor", Specialty = "Pediatrician",
                    Rating = 5.0m, Experience = 13, College = "PGI Chandigarh",
                    Fee = 550, CardColor = "linear-gradient(135deg,#fce7f3,#fbcfe8)",
                    Emoji = "👩‍⚕️", IsOnline = true
                },
            };
            rptDoctors.DataSource = doctors;
            rptDoctors.DataBind();
        }

        private void BindTimeSlots()
        {
            var slots = new List<TimeSlot>
            {
                new TimeSlot { Time = "10:00 AM", IsAvailable = true  },
                new TimeSlot { Time = "11:30 AM", IsAvailable = false },
                new TimeSlot { Time = "2:00 PM",  IsAvailable = true  },
                new TimeSlot { Time = "4:30 PM",  IsAvailable = true  },
            };
            rptTimeSlots.DataSource = slots;
            rptTimeSlots.DataBind();
        }

        // ── Event Handlers ────────────────────────────────────────────
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            // TODO: Save appointment to database (replace with EF/ADO.NET call)
            // var appointment = new Appointment {
            //     FirstName = txtFirstName.Text.Trim(),
            //     LastName  = txtLastName.Text.Trim(),
            //     Email     = txtEmail.Text.Trim(),
            //     Phone     = txtPhone.Text.Trim(),
            //     Specialty = ddlSpecialty.SelectedValue,
            //     BookingDate = DateTime.Parse(txtDate.Text),
            //     ConsultType = ddlConsultType.SelectedValue,
            //     Symptoms  = txtSymptoms.Text.Trim(),
            //     CreatedAt = DateTime.UtcNow
            // };
            // db.Appointments.Add(appointment);
            // db.SaveChanges();

            // TODO: Send confirmation email via SMTP
            // SmtpHelper.SendConfirmation(txtEmail.Text, txtFirstName.Text);

            lblConfirmation.Text = $"✓ Booking confirmed, {txtFirstName.Text}! Check your email for details.";
            lblConfirmation.Visible = true;

            // Clear form
            txtFirstName.Text = txtLastName.Text = txtEmail.Text =
            txtPhone.Text = txtDate.Text = txtSymptoms.Text = string.Empty;
        }

        protected void btnBookNow_Click(object sender, EventArgs e)
        {
            // Scroll to booking form (handled by client-side JS)
            ScriptManager.RegisterStartupScript(this, GetType(), "scrollToBook",
                "document.querySelector('#book').scrollIntoView({behavior:'smooth'});", true);
        }

        protected void btnBookDoctor_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
        {
            int doctorId = Convert.ToInt32(e.CommandArgument);
            // Pre-select doctor in form or redirect to doctor detail page
            Response.Redirect($"BookConsultation.aspx?doctorId={doctorId}");
        }
    }
}
