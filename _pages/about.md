---
layout: about
title: about
permalink: /
subtitle: Making AI systems verifiable.

profile:
  align: right
  image: profile.jpg
  more_info: Birmingham, UK and Munich, Germany

selected_papers: true # includes a list of papers marked as "selected={true}"
social: true # includes social icons at the bottom of the page

announcements:
  enabled: true # includes a list of news items
  scrollable: true # adds a vertical scroll bar if there are more than 3 news items
  limit: 5 # leave blank to include all the news in the `_news` folder

latest_posts:
  enabled: false
  scrollable: true # adds a vertical scroll bar if there are more than 3 new posts items
  limit: 3 # leave blank to include all the blog posts
---

<p class="lede">Cryptographic proof of what a model is and does, without revealing what's inside.</p>

<div class="current-roles">
  <div class="role"><span class="role-title">Tech Lead – AI Verification</span><a href="https://aisafety.sg">Singapore AI Safety Hub (SASH)</a></div>
  <div class="role"><span class="role-title">Associate Professor</span><a href="https://www.birmingham.ac.uk">University of Birmingham</a></div>
  <div class="role"><span class="role-title">Associate Member</span><a href="https://zeroth.org">Zeroth Research</a></div>
</div>

I work on making AI systems verifiable. Using cryptography and zero-knowledge proofs, I build tools that prove properties of AI systems without revealing the models or data behind them. Right now I'm focused on moving this work from research into practice, and on AI safety and technical AI governance more broadly.

At the [Singapore AI Safety Hub (SASH)](https://aisafety.sg), I lead the AI Verification team, where we recently open-sourced a prover for LLM inference. At the [University of Birmingham](https://www.birmingham.ac.uk), I'm an Associate Professor in Computer Security. There I lead an [ARIA](https://www.aria.org.uk/)-funded project on [privacy-preserving AI safety verification](https://aria.org.uk/opportunity-spaces/mathematics-for-safe-ai/safeguarded-ai/meet-the-creators/?tabId=scaffolding-sociotechnical-integration&cardId=privacy-preserving-ai-safety-verification) (with [Mirco Giacobbe](https://mircogiacobbe.github.io/) and [Yang Zhang](https://yangzhangalmo.github.io/)) and a [Foresight Institute](https://foresight.org/)-funded project on ZK attestation for AI security (with [Luca Arnaboldi](http://arnaboldiluca.eu/)).

I've always worked between research and building. I spent almost a decade on recursive zk-SNARKs and consensus protocols at [Nimiq](https://nimiq.com), co-founded [Zeroth Research](https://zeroth.org), where I remain an Associate Member, and maintain open-source tools such as [ownscribe](https://github.com/paberr/ownscribe).

## featured

{% assign ownscribe = site.data.github.repos['paberr/ownscribe'] %}

<div class="featured-grid">
  <a class="feature-card" href="https://www.aisafety.sg/blog/cryptography-is-under-threat-is-ai-verification-still-secure">
    <span class="feature-kicker">SASH blog · Dec 2026</span>
    <span class="feature-title">Cryptography is under threat. Is AI verification still secure?</span>
    <span class="feature-desc">What December's cryptography warnings mean for zero-knowledge proofs of inference and secure hardware.</span>
  </a>
  <a class="feature-card" href="https://www.aisafety.sg/research/what-proving-llm-inference-actually-costs-research-note">
    <span class="feature-kicker">SASH research note · Sep 2026</span>
    <span class="feature-title">Towards Proving Frontier-Scale LLM Inference</span>
    <span class="feature-desc">Our open-source prover handles Llama-3.1 8B at 400–1,100× the cost of serving, far below earlier estimates of 10,000–500,000×.</span>
  </a>
  <a class="feature-card" href="https://www.aisafety.sg/blog/zkp-intro">
    <span class="feature-kicker">SASH blog (co-authored) · Sep 2026</span>
    <span class="feature-title">The Math Behind Pacing the Frontier</span>
    <span class="feature-desc">How zero-knowledge proofs could make international AI agreements verifiable.</span>
  </a>
  <a class="feature-card" href="https://github.com/paberr/ownscribe">
    <span class="feature-kicker">Open source{% if ownscribe %} · ★ {{ ownscribe.stargazers_count }}{% endif %}</span>
    <span class="feature-title">ownscribe</span>
    <span class="feature-desc">Local-first meeting transcription and summarization CLI.</span>
  </a>
</div>

## focus areas

<div class="research-tags">
  <span class="r-tag">Verifiable AI Safety</span>
  <span class="r-tag">Zero-Knowledge Proofs for AI &amp; Blockchain</span>
  <span class="r-tag">Security &amp; Privacy of Machine Learning</span>
  <span class="r-tag">Blockchain Security &amp; Compliance</span>
</div>

<div class="about-actions">
  <a class="pill-btn primary" href="mailto:contact@paberr.net">Get in touch</a>
  <a class="pill-btn" href="{{ '/cv/' | relative_url }}">Curriculum Vitae</a>
  <a class="pill-btn" href="{{ '/publications/' | relative_url }}">Publications</a>
  <a class="pill-btn" href="https://scholar.google.com/citations?user=z46F9RgAAAAJ">Google Scholar</a>
</div>
