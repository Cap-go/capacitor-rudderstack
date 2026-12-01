# @capgo/capacitor-rudderstack

Send analytics events and user identities to RudderStack from your Capacitor app with the native RudderStack SDKs. A Capacitor port of rudder-sdk-cordova.

<a href="https://capgo.app/?ref=plugin_rudderstack"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-rudderstack" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_rudderstack">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_rudderstack) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-rudderstack` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-rudderstack to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_rudderstack) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_rudderstack)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-rudderstack/main/assets/github-social-preview.png" alt="@capgo/capacitor-rudderstack for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Setup**: `initialize()` with your write key and data plane URL.
- **Tracking**: `track()`, `screen()`, `identify()`, `group()` and `alias()`.
- **Identity**: `reset()`, `putAnonymousId()`, `putAdvertisingId()` and `putDeviceToken()`.
- **Privacy and delivery**: `optOut()` and `flush()`.
- **Easy migration**: follows the Cordova plugin API shape.
- **Platforms**: iOS and Android. Uses the RudderStack iOS and Android SDKs. Web has API-compatible stubs that do not send events.

Capacitor plugin for RudderStack analytics and event tracking.

This package is a Capacitor port of [rudder-sdk-cordova](https://github.com/rudderlabs/rudder-sdk-cordova/tree/develop) with native Android and iOS bridges built for Capacitor 9.

## Documentation

The most complete doc is available here: https://capgo.app/docs/plugins/rudderstack/

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation. Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-rudderstack` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-rudderstack@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

APIs that were deprecated in v8 are removed in v9:

- `setAdvertisingId()`: use `putAdvertisingId()`.
- `setAnonymousId()`: use `putAnonymousId()`.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-rudderstack` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
bun add @capgo/capacitor-rudderstack
bunx cap sync
```

## Usage

```ts
import { RudderStack } from '@capgo/capacitor-rudderstack';

await RudderStack.initialize('YOUR_WRITE_KEY', {
  dataPlaneUrl: 'https://your-dataplane.rudderstack.com',
  trackLifecycleEvents: true,
  logLevel: RudderStack.LogLevel.INFO,
});

await RudderStack.identify('user_123', {
  email: 'user@example.com',
  plan: 'pro',
});

await RudderStack.track('Checkout Started', {
  value: 49,
  currency: 'EUR',
});
```

The API intentionally follows the Cordova plugin shape so existing Rudder Cordova integrations can migrate with minimal call-site changes.

## Behavior

- Android uses the RudderStack Android SDK and exposes the Cordova-compatible analytics surface through a Capacitor bridge.
- iOS uses the RudderStack iOS SDK with a Swift bridge that matches the same public API.
- Web is a lightweight compatibility implementation intended for development and API parity. It does not send events to RudderStack.
- `config.factories` from the Cordova plugin is currently ignored. Native destination factory companion plugins are not part of this first Capacitor port.

## API

<docgen-index>

* [`initialize(...)`](#initialize)
* [`identify(...)`](#identify)
* [`group(...)`](#group)
* [`track(...)`](#track)
* [`screen(...)`](#screen)
* [`alias(...)`](#alias)
* [`reset()`](#reset)
* [`flush()`](#flush)
* [`putDeviceToken(...)`](#putdevicetoken)
* [`putAdvertisingId(...)`](#putadvertisingid)
* [`putAnonymousId(...)`](#putanonymousid)
* [`optOut(...)`](#optout)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor API that mirrors the public surface of `rudder-sdk-cordova`.

### initialize(...)

```typescript
initialize(writeKey: string, config?: RudderConfiguration | RudderOptions | undefined, options?: RudderOptions | undefined) => Promise<void>
```

Initializes the RudderStack client.

The method keeps the Cordova signature, so the second argument may be either a config object or
a Rudder options object.

| Param          | Type                                                                                                              |
| -------------- | ----------------------------------------------------------------------------------------------------------------- |
| **`writeKey`** | <code>string</code>                                                                                               |
| **`config`**   | <code><a href="#rudderconfiguration">RudderConfiguration</a> \| <a href="#rudderoptions">RudderOptions</a></code> |
| **`options`**  | <code><a href="#rudderoptions">RudderOptions</a></code>                                                           |

--------------------


### identify(...)

```typescript
identify(userId: string, traits?: RudderOptions | RudderTraits | undefined, options?: RudderOptions | undefined) => Promise<void>
```

Sends an identify call for the provided user id.

| Param         | Type                                                                                                |
| ------------- | --------------------------------------------------------------------------------------------------- |
| **`userId`**  | <code>string</code>                                                                                 |
| **`traits`**  | <code><a href="#rudderoptions">RudderOptions</a> \| <a href="#ruddertraits">RudderTraits</a></code> |
| **`options`** | <code><a href="#rudderoptions">RudderOptions</a></code>                                             |

--------------------


### group(...)

```typescript
group(groupId: string, groupTraits?: RudderOptions | RudderTraits | undefined, options?: RudderOptions | undefined) => Promise<void>
```

Sends a group call for the provided group id.

| Param             | Type                                                                                                |
| ----------------- | --------------------------------------------------------------------------------------------------- |
| **`groupId`**     | <code>string</code>                                                                                 |
| **`groupTraits`** | <code><a href="#rudderoptions">RudderOptions</a> \| <a href="#ruddertraits">RudderTraits</a></code> |
| **`options`**     | <code><a href="#rudderoptions">RudderOptions</a></code>                                             |

--------------------


### track(...)

```typescript
track(eventName: string, properties?: RudderOptions | RudderProperties | undefined, options?: RudderOptions | undefined) => Promise<void>
```

Sends a track call for the provided event name.

| Param            | Type                                                                                                        |
| ---------------- | ----------------------------------------------------------------------------------------------------------- |
| **`eventName`**  | <code>string</code>                                                                                         |
| **`properties`** | <code><a href="#rudderoptions">RudderOptions</a> \| <a href="#rudderproperties">RudderProperties</a></code> |
| **`options`**    | <code><a href="#rudderoptions">RudderOptions</a></code>                                                     |

--------------------


### screen(...)

```typescript
screen(screenName: string, properties?: RudderOptions | RudderProperties | undefined, options?: RudderOptions | undefined) => Promise<void>
```

Sends a screen call for the provided screen name.

| Param            | Type                                                                                                        |
| ---------------- | ----------------------------------------------------------------------------------------------------------- |
| **`screenName`** | <code>string</code>                                                                                         |
| **`properties`** | <code><a href="#rudderoptions">RudderOptions</a> \| <a href="#rudderproperties">RudderProperties</a></code> |
| **`options`**    | <code><a href="#rudderoptions">RudderOptions</a></code>                                                     |

--------------------


### alias(...)

```typescript
alias(newId: string, options?: RudderOptions | undefined) => Promise<void>
```

Aliases the current user to a new identifier.

| Param         | Type                                                    |
| ------------- | ------------------------------------------------------- |
| **`newId`**   | <code>string</code>                                     |
| **`options`** | <code><a href="#rudderoptions">RudderOptions</a></code> |

--------------------


### reset()

```typescript
reset() => Promise<void>
```

Resets the current RudderStack identity state.

--------------------


### flush()

```typescript
flush() => Promise<void>
```

Flushes queued events immediately.

--------------------


### putDeviceToken(...)

```typescript
putDeviceToken(deviceToken: string) => Promise<void>
```

Sets the push token that RudderStack forwards to supported destinations.

| Param             | Type                |
| ----------------- | ------------------- |
| **`deviceToken`** | <code>string</code> |

--------------------


### putAdvertisingId(...)

```typescript
putAdvertisingId(advertisingId: string) => Promise<void>
```

Sets a custom advertising id value.

| Param               | Type                |
| ------------------- | ------------------- |
| **`advertisingId`** | <code>string</code> |

--------------------


### putAnonymousId(...)

```typescript
putAnonymousId(anonymousId: string) => Promise<void>
```

Sets a custom anonymous id value.

| Param             | Type                |
| ----------------- | ------------------- |
| **`anonymousId`** | <code>string</code> |

--------------------


### optOut(...)

```typescript
optOut(optOut: boolean) => Promise<void>
```

Toggles RudderStack tracking opt-out.

| Param        | Type                 |
| ------------ | -------------------- |
| **`optOut`** | <code>boolean</code> |

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<PluginVersionResult>
```

Returns the plugin version marker from the native implementation.

**Returns:** <code>Promise&lt;<a href="#pluginversionresult">PluginVersionResult</a>&gt;</code>

--------------------


### Interfaces


#### RudderConfiguration

Supported configuration keys for the underlying RudderStack native SDKs.

| Prop                        | Type                                                                | Description                                                                                                                                                                                                     |
| --------------------------- | ------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **`dataPlaneUrl`**          | <code>string</code>                                                 | RudderStack data plane URL.                                                                                                                                                                                     |
| **`flushQueueSize`**        | <code>number</code>                                                 | Number of events to batch before a flush.                                                                                                                                                                       |
| **`dbCountThreshold`**      | <code>number</code>                                                 | Database row threshold that triggers pruning on Android and iOS.                                                                                                                                                |
| **`configRefreshInterval`** | <code>number</code>                                                 | Server config refresh interval in hours.                                                                                                                                                                        |
| **`logLevel`**              | <code><a href="#rudderloglevelvalue">RudderLogLevelValue</a></code> | RudderStack log verbosity.                                                                                                                                                                                      |
| **`sleepTimeOut`**          | <code>number</code>                                                 | Sleep timeout / sleep count used by the native SDK.                                                                                                                                                             |
| **`autoCollectAdvertId`**   | <code>boolean</code>                                                | Android only. Lets the native SDK collect the advertising identifier automatically.                                                                                                                             |
| **`trackLifecycleEvents`**  | <code>boolean</code>                                                | Tracks `Application Installed`, `Application Updated`, and `Application Opened` automatically.                                                                                                                  |
| **`controlPlaneUrl`**       | <code>string</code>                                                 | RudderStack control plane URL.                                                                                                                                                                                  |
| **`recordScreenViews`**     | <code>boolean</code>                                                | Enables automatic screen tracking where supported by the native SDK.                                                                                                                                            |
| **`factories`**             | <code>any[]</code>                                                  | Ignored in this Capacitor port. The Cordova SDK uses this field to bootstrap native destination factories from companion plugins. Those extension packages are not implemented in this first Capacitor release. |


#### RudderOptions

RudderStack per-call options.

| Prop               | Type                                                             | Description                                             |
| ------------------ | ---------------------------------------------------------------- | ------------------------------------------------------- |
| **`externalIds`**  | <code><a href="#record">Record</a>&lt;string, string&gt;</code>  | External identifiers forwarded with the event.          |
| **`integrations`** | <code><a href="#record">Record</a>&lt;string, boolean&gt;</code> | Destination enablement flags keyed by integration name. |


#### PluginVersionResult

Plugin version payload.

| Prop          | Type                | Description                                                 |
| ------------- | ------------------- | ----------------------------------------------------------- |
| **`version`** | <code>string</code> | Version identifier returned by the platform implementation. |


### Type Aliases


#### RudderLogLevelValue

RudderStack log level values exposed for migration convenience.

<code>0 | 1 | 2 | 3 | 4 | 5</code>


#### Record

Construct a type with a set of properties K of type T

<code>{ [P in K]: T; }</code>


#### RudderTraits

Traits payload accepted by `identify` and `group`.

<code><a href="#record">Record</a>&lt;string, any&gt;</code>


#### RudderProperties

Properties payload accepted by `track` and `screen`.

<code><a href="#record">Record</a>&lt;string, any&gt;</code>

</docgen-api>
