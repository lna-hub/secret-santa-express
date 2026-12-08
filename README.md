# Secret Santa Express

**[English](#english) · [Français](#français)**


---

## English

<p align="center">
  <img src="screenshots/admin-en.png" alt="Left: the organiser's page" width="420">
  &nbsp;&nbsp;
  <img src="screenshots/reveal-en.png" alt="Right: what each friend sees after tapping the WhatsApp link" width="260">
</p>
<p align="center"><sub>Left: the organiser's page · Right: what each friend sees after tapping the WhatsApp link<br><i>Demo data</i></sub></p>

A Secret Santa draw run by a single organiser:

- you enter first names and phone numbers (nobody has to sign up);
- you link couples so they can't draw each other;
- nobody gets the same person two years in a row;
- everyone gets their result on WhatsApp, one click per person;
- the organiser never sees who drew whom: the message only holds a link, and each friend reveals their person on a page of their own;
- interface and messages in English or French (FR / EN buttons);
- **guest mode**: friends can use the site without an account, with everything saved in their own browser.

A static page (HTML + JS) hosted on GitHub Pages, with data stored in Supabase.

### Setup (once, about 15 min)

#### 1. Supabase

1. Create an account and a project on [supabase.com](https://supabase.com) (a European region is recommended).
2. **SQL Editor** → paste the content of [`supabase/schema.sql`](supabase/schema.sql) → **Run**.
3. **Authentication → Users → Add user**: create your account (email + password) and tick "Auto confirm user".
4. **Authentication → Sign In / Providers**: turn off **Allow new users to sign up**, so nobody else can create an account.
5. The project's **Connect** button (or **Settings → API Keys**): copy the **project URL** and the **publishable key** (`sb_publishable_…`). Never the secret key.

#### 2. Configuration

In [`config.js`](config.js), replace `url` and `publishableKey` with your values, then commit.
The *publishable* key is meant to be public: Supabase designed it that way, and the RLS rules block any access without your password.

#### 3. GitHub Pages

Repository → **Settings → Pages** → Source: *Deploy from a branch*, branch `main`, folder `/ (root)`.
The page is then available at `https://<your-account>.github.io/<repository-name>/`.

### Usage

1. Sign in.
2. Add participants (or paste a list of "First name, number" lines). Numbers starting with 0 get the selected country code (+32 by default).
3. Link couples, pick the year, budget, date and, optionally, a GIF link.
4. Run the draw, then click **WhatsApp** for each person and send.

Keep the same spelling of first names from one year to the next: that is what prevents repeats.

### Data and privacy

- **No data in this repository.** Phone numbers and history live only in your Supabase database, protected by your account. Never commit a data export.
- Drawn names are **scrambled** in the database (unreadable at a glance) to keep the surprise for the organiser. It is scrambling, not strong encryption.
- A copy is also kept in the browser and cleared when you sign out.
- Without a filled-in `config.js`, the page runs in **local mode** (browser storage only).

---

## Français

<p align="center">
  <img src="screenshots/admin.png" alt="À gauche : la page de l'organisatrice" width="420">
  &nbsp;&nbsp;
  <img src="screenshots/reveal.png" alt="À droite : ce que voit chaque ami en ouvrant le lien WhatsApp" width="260">
</p>
<p align="center"><sub>À gauche : la page de l'organisatrice · À droite : ce que voit chaque ami en ouvrant le lien WhatsApp<br><i>Données fictives</i></sub></p>

Tirage au sort de Secret Santa géré par une seule personne :

- on saisit les prénoms et numéros (personne n'a à s'inscrire) ;
- on lie les couples pour qu'ils ne se tirent pas ;
- d'une année à l'autre, personne ne retire la même personne ;
- chacun reçoit son résultat par WhatsApp, en un clic par personne ;
- l'organisatrice ne voit jamais qui a tiré qui : le message ne contient qu'un lien, et chaque ami découvre sa personne sur sa propre page ;
- interface et messages en français ou en anglais (boutons FR / EN) ;
- **mode sans compte** : vos amis peuvent utiliser le site sans compte, tout est enregistré dans leur propre navigateur.

Page statique (HTML + JS) hébergée sur GitHub Pages, données dans Supabase.

### Installation (une seule fois, ~15 min)

#### 1. Supabase

1. Créez un compte et un projet sur [supabase.com](https://supabase.com) (région Europe conseillée).
2. **SQL Editor** → collez le contenu de [`supabase/schema.sql`](supabase/schema.sql) → **Run**.
3. **Authentication → Users → Add user** : créez votre compte (email + mot de passe), en cochant « Auto confirm user ».
4. **Authentication → Sign In / Providers** : désactivez **Allow new users to sign up**, pour que personne d'autre ne puisse créer de compte.
5. Bouton **Connect** du projet (ou **Settings → API Keys**) : notez l'**URL du projet** et la **clé publishable** (`sb_publishable_…`). Jamais la clé secrète.

#### 2. Configuration

Dans [`config.js`](config.js), remplacez `url` et `publishableKey` par vos valeurs, puis commitez.
La clé *publishable* peut être publique : c'est prévu par Supabase, et les règles RLS empêchent tout accès sans votre mot de passe.

#### 3. GitHub Pages

Dépôt → **Settings → Pages** → Source : *Deploy from a branch*, branche `main`, dossier `/ (root)`.
La page est ensuite disponible à `https://<votre-compte>.github.io/<nom-du-depot>/`.

### Utilisation

1. Connectez-vous.
2. Ajoutez les participants (ou collez une liste « Prénom, numéro »). Les numéros en 0 reçoivent l'indicatif choisi (+32 par défaut).
3. Liez les couples, choisissez l'année, le budget, la date, éventuellement un lien de GIF.
4. Lancez le tirage, puis cliquez sur **WhatsApp** pour chaque personne et envoyez.

Gardez la même orthographe des prénoms d'une année à l'autre : c'est elle qui sert à éviter les répétitions.

### Données et confidentialité

- **Aucune donnée dans ce dépôt.** Les numéros de téléphone et l'historique sont uniquement dans votre base Supabase, protégée par votre compte. Ne commitez jamais d'export de données.
- Les noms tirés sont **brouillés** dans la base (illisibles d'un coup d'œil) pour préserver la surprise de l'organisatrice. C'est un brouillage, pas un chiffrement fort.
- Une copie est aussi gardée dans le navigateur, effacée à la déconnexion.
- Sans `config.js` rempli, la page fonctionne en **mode local** (stockage navigateur uniquement).
