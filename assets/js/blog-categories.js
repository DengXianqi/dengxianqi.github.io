// Use the same fragments as the category links at the end of each post.
(() => {
  const filters = document.querySelector('.blog-filters');
  const buttons = Array.from(filters.querySelectorAll('button'));
  const entries = document.querySelectorAll('.blog-entry[data-categories]');

  function filterPosts() {
    const hash = location.hash.slice(1);
    const active = buttons.find(button => encodeURIComponent(button.id) === hash) || buttons[0];
    for (const button of buttons) {
      button.setAttribute('aria-pressed', String(button === active));
    }
    for (const entry of entries) {
      entry.hidden = active.id !== '' && !entry.dataset.categories.split(' ').includes(active.id);
    }
  }

  for (const button of buttons) {
    button.addEventListener('click', () => { location.hash = button.id; });
  }
  window.addEventListener('hashchange', filterPosts);
  filterPosts();
  filters.hidden = false;
})();
