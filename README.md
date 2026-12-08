# Wedding Gift Ledger (login + cloud database)

A static website (no build step). Login and storage are handled by Supabase (free plan is plenty).

## 1. Create the database (5 min)
1. Sign up at https://supabase.com and click **New project** (pick any name/region, save the database password).
2. Open **SQL Editor → New query**, paste everything from `supabase.sql`, click **Run**.
3. Open **Project Settings → API** and copy the **Project URL** and the **anon / publishable key**.
4. Paste both into `config.js`.
5. (Easiest) **Authentication → Sign In / Providers → Email**: turn **Confirm email** OFF, so you can sign in right after creating your account.

## 2. Push to GitHub
Upload all files in this folder (`index.html`, `config.js`, `supabase.sql`, `README.md`) to a new GitHub repository.

## 3. Deploy on Vercel
1. https://vercel.com → **Add New → Project** → import the repo.
2. Framework preset: **Other**. Leave build command and output directory empty. Click **Deploy**.

## 4. Finish in Supabase
1. **Authentication → URL Configuration**: set **Site URL** to your Vercel address (for example `https://your-site.vercel.app`) so "Forgot password?" emails link back correctly.
2. Open your site and click **Create account** with your email and a strong password.
3. **Lock it down:** **Authentication → Sign In / Providers**, turn OFF **Allow new users to sign up**. Now only your account can ever log in.

## Notes
- Each account sees only its own rows (Row Level Security in `supabase.sql`).
- The anon/publishable key in `config.js` is meant to be public. Never use the `service_role` / secret key.
- Use **Export CSV** now and then for a backup.
