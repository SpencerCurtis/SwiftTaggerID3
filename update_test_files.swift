#!/usr/bin/env swift

import Foundation

// Add SwiftTaggerID3 to the module search path
// This script should be run from the SwiftTaggerID3 directory after building

let testFilesDir = NSHomeDirectory() + "/Development/PodCenter/PodCenterTests/TestResources/Audio/RealWorld"

// We need to use the built library, so let's create a simple test instead
print("This script needs to be run as part of SwiftTaggerID3 tests")
print("See UpdateTestFilesTests.swift")
