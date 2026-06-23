#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint device_calendar.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'device_calendar'
  s.version          = '0.0.1'
  s.summary          = 'A cross platform plugin for modifying calendars on the user\'s device.'
  s.description      = <<-DESC
A cross platform plugin for modifying calendars on the user's device.
                       DESC
  s.homepage         = 'https://github.com/builttoroam/device_calendar'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Built to Roam' => 'enquiries@builttoroam.com' }
  s.source           = { :path => '.' }
  s.source_files = 'device_calendar/Sources/device_calendar/**/*.swift'
  s.dependency 'Flutter'
  s.platform = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
  s.resource_bundles = {'device_calendar_privacy' => ['device_calendar/Sources/device_calendar/PrivacyInfo.xcprivacy']}
end
