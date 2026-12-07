<p align="center">
  <a href="https://balnana.com">
    <img src="assets/promo/key-visual-en.png" width="820" alt="Balnana: Split it. Settle it. Log who paid for what on trips, in shared flats, at dinners. Balnana works out the fewest payments to settle up.">
  </a>
</p>

<h1 align="center">Balnana</h1>

<p align="center">
  <strong>Split group expenses. Settle up with fewer payments.</strong><br>
  Free and open source. Use the official server, or run your own.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-3DDC84?logo=android&logoColor=white" alt="Android">
  <img src="https://img.shields.io/badge/Web-4285F4?logo=googlechrome&logoColor=white" alt="Web">
  <img src="https://img.shields.io/badge/Self--hosted-Docker-2496ED?logo=docker&logoColor=white" alt="Self-hosted with Docker">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-AGPL--3.0-E8A800" alt="AGPL-3.0"></a>
</p>

<p align="center">
  <a href="https://app.balnana.com"><img src="https://img.shields.io/badge/Open%20the%20app-app.balnana.com-E8A800?style=for-the-badge" alt="Open the app at app.balnana.com"></a>
  <a href="https://balnana.com"><img src="https://img.shields.io/badge/Website-balnana.com-3A2C08?style=for-the-badge" alt="Website: balnana.com"></a>
  <a href="https://balnana.com/docs/"><img src="https://img.shields.io/badge/Docs-balnana.com%2Fdocs-3A2C08?style=for-the-badge" alt="Documentation"></a>
</p>

<p align="center">
  <a href="https://play.google.com/store/apps/details?id=com.balnana.app"><img src="assets/readme/google-play-en.png" height="80" alt="Get it on Google Play"></a>
</p>

<p align="center">
  <a href="#watch-the-video">Video</a> ·
  <a href="#a-weekend-in-kyoto">Screenshots</a> ·
  <a href="#features">Features</a> ·
  <a href="#get-started">Get started</a> ·
  <a href="#development">Development</a> ·
  <a href="#license">License</a>
</p>

---

Trips, flatmates, nights out: someone always pays, and someone always has to
work out who owes what. **Balnana does the maths.** Share a private link with
your group, add expenses as they happen, and Balnana tells everyone where they
stand and the few payments that settle it all.

No ads, no tracking, and the source is open for anyone to read.

Found a bug? [Open an issue](https://github.com/willie6666/balnana/issues).

## Watch the video

<table>
  <tr>
    <td width="50%" align="center">
      <a href="https://youtu.be/Qn3hQ1eWXco"><img src="assets/readme/video-en.jpg" alt="Watch the Balnana promo in English on YouTube"></a>
      <br><sub><b>▶ English</b> · 40 s</sub>
    </td>
    <td width="50%" align="center">
      <a href="https://youtu.be/gkhmNuHG7_M"><img src="assets/readme/video-zh.jpg" alt="在 YouTube 觀看 Balnana 中文宣傳片"></a>
      <br><sub><b>▶ 繁體中文</b> · 40 秒</sub>
    </td>
  </tr>
</table>

## A weekend in Kyoto

Four friends, three days and ¥130,750 in shared costs, from the guesthouse to
a kimono rental booked in dollars. Here is how that looks in Balnana.

<table>
  <tr>
    <td width="33%"><img src="fastlane/metadata/android/en-US/images/phoneScreenshots/1.png" alt="Split it. Settle it. Alex is owed ¥35,112, and three suggested payments settle the group"></td>
    <td width="33%"><img src="fastlane/metadata/android/en-US/images/phoneScreenshots/2.png" alt="Fair shares, your way. A ¥7,200 lunch split by shares between four friends"></td>
    <td width="33%"><img src="fastlane/metadata/android/en-US/images/phoneScreenshots/3.png" alt="Every expense, in one place. The Kyoto expense list with places, times and who paid"></td>
  </tr>
  <tr>
    <td width="33%"><img src="fastlane/metadata/android/en-US/images/phoneScreenshots/4.png" alt="Any currency, one balance. A $48.00 kimono rental converted to ¥7,350"></td>
    <td width="33%"><img src="fastlane/metadata/android/en-US/images/phoneScreenshots/5.png" alt="See where it went. ¥130,750 spent across 13 expenses, broken down by category"></td>
    <td width="33%"><img src="fastlane/metadata/android/en-US/images/phoneScreenshots/6.png" alt="Share a link, split together. Friends join the group with a link or QR code"></td>
  </tr>
</table>

<sub>Screenshots from the Android emulator, with made-up demo data.</sub>

## Features

### ⚖️ Split it your way

- **Equally, by exact amounts or by shares**, with several payers on one
  expense when two people put their cards down.
- **Refunds and income** count as well as spending.
- **Recurring expenses** such as rent or subscriptions add themselves on
  schedule.
- **Places and receipts**: pin where an expense happened on a map and attach a
  photo of the receipt.

### 🤝 Settle up with fewer payments

- Balnana suggests **at most one payment fewer than the number of people who
  owe or are owed**, and the same balances always give the same suggestions.
- Record a suggested payment straight from the list once the money has
  changed hands, and the balances update for everyone.

### ✈️ Built for travel

- **Enter an expense in the currency it was paid in.** Type the rate, or what
  it came to on your card statement. Balances stay in the group's currency.
- **Exact money**: amounts are kept in the currency's smallest unit, never as
  floating point, so totals always add up.
- **Works on a bad connection**: saved groups and expenses still open while
  the server is out of reach.

### 🔗 Easy to share

- **Link mode**: a group's private link, or its QR code, is all anyone needs.
  No sign-up.
- **Accounts mode**: sign in with a password, Google or any number of OpenID
  Connect providers.
- **Live updates**: open groups refresh as others add expenses, and phones get
  push notifications over UnifiedPush. On the FOSS build, install a
  UnifiedPush distributor such as ntfy to receive push notifications.

### 📊 Know where the money went

- Spending **by category, by member and by month**.
- **Export to CSV**, and **import from Settle Up** with the balances intact.

### 🏠 Yours to run

- One Docker Compose file, a PostgreSQL database and a web page for
  administering the server.
- Optional plans, if you run a server for others: limits on what it stores,
  with Ko-fi, PayPal, Google Play or App Store payments. Off by default.
- A Material 3 app with light and dark themes and, if you like, your
  wallpaper's colors.

## Get started

### Use the official server

Open **[app.balnana.com](https://app.balnana.com)** in your browser, create a
group and share its link. That's it. The Android and iOS apps can connect
to the same server.

### Run your own

You need Docker with the Compose plugin.

```bash
cp .env.example .env
# Edit .env: set POSTGRES_PASSWORD at least.
docker compose up -d --build
```

Open `http://localhost:8080`. On first setup, `/admin` asks for a password
and a setup code. Get the code with `docker compose logs balnana`. Every
setting is listed in [.env.example](.env.example), and the
[documentation](https://balnana.com/docs/) covers running a server.

## Built with

| Part   | Stack                                                    |
|--------|----------------------------------------------------------|
| Server | Go, backed by PostgreSQL (`server/`)                     |
| App    | Flutter, for Android, iOS and the web (`app/`)           |
| API    | One OpenAPI contract between them (`api/openapi.yaml`)   |

## Development

### What you need

- Go, at the version in [`server/go.mod`](server/go.mod)
- Flutter 3.47.8, the version CI uses
- PostgreSQL 18
- [oapi-codegen](https://github.com/oapi-codegen/oapi-codegen) v2.5.1, only
  if you change the API

### Run it locally

Start a database. Docker is the quickest way:

```bash
docker run -d --name balnana-db -p 5432:5432 \
  -e POSTGRES_USER=balnana -e POSTGRES_PASSWORD=balnana postgres:18-alpine
export DATABASE_URL='postgres://balnana:balnana@localhost:5432/balnana?sslmode=disable'
```

Run the server. It applies database migrations on start and listens on
`:8080`:

```bash
cd server
go run ./cmd/balnana
```

Run the app in another terminal:

```bash
cd app
flutter pub get
flutter run -d chrome --dart-define=BALNANA_SERVER_URL=http://localhost:8080
```

On the Android emulator, enter `http://10.0.2.2:8080` as the server address.
That's how the emulator reaches your computer.

### Checks

CI runs these on every push and pull request. See the
[CI workflow](.github/workflows/ci.yml) for the exact steps.

```bash
# server/, with DATABASE_URL set
gofmt -l .            # should print nothing
go vet ./...
REQUIRE_DB=1 go test -race ./...

# app/
flutter gen-l10n
dart analyze --fatal-infos .
flutter test
```

Without `REQUIRE_DB=1`, Go tests that need a database skip silently when it
can't be reached. The test role needs permission to create and drop
databases, because each test uses its own temporary one.

On Linux x64, CI also runs `python3 ../.github/scripts/prepare_sqlite.py .`
from `app/` after `flutter pub get`. It downloads the SQLite library the app
tests use.

### Generated code

| After editing                      | Run                                         |
|------------------------------------|---------------------------------------------|
| `api/openapi.yaml`                 | `go generate ./internal/api` in `server/`   |
| `app/lib/l10n/*.arb`               | `flutter gen-l10n` in `app/`                |
| a `push*` message in the `.arb` files | `dart run tool/push_strings.dart` in `app/` |

The last one updates the notification text the web app uses.
`test/push_strings_test.dart` fails while it is out of date.

### Android flavors

| Flavor | For | External payment links |
|--------|-----|------------------------|
| `foss` (default) | Builds outside Google Play | Shown when the server has PayPal or Ko-fi set up |
| `play` | Google Play | Always hidden; uses Google Play billing |

```bash
flutter build apk --release --flavor foss
flutter build apk --release --flavor play
```

Add `--dart-define=BALNANA_EXTERNAL_PAYMENTS=false` to hide the payment links
in a `foss` build. Before a Play release, check that the `play` flavor keeps
them hidden:

```bash
flutter test --flavor play \
  --dart-define=BALNANA_EXTERNAL_PAYMENTS=true \
  --dart-define=BALNANA_TEST_EXTERNAL_PAYMENTS=false \
  --plain-name "external payment links match the expected build policy" \
  test/plan_test.dart
```

### iOS

You need Xcode with an iOS Simulator runtime. The app targets iOS 15 and
later and uses Swift Package Manager. Run these from `app/`:

```bash
flutter pub get
xcrun simctl list devices available
xcrun simctl boot <simulator-id>
flutter run -d <simulator-id>
```

If the active developer directory points at the Command Line Tools, switch
it to Xcode with
`sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`.
To see the simulator screen in Xcode 27, open **Xcode > Open Developer
Tool > Device Hub**.

Enter your server address on first launch. The simulator can reach a server
on the same Mac at `http://127.0.0.1:8080`. On a real iPhone, use your Mac's
LAN address or an HTTPS server.

To run on a real iPhone, run `flutter build ios --config-only --no-codesign`
from `app/`, open `app/ios/Runner.xcworkspace`, pick a signing team for
Runner, and run the `foss` scheme. Push notifications and home screen
widgets are Android only.

## License

Balnana is free software, licensed under the
[GNU Affero General Public License v3.0](LICENSE) (`AGPL-3.0-only`).

You may run, study, change and share it. If you run a modified version as a
service that others use over a network, you must offer those users the source
code of your version under the same license.

---

<p align="center">
  <a href="https://balnana.com">Website</a> ·
  <a href="https://app.balnana.com">App</a> ·
  <a href="https://balnana.com/docs/">Docs</a>
</p>
