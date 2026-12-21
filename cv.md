---
layout: page
title: CV
permalink: /cv.html
cv_pdf: assets/CV_Minh Duc Pham.pdf
---
{% for entry in site.data.cv %}
<div class="cv-card">
  <h4 class="cv-card-title" id="{{ entry.title | slugify }}">{{ entry.title }}</h4>
  {%- if entry.type == 'map' -%}
    <table class="cv-map">
      {%- for c in entry.contents -%}
      <tr><td class="cv-map-name">{{ c.name }}</td><td>{{ c.value }}</td></tr>
      {%- endfor -%}
    </table>
  {%- else -%}
    <ul class="cv-list">
      {%- for c in entry.contents -%}
      <li class="cv-item row">
        <div class="col-xs-12 col-sm-3 cv-when">
          <span class="cv-year">{{ c.year }}</span>
        </div>
        <div class="col-xs-12 col-sm-9 cv-what">
          <h5 class="cv-title">{{ c.title }}</h5>
          {%- if c.institution -%}<div class="cv-institution"><i class="fas fa-university"></i> {{ c.institution }}</div>{%- endif -%}
          {%- if c.maindescription -%}<div class="cv-main">{{ c.maindescription }}</div>{%- endif -%}
          {%- if c.description -%}
          <ul class="cv-items">
            {%- for d in c.description -%}<li>{{ d }}</li>{%- endfor -%}
          </ul>
          {%- endif -%}
          {%- if c.linkitems -%}
          <div class="cv-links no-print">
            {%- for l in c.linkitems -%}<a class="cv-btn" href="{% include href.html u=l.link %}" target="_blank">{{ l.linkname }}</a>{%- endfor -%}
          </div>
          {%- endif -%}
        </div>
      </li>
      {%- endfor -%}
    </ul>
  {%- endif -%}
</div>
{% endfor %}
