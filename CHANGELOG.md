# Updates
## [v2.2.0](https://github.com/younatics/YNExpandableCell/releases/tag/2.2.0)
* Add `expandsOneAtATime`: expanding a row collapses every other expanded row first (#26)

## [v2.1.1](https://github.com/younatics/YNExpandableCell/releases/tag/2.1.1)
* Fix expanded cells being cropped when a row above them is expanded or collapsed (#27)
* A delegate that leaves out `numberOfSections(in:)` gets one section, and one that leaves out `heightForRowAt` gets automatic height, instead of an empty table (#20)
* `heightForRowAt` receives the delegate's own row index, not the on-screen row
* CocoaPods packaging is removed; install with Swift Package Manager (2.1.0 is the last version on CocoaPods trunk)

## [v2.1.0](https://github.com/younatics/YNExpandableCell/releases/tag/2.1.0)
* Raise the minimum deployment target to iOS 15.0 (Xcode 26/27 no longer build for iOS 13/14)
* Add an optional `bundle` parameter to `registerCellsWith(nibNames:and:bundle:)` so Swift package consumers can register nibs from `Bundle.module` (default stays the main bundle)

## [v2.0.0](https://github.com/younatics/YNExpandableCell/releases/tag/2.0.0)
* Add Swift Package Manager support, including packaged image resources
* Update the library and demo for Swift 6, including `@main` and current collection APIs
* Raise the minimum deployment target to iOS 13.0 for Swift Package Manager and CocoaPods
* Add unit tests

## [v1.1.0](https://github.com/younatics/YNExpandableCell/releases/tag/1.1.0)
* Bug fixed

## [v1.0.1](https://github.com/younatics/YNExpandableCell/releases/tag/1.0.1)
* Bug fixed

## [v1.0.0](https://github.com/younatics/YNExpandableCell/releases/tag/1.0.0)
* Add `func tableView(_ tableView: YNTableView, expandCellWithHeightAt indexPath: IndexPath) -> YNTableViewCell?` method

## [v0.9.0](https://github.com/younatics/YNExpandableCell/releases/tag/0.9.0)
* Add UITest

## [v0.8.0](https://github.com/younatics/YNExpandableCell/releases/tag/0.8.0)
* Change `didSelectRowAt` method
* Change `didDeselectRowAt` method

## [v0.7.0](https://github.com/younatics/YNExpandableCell/releases/tag/0.7.0)
* Add `expandAll` method
* Add `collapseAll` method

## [v0.6.0](https://github.com/younatics/YNExpandableCell/releases/tag/0.6.0)
* Add override tableview `reloadData` method
* Fix bug

## [v0.5.1](https://github.com/younatics/YNExpandableCell/releases/tag/0.5.1)
* Update Readme

## [v0.5.0](https://github.com/younatics/YNExpandableCell/releases/tag/0.5.0)
* Add didDeselectRowAt method in `YNDelegate` [#1](https://github.com/younatics/YNExpandableCell/issues/1)
* Change didSelectRowAt method to optional

## [v0.4.0](https://github.com/younatics/YNExpandableCell/releases/tag/0.4.0)
* Public to Open class [#3](https://github.com/younatics/YNExpandableCell/issues/3)

## [v0.3.1](https://github.com/younatics/YNExpandableCell/releases/tag/0.3.1)
* Change podspec image

## [v0.3.0](https://github.com/younatics/YNExpandableCell/releases/tag/0.3.0)
* Add didSelectRowAt method in `YNDelegate` [#1](https://github.com/younatics/YNExpandableCell/issues/1)

## [v0.2.0](https://github.com/younatics/YNExpandableCell/releases/tag/0.2.0)
* Update docs

## [v0.1.1](https://github.com/younatics/YNExpandableCell/releases/tag/0.1.1)
* Update pod spec

## [v0.1.0](https://github.com/younatics/YNExpandableCell/releases/tag/0.1.0)
* Initial Pod Commit
