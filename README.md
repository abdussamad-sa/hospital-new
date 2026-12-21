# MediCare Plus — Hospital Website

A responsive React + Vite hospital website with Supabase-backed appointment requests and a staff dashboard.

## Included
- Premium responsive public website
- Doctors, departments, facilities, services and contact sections
- Appointment request form
- Supabase database integration
- Staff login and appointment status management
- Enquiry tab scaffold
- SQL schema with Row Level Security policies

## 1. Run locally
Install Node.js LTS, extract the project, open this folder in VS Code terminal and run:

```bash
npm install
npm run dev
```

Open the local URL printed by Vite.

## 2. Connect Supabase
1. Create a project at https://supabase.com.
2. Open Project Settings → API.
3. Copy Project URL and anon/public key.
4. Copy `.env.example` to `.env` and fill the values:

```env
VITE_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
VITE_SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
VITE_HOSPITAL_PHONE=+91 98765 43210
VITE_HOSPITAL_WHATSAPP=919876543210
```

5. In Supabase → SQL Editor, run `supabase/schema.sql`.
6. In Supabase Authentication, create a staff user. Use that email/password at `/admin`.
7. Restart the Vite dev server after editing `.env`.

## 3. Build for deployment
```bash
npm run build
```
Deploy the `dist` folder to Cloudflare Pages or Vercel. Add the same `VITE_...` environment variables in the hosting dashboard and redeploy.

## 4. Important customisation before a real client launch
Search in `src/` for `MediCare Plus`, `Your City`, sample phone, email and sample doctor information. Replace with verified hospital details and authorised photographs. Sample doctor profiles, years of experience, addresses, phone numbers and claims are placeholders — do not publish them as facts.

## Security / healthcare data warning
This starter collects only basic appointment requests. Do not add medical histories, reports, prescriptions, identity documents or other sensitive patient information without a proper security, privacy, legal and clinical review. For a real hospital, implement staff roles, least-privilege access, server-side validation, spam protection, audit logs, backups, retention/deletion rules and a privacy notice. Never put a Supabase service-role key in frontend code. Public anon key is designed for frontend use only when RLS policies are correct.

The included SQL allows any authenticated account to view/manage records as a starter. For production, limit this to approved hospital staff using role-based policies and do not allow open staff signups.
