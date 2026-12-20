# Migração Laravel/MySQL → Firebase — estado actual

_Última actualização: 2026-12-20 (sessão 2)_ · Branch: `feat/firebase-backend` (**sem commits**: tudo está no working tree)

Plano original: `~/.claude/plans/o-proejecto-tem-sei-pure-charm-of-50ff95a5-4b73-4831-a3df-b43ee77db1b6.md`
Contrato do backend: [`docs/firebase-backend.md`](firebase-backend.md)

## Decisões tomadas
- **Backend:** só Firebase (Auth + Firestore + Cloud Functions + Storage + Hosting). O `transcriptweb` (Laravel) e o `transcript_admin` ficam intocados e deixam de ser usados.
- **Gestão (admin):** passa para o próprio `transcriptapp`, em Flutter Web, na rota `/admin`.
- **Lógica de servidor:** Cloud Functions em TypeScript (plano Blaze); a correcção dos testes é feita no servidor.
- **Login do aluno:** telefone + palavra-passe, através de um email sintético `<dígitos>@phone.transcript.ao`. Professores e admins entram com email real.
- **Dados:** começar do zero, sem migrar o MySQL; há um seed de exemplo.
- **Papéis:** lidos de `users/{uid}.role` nas regras, sem custom claims. A chave de correcção fica no doc da pergunta (só staff lê).
- **Exames que não contam para a média:** os IDs 3 e 5 fixos no Laravel passaram a ser o campo `excludeFromAverage`.

## ✅ Concluído

### 1. Projecto Firebase
- Projecto **`transcript-app-gv`** criado, com as apps Android, iOS e Web registadas.
- Gerados `lib/firebase_options.dart`, `android/app/google-services.json`, `firebase.json` e `.firebaserc`.

### 2. Backend (testado)
- **Regras e índices:** `firestore.rules`, `storage.rules` e `firestore.indexes.json`.
- **Functions:** `functions/src/index.ts` (callables e triggers) e `functions/src/scoring.ts` (lógica pura).
  - **Callables:** `startTest`, `submitTest`, `createUser`, `resetUserPassword`, `deleteUser`.
  - **Triggers:**
    - `onExamWritten`: cria os testes por aluno, sincroniza a cópia do exame e fecha os testes como `missing`.
    - `onUserCreated`: cria os testes dos exames abertos e as estatísticas do aluno novo.
    - `onTest`, `onAttendance` e `onDailypointWritten`: recalculam `stats`.
    - `onCourseWritten`: mantém o `courseCatalog`.
  - **Agendado:** `closeExpiredTests`, a cada 5 minutos.
- **Scripts:** `functions/scripts/seed.ts` e `functions/scripts/make-admin.ts`.
- **Testes:** 20 unitários (`npm --prefix functions test`) e 16 de regras (`npm --prefix functions run test:rules`). Todos passam.
- **E2E por REST nos emuladores:** todo o fluxo do aluno confirmado (chave não exposta, nota calculada, reenvio recusado, limite de tempo).
- **Revisão de segurança feita e correcções aplicadas:**
  - Correcção só visível com o exame `finished`.
  - Limite de tempo aplicado.
  - Só um exame `ongoing` pode ser iniciado.
  - Professores limitados aos seus cursos.
  - Contas inactivas perdem permissões.
  - Catálogo público de cursos.
  - Storage restrito.

### 3. App do aluno (Flutter) — migrada
- Dio, a API Laravel e `dart_openai` foram removidos. Todas as features (auth, testes, presenças, pontos diários, notificações) usam Firebase.
- Os IDs passaram a `String` e as datas usam um `TimestampConverter`.
- O router redirecciona pelo estado de autenticação: aluno vai para `/home`, staff para `/admin`.
- Verificação feita:
  - `flutter analyze` sem problemas.
  - 27 testes passam.
  - `flutter build web` e `flutter build apk --debug` compilam.
  - Testada nos emuladores com Chrome headless.
- Toolchain Android actualizado: AGP 8.11.1, Kotlin 2.3.0, Gradle 8.14, Java 17.
- `README.md` actualizado com setup, testes e deploy; chaves de serviço adicionadas ao `.gitignore`.

### 4. Painel admin (Flutter Web, `/admin`) — concluído e validado
- O código está em `lib/src/features/admin/`:
  - camada de dados com repositories e services
  - lógica para o dashboard, o ciclo de vida do exame e a construção das perguntas
  - 12 ecrãs, view models e widgets
- Rotas em `app_routes.dart`; `/admin/staff` só para admin. Os serviços estão registados em `dependency.dart`.
- Traduções `admin.*` presentes em en-US e pt-PT, com paridade total.
- Verificação:
  - `build_runner` corre sem erros.
  - `flutter analyze` sem problemas.
  - **64 testes Flutter** passam, 37 deles do admin.
  - `flutter build web` compila.
- **E2E no browser** (Chrome headless + playwright-core, emuladores + seed, 2026-12-20):
  - Professor:
    - entra e vê o dashboard, com a média final calculada correctamente;
    - cria uma aula e regista as presenças (Pedro ausente);
    - lança pontos diários (o valor 25 é rejeitado pela validação 0–20);
    - cria um exame e 3 perguntas (chaves B/C/D gravadas correctamente);
    - abre o exame (as perguntas ficam só de leitura);
    - vê os resultados de 2 alunos (13,3 e 20);
    - fecha o exame (o teste da Maria passa a `missing`);
    - as estatísticas e o dashboard são recalculados (média 12,3, confirmada à mão);
    - cria uma aluna via `createUser`;
    - envia uma notificação ao curso inteiro (4 documentos).
  - Depois do fecho, a correcção fica visível ao aluno (200).
  - Admin: cria um professor e um curso com esse professor; o `courseCatalog` é actualizado.
- Correcção posterior: as notificações automáticas `type: 'test'` passaram a ter o título traduzido na app (`notifications.newTest`).
- Notas do E2E:
  - **Em modo emulador na web aparece um 400 de `identitytoolkit.googleapis.com/accounts:lookup`.** O SDK Auth valida a sessão restaurada antes de se ligar ao emulador. É uma limitação do FlutterFire, só acontece em dev e não afecta nada.
  - **Exames sem rascunho:** ao criar um exame, ele fica logo `pending`. Os alunos vêem-no como "ainda não aberto" e os testes são criados de imediato, mesmo antes de haver perguntas. O botão "Abrir" exige pelo menos uma pergunta.

## ⏭️ Por fazer
1. Rever o diff e fazer **commit** e PR (`/commit`). São cerca de 160 ficheiros alterados no branch `feat/firebase-backend`.
2. ✅ Consola Firebase (2026-12-20): Firestore `(default)` em `europe-west1`, login Email/Password activo, plano Blaze, bucket do Storage em `US-EAST1` (nível gratuito; só avatares).
3. ✅ Deploy (2026-12-20): regras e índices do Firestore, regras do Storage, as 12 Functions (`europe-west1`, com política de limpeza de imagens) e o Hosting em https://transcript-app-gv.web.app.
   - ✅ Primeiro admin `admin@transcript.ao` criado (perfil `users/{uid}` escrito via MCP Firebase, 2026-12-20).
4. iOS: falta `ios/Runner/GoogleService-Info.plist`. O `firebase_options.dart` cobre o arranque, mas convém correr `flutterfire configure` num Mac se for preciso.
5. Testar a app num dispositivo ou emulador Android (até agora só foi compilada).

## Questões em aberto (decisões do utilizador)
- **Nota final pode passar de 20:** a regra do Laravel faz média dos testes + bónus dos pontos diários. Limitar a 20?
- **Registo de alunos sem aprovação:** a revisão de segurança sugeria que ficassem `pending` até um professor aprovar. Hoje ficam activos de imediato.
- **Aluno sem nenhuma presença registada leva −2** (regra do Laravel, mantida).
- `npm audit`: 9 avisos moderados que vêm do `firebase-admin`/`firebase-functions` (via `uuid`).

## Notas de ambiente
- **Emuladores exigem JDK 25+.** Foi descarregado temporariamente para a scratchpad da sessão, que pode desaparecer; instalar um JDK 25 no sistema e usar `JAVA_HOME`.
- **Arrancar o ambiente local:**
  1. `firebase emulators:start --only auth,firestore,functions,storage`
  2. `npm --prefix functions run seed`
  3. `flutter run --dart-define=USE_EMULATORS=true`
- **Contas do seed** (palavra-passe `transcript123`): `admin@transcript.ao`, `professor@transcript.ao`, alunos `923000001`–`923000003`.
- **Foto de perfil nos emuladores:** falha ao guardar porque o URL local não é `firebasestorage.googleapis.com`. Em produção deve funcionar.
- **Pendentes menores:**
  - Alguns textos PT-PT antigos dizem "Senha"; os novos usam "palavra-passe".
  - ✅ Limpeza (2026-12-20): removidos os widgets mortos (`SideBar`, `NoLoginScreen`, `ShimmerView`, `NotificationsView`, `Command`, `locale_list`), imagens sem uso (`tchissola/`, ícones sociais) e as dependências `mockito`, `shimmer_animation` e `share_plus`. As cópias locais de `transcriptweb`, `transcript_admin` e `transcript_design` foram apagadas; continuam no GitHub.
