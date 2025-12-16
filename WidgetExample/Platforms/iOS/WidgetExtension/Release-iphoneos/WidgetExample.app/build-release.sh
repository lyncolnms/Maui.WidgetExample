#
//  build-release.sh
//  WidgetExample
//
//  Created by Lyncoln Mauricio on 15/12/25.
//

rm -Rf XReleases

xcodebuild -project WidgetExample.xcodeproj  \
   -scheme "WidgetExtensionExtension" \
   -configuration Release \
   -sdk iphoneos \
   BUILD_DIR=$(PWD)/XReleases clean build

xcodebuild -project WidgetExample.xcodeproj  \
   -scheme "WidgetExtensionExtension" \
   -configuration Release \
   -sdk iphonesimulator \
   BUILD_DIR=$(PWD)/XReleases clean build
