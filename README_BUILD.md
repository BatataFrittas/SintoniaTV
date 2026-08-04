# 🎬 SintoniaTV Pro v16 - Guia de Build e Publicação

## 📦 Arquivos Fornecidos

1. **sintonia-tv-pro-v16-melhorado.zip** (291 KB)
   - Projeto completo com todas as melhorias
   - Pronto para compilar APK
   - Sem node_modules (reduz tamanho)

2. **MELHORIAS_V16.md**
   - Documentação completa das melhorias
   - Exemplos de uso da API Xtream
   - Arquitetura técnica

3. **README_BUILD.md** (este arquivo)
   - Guia passo-a-passo para build

---

## 🚀 Passo 1: Preparar o Ambiente

### Requisitos
- Node.js 18+ ou 22+
- pnpm (ou npm/yarn)
- EAS CLI (para build na nuvem)
- Android SDK (para build local)

### Instalar EAS CLI
```bash
npm install -g eas-cli
```

### Login no EAS
```bash
eas login
```

---

## 📂 Passo 2: Extrair e Preparar

```bash
# Extrair o ZIP
unzip sintonia-tv-pro-v16-melhorado.zip
cd sintonia-tv-pro

# Instalar dependências
pnpm install

# Verificar se tudo está OK
pnpm check
```

---

## 🔨 Passo 3: Compilar APK

### Opção A: Build Local (Recomendado para Testes)

Requer Android SDK instalado.

```bash
pnpm android
```

O APK será gerado em:
```
android/app/build/outputs/apk/release/app-release.apk
```

### Opção B: Build com EAS (Recomendado para Distribuição)

Não requer Android SDK instalado. Compila na nuvem do Expo.

```bash
eas build --platform android --profile production_apk
```

Resultado:
- APK gerado na nuvem
- Download automático
- Pronto para publicar

### Opção C: Build Manual

```bash
# Gerar build
pnpm build

# Compilar com Gradle
cd android
./gradlew assembleRelease
cd ..
```

---

## 📱 Passo 4: Testar o APK

### No Emulador
```bash
# Listar emuladores
emulator -list-avds

# Iniciar emulador
emulator -avd <nome_emulador>

# Instalar APK
adb install app-release.apk
```

### No Dispositivo Físico
```bash
# Conectar via USB
adb devices

# Instalar APK
adb install app-release.apk
```

---

## 🌐 Passo 5: Publicar na Play Store

### 1. Criar Conta de Desenvolvedor
- Acesse: https://play.google.com/console
- Pague taxa de $25
- Crie novo app

### 2. Preparar Assinatura

```bash
# Gerar chave de assinatura (primeira vez)
keytool -genkey -v -keystore ~/sintonia-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias sintonia-key

# Configurar em app.json
# (Ver seção de configuração abaixo)
```

### 3. Compilar Bundle para Play Store

```bash
eas build --platform android --profile production
```

Isso gera um `.aab` (Android App Bundle) otimizado para Play Store.

### 4. Upload na Play Store

1. Acesse Google Play Console
2. Vá para "Versão de produção"
3. Clique em "Criar nova versão"
4. Upload do arquivo `.aab`
5. Preencha informações:
   - Título
   - Descrição
   - Screenshots
   - Categoria
   - Classificação de conteúdo
6. Revise e publique

---

## ⚙️ Configuração de Assinatura (app.json)

```json
{
  "expo": {
    "plugins": [
      [
        "@react-native-firebase/app",
        {
          "nativeModulesFix": true
        }
      ]
    ],
    "android": {
      "package": "com.app.sintoniatvpro",
      "versionCode": 16,
      "permissions": [
        "INTERNET",
        "ACCESS_NETWORK_STATE"
      ],
      "useNextNotificationApi": true
    }
  }
}
```

---

## 🔑 Configuração de Credenciais

### Variáveis de Ambiente

```bash
# .env.local
EXPO_PUBLIC_API_URL=https://seu-servidor.com
EXPO_PUBLIC_APP_NAME=SintoniaTV Pro
```

### Credenciais Xtream (Usuário Final)

O usuário insere no app:
- DNS: `http://lifeuhd.sigma.vin:8080`
- Usuário: `seu_usuario`
- Senha: `sua_senha`

---

## 📊 Versioning

### Atualizar Versão

```json
// app.json
{
  "expo": {
    "version": "1.6.0",
    "android": {
      "versionCode": 16
    }
  }
}
```

### Incrementar Versão
- Patch: 1.6.0 → 1.6.1 (bug fixes)
- Minor: 1.6.0 → 1.7.0 (novas features)
- Major: 1.6.0 → 2.0.0 (breaking changes)

---

## 🐛 Troubleshooting

### Erro: "Android SDK not found"
```bash
# Instalar Android SDK
sudo apt-get install android-sdk

# Ou usar EAS (não requer SDK local)
eas build --platform android
```

### Erro: "Gradle build failed"
```bash
# Limpar cache
cd android
./gradlew clean
cd ..

# Tentar novamente
pnpm android
```

### Erro: "Insufficient permissions"
```bash
# Dar permissões ao arquivo
chmod +x android/gradlew
```

### App não carrega canais Xtream
1. Verifique DNS (ex: `http://lifeuhd.sigma.vin:8080`)
2. Verifique usuário e senha
3. Verifique conexão de internet
4. Tente reconectar

---

## 📈 Monitoramento Pós-Publicação

### Google Play Console
- Visualizar downloads
- Avaliar reviews
- Monitorar crashes
- Verificar feedback

### Analytics (Opcional)
```bash
# Integrar Firebase Analytics
npm install @react-native-firebase/analytics
```

---

## 🔐 Segurança

### Checklist de Segurança
- ✅ Credenciais não hardcoded
- ✅ HTTPS habilitado
- ✅ Validação de entrada
- ✅ Sem dados sensíveis em logs
- ✅ Permissões mínimas necessárias

### Permissões Necessárias
```xml
<!-- AndroidManifest.xml -->
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
```

---

## 📝 Checklist Final

- [ ] Código testado localmente
- [ ] TypeScript sem erros
- [ ] Build compila sem erros
- [ ] APK instala em dispositivo
- [ ] Funcionalidades testadas
- [ ] Screenshots preparadas
- [ ] Descrição do app pronta
- [ ] Versão incrementada
- [ ] Assinatura configurada
- [ ] Pronto para publicar

---

## 📞 Suporte

Para dúvidas:
1. Verifique MELHORIAS_V16.md
2. Consulte documentação do Expo
3. Acesse fórum do React Native

---

## 📚 Recursos Úteis

- [Expo Documentation](https://docs.expo.dev)
- [React Native Docs](https://reactnative.dev)
- [Google Play Console](https://play.google.com/console)
- [EAS Build Docs](https://docs.expo.dev/build/introduction)

---

**Versão**: 1.6.0  
**Data**: 2026-08-03  
**Status**: ✅ PRONTO PARA PUBLICAÇÃO

