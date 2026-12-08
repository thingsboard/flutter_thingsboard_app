# Changelog

## Unreleased

### Breaking

Unused code was removed. An app built on this one that references any of the following no longer compiles:

- `IUserService` and `UserService`, and the `UserLoggedInEvent` and `AppLifecycleStateChangedEvent` communication events.
- `MobileBasicInfo.storeInfo` and `versionInfo`.
- `Region.regionFromString`: use `Region.values.byName`.
- The `PrivacyPolicy` and `TermsOfUse` pages: use `SignUpAgreementPage(agreement: SignUpAgreement.privacyPolicy)` or `SignUpAgreement.termsOfUse`.
- `SingUpFieldWidget` is renamed `SignUpFieldWidget`, and its `suffixIcon` parameter is removed.
- `TbThemeUtils.tbPrimaryColor` and `tbAccentColor`: use `TbThemeUtils.tbPrimary.shade500` and `tbAccent.shade500`.
- `NavigationHelper.getLabel` and the `LocationActionResultMapper` mixin.
- `PageDataPagingController.items`: the `items` extension from `infinite_scroll_pagination` returns the same list; import `package:infinite_scroll_pagination/infinite_scroll_pagination.dart` to use it.
- Parameters and fields nothing passed or read: `DashboardWidget.pageController`, `ProfilePreviewWidget.loadingNotifier`, `AlarmQueryV2.affectedEntityId`, `AlarmDetailsErrorState.message`, `LastTrackingRecord.lastError` and the `plugin` parameter of `LiveTrackingNotifications`.
- `Wl.loadLoginWhiteLabelingParams` no longer takes a `context`.

### Added

- Dashboards: the **Navigate to page** widget mobile action. A widget button can take the user to the app's Home (the first page of the layout), a built-in page, a dashboard, a custom page or a web view. A custom page must be one a signed-in user can open from the app (a built-in page, a dashboard, alarm, device, asset or customer details, the profile, or a web view); sign-in, sign-up and server selection pages are refused. A page that is a tab switches to that tab, closing what was open on top of the tabs; any other page opens on top of the current one, even if the layout hides it. When the user's role can't read the page, the dashboard doesn't exist or the user has no access to it, or the target isn't valid, the app stays where it is and the widget's error handling shows the reason. The action is configured in the ThingsBoard widget action editor (thingsboard/thingsboard#16890).

### Fixed

- Web view pages in the mobile bundle layout saved without a scheme (no `https://` or `http://`, for example `thingsboard.io/docs`) no longer load forever: the app opens them over `https://`.
- Devices: device profiles with no device the user can see are no longer listed. A customer user saw every device profile of the tenant, the unrelated ones as 0 active / 0 inactive. This applies to every user: a tenant administrator no longer sees a profile without devices either, such as one just created.
- `TbNavigationBarWidget` applies `selectedTextStyle` and `unSelectedTextStyle`; they were ignored.
- iOS: builds made with Xcode 27 (iOS 27 SDK) no longer close at launch on iOS 27. The app now uses the UIScene life cycle, which iOS 27 requires of such builds. `url_launcher_ios` (6.4.2) and `image_picker_ios` (0.8.13+16) are updated for it.

## 2.0.0 (2026-11-25)

ThingsBoard CE and PE are now one product, and this is its open-source mobile app: use it as is, or as the base of your own branded app. It continues the ThingsBoard PE app (all of its history is kept).

### Breaking

- The default app id is `org.thingsboard.app` on Android and iOS (it was `org.thingsboard.pe.app`), and the default name is **ThingsBoard App**. An app that sets its own id (`androidApplicationId`, `iosApplicationId`) keeps it; a build that relied on the old default id gets a new one, which the stores treat as a different app.
- Requires ThingsBoard 4.4.0 or later. The version is checked on every sign-in (password, two-factor, QR code, OAuth) and at start-up; an older server shows a "Server update required" page with its version and keeps no session.
- Updating from 1.x signs the user out once and asks for the region or server again: the app data moved to the platform secure storage.

### Changed

- Uses `thingsboard_client` 5.0 from pub.dev, the single generated Dart client for ThingsBoard, instead of `thingsboard_pe_client`. Built with Flutter 3.47.9 (`.fvmrc`).
- Push notifications register with the Firebase Installation ID.
- iOS plugins are integrated through Swift Package Manager (Firebase iOS SDK 13.1.1); building for iOS needs Xcode 26.2 or newer. Only `flutter_esp_ble_prov` and `plugin_wifi_connect` still use CocoaPods.
- The language from the user profile also applies to system widgets (date pickers, dialog buttons) and dates; the profile saves it in the ThingsBoard format (`de_DE`). Devices set to Arabic (`ar_AE`) or Norwegian (`nb`) get their translation, and country names follow the app language.
- When the camera permission is permanently denied, the QR scanner offers to open the app settings.
- The profile language can be set to Auto, as in the web UI: the app then follows the device language.
- The Roboto font is bundled instead of being downloaded from Google at run time.
- Smaller app: the arm64 Android APK went from 62.5 MB (1.9.1) to 46.7 MB, and the installed iOS app is about 16 MB smaller.
- Account deletion (off by default) deletes only the current user, not the whole tenant (as in PE 1.9.2).
- Removed the code of the separate CE and PE editions.

### Fixed

- Regressions from the move to the generated client in 1.9:
  - Lists sort again (assets, customers, tenants, audit logs, device profiles, dashboards, alarm types, assignees).
  - Device claiming reports success again; its errors are translated and say "not found" only for an unknown device.
  - The alarm details "open dashboard" button shows again.
  - Self-registration works with reCAPTCHA v2.
  - Opening a deleted alarm, device, asset, customer or tenant shows "requested entity does not exist" instead of an endless spinner or an error toast.
  - Customer and tenant details show the entity title in the app bar.
  - Alarm comment and assignment notifications show the alarm severity; comments stored as plain text show their text.
  - Reset password shows the server's error message once.
- Saving the profile with the Auto unit system no longer stores `AUTO`, which the web UI and dashboards did not recognise.
- Dashboard export (CSV, XLS, XLSX) saves the file again on ThingsBoard 4.2.1 and later.
- App links (email verification, QR code login) open once instead of twice.
- iOS: the email verification link opens the app again in release builds (TestFlight, App Store); the release `Info.plist` did not register the registration redirect scheme.
- Sign-up and email verification go back to the login page instead of stacking new ones.
- A session revoked elsewhere (e.g. a password change) shows one translated "Session has expired" instead of the server's "Token is outdated" and a toast per waiting request.
- Server errors right after start-up or a QR server switch are shown instead of being hidden for two seconds.
- The ThingsBoard EU logo shows for the Europe region, on the login page too.
- After choosing a region, the login page shows its OAuth clients and sign-up link.
- Signing in shows one steady loader until the home screen instead of a flickering one.
- The login and More pages scroll in landscape instead of cutting off the form and the menu.
- With many sign-in options, the login page buttons no longer clip their logos: up to eight narrow to share one row, and more wrap into rows of same-sized buttons.
- A web page opened from More has a back arrow, which leaves the page after the site's last step back.
- Empty lists (entities, alarms, dashboards) show their message in the middle, without the "Try again" button of the error state.
- Granting the camera at the first QR scanner prompt no longer throws.
- The Live tracking header and the Dashboards page opened from the menu look like the other pages (title, back arrow).
- iOS: a dashboard the user cannot open shows the web UI's error instead of loading forever.
- iOS: pages can be closed with the edge swipe back.
- Arabic: phone numbers, emails, passwords and codes read left to right in every form.
- Large text: the role under the user name in More no longer breaks mid-word; the server name moves to the next line.
- Two-factor screens: each method shows a description (authenticator app recommended); the required setup names the account and offers Log Out; TOTP opens the authenticator app directly and shows the key in groups of four; a wrong code says "Verification code is incorrect", clears the field and keeps the focus; the success screen suggests backup codes.
- Two-factor sign-in opens again after going back to the login page and pressing Log In.
- The backup codes page is translated and points to the options below the codes.
- Log Out from the required two-factor setup leaves an empty login form.
- Relative times ("5 minutes ago") in notifications and alarm activity follow the app language.
- Live location tracking is translated into every app language (it was English only).
- Autofill and keyboards: email fields open the email keyboard; change password offers and saves a new password; sign-up suggests a new password instead of a saved one; phone fields take the number from autofill.
- Profile editing shows the saved phone number and its country instead of an empty US number.
- Two-factor setup: SMS opens instead of signing the user out, the settings open for users with backup codes, and a setup error opened from the profile goes back with a message instead of signing out.
- Two-factor setup titles are fully translated (they mixed English and the provider name).
- Arabic: an English server message in a toast keeps its punctuation in place, and the phone hint reads right to left with its example number's + in front; alarm durations use the same digits as the start time.
- Customer, asset, tenant and device details: the page titles follow the app language, a phone number keeps its + in front in Arabic, and the Arabic customer title is no longer labelled like its address.
- Customer, asset, tenant and device details scroll when they don't fit on the screen (long details, large text, landscape), and in landscape stay clear of the display cutout.
- Customer and tenant cards in the lists show at most two lines of email and address; the details page shows all of it.
- Counted texts take the right plural form: alarm durations in every language ("1 day", not "1 days"), and the Arabic dual and 11+ forms in notification and resend-code messages.
- The sign-up form shows "Invalid email format" for a malformed email instead of sending it to the server.
- Saving the profile with an invalid phone number shows why it is not saved instead of doing nothing.
- Back from a device dashboard returns to the device list or search results it was opened from.
- After acknowledging or clearing an alarm in its details, the alarms list shows the new status without a pull to refresh.
- Pulling to refresh the alarm filters shows the selected assignee's new name after the user is renamed.
- Long alarm comments wrap inside the Activity block instead of running past the screen edge; a long author name ends with "…" and keeps the time visible.
- Back no longer walks through every visited tab: it closes the pages opened in a tab, then returns to the first tab, then leaves the app, as before 1.6. `--dart-define=navigationType=push` keeps the tab history.
- A page opened as a landscape tab (e.g. Customers) has a back arrow to More after rotating to portrait, instead of no way back.
- The bottom bar tabs follow the screen size on the next frame after a rotation (they changed a second later), also for split view and window resizes, and an app started in landscape no longer keeps the portrait tabs until the first rotation.
- The unread notifications count shows when Notifications is under More, and follows the server's count after reading, deleting or refreshing notifications.
- A bottom bar tab that can show the unread badge (Notifications) keeps its icon centred over its label.
- Entity lists that fail to load (offline, server error) show a translated error with Try again, and the device counts stop spinning; the counts are no longer clipped at large font sizes.
- Arabic: the layout is mirrored (status bars, paddings, alignments), audit log JSON reads left to right, and Latin names keep their own direction.
- The icon from the notification template is drawn smaller in push notifications, with a margin around it, instead of filling the Android large-icon slot or the iOS thumbnail.
- Two-factor verification says why a code failed:
  - When the code cannot be sent (e.g. the server's mail settings are broken), it shows the server's error instead of nothing, and the code can be requested again at once.
  - A code that is not accepted shows why instead of always "incorrect": the connection error dialog when the server cannot be reached, "Session has expired" and the login page when the time allowed for verification ran out, and the server's own message for any other reason.
  - Back from the verification to the login page cancels the sign-in, as on the web; the verification no longer comes back, with a new code, on the next start.
  - In landscape the code field is no longer hidden behind the camera cutout.
- QR codes that lead to another server:
  - A QR code without a login code no longer switches the app to a server that does not answer or is not a ThingsBoard server: it shows why and stays on the current server.
  - In a build for one server, Back to login on "Server update required" returns to that server instead of the outdated one the QR code led to.
  - After a QR code login to an outdated server is undone, Back to login opens the app signed in to the server it went back to, instead of a login page that keeps loading.
  - The QR code connection messages are translated.
- A dashboard or web page whose web content the system closed to free memory (mostly while the app is in the background) opens again, signed in, instead of staying blank until the app is restarted; dashboards opened afterwards load too. A page closed in the background reopens when the app comes back. If it is closed again within 15 seconds of reopening, it is not opened again: a dashboard shows the web app's loading animation, and going back and opening a dashboard loads it; a web page stays blank, and Back closes it.
- Tapping a push notification while the app is closed opens its dashboard or link on top of Home, instead of only Home.
- After sign-in the app opens the user's default dashboard again (a regression from 1.8):
  - It opens on its own when "Always fullscreen" is set, otherwise over the first tab, and only if the user can open it.
  - A push notification that started the app opens on top of it.
  - The fullscreen dashboard stays clear of the camera cutout in landscape and shows the back arrow only when there is somewhere to go back to; the system Back leaves the app from it, as from the home dashboard.
- Two-factor setup (email, SMS, authenticator app) says why a code was not accepted, as the sign-in verification does, instead of "incorrect" next to a toast with the real reason; an expired session says so and returns to the login page. The "Verification required" and "enabled" setup pages stay clear of the camera cutout and the home indicator and scroll in landscape, where they were cut off.
- The "Reset password" and "Account activated" pages stay clear of the camera cutout, the status bar and the home indicator, and scroll in landscape, where the activated page was cut off and its Log In button could not be reached.
- Sign-up and two-factor pages fit short screens (landscape, foldable cover screens):
  - "Email verification" and "Account activated" keep Resend and Log In below their text, which scrolls, instead of cutting the button off or leaving it a screen below. "Activating account" is centred on the screen.
  - On "Sign up", in the two-factor setup (email, SMS, authenticator app) and on the sign-in verification code page, the field being typed in stays above the keyboard; while the keyboard is open the Sign up, Send code and "Try another way" buttons scroll after the form instead of taking the room left.
  - The list of two-factor methods scrolls, in landscape and on small phones in portrait, where its last methods were cut off. The backup codes scroll above the Done button.
- Languages and translations:
  - Android 13 and later list the app languages under Settings > App languages; the one chosen there applies on the login page and when the profile language is not set or is Auto.
  - Alarm, comment and device provisioning dialogs show their buttons as written ("Cancel", "Yes"), like the other dialogs, instead of in capitals that Turkish and Greek got wrong ("SIL", "ΌΧΙ"); "LOGIN WITH" is capitalised correctly in Greek.
  - "Email is required" no longer has a stray space in Japanese and Chinese.
  - The live tracking counts are punctuated the French and Chinese way ("Positions : 3", "已保存：2").
- Push notifications are set up again after going back from a custom server to a built-in one (by a QR code, or on the region page in builds that count the regions as built-in servers); before, they could stay off until the app was restarted.

See the [1.x releases](https://github.com/thingsboard/flutter_thingsboard_pe_app/releases) of the PE app for earlier changes.
