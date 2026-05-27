--- cargo-crates/v8-146.4.0/v8/src/base/platform/platform-posix.cc.orig
+++ cargo-crates/v8-146.4.0/v8/src/base/platform/platform-posix.cc
@@ -60,7 +60,7 @@
 #include <malloc/malloc.h>
 #elif V8_OS_OPENBSD
 #include <sys/malloc.h>
-#elif !V8_OS_ZOS
+#elif !V8_OS_BSD
 #include <malloc.h>
 #endif
 
@@ -82,6 +82,12 @@
 #define MAP_ANONYMOUS MAP_ANON
 #endif
 
+#if V8_OS_NETBSD
+#define V8_PROT_MPROTECT_RWX PROT_MPROTECT(PROT_READ | PROT_WRITE | PROT_EXEC)
+#else
+#define V8_PROT_MPROTECT_RWX 0
+#endif
+
 #if defined(V8_OS_SOLARIS)
 #if (defined(_POSIX_C_SOURCE) && _POSIX_C_SOURCE > 2) || defined(__EXTENSIONS__)
 extern "C" int madvise(caddr_t, size_t, int);
@@ -211,7 +217,7 @@
   switch (access) {
     case OS::MemoryPermission::kNoAccess:
     case OS::MemoryPermission::kNoAccessWillJitLater:
-      return PROT_NONE;
+      return PROT_NONE | V8_PROT_MPROTECT_RWX;
     case OS::MemoryPermission::kRead:
       return PROT_READ;
     case OS::MemoryPermission::kReadWrite:
@@ -359,6 +365,13 @@
   }
 }
 
+#if V8_OS_OPENBSD
+// Allow OpenBSD's mmap to select a random address on OpenBSD
+// static
+void* OS::GetRandomMmapAddr() {
+  return nullptr;
+}
+#else
 // static
 void* OS::GetRandomMmapAddr() {
   uintptr_t raw_addr;
@@ -457,6 +470,7 @@
 #endif
   return reinterpret_cast<void*>(raw_addr);
 }
+#endif
 
 // TODO(bbudge) Move Cygwin and Fuchsia stuff into platform-specific files.
 #if !V8_OS_CYGWIN && !V8_OS_FUCHSIA
@@ -676,7 +690,7 @@
   // shall be removed, as if by an appropriate call to munmap(), before the new
   // mapping is established." As a consequence, the memory will be
   // zero-initialized on next access.
-  void* ret = mmap(address, size, PROT_NONE,
+  void* ret = mmap(address, size, PROT_NONE | V8_PROT_MPROTECT_RWX,
                    MAP_FIXED | MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
   if (V8_UNLIKELY(ret == MAP_FAILED)) {
     // Decommitting pages can fail if the limit of VMAs is exceeded.
@@ -772,7 +786,7 @@
 #if !V8_OS_ZOS
 // static
 bool OS::HasLazyCommits() {
-#if V8_OS_AIX || V8_OS_LINUX || V8_OS_DARWIN
+#if V8_OS_AIX || V8_OS_LINUX || V8_OS_DARWIN || V8_OS_BSD
   return true;
 #else
   // TODO(bbudge) Return true for all POSIX platforms.
@@ -1182,8 +1196,8 @@
 
 bool AddressSpaceReservation::FreeShared(void* address, size_t size) {
   DCHECK(Contains(address, size));
-  return mmap(address, size, PROT_NONE, MAP_FIXED | MAP_ANONYMOUS | MAP_PRIVATE,
-              -1, 0) == address;
+  return mmap(address, size, PROT_NONE | V8_PROT_MPROTECT_RWX,
+              MAP_FIXED | MAP_ANONYMOUS | MAP_PRIVATE, -1, 0) == address;
 }
 #endif  // !V8_OS_ZOS
 
@@ -1243,7 +1257,7 @@
   pthread_set_name_np(pthread_self(), name);
 #elif V8_OS_NETBSD
   static_assert(Thread::kMaxThreadNameLength <= PTHREAD_MAX_NAMELEN_NP);
-  pthread_setname_np(pthread_self(), "%s", name);
+  pthread_setname_np(pthread_self(), "%s", const_cast<char*>(name));
 #elif V8_OS_DARWIN
   // pthread_setname_np is only available in 10.6 or later, so test
   // for it at runtime.
@@ -1422,7 +1436,7 @@
 // keep this version in POSIX as most Linux-compatible derivatives will
 // support it. MacOS and FreeBSD are different here.
 #if !defined(V8_OS_FREEBSD) && !defined(V8_OS_DARWIN) && !defined(_AIX) && \
-    !defined(V8_OS_SOLARIS)
+    !defined(V8_OS_SOLARIS) && !defined(V8_OS_OPENBSD)
 
 namespace {
 #if DEBUG
