---
layout: page
title: blog
permalink: /blog.html
mathjax: true
---
<ul class="post-list">
{%- for post in site.data.blog -%}
  <li>
    <h2 class="post-title"><a href="{% include href.html u=post.url %}">{{ post.title }}</a></h2>
    {%- if post.date != "" -%}<p class="post-meta">{{ post.date | date: "%B %-d, %Y" }}</p>{%- endif -%}
    {%- if post.description != "" -%}<p class="post-desc">{{ post.description }}</p>{%- endif -%}
  </li>
{%- endfor -%}
</ul>
