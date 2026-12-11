# 0.2.16

## Web

### Remote help
- **On sAssist**: the conversation, the encrypted channel, screen sharing and voice now come from sAssist, Superroute's live help kit. The Help button, the panel, the unread count, the shared screen's window, the designer preview, the settings and the events stay as they were, and a page with today's snippet needs no change. A conversation open in a tab before the update goes on after a reload.
- **Screen sharing for every staff member**: the shared screen is sent in a format every staff member in the conversation can show (VP9, VP8 or H.264), also staff on an iPhone or iPad, and the choice follows as staff join and leave.
- **Declining a screen request**: the staff member is told that the visitor declined.
- **Hosting**: the encrypted channel's component is a file of its own, `sassist_core_bg.wasm`, served beside `swidget.js`. SuperRemote's browser library is no longer loaded; full control still goes through the SuperRemote app with a one-time code.

### All packages
- **Version**: every other package is released as 0.2.16 too, with nothing else changed since 0.2.15.

# 0.2.15

## Web

### Remote help
- **Your screen in its own window**: while the visitor shares a screen other than the page itself, the shared screen with the staff member's pointer and marks is shown in a window of its own beside the panel. Drag its bar to move it, drag its corner or use Larger / Smaller to size it, show it at the largest size, or hide it and show it again from the panel.

### All packages
- **Version**: every other package is released as 0.2.15 too, with nothing else changed since 0.2.12. Versions 0.2.13 and 0.2.14 are skipped.

# 0.2.12

## Web

### Remote help
- **Share the screen at any time**: the visitor can share the screen without waiting to be asked, and screen sharing stays available beside full control.
- **Full control joined**: once SuperRemote has joined with the code, the panel says so and offers a new code instead of the used link.
- **Panel layout**: with many messages, the conversation no longer runs under the message box and its buttons.

### All packages
- **Version**: every other package is released as 0.2.12 too, with nothing else changed since 0.2.11.

# 0.2.11

## Web

### Websites
- **Remote help**: a new widget type puts a Help button on a client's website. A visitor writes an optional name and a first message and is in a conversation with the client's staff: messages both ways, a typing indicator, the names of the staff who join, files sent in the conversation and an End button. Messages travel over SuperRemote's post-quantum encrypted channel, and a copy of each is kept on the client's ticket, so the conversation continues through the server when the encrypted channel cannot be set up. Several staff members may be in one conversation.
- **Leave a message**: when nobody can answer, or outside the service hours set on the widget, the button reads Leave a message and takes a name, a contact and the message.
- **Signed-in visitors**: a page may pass the visitor's identity signed by its own server (`data-identity` or the `identity` setting); the request is then attached to that customer.
- **Reloads**: a reload of the page continues the conversation in the same browser tab.
- **Screen sharing**: when a staff member asks to see the screen, the visitor may choose Share my screen and pick a screen, window or tab in the browser's own dialog, or decline. A bar shows the whole time the screen is shared, with Stop sharing. Staff can see the screen and point on it but cannot operate it.
- **Pointing**: the staff member's pointer and short-lived marks, with their name, are drawn on the page itself when the visitor shares this tab, and on a small preview in the panel otherwise.
- **Voice**: either side may ask to talk by voice; it starts only when the other person accepts. The visitor can mute, unmute and end voice at any time. A refused or missing microphone is shown.
- **Full control**: on macOS, Windows, Linux and Android, when the widget offers it, Allow full control shows the SuperRemote download for the device and an Open SuperRemote button that joins the conversation with a one-time code. SuperRemote shows the staff member's name and an End button while connected. Not offered on iPhone and iPad.
- **Phones and older browsers**: what the browser cannot do is not offered; typing always works.

### All packages
- **Version**: every other package is released as 0.2.11 too, with nothing else changed since 0.2.10.

# 0.2.10

## Apps

### Flutter
- **Flutter 3.50.2**: the package is built and tested on Flutter 3.50.2 (Dart 3.14.2) and now requires it.
- **Post-quantum key exchange**: on Dart 3.14, connections made by Dart's own network stack use post-quantum key exchange with servers that offer it, so requests on Windows and Linux, and on Android where Cronet is not available, are covered as well.

### All packages
- **Version**: every other package is released as 0.2.10 too, with nothing else changed since 0.2.8. Version 0.2.9 was tagged but never published.

# 0.2.8

## Web

### Websites
- **Device ids and request keys**: the device id and the keys that stop a request from being sent twice are made by the browser's secure random generator; a browser without one still gets a unique id of the same form.

## Apps

### Flutter
- **Post-quantum connections**: without a client given by the app, the widgets' requests go through the system's network stack (URLSession on iOS and macOS, Cronet on Android), which offers post-quantum key exchange; where Cronet is not available, and on Windows, Linux and the web, requests are sent as before. A client given by the app is used as it is. The package needs Flutter 3.44 or later and Android `minSdk` 24.

### All packages
- **Version**: every other package is released as 0.2.8 too, with nothing else changed since 0.2.7.

# 0.2.7

## Apps

### Flutter
- **On pub.dev**: the Flutter package is published as 0.2.7 with the tax lines of 0.2.6 (0.2.6 reached every other registry; its Flutter package was stopped by a check of Flutter 3.47). It builds on older and newer Flutter.

### All packages
- **Version**: every other package is released as 0.2.7 too, with nothing changed since 0.2.6.

## Web

### Websites
- **Version**: the web runtime is 0.2.7, unchanged since 0.2.6.

# 0.2.6

0.2.5 was tagged but never published (its release stopped at the version check); 0.2.6 is that release.

## Web

### Websites
- **Each tax on its own line**: the quote widget shows every tax of a price with its name and rate, the seller's tax number and its amount, instead of one tax figure; a price without a tax breakdown still shows the single tax.
- **Tax lines in the quoted event**: `swidget:quoted` gives the quote's `tax_lines` (name, rate, tax number, amount); the list is empty when the price has no tax breakdown. Every other field of the event is unchanged.

## Apps

### All packages
- **Tax lines in the quoted event**: the quoted event of the native, React, React Native and Flutter packages gives the quote's `tax_lines` the same way, with typed access to them; every package is released as 0.2.6.

### Flutter
- **sApp 0.2.6**: the Flutter package's theme gives the colour overrides sApp 0.2.6 added, so it builds with sApp 0.2.5 and 0.2.6.

# 0.2.2

## Web

### Websites
- **Joining with an existing sign-in**: when the e-mail address is already used with another service provider, the signed-in order widget asks for the details this client needs and then signs the person in with the same e-mail address and password; an account that waits for approval says so.
- **Trusted browser**: the confirmation code step offers "Do not ask for a code on this browser for 30 days"; the next sign-in with the same address on that browser skips the code.
- **Missing registration details**: an account whose registration details are incomplete fills them in inside the widget before the order form opens, and again whenever an order call is refused for them.

## Apps

### All packages
- **Version**: every package is released as 0.2.2 with the web runtime; nothing else changes in the native, React, React Native and Flutter packages.

# 0.2.1

## Web

### Websites
- **Superroute's own API host**: website widgets now call the client's Superroute API host. New snippets name the app (`data-app="swidget"`) and the API host (`data-api`); `mount()`, `SWidget.web()` and `<sr-swidget>` take the same settings.
- **Pasted snippets switch by themselves**: a snippet pasted before 0.2.1 reads its configuration once where it did before and then makes every later call on the API host. Nobody has to paste a snippet again.
- **Sign-in inside the widget**: the signed-in order widget shows its own e-mail and password form instead of a sign-in window, asks for the confirmation code when the account uses two-step verification, and can send the code again.
- **Registration inside the widget**: when the client takes sign-ups, a visitor without an account creates one with a code sent to their e-mail address and is then signed in; an account that waits for approval says so.
- **Forgot password**: a link to the client's password reset page, opened in a new tab.
- **New refusal**: `registration_disabled` when the client does not take sign-ups through the widget.

## Apps

### All packages
- **Version**: every package is released as 0.2.1 with the web runtime; nothing else changes in the native, React, React Native and Flutter packages.

# 0.2.0

## Web

### Websites
- **One package**: the web runtime that Superroute served as sWidget 0.2.0 (tracking, quote, shipping order and pickup point widgets on a client's own website, the `window.sWidget` JavaScript API, named errors, styling hooks and accessibility) now comes from the npm package `@superrouteca/swidget`, with the ES module and the script-tag bundle built from the same source.
- **Configuration version**: a widget whose configuration is newer than the runtime says so (`widget_unsupported`) instead of drawing nothing.
- **Payment and sign-in events**: a guest order raises `swidget:payment` when its payment link is ready, and a signed-in order raises `swidget:sign-in-required` when the person must sign in again.

### Back office
- **Staff entries**: the same widgets run inside the Superroute back office on the person's own session, with no key or token in the page.
- **Orders by staff**: the order widget asks whether the order is for an existing customer (search by name, email or customer code, then the order form as that customer) or for a walk-in guest (the guest confirms a code sent to their phone or email; the payment link goes to the guest, never to the screen).

### Web apps
- **Widgets in a web app**: `SWidget.app(…)` loads a widget by its id on the app's own sApp connection (alone or over the app's sApp client) and draws it with `SWidget.mount` or `<sr-swidget widget-id>`; the configuration is kept 24 hours in the browser tab so a widget still draws offline.
- **Look from the back office**: the corner radius and the light, dark or automatic mode set in the designer apply on websites too; a page's own settings still win.
- **`SWidget.web`**: the ES module draws a website widget in one call.

### Designer preview
- **Unsaved changes**: a preview draws the configuration being edited before it is saved.
- **Nothing is written**: steps that would write (prices, confirmation codes, orders, cancellations, labels, signing in) show a sample answer marked Preview.

## Apps

### iOS, macOS, Android and Windows
- **Widgets in an app**: SwiftUI (`SwidgetView`), Jetpack Compose (`Swidget`), WPF and Windows Forms (`SwidgetControl`) load a widget by its id on the app's own sApp connection, on its own or beside the sApp client the app already has, and draw tracking, quotes, guest and signed-in shipping orders and the pickup point picker from the sApp and sLocker kits.
- **Branding and language**: the widget's colour, corner radius, light or dark mode and language from the back office, unless the app gives its own mode, accent colour, theme or language.
- **Offline**: the last good configuration is kept for 24 hours in the device's secure storage, so a widget still draws without a connection.
- **Refusals and events**: a widget that is unknown, revoked, not enabled for the app, missing a capability or newer than the app shows its own state; every package raises the same events (ready, select, quoted, created, cancelled, payment, sign-in required, open URL, file, error).

### React, React Native and Flutter
- **Widgets in an app**: React and React Native (`<Swidget widgetId>`) and Flutter (`SrSwidget(widgetId:)`) load a widget by its id on the app's own sApp connection and draw tracking, quotes, guest and signed-in shipping orders and the pickup point picker from the sApp and sLocker kits, with the same branding, offline, refusal and event behaviour as the other apps.
