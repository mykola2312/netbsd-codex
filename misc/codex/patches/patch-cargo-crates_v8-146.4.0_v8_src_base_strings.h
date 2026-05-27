--- cargo-crates/v8-146.4.0/v8/src/base/strings.h.orig	2006-07-24 01:21:28 UTC
+++ cargo-crates/v8-146.4.0/v8/src/base/strings.h
@@ -5,6 +5,8 @@
 #ifndef V8_BASE_STRINGS_H_
 #define V8_BASE_STRINGS_H_
 
+#include <stdarg.h>
+
 #include "src/base/base-export.h"
 #include "src/base/macros.h"
 #include "src/base/vector.h"
