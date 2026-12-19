{% comment %}
  Shared body of the five Policy Fellowship roles in _jobs/.
  Each post supplies its own overview and focus areas; edit the program
  details here so all five stay in step with /policy-fellowship/.
{% endcomment %}

## Your role in the pilot

You take one issue area and make public AI priorities in it legible in policy terms. Over February–August 2027, at about 3–5 hours a week, you will:

- **Map the gaps:** join the Public AI Network's policy gap map work stream, recording where AI policy is missing or thin in your issue area.
- **Translate needs into recommendations:** talk with public AI builders, researchers, and communities, and turn what they need into specific policy recommendations and model policies.
- **Produce resources:** short explainers, briefing notes, and sources that policymakers and staff can use, added to a shared library that outlasts the pilot.
- **Run briefings:** at least one briefing for policymakers or their staff, organized with partner organizations that already have relationships in Washington.

You also join a short **technical primer** at the start of the pilot and the **[Public AI Seminar](/seminar/)**. No prior technical background is required.

## Who should apply

- People who live in or near Washington, DC, for the pilot (February–August 2027). This is a DC-based cohort.
- Policy-focused people, early-career or mid-career, with a background in policy, technology, research, organizing, or law.
- People who can explain hard things plainly and like turning messy needs into concrete proposals.
- People who can work across party lines.

## Ground rules

This fellowship is fiscally sponsored by Metagov, a 501(c)(3). Fellows can write and publish policy recommendations, including model policies. Fellows do not endorse candidates and do not advocate for or against specific bills. Briefings are educational, and you will get guidance on US lobbying rules at the start. Fellows work outside government offices; this is not a placement program.

## Apply

Send a resume and a one-page statement to [hello@publicai.network](mailto:hello@publicai.network?subject=Fellowship%20application), with "Fellowship" in the subject line, by **January 15, 2027**. In the statement, tell us why this issue area matters to you, and describe a time you turned what a community needed into a concrete proposal.

---

This is one of five issue areas in the [Public AI Policy Fellowship](/policy-fellowship/). The program, pay, and timeline are the same for all five; only the focus areas differ. The other issue areas:

{% assign siblings = site.jobs | where: "program", "policy-fellowship" | sort: "order" %}
{% for job in siblings %}{% unless job.url == page.url %}- [{{ job.title }}]({{ job.url | relative_url }})
{% endunless %}{% endfor %}

[← Back to all opportunities](/opportunities/)
