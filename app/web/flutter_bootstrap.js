{{flutter_js}}
{{flutter_build_config}}
// The server sends no cross-origin isolation headers, which would block the
// payment and sign-in pages it opens, so the WebAssembly build runs on one
// thread by design: no need to warn about it in the console.
_flutter.loader.load({
  config: {
    suppressMultithreadingWarning: true,
  },
});
