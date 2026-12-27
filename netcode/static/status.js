"use strict";

// The one-time key exists only in the initial POST response. Never persist
// it in local storage, URLs or analytics. Revisit / to clear it, even on back.
const dashboard = document.querySelector(".dashboard");
const setup = document.getElementById("setup");
const poll = document.getElementById("poll");
const hint = poll.textContent;
const refresh = () => {
  if (setup) setup.remove();
  location.replace("/");
};

if (setup) {
  const timer = document.getElementById("timer");
  const end = Date.now() + Number(setup.dataset.lifetime) * 1000;
  const tick = () => {
    const left = Math.ceil((end - Date.now()) / 1000);
    if (left <= 0) return refresh();
    timer.textContent = Math.floor(left / 60) + ":" + String(left % 60).padStart(2, "0") + " left";
  };
  tick();
  setInterval(tick, 1000);
}

async function checkStatus() {
  try {
    const response = await fetch("/status", { cache: "no-store", redirect: "error" });
    if (response.status === 401) return refresh();
    if (!response.ok) throw new Error();
    const data = await response.json();
    if (data.version !== dashboard.dataset.version) return refresh();
    poll.textContent = hint;
  } catch {
    poll.textContent = "Connection interrupted. Trying again…";
  }
  setTimeout(checkStatus, setup ? 3000 : 15000);
}
window.addEventListener("pageshow", event => {
  if (event.persisted) refresh();
});
setTimeout(checkStatus, setup ? 3000 : 15000);
