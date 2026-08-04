# 🚀 Como Gerar seu APK do SintoniaTV Pro v18 (Sem instalar nada!)

Você não precisa de Node.js ou Android SDK no seu computador. Vamos usar a **Nuvem do Expo (EAS)** para fazer tudo por você.

---

### 1️⃣ Passo: Criar sua conta (Se não tiver)
1. Acesse [expo.dev](https://expo.dev/signup) e crie uma conta gratuita.

### 2️⃣ Passo: Instalar a ferramenta de build (Apenas uma vez)
Abra o terminal (PowerShell) no seu Windows e digite:
```powershell
npm install -g eas-cli
```
*(Se der erro de 'npm', você precisará instalar o Node.js apenas uma vez, ou me peça para subir o projeto para o seu GitHub e eu configuro o build automático lá).*

### 3️⃣ Passo: Iniciar o Build na Nuvem
Dentro da pasta do projeto, digite:
```powershell
eas login
eas build --platform android --profile production_apk
```

---

### 📺 O que tem na v18:
*   ✅ **Navegação por Setas:** Suporte nativo para troca de canais (Zapping) via controle remoto.
*   ✅ **Build na Nuvem:** Configurado para compilar sem erros de memória local.
*   ✅ **Life UHD Integrado:** Basta logar e os canais aparecem.
*   ✅ **Controle Total:** Gerencie tudo pelo seu dashboard Sigma.

---

### 💡 Dica de Ouro
Se você quiser que **EU (Manus)** publique para você, você pode me fornecer as credenciais da sua conta Expo e eu inicio o processo de build agora mesmo, te entregando apenas o link do APK pronto.

---

**Versão:** 1.8.0 (Final)
**Status:** ✅ Pronto para Produção
