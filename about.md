---
layout: page
title: About me
description: Some info about myself and my career.
nav_title: About
url: /about/
permalink: /about/
---

<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "Person",
    "name": "Brian Clifton",
    "@id":"https://clifton.io/about/#person",
    "nationality": "American",
    "gender": "Male",
    "jobTitle": "Software Engineer",
    "url": "https://clifton.io/",
    "image": {{ '/assets/landing-portrait.jpg' | absolute_url | jsonify }},
    "knowsLanguage":
    [
        "English",
        "Spanish"
    ],
    "sameAs":
    [
{%- for entry in site.data.accounts %}
        {{ entry[1].url | jsonify }}{% unless forloop.last %},{% endunless %}
{%- endfor %}
    ]
}
</script>

I joined **Brave** in 2016 where I work on the [Brave web browser](https://brave.com).
As the VP of Engineering, I get to manage development on the Desktop, Android, and iOS versions of the product.
It's been amazing seeing our company and product grow!

<div class="about-pictures">
  {% include photo.html src="about-brave-together-2017.png" alt="The Brave team together in 2017" link="false" %}

  {% include photo.html src="about-brave-brendan.jpg" alt="With Brendan at the Brave office" height="200" link="false" %}
  {% include photo.html src="about-brave-chrome-cake.jpg" alt='Cake from the Chrome team: "Congratulations on launching Brave 1.0! Love, Chrome"' height="200" link="false" %}
  {% include photo.html src="about-brave-cake-cut.jpg" alt="Cutting the cake at a Brave celebration" height="200" link="false" %}
</div>

-----

<table id="about-me">
  <tr>
    <td>
      <div class="badge badge-godaddy"></div>
    </td>
    <td>
<div markdown="1">
  Before **Brave**, I spent 8 years as a developer at **GoDaddy** working on different hosting products (2008 - 2016). These included dedicated hosting, VPS (virtual private server), shared hosting, and their associated UIs.

  Before **GoDaddy**, I was in the manufacturing (TMG) organization at **Intel** (2005 – 2008). I worked on middleware products (COM/DCOM, guaranteed delivery services, etc) used at the D1D factory in Hillsboro, Oregon. D1D is/was the flagship factory where the ground-breaking process engineering took place for processors. Products I worked on were used in the 1264 (65nm), 1266 (45nm) and 1268 (32nm) processes.

  Before **Intel** and **GoDaddy**, I also worked for several small businesses in the payment processing industry.
</div>
    </td>
    <td>
      <div class="badge badge-intel"></div>
    </td>
  </tr>
</table>

<div class="about-pictures">
  {% include photo.html src="about-intel.png" alt="Intel LTD Automation Ops Challenge 2007 team photo collage" height="250" link="false" %}
  {% include photo.html src="about-godaddy.jpg" alt="At a GoDaddy event" height="250" link="false" %}
</div>

-----

Some friends and I formed **Morgopolis Studios, LLC** in 2012 and released our first video game, [Magicians &amp; Looters](http://mal-game.com/), for the Xbox 360 Indie Games marketplace. It’s also available [for PC on Steam](https://store.steampowered.com/app/284180/Magicians__Looters/).

<div class="about-pictures">
  {% include photo.html src="about-mal-uat.jpg" alt="Working on Magicians & Looters in a UAT computer lab" height="140" link="false" %}
  {% include photo.html src="about-mal-screencap.jpg" alt="Magicians & Looters gameplay screenshot" height="140" link="false" %}
  {% include photo.html src="about-mal-team.jpg" alt="The Morgopolis Studios team" height="140" link="false" %}
</div>

-----

I’ve been writing software since the early 1990s (when I was 10 or 11 years old) and I still love it. I attended and got a bachelor's degree from **UAT** (University of Advancing Technology) here in the valley (Tempe, Arizona, USA).

<div class="about-pictures">
  {% include photo.html src="about-old-performa-476.png" alt="At my Macintosh Performa 476 in the 1990s" height="250" link="false" %}
  {% include photo.html src="about-old-apartment-tempe.jpg" alt="My old apartment in Tempe" height="250" link="false" %}
</div>
