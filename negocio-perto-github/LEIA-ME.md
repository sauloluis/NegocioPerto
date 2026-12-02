# Negócio Perto no GitHub

Pastas `firebase/` e `supabase/`: use só UMA delas. Cada `index.html` pede imagens em `img/` (pasta ao lado das duas).

## Opção A: Firebase
1. console.firebase.google.com > criar projeto > adicionar app Web > copie o `firebaseConfig` e cole no fim de `firebase/index.html` (no lugar de COLE_AQUI).
2. Build > Authentication > ative "E-mail/senha" e crie um usuário para cada dono.
3. Build > Firestore Database > criar banco > aba Regras > cole `firebase/firestore.rules` (com os e-mails reais) > Publicar.
4. Authentication > Configurações > Domínios autorizados: adicione `seuusuario.github.io`.

## Opção B: Supabase
1. supabase.com > novo projeto > Settings > API: copie a Project URL e a anon key para `supabase/index.html`.
2. Authentication > Users: crie um usuário para cada dono (desmarque o cadastro público em Providers > Email).
3. SQL Editor: rode `supabase/supabase.sql` (com os e-mails reais).

## Publicar
Suba as pastas no GitHub (repositório novo) > Settings > Pages > Branch main > pasta raiz. O site fica em `seuusuario.github.io/repositorio/firebase/` (ou `/supabase/`).
Sem preencher a configuração, o site abre normalmente, mas sem atualização ao vivo.
A anon key e o firebaseConfig são públicos por natureza: a proteção está nas regras acima.
