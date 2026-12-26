# smartmontools Cookbook CHANGELOG

This file is used to list changes made in each version of the smartmontools cookbook.

## [3.1.0](https://github.com/sous-chefs/smartmontools/compare/v3.0.0...v3.1.0) (2026-12-26)


### Features

* combine explicit smartd devices with configurable discovery ([#101](https://github.com/sous-chefs/smartmontools/issues/101)) ([a2bd984](https://github.com/sous-chefs/smartmontools/commit/a2bd98433ba6fdcf171e28c96f6318e9c9fb5941))

## [3.0.0](https://github.com/sous-chefs/smartmontools/compare/v2.0.9...v3.0.0) (2026-05-07)


### ⚠ BREAKING CHANGES

* migrate smartmontools to custom resources ([#85](https://github.com/sous-chefs/smartmontools/issues/85))

### Features

* migrate smartmontools to custom resources ([#85](https://github.com/sous-chefs/smartmontools/issues/85)) ([a93869f](https://github.com/sous-chefs/smartmontools/commit/a93869f972e825a5f34d437edea5e79d59e84bab))


### Bug Fixes

* **ci:** Update workflows to use release pipeline ([#80](https://github.com/sous-chefs/smartmontools/issues/80)) ([d2dbb7f](https://github.com/sous-chefs/smartmontools/commit/d2dbb7f4126c43c32dfcb3b30f13a146e384666d))

## [2.0.9](https://github.com/sous-chefs/smartmontools/compare/2.0.8...v2.0.9) (2025-10-16)


### Bug Fixes

* **ci:** Update workflows to use release pipeline ([#80](https://github.com/sous-chefs/smartmontools/issues/80)) ([d2dbb7f](https://github.com/sous-chefs/smartmontools/commit/d2dbb7f4126c43c32dfcb3b30f13a146e384666d))

## 2.0.3 - *2022-02-08*

* Remove delivery folder

## 2.0.2 - *2021-08-31*

* Standardise files with files in sous-chefs/repo-management

## 2.0.0 (2020-05-05)

* Depreciated support for centos 6
* Minimum chef version bumped to 13
* Remove `if responds_to?` check around metadata in metadata.rb
* Remove unnecessary long_description metadata from metadata.rb
* Migrate to github actions

## 1.1.0 (2017-02-04)

* Move ownership of the cookbook to the Sous Chefs organization
* Add full integration testing with kitchen-dokken in Travis CI
* Add missing license file
* Don't fail if there is no node['virtualization']
* Add chefignore file to limit which files are uploaded to the chef server
* Add gitignore, berksfile, Gemfile, Rakefile, and rubocop config files
* Added CONTRIBUTING and CODE_OF_CONDUCT files
* Resolve cookstyle warnings
* Add new supermarket metadata
* Remove the init-smartmontools init script that wasn't used anymore
* Remove support for Debian 6 in the metadata since its EoL and we don't support it
* Remove workaround that supported Ubuntu 10.04
