Pod::Spec.new do |s|
  s.name           = 'NativeChat'
  s.version        = '1.0.0'
  s.summary        = 'UICollectionView into React Native!'
  s.description    = 'Just crazy optimized and hard coded list idk'
  s.author         = 'Dikiy'
  s.homepage       = 'https://docs.expo.dev/modules/'
  s.platforms      = {
    :ios => '15.1',
    :tvos => '15.1'
  }
  s.source         = { git: '' }
  s.static_framework = true

  s.dependency 'ExpoModulesCore'

  # Swift/Objective-C compatibility
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
  }

  s.source_files = "**/*.{h,m,mm,swift,hpp,cpp}"
end
