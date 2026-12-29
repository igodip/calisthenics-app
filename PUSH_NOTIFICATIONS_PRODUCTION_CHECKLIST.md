# Notifiche push — procedura e checklist di produzione

Questa procedura serve a rendere verificabile l'intero flusso delle notifiche
push di CaliSync:

1. l'app ottiene un token Firebase Cloud Messaging (FCM);
2. il token viene associato all'utente autenticato in Supabase;
3. un evento applicativo richiama la Edge Function;
4. la funzione identifica i destinatari autorizzati e invia il messaggio a FCM;
5. apertura e routing della notifica funzionano nell'app;
6. tentativi ed esiti degli invii sono osservabili.

Non inserire mai service account, chiavi private, token FCM o service-role key
nel repository, nei log CI o negli argomenti visibili dei comandi.

## Stato rilevato il 17 dicembre 2026, aggiornato il 29 dicembre 2026

- [x] Firebase Messaging è presente nelle dipendenze Flutter.
- [x] Android usa il package `com.idipaolo.calisync`.
- [x] `android/app/google-services.json` è presente e riferito allo stesso package.
- [x] Android dichiara il permesso `POST_NOTIFICATIONS`.
- [x] La migrazione `20260825223000_add_push_device_tokens.sql` è applicata.
- [x] La Edge Function `send-push-notification` è attiva in produzione, versione 5.
- [x] Il secret Supabase `FIREBASE_SERVICE_ACCOUNT_JSON` è presente.
- [x] Il database contiene un token Android associato a un utente.
- [x] I cinque secret Firebase sono presenti su GitHub Actions.
- [x] Le build automatiche Android e iOS passano i `--dart-define` Firebase.
- [x] iOS contiene `GoogleService-Info.plist`, Push Notifications e Background
      Modes > Remote notifications.
- [x] Il profilo di provisioning iOS `Calisync` contiene `aps-environment =
      production` ed è salvato nel secret `IOS_MOBILE_PROVISION`.
- [ ] Il token Android non risulta aggiornato dopo il 20 settembre 2026.
- [ ] Non risultano dispositivi iOS registrati.
- [ ] Non è ancora stata verificata una build firmata dalla pipeline su
      dispositivo fisico.
- [ ] Non esiste una cronologia persistente di tentativi/esiti delle notifiche.
- [ ] Non esiste ancora un test end-to-end automatico dell'invio push.

## 1. Preparazione Firebase

### Progetto e applicazioni

- [x] Confermare che il progetto Firebase sia quello indicato da
      `android/app/google-services.json` (`calisync-59b75`).
- [x] Confermare l'app Android con package `com.idipaolo.calisync`.
- [x] Creare o confermare l'app iOS con bundle ID `com.idipaolo.calisync`.
- [ ] Abilitare Firebase Cloud Messaging per entrambe le app.
- [ ] Verificare che la Firebase Cloud Messaging API HTTP v1 sia abilitata.
- [ ] Conservare il service account esclusivamente come secret della Edge
      Function Supabase.

### Valori pubblici richiesti dal client

Il client attuale usa questi valori compilati tramite `--dart-define`:

- `FIREBASE_ANDROID_API_KEY` (chiave dell'app Android in
  `google-services.json`)
- `FIREBASE_IOS_API_KEY` (chiave dell'app iOS in `GoogleService-Info.plist`)
- `FIREBASE_PROJECT_ID`
- `FIREBASE_MESSAGING_SENDER_ID`
- `FIREBASE_ANDROID_APP_ID`
- `FIREBASE_IOS_APP_ID`

- [x] Salvare i sei valori nelle GitHub Actions Secrets o Variables.
- [x] Verificare che gli App ID appartengano al medesimo progetto Firebase del
      service account usato dalla Edge Function.
- [x] Non confondere `FIREBASE_ANDROID_APP_ID` con il package name.
- [x] Non confondere `FIREBASE_MESSAGING_SENDER_ID` con il project ID.
- [x] Usare chiavi API distinte per Android e iOS: una chiave iOS in una build
      Android può impedire la registrazione del token FCM.

## 2. Build Android

La build deve passare esplicitamente la configurazione usata da
`lib/notifications/firebase_config.dart`:

```yaml
- name: Build app bundle
  run: |
    flutter build appbundle --release \
      --build-name=${{ steps.version.outputs.base_version }} \
      --build-number=${{ github.run_number }} \
      --dart-define=FIREBASE_ANDROID_API_KEY=${{ secrets.FIREBASE_ANDROID_API_KEY }} \
      --dart-define=FIREBASE_PROJECT_ID=${{ secrets.FIREBASE_PROJECT_ID }} \
      --dart-define=FIREBASE_MESSAGING_SENDER_ID=${{ secrets.FIREBASE_MESSAGING_SENDER_ID }} \
      --dart-define=FIREBASE_ANDROID_APP_ID=${{ secrets.FIREBASE_ANDROID_APP_ID }}
```

- [x] Aggiornare `.github/workflows/test-and-build.yml` con i quattro valori
      Android.
- [x] Verificare che il plugin Gradle `com.google.gms.google-services` rimanga
      abilitato.
- [x] Verificare che `google-services.json` appartenga all'ambiente di
      produzione desiderato.
- [ ] Installare una build generata dalla stessa pipeline destinata al Play
      Store, non soltanto una build locale.
- [ ] Al primo avvio autenticato accettare il permesso notifiche.
- [ ] Verificare che `push_device_tokens.updated_at` venga aggiornato.
- [ ] Verificare la ricezione con app in foreground, background e terminata.
- [ ] (Consigliato) Definire un canale di notifica Android e un'icona
      monocromatica nel manifest.

Per una prova locale usare gli stessi valori senza salvarli nella shell
history o in file versionati:

```sh
flutter run \
  --dart-define=FIREBASE_ANDROID_API_KEY=... \
  --dart-define=FIREBASE_PROJECT_ID=... \
  --dart-define=FIREBASE_MESSAGING_SENDER_ID=... \
  --dart-define=FIREBASE_ANDROID_APP_ID=...
```

## 3. Build iOS

- [x] Scaricare `GoogleService-Info.plist` dall'app iOS corretta in Firebase.
- [x] Aggiungerlo a `ios/Runner` e al target Runner in Xcode.
- [x] Abilitare la capability **Push Notifications**.
- [x] Abilitare **Background Modes > Remote notifications**.
- [x] Verificare che l'entitlement `aps-environment` sia incluso nel profilo di
      provisioning usato dalla pipeline.
- [ ] Caricare in Firebase una APNs Authentication Key valida per il team Apple.
- [x] Aggiungere alla build IPA tutti i `--dart-define` comuni e
      `FIREBASE_IOS_APP_ID`.
- [x] Confermare che il profilo di provisioning appartenga allo stesso bundle
      ID dell'app Firebase.
- [ ] Provare su un dispositivo fisico; il simulatore non sostituisce il test
      APNs di produzione.
- [ ] Verificare che venga creata una riga con `platform = 'ios'`.

Esempio per la pipeline iOS:

```yaml
flutter build ipa --release \
  --export-options-plist=ios/ExportOptions.plist \
  --no-codesign \
  --build-name=${{ steps.version.outputs.base_version }} \
  --build-number=${{ github.run_number }} \
  --dart-define=FIREBASE_IOS_API_KEY=${{ secrets.FIREBASE_IOS_API_KEY }} \
  --dart-define=FIREBASE_PROJECT_ID=${{ secrets.FIREBASE_PROJECT_ID }} \
  --dart-define=FIREBASE_MESSAGING_SENDER_ID=${{ secrets.FIREBASE_MESSAGING_SENDER_ID }} \
  --dart-define=FIREBASE_IOS_APP_ID=${{ secrets.FIREBASE_IOS_APP_ID }}
```

## 4. Supabase

### Database e token

- [x] La tabella `public.push_device_tokens` usa RLS.
- [x] I client non possono leggere direttamente i token.
- [x] La registrazione passa dalla RPC `register_push_token`.
- [x] La rimozione passa dalla RPC `unregister_push_token`.
- [ ] Controllare che ogni utente di test abbia almeno un token recente.
- [ ] Verificare che un refresh FCM aggiorni la riga esistente senza duplicati.
- [ ] Verificare che il logout rimuova il token del dispositivo corrente.
- [ ] Verificare il comportamento con due dispositivi dello stesso utente.
- [ ] Verificare la riassegnazione sicura di un token dopo reinstallazione/login.

Controllo aggregato da eseguire nel SQL Editor Supabase, senza mostrare i token:

```sql
select
  platform,
  count(*) as registered_devices,
  count(distinct user_id) as registered_users,
  min(created_at) as first_registration,
  max(updated_at) as latest_refresh
from public.push_device_tokens
group by platform
order by platform;
```

### Edge Function

- [x] `send-push-notification` verifica la sessione del chiamante.
- [x] La funzione controlla la relazione trainer/allievo prima dell'invio.
- [x] I token non validi vengono rimossi quando FCM risponde `UNREGISTERED`.
- [ ] Confrontare la funzione locale con la versione deployata prima del rilascio.
- [ ] Eseguire il deploy dopo ogni modifica verificata:

```sh
npx supabase@latest functions deploy send-push-notification
```

- [ ] Controllare che il secret sia presente, senza stamparne il valore:

```sh
npx supabase@latest secrets list
```

- [ ] Controllare i log della funzione durante un test end-to-end.
- [ ] Confermare che il `project_id` del service account coincida con quello
      Firebase usato dai client.

## 5. Eventi applicativi da provare

Per ogni evento verificare destinatario, testo, route e assenza di notifiche a
utenti non autorizzati.

- [ ] `trainee_feedback_created`: allievo → trainer assegnato.
- [ ] Completamento workout: allievo → trainer assegnato.
- [ ] `trainer_feedback_answered`: trainer → allievo.
- [ ] `trainer_plan_updated`: trainer → allievo.
- [ ] Importazione PDF completata: trainer → allievo.
- [ ] Modifica esercizio/piano: trainer → allievo.
- [ ] `trainer_coach_tip_updated`: trainer → allievo.
- [ ] `trainer_payment_updated`: trainer → allievo.
- [ ] Nessun invio quando non esiste un destinatario autorizzato.
- [ ] Nessun invio duplicato per lo stesso token.

## 6. Matrice di test manuale

Ripetere almeno i casi principali su Android e iOS.

| Stato app | Permesso | Risultato atteso | Verificato |
|---|---|---|---|
| Foreground | Concesso | Banner interno e route apribile | [ ] |
| Background | Concesso | Notifica di sistema; tap apre la sezione corretta | [ ] |
| Terminata | Concesso | Notifica di sistema; cold start con route corretta | [ ] |
| Qualsiasi | Negato | Nessun crash; app utilizzabile | [ ] |
| Dopo login | Concesso | Token associato all'utente corrente | [ ] |
| Dopo logout | Concesso | Token rimosso per l'utente precedente | [ ] |
| Dopo refresh token | Concesso | `updated_at` aggiornato, nessun duplicato | [ ] |
| Token FCM scaduto | Concesso | Token eliminato dopo risposta `UNREGISTERED` | [ ] |

Controlli aggiuntivi:

- [ ] Testare un account che sia contemporaneamente trainer e allievo.
- [ ] Testare un trainer con più allievi.
- [ ] Testare un allievo con più trainer assegnati.
- [ ] Testare caratteri accentati e testo lungo nel corpo della notifica.
- [ ] Verificare che nessun contenuto privato venga mostrato oltre il necessario
      nella schermata di blocco.
- [ ] Verificare che il tap non apra sezioni trainer a un utente non trainer.

## 7. Registrazione degli invii

Attualmente viene registrato il dispositivo, non la notifica inviata. Per avere
una verifica affidabile in produzione aggiungere una tabella di audit che non
contenga il token FCM in chiaro.

Campi minimi consigliati:

- `id`
- `event_type`
- `entity_id`
- `sender_id`
- `recipient_id`
- `platform`
- `status`: `attempted`, `sent`, `no_token`, `invalid_token`, `failed`
- `provider_message_id`, se disponibile
- `error_code`, senza credenziali o payload sensibili
- `created_at`

Checklist audit:

- [ ] Creare una migrazione dedicata.
- [ ] Abilitare e forzare RLS.
- [ ] Consentire la lettura soltanto agli amministratori autorizzati.
- [ ] Scrivere l'esito nella Edge Function per ogni destinatario/dispositivo.
- [ ] Non salvare token FCM, Authorization header o service account.
- [ ] Definire una retention limitata, ad esempio 30–90 giorni.
- [ ] Distinguere “accettata da FCM” da “consegnata al dispositivo”: una risposta
      HTTP positiva di FCM non dimostra l'apertura o la lettura.
- [ ] Aggiungere una vista aggregata per tasso di successo, errori e dispositivi
      senza token.

## 8. Test automatici consigliati

- [ ] Testare `FirebaseConfig.isConfigured` con valori completi e mancanti.
- [ ] Testare che il servizio non parta su piattaforme non supportate.
- [ ] Testare registrazione, refresh e rimozione token con adapter mock.
- [ ] Testare tutti i mapping `route` → sezione dell'app.
- [ ] Testare recipient resolution della Edge Function con utenti autorizzati e
      non autorizzati.
- [ ] Testare risposte `No recipients`, `No registered devices`, successo FCM e
      token `UNREGISTERED`.
- [ ] Aggiungere un controllo CI che fallisca se una release viene costruita
      senza la configurazione Firebase richiesta.
- [ ] Eseguire un test end-to-end controllato su progetto/stage Firebase prima
      della promozione in produzione.

## 9. Procedura di rilascio

- [ ] Completare configurazione Android e iOS.
- [x] Aggiornare la pipeline con i `--dart-define`.
- [ ] Applicare eventuali nuove migrazioni Supabase.
- [ ] Deployare la Edge Function verificata.
- [ ] Eseguire test automatici e analisi Flutter.
- [ ] Generare build firmate dalla pipeline.
- [ ] Installare le build candidate su dispositivi fisici.
- [ ] Effettuare almeno un invio trainer → allievo e uno allievo → trainer.
- [ ] Verificare foreground, background e app terminata.
- [ ] Verificare token e audit sul database senza leggere il token in chiaro.
- [ ] Pubblicare inizialmente su track interna/alpha.
- [ ] Monitorare errori e token invalidi prima del rollout completo.

## Definition of done

Le notifiche push possono essere considerate operative quando:

- [ ] Android e iOS registrano token recenti dalle build generate in CI.
- [ ] Tutti gli eventi previsti raggiungono esclusivamente i destinatari
      autorizzati.
- [ ] Il tap apre la sezione corretta in tutti gli stati dell'app.
- [ ] Logout, cambio account, reinstallazione e refresh token non lasciano
      associazioni errate.
- [ ] Gli invii hanno un audit consultabile senza dati sensibili.
- [ ] Esiste un test end-to-end ripetibile e documentato.
- [ ] La release non può essere prodotta senza configurazione Firebase valida.
