---
layout: page
title: Contact me
description: How to get in touch with me, plus other sites where I have an account.
nav_title: Contact me
url: /contact/
permalink: /contact/
---

<div class="contact-card email-card">
  <img class="contact-card-icon" src="{{ '/assets/icons/email.svg' | versioned | relative_url }}" alt="Email" width="48" height="48" />
  <span>If you wanted to reach out and say hi, the preferred way is email:</span>
  <strong class="email-address">brian [at] clifton.me</strong>
</div>

## Elsewhere on the web

Other sites where I have an account:

<ul class="account-list">
{%- for entry in site.data.accounts -%}
  {%- assign account = entry[1] %}
  <li>
    <a class="contact-card account-card" href="{{ account.url }}" rel="me">
      <img class="contact-card-icon" src="{{ account.icon | versioned | relative_url }}" alt="" width="48" height="48" />
      <span class="account-description">{{ account.description }}</span>
      <span class="account-handle">{{ account.handle }}</span>
      <span class="account-name">{{ account.name }}</span>
    </a>
  </li>
{%- endfor %}
</ul>
