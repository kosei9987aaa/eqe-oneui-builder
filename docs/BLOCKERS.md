# Blockers to a real public download / XDA reopen

Thread closed 2026-12-18 by Badger50: placeholder threads need a
download link + kernel source; report the thread to reopen once ready.
Kernel source: solved (docs/KERNEL-SOURCE.md). Download: not yet.

1. **Donor availability.** Exact donor S918BXXU8ZYC3 is a One UI 7
   beta Samsung no longer serves. Users cannot legally/easily obtain
   it. Fix: rebase port to stable One UI 7 (e.g. DYD9), retest on
   eqe, or find a legitimate donor source. Biggest blocker.
2. **Patch set extraction.** Working port patches currently live in
   the maintainer's local build tree as modified images. They must be
   extracted as reviewable diffs/config (smali diffs, props, graft
   lists) with no Samsung blobs, then proven to reproduce a booting
   image from a clean donor dump.
3. **In-build fixes before public test:**
   - Prevent permission APEX mainline update (factory 351112300 only;
     bad update 373041740 crashes permission manager).
   - Bake Play services location permission grants (currently manual
     adb commands after wipe).
4. **Flash/rollback packaging.** Public instructions + scripts must
   include stock rollback, hub-port/fastbootd notes, clean-flash
   requirement, global-variant warning (untested; stock cross-flash
   reports suggest it may work, not promised).
5. **Hosting.** Builder repo (scripts only) can go on GitHub; the
   built ROM itself must not be uploaded (Samsung proprietary
   material). Download link for XDA = builder repo release.
   Needs maintainer go before any push.
