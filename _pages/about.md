---
layout: about
title: About
permalink: /
subtitle: Backend engineer in Pune, India
profile:
  align: right
  image: desk.svg
---

<div class="intro" markdown="1">
I work on software that helps teams discover and monitor devices on their networks. I use Python, Kafka, Elasticsearch and Linux. I especially enjoy figuring out why something works in one environment and fails in another.

At home, I run a small Proxmox lab and write tools for Linux. I also keep a collection of [programming wallpapers](https://github.com/priyaranjankumar/Cool-Programming-Wallpapers).

<div class="links">
  <a href="https://github.com/{{ site.data.socials.github_username }}">GitHub {% include arrow.liquid %}</a>
  <a href="https://www.linkedin.com/in/{{ site.data.socials.linkedin_username }}/">LinkedIn {% include arrow.liquid %}</a>
  <a href="https://dev.to/priyaranjankumar">DEV {% include arrow.liquid %}</a>
</div>
</div>

{% include projects.liquid %}

<section id="experience" aria-labelledby="work-title">
  <h2 id="work-title">Experience</h2>
  {% for role in site.data.experience %}
    <div class="role">
      <h3>{{ role.company }} <span>{{ role.title }}</span></h3>
      <span class="dates">{{ role.dates }}</span>
      {% if role.description %}<p>{{ role.description }}</p>{% endif %}
    </div>
  {% endfor %}
</section>

<section id="education" aria-labelledby="education-title">
  <h2 id="education-title">Education</h2>
  <div class="role">
    <h3>Lovely Professional University</h3>
    <span class="dates">2016 – 2020</span>
    <p>B.Tech. in Computer Science</p>
  </div>
</section>
