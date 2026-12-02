// Closing is independent of image loading and animation completion.
document.addEventListener("DOMContentLoaded", () => {
  const thumbnails = document.querySelectorAll(".publications img.preview");
  if (!thumbnails.length) return;

  const dialog = document.createElement("dialog");
  dialog.className = "publication-preview";
  dialog.setAttribute("aria-label", "Publication image preview");
  const close = document.createElement("button");
  close.type = "button";
  close.className = "publication-preview-close";
  close.setAttribute("aria-label", "Close image preview");
  close.textContent = "×";
  const image = document.createElement("img");
  const status = document.createElement("p");
  status.setAttribute("role", "status");
  dialog.append(close, image, status);
  document.body.append(dialog);

  image.addEventListener("load", () => {
    status.textContent = "";
  });
  image.addEventListener("error", () => {
    status.textContent = "Image could not be loaded. Click anywhere or press Escape to close.";
  });
  dialog.addEventListener("click", () => dialog.close());

  function openPreview(thumbnail) {
    image.alt = thumbnail.alt || "Publication image";
    status.textContent = "Loading image…";
    image.src = thumbnail.dataset.zoomSrc || thumbnail.currentSrc || thumbnail.src;
    dialog.showModal();
    close.focus();
  }

  thumbnails.forEach((thumbnail) => {
    thumbnail.tabIndex = 0;
    thumbnail.setAttribute("role", "button");
    thumbnail.setAttribute("aria-haspopup", "dialog");
    thumbnail.addEventListener("click", () => openPreview(thumbnail));
    thumbnail.addEventListener("keydown", (event) => {
      if (event.key === "Enter" || event.key === " ") {
        event.preventDefault();
        openPreview(thumbnail);
      }
    });
  });
});
