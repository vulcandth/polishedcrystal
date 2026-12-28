"use strict";

// Only the read-only data changes. Leave the search form and open help intact.
let live = document.getElementById("live");
const note = document.getElementById("update-note");
const refresh = document.getElementById("refresh");
const interval = live.classList.contains("offers") ? 15000 : 5000;
const label = `Updates every ${interval / 1000} seconds.`;
let timer;
let pending = false;

async function update() {
  if (pending || document.hidden) return;
  pending = true;
  clearTimeout(timer);
  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 10000);
  try {
    const response = await fetch(refresh.href, {
      headers: { "X-Update": "live" }, cache: "no-store", redirect: "error", signal: controller.signal
    });
    if (!response.ok) throw new Error();
    const html = await response.text();
    const next = new DOMParser().parseFromString(html, "text/html").getElementById("live");
    if (!next) throw new Error();
    if (live.dataset.signed !== next.dataset.signed) {
      location.reload();
      return;
    }
    if (!live.isEqualNode(next)) {
      const focus = live.contains(document.activeElement) && document.activeElement.href;
      live.replaceWith(next);
      live = next;
      if (focus) {
        const links = [...live.querySelectorAll("a")];
        (links.find(link => link.href === focus) || refresh).focus({ preventScroll: true });
      }
    }
    if (note.textContent !== label) note.textContent = label;
  } catch {
    live.classList.add("stale");
    note.textContent = "Update delayed. Retrying…";
  } finally {
    clearTimeout(timeout);
    pending = false;
    timer = setTimeout(update, interval);
  }
}

refresh.addEventListener("click", event => {
  if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
  event.preventDefault();
  note.textContent = "Refreshing…";
  update();
});
document.addEventListener("visibilitychange", update);
window.addEventListener("pageshow", event => {
  if (event.persisted) update();
});
note.textContent = label;
timer = setTimeout(update, interval);
