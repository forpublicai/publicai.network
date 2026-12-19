---
title: Public AI Policy Fellowship
layout: page
permalink: /policy-fellowship/
description: A 2027 pilot for policy fellows who turn what the public AI community needs into resources, briefings, and policy recommendations for policymakers.
image:
  path: /assets/policy-fellowship/card.png
  width: 1200
  height: 630
  alt: "Public AI Policy Fellowship, 2027: turn what public AI needs into policy. Apply by January 15."
---

<style>
.fw-lede { font-size: 1.2rem; line-height: 1.55; margin-bottom: 1.5rem; }
.fw-facts { display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 0; border: 1px solid #dee2e6; border-radius: 6px; margin: 0 0 2.5rem; }
.fw-facts div { padding: 0.9rem 1rem; border-right: 1px solid #dee2e6; }
.fw-facts div:last-child { border-right: 0; }
.fw-facts dt { font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.04em; color: #6c757d; margin: 0; }
.fw-facts dd { margin: 0.2rem 0 0; font-weight: 600; }
.fw-cols { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1rem; margin: 1.25rem 0 2rem; }
.fw-card { border: 1px solid #dee2e6; border-radius: 6px; padding: 1rem 1.15rem; }
.fw-card h3 { margin: 0 0 0.25rem; font-size: 1.05rem; }
.fw-card .fw-who { font-size: 0.85rem; color: #6c757d; margin: 0 0 0.6rem; }
.fw-card p, .fw-card ul { margin-bottom: 0.4rem; font-size: 0.95rem; }
.fw-card ul { margin-left: 1.1rem; }
.fw-card--accent { border-top: 4px solid #007bff; }
.fw-steps { list-style: none; margin: 1rem 0 2rem; padding: 0; counter-reset: fw; }
.fw-steps li { counter-increment: fw; position: relative; padding: 0 0 1.1rem 2.6rem; }
.fw-steps li::before { content: counter(fw); position: absolute; left: 0; top: 0; width: 1.8rem; height: 1.8rem; border-radius: 50%; background: #007bff; color: #fff; font-weight: 700; text-align: center; line-height: 1.8rem; font-size: 0.9rem; }
.fw-steps strong { display: block; }
.fw-placements { list-style: none; margin: 1rem 0 2rem; padding: 0; }
.fw-placements li { border-bottom: 1px solid #e9ecef; padding: 0.9rem 0; }
.fw-placements li:first-child { border-top: 1px solid #e9ecef; }
.fw-placements a { font-weight: 600; font-size: 1.05rem; }
.fw-placements p { margin: 0.3rem 0 0; color: #495057; font-size: 0.95rem; }
.fw-note { background: #f8f9fa; border-left: 4px solid #007bff; padding: 1rem 1.25rem; margin: 1.5rem 0 2rem; }
.fw-note p:last-child { margin-bottom: 0; }
.fw-timeline { width: 100%; margin: 1rem 0 2rem; }
.fw-timeline td:first-child { white-space: nowrap; font-weight: 600; width: 9em; }
@media (max-width: 600px) { .fw-facts div { border-right: 0; border-bottom: 1px solid #dee2e6; } .fw-facts div:last-child { border-bottom: 0; } }
</style>

<p class="fw-lede">Public AI has a lot of builders and not many people translating what they need into policy. The Public AI Policy Fellowship is a 2027 pilot for a small cohort of policy fellows who do that work: map where policy is missing, turn community needs into specific recommendations, and help policymakers and their staff understand public AI.</p>

<dl class="fw-facts">
  <div><dt>Based in</dt><dd>Washington, DC</dd></div>
  <div><dt>Pilot</dt><dd>February–August 2027</dd></div>
  <div><dt>Commitment</dt><dd>3–5 hours/week</dd></div>
  <div><dt>Honorarium</dt><dd>$1,000</dd></div>
  <div><dt>Apply by</dt><dd>January 15, 2027</dd></div>
</dl>

**This is a DC-based cohort.** Fellows meet in person in Washington, DC, and do the rest of the work remotely, so you should live in or near DC for the pilot.

This opportunity is fiscally sponsored by Metagov.

## Why now

**AI doesn't fit Congress's committee map.** It touches commerce, labor, energy, defense, education, and the judiciary at once. Committee staffing today is roughly where it was in the 1980s, and the Office of Technology Assessment is gone. More than 100 new Members have just arrived, and many of them will be learning AI policy on the job.

**Public AI isn't legible in policy terms yet.** The community knows what it needs: compute, data, open models, public institutions that can build and run them. Most of that hasn't been written down as model policies or concrete recommendations a staffer can pick up. For the new Congress, that is where our energy goes.

## What fellows do

Each fellow takes one issue area. Over the seven-month pilot, a fellow:

<ol class="fw-steps">
  <li><strong>Maps the gaps.</strong> Fellows join the Public AI Network's policy gap map work stream, recording where AI policy is missing or thin in their issue area.</li>
  <li><strong>Translates needs into recommendations.</strong> Talk with public AI builders, researchers, and communities, then turn what they need into specific policy recommendations and model policies.</li>
  <li><strong>Produces resources.</strong> Short explainers, briefing notes, and sources that a staffer or official can use without a technical background. Everything goes into a shared library that outlasts the pilot.</li>
  <li><strong>Runs briefings.</strong> At least one briefing for policymakers or their staff, organized with partner organizations that already have relationships in Washington. Congress gets a lot of inbound, so we work through people offices already trust rather than adding to the noise.</li>
  <li><strong>Learns the technology.</strong> A short technical primer at the start of the pilot covers how AI models are built, trained, evaluated, and deployed, and what public compute, data, and open-source AI look like in practice. No prior technical background is needed.</li>
</ol>

Fellows are Congress-oriented, but the work is useful to anyone making AI policy, including state and local officials.

## Choose an issue area {#roles}

The fellowship has five issue areas, with one fellow in each. Each issue area has its own page with its focus areas. Pick the one that fits you best and apply to it; the program, pay, and timeline are the same for all five.

<ul class="fw-placements">
{% assign roles = site.jobs | where: "program", "policy-fellowship" | sort: "order" %}
{% for job in roles %}
  <li>
    <a href="{{ job.url | relative_url }}">{{ job.title }}</a>
    <p>{{ job.summary }}</p>
  </li>
{% endfor %}
</ul>

## Who should apply

- People who live in or near Washington, DC, for the pilot (February–August 2027). This is a DC-based cohort.
- Policy-focused people, early-career or mid-career, with a background in policy, technology, research, organizing, or law.
- People who can explain hard things plainly and like turning messy needs into concrete proposals.
- People who can work across party lines.

Current policymakers and staff who want to attend briefings or suggest topics can [write to us](mailto:hello@publicai.network?subject=Fellowship%20briefings).

## Timeline

<table class="fw-timeline">
  <tr><td>Jan 15, 2027</td><td>Applications due</td></tr>
  <tr><td>Early February</td><td>Cohort announced (we review applications as they arrive)</td></tr>
  <tr><td>February</td><td>Technical primer; fellows join the policy gap map work stream</td></tr>
  <tr><td>March–July</td><td>Recommendations, resources, and briefings</td></tr>
  <tr><td>August</td><td>Recommendations published; shared library handed off</td></tr>
</table>

## Ground rules

<div class="fw-note">
<p>The fellowship is run through Metagov, a 501(c)(3), and is subject to US law on lobbying and political activity. The lines are clear and easy to keep.</p>
<ul>
  <li><strong>Model policies, yes.</strong> Fellows can research, write, and publish recommendations for policy interventions, including model policies.</li>
  <li><strong>No endorsements.</strong> Fellows do not endorse candidates, and do not advocate for or against specific bills.</li>
  <li><strong>Education, not lobbying.</strong> Briefings share information. Fellows get guidance on lobbying rules at the start of the pilot, and we review briefing plans and materials with care.</li>
  <li><strong>Open across parties.</strong> Briefings and resources are open to policymakers and staff from both parties.</li>
  <li><strong>Not a placement program.</strong> Fellows work outside government offices.</li>
</ul>
</div>

## Where this is headed

The pilot is deliberately small. If it works, we plan to grow the cohort, the issue areas, and the stipend. Placing fellows inside congressional offices is a different model, with its own legal requirements. If we go there, we would do it in partnership with an established placement program rather than on our own. Growing this takes funding and partners. If you can help with either, [get in touch](mailto:hello@publicai.network?subject=Supporting%20the%20fellowship).

## Apply

Choose an [issue area](#roles) and send a resume and a one-page statement to [hello@publicai.network](mailto:hello@publicai.network?subject=Fellowship%20application), with "Fellowship" in the subject line, by **January 15, 2027**. We review applications as they arrive, so applying early helps.

---

The Public AI Policy Fellowship is organized by the [Public AI Network](/) and fiscally sponsored by Metagov.
