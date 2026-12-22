# OMSDK-Medianet-dist

Distribution repo for **`OMSDK_Medianet`** — the [IAB Open Measurement SDK](https://iabtechlab.com/standards/open-measurement-sdk/) (OM SDK) **1.5.5**, Media.net vendor build (`OMIDMedianet*` symbol prefix), **dynamic** xcframework.

This is the canonical Swift Package Manager home for the OMSDK binary shared by the Media.net iOS SDKs (`MediaNetAdSDK`, `MediaNetRenderer*`, `MediaNetFoxSDK`). Those SDKs pull it in automatically as a transitive dependency — **app developers normally never add this package directly.**

## Swift Package Manager

```swift
.package(url: "https://github.com/media-net/OMSDK-Medianet-dist", from: "1.5.5")
```

```swift
.product(name: "OMSDK_Medianet", package: "omsdk-medianet-dist")
```

As a dynamic framework, SwiftPM automatically embeds and signs it into the host app.

## CocoaPods

The pod **`OMSDK_Medianet` 1.5.5** is published on CocoaPods trunk and resolves by name:

```ruby
pod 'OMSDK_Medianet', '1.5.5'

# Xcode 27 rejects deployment targets below iOS 15. This pod declares
# an older minimum, so raise it or the Pods project fails to build.
post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      if config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'].to_f < 15.0
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
      end
    end
  end
end
```

CocoaPods allows only one `post_install` block. If your Podfile already has
one, move the loop above into it.

Note: the trunk 1.5.5 spec downloads its artifact from the legacy
`media-net/ios-packages` release (`omsdk-medianet-1.5.5`), which remains hosted
permanently. A copy of the podspec pointing at this repo's asset lives here for
reference/`:podspec =>` consumers. Any future pod version (1.5.6+) will source
from this repo.

## Provenance & integrity

- The `1.5.5` release asset (`OMSDK_Medianet.xcframework.zip`) is **byte-identical**
  to the legacy `omsdk-medianet-1.5.5` asset on `media-net/ios-packages`.
- SPM checksum (verified on every consumer resolve):

  ```
  2150099930947c9e4ae8c15d054396d984b3983738f0b80e743a9806a5da120a
  ```

## Single-identity rule (maintainers)

This package is the **only** place in the Media.net iOS ecosystem allowed to
declare the `OMSDK_Medianet` binaryTarget. All other packages must reference the
product (`.product(name: "OMSDK_Medianet", package: "omsdk-medianet-dist")`).
Declaring a second binaryTarget with the same name anywhere else breaks every
consumer that pulls both packages (SwiftPM duplicate-target error) — and at
runtime a second embedded copy causes duplicate `OMIDMedianet*` ObjC class
registration.

The **static** OMSDK variant (`OMSDK_Static_Medianet`) is NOT hosted here — it
currently has no live consumers.
