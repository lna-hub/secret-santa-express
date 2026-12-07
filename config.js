// EN: Supabase settings: the project's "Connect" button, or Settings > API Keys.
//     The publishable key (sb_publishable_...) is public by design: data is protected
//     by the RLS rules in supabase/schema.sql and by your password.
//     NEVER put the secret key (sb_secret_...) here.
//     Until these values are filled in, the page runs in local mode.
//
// FR : Paramètres Supabase : bouton « Connect » du projet, ou Settings > API Keys.
//      La clé publishable (sb_publishable_...) est publique par conception : les données
//      sont protégées par les règles RLS de supabase/schema.sql et par votre mot de passe.
//      Ne mettez JAMAIS ici la clé secrète (sb_secret_...).
//      Tant que ces valeurs ne sont pas remplies, la page fonctionne en mode local.
window.SANTA_CONFIG = {
  url: "https://dkgsdkrwosdysvmpkeae.supabase.co",       // your project URL / l'URL de votre projet
  publishableKey: "sb_publishable_ySc72QS9tLFr-tY212mydw_19J1b_cL"        // your publishable key / votre clé publishable
};
