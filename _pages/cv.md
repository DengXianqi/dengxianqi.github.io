---
layout: archive
title: "CV"
permalink: /cv/
author_profile: true
redirect_from:
  - /resume
---
{% assign cv_url = site.cv_pdf | relative_url %}

<a href="{{ cv_url }}" target="_blank" rel="noopener">Open CV in a new tab</a> · <a href="{{ cv_url }}" download>Download PDF</a>

<object class="pdf-frame" data="{{ cv_url }}#view=FitH" type="application/pdf" aria-label="{{ site.author.name }}’s curriculum vitae">
  <p>Your browser cannot display this PDF. <a href="{{ cv_url }}">View the CV directly</a>.</p>
</object>

<script>
  if (navigator.pdfViewerEnabled === false) {
    document.querySelector('.pdf-frame').style.height = 'auto';
  }
</script>

<style>
.pdf-frame {
  display: block;
  width: 100%;
  height: calc(100vh - 140px);
  max-height: 95vh;
  border: 1px solid var(--global-border-color);
  border-radius: 8px;
}
.pdf-frame p {
  margin: 1em;
}
</style>
