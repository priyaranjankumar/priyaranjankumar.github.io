const contents = document.querySelector('.documentation aside details');
if (contents && window.matchMedia('(max-width: 840px)').matches) {
  contents.open = false;
}

const body = document.querySelector('.readme-body[data-repo]');
if (body && contents) {
  refreshReadme().catch(() => {
    // The static copy and its contents list work even when Pages is unavailable.
  });
}

async function refreshReadme() {
  const { repo, sha, fetched } = body.dataset;
  const response = await fetch(`/${encodeURIComponent(repo)}/readme.json`, {
    mode: 'same-origin', redirect: 'error', cache: 'no-cache'
  });
  if (!response.ok) return;
  const data = await response.json();
  if (data.repo !== repo || data.sha === sha || !/^[a-f0-9]{40}$/.test(data.sha) ||
      !Number.isInteger(data.fetched_at) || data.fetched_at < Number(fetched) ||
      typeof data.html !== 'string') return;

  // The publisher sanitizes the markup. Validate it before attaching any nodes.
  const template = document.createElement('template');
  template.innerHTML = data.html;
  const fragment = template.content;
  if (!fragment.textContent.trim() || !validMarkup(fragment)) return;

  const links = Array.from(fragment.querySelectorAll('h2[id]'), heading => {
    const link = document.createElement('a');
    link.href = '#' + heading.id;
    link.textContent = heading.textContent;
    return link;
  });
  const target = location.hash && decodeURIComponent(location.hash.slice(1));
  const follow = target && (!window.scrollY || body.querySelector(':target'));
  body.replaceChildren(fragment);
  contents.replaceChildren(contents.querySelector('summary'), ...links);
  contents.closest('aside').hidden = !links.length;

  // The requested anchor may only exist in the newer README.
  if (follow && body.contains(document.getElementById(target))) location.replace(location.hash);
}

function validMarkup(fragment) {
  const tags = new Set('h2 h3 h4 h5 h6 p br hr ul ol li blockquote em strong del a pre code table thead tbody tr th td details summary kbd sup sub div img'.split(' '));
  for (const node of fragment.querySelectorAll('*')) {
    if (!tags.has(node.localName)) return false;
    for (const { name, value } of node.attributes) {
      if (name === 'href' && node.localName === 'a' && /^https?:$/.test(new URL(value, location.href).protocol)) continue;
      if (name === 'src' && node.localName === 'img' && new URL(value, location.href).href.startsWith(location.origin + '/assets/img/')) continue;
      if (!['id', 'class', 'alt', 'start', 'tabindex'].includes(name)) return false;
    }
  }
  return true;
}
