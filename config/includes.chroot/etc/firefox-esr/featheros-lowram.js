// FeatherOS Low-RAM Firefox ESR Configuration (prevents OOM crashes on 256MB-512MB VMs)
pref("dom.ipc.processCount", 1);
pref("browser.tabs.unloadOnLowMemory", true);
pref("layers.acceleration.disabled", true);
pref("gfx.webrender.software", true);
pref("browser.cache.memory.capacity", 16384);
pref("browser.sessionhistory.max_total_viewers", 1);
