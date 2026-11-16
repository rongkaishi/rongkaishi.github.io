---
layout: page
title: research
permalink: /research/
description: # Interaction, play, and knowledge work in extended reality.
nav: true
nav_order: 3
---

<style>
  .research-areas { display: grid; gap: 2rem; margin-top: 1.5rem; }
  .research-area { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 1.5rem; padding: 1.25rem; border: 1px solid var(--global-divider-color, #ddd); border-radius: .5rem; scroll-margin-top: 6rem; }
  .research-area figure { margin: 0; min-width: 0; }
  .research-area img { display: block; width: 100%; aspect-ratio: 25 / 18; object-fit: contain; border-radius: .25rem; }
  .research-area h2 { font-size: 1.35rem; margin: 1rem 0 .5rem; }
  .research-area figcaption p { font-size: .95rem; margin: 0; color: var(--global-text-color-light, #666); }
  .research-themes { display: grid; grid-auto-rows: 1fr; gap: .8rem; list-style: none; margin: 0; padding: 0; min-width: 0; }
  .research-themes li { display: flex; min-width: 0; }
  .research-theme { display: flex; flex-direction: column; justify-content: center; width: 100%; padding: 1rem 1.1rem; border: 1px solid var(--global-divider-color, #ddd); border-radius: .25rem; color: var(--global-text-color, #222); text-decoration: none; overflow-wrap: anywhere; }
  .research-theme strong { display: flex; justify-content: space-between; align-items: baseline; gap: .75rem; color: var(--global-theme-color, #7356b5); font-size: 1.05rem; font-weight: 500; }
  .research-theme p { margin: .4rem 0 0; font-size: .9rem; color: var(--global-text-color-light, #666); line-height: 1.5; }
  .research-theme:hover { border-color: var(--global-theme-color, #7356b5); text-decoration: none; }
  .research-theme:focus-visible { outline: 2px solid var(--global-theme-color, #7356b5); outline-offset: 3px; }
  @media (max-width: 700px) {
    .research-area { grid-template-columns: minmax(0, 1fr); padding: 1rem; gap: 1rem; }
    .research-themes { grid-auto-rows: auto; }
    .research-area img { max-height: 280px; }
  }
</style>

<div class="research-areas">
{% for area in site.data.research %}
  <section class="research-area" id="{{ area.id }}" aria-labelledby="{{ area.id }}-title">
    <figure>
      <img src="{{ area.image | relative_url }}" alt="{{ area.image_alt | escape }}" width="500" height="360" loading="lazy">
      <figcaption>
        <h2 id="{{ area.id }}-title">{{ area.title }}</h2>
        <p>{{ area.description }}</p>
      </figcaption>
    </figure>
    <ul class="research-themes" aria-label="{{ area.title | escape }} sub-themes">
    {% for theme in area.themes %}
      <li>
        <a class="research-theme" href="{{ theme.url | relative_url }}">
          <strong>{{ theme.title }} <span aria-hidden="true">&rarr;</span></strong>
          <p>{{ theme.description }}</p>
        </a>
      </li>
    {% endfor %}
    </ul>
  </section>
{% endfor %}
</div>
