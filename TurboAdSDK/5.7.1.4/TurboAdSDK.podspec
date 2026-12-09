TOBID_VERSION = '5.10.3'
Pod::Spec.new do |s|

  s.name         = 'TurboAdSDK'    # 库名称
  s.version      = '5.7.1.4'    # 新增优推，Ubix广告源，基于Tobid5.6.0
  s.summary      = 'TurboAdSDK'   # 库的描述信息
  s.homepage     = 'https://markmedia.com.cn/#/'  
  s.license      = 'MIT'   # 固定
  s.authors      = {'lee' => '417151840@qq.com'}  # 作者 => 邮箱
  s.platform     = :ios, '13.0'    # iOS版本最低限制
  s.source       = {:git => 'https://github.com/kookf/TurboTBSDK.git', :tag => '5.7.1.4'}     # 前部分是库在GitHub上的地址  后边意思是tag与库version一致
  s.source_files = 'TurboSDK.framework/Headers/**/*.{h,m}'  # 路径
  s.vendored_frameworks= 'TurboSDK.framework'
  

  #默认子库
  s.default_subspec = 'Core'

  s.subspec 'Core' do |ss|
    ss.vendored_frameworks= 'TurboSDK.framework'
    ss.dependency 'ToBid-iOS-RC', TOBID_VERSION
    ss.dependency 'JYAdSDK', '2.1.10'
  end


  s.frameworks   = 'UIKit', 'Foundation' # 依赖框架
  s.requires_arc = true   # arc
  s.pod_target_xcconfig = { 'VALID_ARCHS' => 'x86_64 armv7 arm64' }

end
