(function () {
  // Dark mode toggle
  var root = document.documentElement;
  document.querySelectorAll(".theme-toggle").forEach(function (btn) {
    btn.addEventListener("click", function () {
      var next = root.getAttribute("data-theme") === "dark" ? "light" : "dark";
      root.setAttribute("data-theme", next);
      try { localStorage.setItem("theme", next); } catch (e) {}
    });
  });

  // Mobile menu
  var toggle = document.querySelector(".nav-toggle");
  var links = document.getElementById("nav-links");
  if (toggle && links) {
    toggle.addEventListener("click", function () {
      var open = links.classList.toggle("open");
      toggle.setAttribute("aria-expanded", open ? "true" : "false");
    });
  }

  // Abstract / BibTeX panels
  document.querySelectorAll("[data-toggle]").forEach(function (btn) {
    btn.addEventListener("click", function () {
      var panel = document.getElementById(btn.getAttribute("data-toggle"));
      if (!panel) return;
      var show = panel.hidden;
      // Close sibling panels in the same card so only one is open at a time.
      var card = btn.closest(".pub");
      if (card) {
        card.querySelectorAll(".pub-panel").forEach(function (p) { p.hidden = true; });
        card.querySelectorAll("[data-toggle]").forEach(function (b) { b.setAttribute("aria-expanded", "false"); });
      }
      panel.hidden = !show;
      btn.setAttribute("aria-expanded", show ? "true" : "false");
    });
  });

  // Copy BibTeX
  document.querySelectorAll("[data-copy]").forEach(function (btn) {
    btn.addEventListener("click", function () {
      var el = document.getElementById(btn.getAttribute("data-copy"));
      if (!el || !navigator.clipboard) return;
      navigator.clipboard.writeText(el.textContent).then(function () {
        var old = btn.innerHTML;
        btn.innerHTML = '<i class="fa-solid fa-check"></i> Copied';
        setTimeout(function () { btn.innerHTML = old; }, 1500);
      });
    });
  });

  // Publication filters (publications page)
  var filterBtns = document.querySelectorAll(".filter-btn");
  filterBtns.forEach(function (btn) {
    btn.addEventListener("click", function () {
      var f = btn.getAttribute("data-filter");
      filterBtns.forEach(function (b) { b.classList.toggle("active", b === btn); b.setAttribute("aria-pressed", b === btn ? "true" : "false"); });
      document.querySelectorAll(".pub[data-tags]").forEach(function (card) {
        var tags = card.getAttribute("data-tags").split(" ");
        card.hidden = !(f === "all" || tags.indexOf(f) !== -1);
      });
      // Hide year headings whose papers are all filtered out.
      document.querySelectorAll(".pub-year-group").forEach(function (g) {
        var any = g.querySelector(".pub:not([hidden])");
        g.hidden = !any;
      });
    });
  });
})();

// Blog tag filter (blog page): buttons and ?tag= in the URL
(function () {
  var buttons = document.querySelectorAll(".blog-tag-filter");
  if (!buttons.length) return;
  function apply(tag) {
    buttons.forEach(function (b) { b.classList.toggle("active", b.getAttribute("data-tag") === tag); });
    document.querySelectorAll(".post-item").forEach(function (li) {
      li.hidden = tag && (" " + li.getAttribute("data-tags") + " ").indexOf(" " + tag + " ") === -1;
    });
  }
  function setTag(tag) {
    apply(tag);
    var url = new URL(window.location);
    if (tag) url.searchParams.set("tag", tag); else url.searchParams.delete("tag");
    history.replaceState(null, "", url);
  }
  buttons.forEach(function (b) { b.addEventListener("click", function () { setTag(b.getAttribute("data-tag")); }); });
  document.querySelectorAll("[data-tag-link]").forEach(function (a) {
    a.addEventListener("click", function (e) { e.preventDefault(); setTag(a.getAttribute("data-tag-link")); window.scrollTo({ top: 0, behavior: "smooth" }); });
  });
  apply(new URLSearchParams(window.location.search).get("tag") || "");
})();
