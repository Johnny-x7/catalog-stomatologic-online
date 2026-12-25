# Catalog stomatologic online — GitHub Pages + Supabase

Această versiune permite adăugarea sistemelor direct din interfața aplicației. Datele și fotografiile sunt stocate într-un proiect Supabase online și apar pe toate dispozitivele care deschid site-ul.

## 1. Creează baza de date online
1. Intră pe https://supabase.com/ și creează un cont/proiect (Free este suficient pentru început).
2. Alege o parolă puternică pentru baza de date și păstreaz-o.
3. În proiectul Supabase deschide **SQL Editor** → **New query**.
4. Deschide fișierul `supabase-setup.sql`, copiază tot conținutul și apasă **Run** în SQL Editor.
   - Scriptul creează tabelul `dental_systems`, regulile de acces și spațiul foto `dental-images`.

## 2. Creează contul administratorului
1. În Supabase: **Authentication** → **Users** → **Add user** → **Create new user**.
2. Introdu emailul și o parolă puternică pe care le vei folosi în aplicație.
3. Creează doar conturi pentru persoanele care au dreptul să adauge/șteargă date. Vizitatorii pot vedea catalogul fără autentificare.

## 3. Conectează site-ul la Supabase
1. În Supabase intră la **Project Settings** → **API** (în unele interfețe: **API Settings**).
2. Copiază **Project URL** și cheia **anon / public** (nu cheia `service_role`).
3. Deschide `supabase-config.js`.
4. Înlocuiește `PASTE_SUPABASE_PROJECT_URL_HERE` cu Project URL și `PASTE_SUPABASE_ANON_PUBLIC_KEY_HERE` cu cheia anon/public. Păstrează ghilimelele.
5. Salvează fișierul.

## 4. Publică pe GitHub Pages
1. Extrage arhiva pe calculator.
2. În repository-ul GitHub încarcă toate fișierele și folderele din interiorul `Catalog_Stomatologic_Online` (nu arhiva ZIP și nu folderul exterior).
3. `index.html` trebuie să fie direct în rădăcina repository-ului.
4. Fă **Commit changes**.
5. În **Settings → Pages**, selectează **Deploy from a branch**, branch `main`, folder `/(root)`, apoi **Save**.

## 5. Adaugă un sistem din aplicație
1. Deschide site-ul publicat.
2. Apasă **Administrare** și autentifică-te cu emailul/parola administratorului.
3. Apasă **＋ Adaugă sistem**.
4. Completează denumirea, categoria, descrierea și alege fotografia implantului și fotografia Ti-base.
5. Apasă **Salvează sistemul**.

Sistemul și fotografiile se salvează în Supabase. Orice alt dispozitiv care deschide site-ul cu internet va vedea catalogul comun. Nu este necesar să editezi `catalog.json` și nici să reîncarci fotografiile pe GitHub.

## Securitate și note
- `supabase-config.js` conține URL-ul proiectului și cheia `anon/public`. Această cheie este destinată utilizării în browser; securitatea este asigurată de politicile RLS din SQL și de autentificare.
- **Nu introduce niciodată cheia `service_role` în fișierele site-ului.** Ea poate ocoli regulile de securitate.
- Oricine vizitează site-ul poate citi catalogul; doar utilizatorii autentificați pot adăuga/edita/șterge prin API. Interfața curentă implementează autentificare și adăugare.
- Păstrează accesul la contul administratorului. Nu distribui parola.
- Site-ul necesită internet pentru sincronizare și încărcarea fotografiilor. Cache-ul offline poate păstra pagina, dar adăugarea și sincronizarea nu funcționează fără conexiune.
- `catalog.json` nu mai este sursa datelor în această versiune; sursa comună este tabelul Supabase.

## Structura
- `index.html`, `styles.css`, `app.js`: aplicația.
- `supabase-config.js`: URL-ul și cheia publică a proiectului tău.
- `supabase-setup.sql`: configurarea bazei de date și a stocării foto.
- `images/`: folder pentru fotografii locale opționale; fotografiile încărcate din aplicație se salvează în Supabase Storage.
- `icons/`, `manifest.webmanifest`, `service-worker.js`: pictogramă, instalare și cache.
