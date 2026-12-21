---
layout: page
title: projects
permalink: /project.html
---
<div class="pub-list">
{%- assign cur = "" -%}
{%- for p in site.data.projects -%}
  {%- if p.year != cur -%}
    {%- assign cur = p.year -%}
    <h2 class="pub-year">{{ cur }}</h2>
  {%- endif -%}
  <div class="pub-item row">
    <div class="col-xs-12 col-sm-2 pub-thumb">
      <img src="{% include href.html u=p.image %}" alt="{{ p.title | escape }}" loading="lazy">
    </div>
    <div class="col-xs-12 col-sm-8 pub-body">
      <div class="pub-title">{{ p.title }}</div>
      <div class="pub-venue"><em>{{ p.venue | split: ',' | first }}</em>, {{ p.year }}</div>
      {%- if p.links -%}
      <div class="pub-links">
        {%- for l in p.links -%}<a class="pub-btn" href="{% include href.html u=l.url %}" target="_blank">{{ l.name }}</a>{%- endfor -%}
      </div>
      {%- endif -%}
    </div>
  </div>
{%- endfor -%}
</div>
