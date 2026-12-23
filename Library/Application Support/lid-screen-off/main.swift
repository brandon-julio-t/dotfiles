// Turns the built-in screen off while the lid is closed. Needed because
// `pmset -a disablesleep 1` keeps the Mac awake but also leaves the screen lit.
// Does nothing when an external display is connected.
import CoreGraphics
import Foundation
import IOKit

func lidClosed() -> Bool {
  let root = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("IOPMrootDomain"))
  defer { IOObjectRelease(root) }
  return IORegistryEntryCreateCFProperty(root, "AppleClamshellState" as CFString, nil, 0)?
    .takeRetainedValue() as? Bool ?? false
}

func hasExternalDisplay() -> Bool {
  var ids = [CGDirectDisplayID](repeating: 0, count: 16)
  var n: UInt32 = 0
  CGGetOnlineDisplayList(16, &ids, &n)
  return ids.prefix(Int(n)).contains { CGDisplayIsBuiltin($0) == 0 }
}

func run(_ path: String, _ args: [String]) {
  let p = Process()
  p.executableURL = URL(fileURLWithPath: path)
  p.arguments = args
  try? p.run()
  p.waitUntilExit()
}

func log(_ s: String) { print("\(Date()) \(s)"); fflush(stdout) }

var wasClosed = false
Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { _ in
  let closed = lidClosed()
  if closed, !hasExternalDisplay(), CGDisplayIsAsleep(CGMainDisplayID()) == 0 {
    log("lid closed, screen on: turning it off")
    run("/usr/bin/pmset", ["displaysleepnow"])
  } else if wasClosed, !closed {
    log("lid opened: waking the screen")
    run("/usr/bin/caffeinate", ["-u", "-t", "2"])
  }
  wasClosed = closed
}
RunLoop.main.run()
