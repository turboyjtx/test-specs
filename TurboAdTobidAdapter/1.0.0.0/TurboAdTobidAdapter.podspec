TURBO_VERSION = '2.12.0.0'
Pod::Spec.new do |spec|

  spec.name         = 'TurboAdTobidAdapter'    # 库名称
  spec.version      = '1.0.0.0' #版本号
  spec.summary      = 'Turbo AD Adapter for ToBid'   # 库的描述信息
  spec.homepage     = 'https://markmedia.com.cn/#/'
  spec.license      = 'MIT'   # 固定
  spec.authors      = {'lee' => '417151840@qq.com'}  # 作者 => 邮箱
  spec.platform     = :ios, '12.0'    # iOS版本最低限制
  spec.source       = {:git => 'https://github.com/turboyjtx/TurboTobidAdapter-RC.git', :tag => '5.0.1'} 
  spec.swift_versions = ['5.0']

  spec.default_subspec = 'All'
  spec.dependency 'ToBid-iOS-RC', '>= 5.2.0'
  
  spec.subspec 'Core' do |ss|
    ss.vendored_frameworks = [
      'TurboTobidAdapter.framework',
    ]
    ss.dependency 'TurboSDK/Core', TURBO_VERSION
  end

  spec.subspec 'jxhb' do |ss|
    ss.dependency 'TurboAdTobidAdapter/Core'
    ss.dependency 'TurboSDK/OAdapter', TURBO_VERSION
  end

  spec.subspec 'All' do |ss|
    ss.dependency 'TurboAdTobidAdapter/Core'
    #offical
    ss.dependency 'TurboSDK/MSAdapter', TURBO_VERSION
    ss.dependency 'TurboSDK/OAdapter', TURBO_VERSION
  end

  spec.frameworks   = 'UIKit', 'Foundation' # 依赖框架
  spec.requires_arc = true   # arc
  spec.pod_target_xcconfig = { 'VALID_ARCHS' => 'x86_64 armv7 arm64' }



end
