--- /dev/null	2026-05-20 00:00:00
+++ cargo-crates/v8-146.4.0/v8/tools/run-paxctl.py
@@ -0,0 +1,16 @@
+#!/usr/bin/env python3
+# Copyright 2014 the V8 project authors. All rights reserved.
+# Use of this source code is governed by a BSD-style license that can be
+# found in the LICENSE file.
+
+"""This program wraps an arbitrary command since gn currently can only execute
+scripts."""
+
+import os
+import subprocess
+import sys
+
+with open(sys.argv[1], "w"):
+  os.utime(sys.argv[1], None)
+
+sys.exit(subprocess.call(sys.argv[2:]))
