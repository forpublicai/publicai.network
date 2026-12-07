{% comment %}
  Shared body of /opportunities/ and /jobs/. The two pages differ only in
  their headline; edit the listing here.
{% endcomment %}

The movement for public AI is a political movement and open-source community working to foster public AI. As part of our work, we offer some roles which are traditionally funded and others of which are more informal and independent but no less important, as is typical in an open-source community.

{% comment %}
  Congressional Fellowship banner, hidden while the fellowship is in review.
  The fellowship page and its role pages stay live at their URLs; to launch,
  remove this comment wrapper and the `listed: false` lines in _jobs/.
{% endcomment %}
{% comment %}
<div style="background: #f8f9fa; border-left: 4px solid #007bff; padding: 1.25rem 1.5rem; margin: 1.5rem 0 2rem;">
  <strong>New: Public AI Congressional Fellowship</strong>
  <p style="margin: 0.5rem 0 0;">A spring 2027 pilot: 5 fellows (3–5 hours/week, $1,000 honorarium) run a cross-partisan study group on AI for congressional staff and connect Washington with the districts. Current Hill staff can join the briefings too. Apply by January 15, 2027. <a href="/opportunities/fellowship/">Learn more →</a></p>
</div>
{% endcomment %}

Also take a look at the [“help wanted” issues on our GitHub](https://github.com/forpublicai/publicai.network/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22). Rule of thumb for people posting jobs: if your job is or could be titled "Public AI (Role)", then post it here.

<style>
.job-section {
  margin: 2.5rem 0 1rem;
}

.job-section h2 {
  margin-bottom: 0.5rem;
}

.job-list {
  list-style: none;
  padding: 0;
  margin: 1rem 0 0;
}

.job-list li {
  border-bottom: 1px solid #e9ecef;
  padding: 1.25rem 0;
}

.job-list li:first-child {
  border-top: 1px solid #e9ecef;
}

.job-list a {
  color: #007bff;
  text-decoration: none;
  font-weight: 600;
  font-size: 1.1rem;
}

.job-list a:hover {
  text-decoration: underline;
}

.job-list--filled a {
  color: #495057;
}

.job-meta {
  display: block;
  margin-top: 0.35rem;
  font-size: 0.9rem;
  color: #6c757d;
}

.job-summary {
  margin: 0.5rem 0 0;
  color: #495057;
  line-height: 1.5;
}

.job-badge {
  display: inline-block;
  margin-left: 0.5rem;
  padding: 0.1rem 0.45rem;
  font-size: 0.75rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.03em;
  color: #6c757d;
  background: #f1f3f5;
  border-radius: 4px;
  vertical-align: middle;
}
</style>

<div class="job-section">
  <ul class="job-list">
  {% assign open_jobs = site.jobs | where: "status", "open" | where_exp: "job", "job.listed != false" | sort: "order" %}
  {% assign open_job_groups = open_jobs | group_by: "date_posted" | sort: "name" | reverse %}
  {% for group in open_job_groups %}
    {% for job in group.items %}
    <li>
      <a href="{{ job.url | relative_url }}">{{ job.title }}</a>
      <span class="job-meta">
        {% if job.host %}{{ job.host }} · {% endif %}{{ job.location }} · {{ job.commitment }}{% if job.compensation %} · {{ job.compensation }}{% endif %}
      </span>
      {% if job.summary %}
      <p class="job-summary">{{ job.summary }}</p>
      {% endif %}
    </li>
    {% endfor %}
  {% endfor %}
  </ul>
</div>

<div class="job-section">
  <h2 id="filled-roles">Filled roles</h2>
  <ul class="job-list job-list--filled">
  {% assign filled_jobs = site.jobs | where: "status", "filled" | where_exp: "job", "job.listed != false" | sort: "order" %}
  {% assign filled_job_groups = filled_jobs | group_by: "date_posted" | sort: "name" | reverse %}
  {% for group in filled_job_groups %}
    {% for job in group.items %}
    <li>
      {% if job.external_url %}
      <a href="{{ job.external_url }}" target="_blank" rel="noopener noreferrer">{{ job.title }}</a>
      {% else %}
      <a href="{{ job.url | relative_url }}">{{ job.title }}</a>
      {% endif %}
      <span class="job-badge">Filled</span>
      <span class="job-meta">
        {% if job.host %}{{ job.host }} · {% endif %}{{ job.location }}{% if job.commitment %} · {{ job.commitment }}{% endif %}{% if job.compensation %} · {{ job.compensation }}{% endif %}
      </span>
      {% if job.summary %}
      <p class="job-summary">{{ job.summary }}</p>
      {% endif %}
    </li>
    {% endfor %}
  {% endfor %}
  </ul>
</div>
