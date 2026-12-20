#!/usr/bin/env ruby
# Adds the ShareExtension target to the Xcode project.
# Kept as an idempotent helper for regenerating the ShareExtension target if a
# Flutter/Xcode migration drops it from the project file.
#
# Usage: ruby scripts/add_share_extension.rb

require 'xcodeproj'

PROJECT_PATH   = 'mobile/ios/Runner.xcodeproj'
EXTENSION_NAME = 'ShareExtension'
EXTENSION_ID   = 'eu.mljr.godrive.ShareExtension'
IOS_TARGET     = '16.0'

project = Xcodeproj::Project.open(PROJECT_PATH)

runner_target = project.targets.find { |t| t.name == 'Runner' }
raise 'Runner target not found' unless runner_target
ext_target = project.targets.find { |t| t.name == EXTENSION_NAME }

def configure_runner(runner_target, ext_target)
  runner_target.build_configurations.each do |cfg|
    cfg.build_settings['CODE_SIGN_ENTITLEMENTS'] = 'Runner/Runner.entitlements'
  end

  return unless ext_target

  unless runner_target.dependencies.any? { |dependency| dependency.target == ext_target }
    runner_target.add_dependency(ext_target)
  end

  embed_phase = runner_target.copy_files_build_phases.find { |phase| phase.name == 'Embed App Extensions' }
  embed_phase ||= runner_target.new_copy_files_build_phase('Embed App Extensions')
  embed_phase.symbol_dst_subfolder_spec = :plug_ins

  product_ref = ext_target.product_reference
  return unless product_ref

  existing = embed_phase.files.find { |file| file.file_ref == product_ref }
  build_file = existing || embed_phase.add_file_reference(product_ref, true)
  build_file.settings = { 'ATTRIBUTES' => ['RemoveHeadersOnCopy'] }
end

if ext_target
  configure_runner(runner_target, ext_target)
  project.save
  puts "#{EXTENSION_NAME} target already exists; Runner dependency and embed settings verified."
  exit 0
end

# --- File references ---
ext_group = project.main_group.new_group(EXTENSION_NAME, 'ShareExtension')
swift_ref = ext_group.new_file('ShareViewController.swift')
ext_group.new_file('Info.plist')
ext_group.new_file('ShareExtension.entitlements')

# --- Extension target ---
ext_target = project.new_target(
  :app_extension, EXTENSION_NAME, :ios, IOS_TARGET,
  project.products_group
)

product_ref = ext_target.product_reference
product_ref.name = "#{EXTENSION_NAME}.appex"
product_ref.path = "#{EXTENSION_NAME}.appex"

ext_target.build_configurations.each do |cfg|
  s = cfg.build_settings
  s['PRODUCT_NAME']                = EXTENSION_NAME
  s['PRODUCT_BUNDLE_IDENTIFIER']   = EXTENSION_ID
  s['PRODUCT_BUNDLE_PACKAGE_TYPE'] = 'XPC!'
  s['SWIFT_VERSION']               = '5.0'
  s['IPHONEOS_DEPLOYMENT_TARGET']  = IOS_TARGET
  s['INFOPLIST_FILE']              = 'ShareExtension/Info.plist'
  s['CODE_SIGN_ENTITLEMENTS']      = 'ShareExtension/ShareExtension.entitlements'
  s['SKIP_INSTALL']                = 'YES'
  s['SWIFT_EMIT_LOC_STRINGS']      = 'YES'
  s['LD_RUNPATH_SEARCH_PATHS']     = '$(inherited) @executable_path/Frameworks @executable_path/../../Frameworks'
  s['CODE_SIGN_STYLE']             = 'Automatic'
end

ext_target.source_build_phase.add_file_reference(swift_ref)

configure_runner(runner_target, ext_target)

project.save
puts "#{EXTENSION_NAME} target added successfully."
