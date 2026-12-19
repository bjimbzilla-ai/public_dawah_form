দাওয়াতি রিপোর্ট ফরম + Admin Panel v3

ফাইল:
- index.html: পাবলিক রিপোর্ট ফরম এবং লগইন-সুরক্ষিত অ্যাডমিন প্যানেল
- supabase_admin_setup.sql: ডাটাবেস ও RLS সেটআপ

সেটআপ:
1. Supabase Dashboard → Authentication → Users থেকে অ্যাডমিনের জন্য একটি user তৈরি করুন (ইমেইল/পাসওয়ার্ড)।
2. SQL Editor-এ supabase_admin_setup.sql চালান।
3. SQL Editor-এ নিচের কমান্ড চালিয়ে ওই ইউজারকে অ্যাডমিন করুন; UUID-টি Authentication → Users থেকে কপি করবেন:
   insert into public.dawah_form_admins(user_id) values ('YOUR-AUTH-USER-UUID');
4. index.html GitHub Pages-এ আপলোড করুন।
5. ওয়েবসাইটে “অ্যাডমিন প্যানেল” অংশে ওই ইমেইল ও পাসওয়ার্ড দিয়ে লগইন করুন।

অ্যাডমিন প্যানেল থেকে:
- নতুন টেবিল যোগ
- টেবিলের শিরোনাম সম্পাদনা
- কলাম যোগ ও নাম পরিবর্তন
- সারি/বিবরণ যোগ ও নাম পরিবর্তন
- প্রতিটি ঘরের placeholder নির্ধারণ
- টেবিল মুছে ফেলা
- পরিবর্তন প্রকাশ করা

সতর্কতা:
- Supabase service_role/secret key HTML-এ কখনো বসাবেন না। বর্তমান publishable key ব্যবহার করা হয়েছে।
- অ্যাডমিন অনুমতি RLS policy ও Supabase Auth দিয়ে নিয়ন্ত্রিত।
- পুরোনো dawah_reports টেবিল আগে থেকেই থাকতে হবে। SQL custom_data কলাম যোগ করে।
- SQL চালানোর পর অ্যাডমিন user UUID অবশ্যই dawah_form_admins টেবিলে যুক্ত করতে হবে।
