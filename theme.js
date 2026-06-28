const toggleBtn = document.getElementById("themeToggle");
const body = document.body;
const icon = toggleBtn.querySelector("i");

if (localStorage.getItem("theme") === "dark") {
  body.classList.add("dark");
  icon.className = "bi bi-sun-fill";
}

toggleBtn.addEventListener("click", () => {
  body.classList.toggle("dark");

  if (body.classList.contains("dark")) {
    localStorage.setItem("theme", "dark");
    icon.className = "bi bi-sun-fill";
  } else {
    localStorage.setItem("theme", "light");
    icon.className = "bi bi-moon-fill";
  }
});