// Cozinha do Ave — configuração do Firebase (projeto "programa-leitoes").
// Estes valores não são secretos; a segurança está nas regras do Firestore.
window.FIREBASE_CONFIG = {
  apiKey: "AIzaSyCSSG-ugzeUUWiMg3vAAqxNJKmfzjQkOYY",
  authDomain: "programa-leitoes.firebaseapp.com",
  projectId: "programa-leitoes",
  storageBucket: "programa-leitoes.firebasestorage.app",
  messagingSenderId: "184965734696",
  appId: "1:184965734696:web:6009a8d29596b91032f01d"
};

// Login só com o nome: quem escrever "candida" entra como cozinhadoave+candida@gmail.com.
// O dono pode escrever "cozinhadoave" ou o email completo.
window.LOGIN_BASE = "cozinhadoave@gmail.com";
