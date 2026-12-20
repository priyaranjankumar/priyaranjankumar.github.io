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
I work mostly with Python, Kafka and Elasticsearch on Linux. The part I enjoy most is getting software running in a customer’s environment and figuring out what went wrong when it breaks.

At home, I run a small Proxmox lab and write tools for it. I also keep a collection of [programming wallpapers](https://github.com/priyaranjankumar/Cool-Programming-Wallpapers).

<div class="links">
  <a href="https://github.com/{{ site.data.socials.github_username }}">GitHub {% include arrow.liquid %}</a>
  <a href="https://www.linkedin.com/in/{{ site.data.socials.linkedin_username }}/">LinkedIn {% include arrow.liquid %}</a>
  <a href="https://dev.to/priyaranjankumar">DEV {% include arrow.liquid %}</a>
</div>
</div>

{% include projects.liquid %}
{% include blog.liquid %}

<section id="experience" aria-labelledby="work-title">
  <h2 id="work-title">Experience</h2>
  {% assign employers = site.data.experience | group_by: "company" %}
  {% for employer in employers %}
    <div class="employer">
      <h3>{{ employer.name }}</h3>
      <ol class="roles">
        {% for role in employer.items %}
          <li class="role">
            <h4>{{ role.title }}</h4>
            <span class="dates">{{ role.dates }}</span>
            {% if role.description %}<p>{{ role.description }}</p>{% endif %}
            {% if role.highlights %}
              <ul class="highlights">
                {% for item in role.highlights %}
                  <li>{{ item | escape }}</li>
                {% endfor %}
              </ul>
            {% endif %}
          </li>
        {% endfor %}
      </ol>
    </div>
  {% endfor %}
</section>

<section id="certifications" aria-labelledby="certifications-title">
  <h2 id="certifications-title">Certifications</h2>
  <ul class="certificates">
    <li>Microsoft Certified: Azure AI Fundamentals</li>
    <li>Microsoft Certified: Azure Fundamentals</li>
  </ul>
</section>

<section id="education" aria-labelledby="education-title">
  <h2 id="education-title">Education</h2>
  <div class="role">
    <h3>Lovely Professional University</h3>
    <span class="dates">2016 – 2020</span>
    <p>B.Tech. in Computer Science</p>
  </div>
</section>
