<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:atom="http://www.w3.org/2005/Atom"
  exclude-result-prefixes="atom">
  <xsl:output method="html" version="5.0" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title>Atom feed — Arsh</title>
        <link rel="icon" href="data:,"/>
        <link rel="stylesheet" href="/style.css"/>
      </head>
      <body>
        <a class="skip" href="#main">Skip to content</a>

        <header class="bar">
          <div class="wrap">
            <p class="promise">no trackers · no cookies · no JavaScript (it knows what it did)</p>
            <nav aria-label="Site">
              <a href="/#manifesto">manifesto</a>
              <a href="/#build">what I build</a>
              <a href="/posts/">posts</a>
              <a href="/#keys">keys</a>
              <a href="/#contact">contact</a>
            </nav>
          </div>
        </header>

        <main id="main" class="wrap" tabindex="-1">
          <section class="page-head">
            <p class="kicker"><a href="/posts/">Posts</a></p>
            <h1>Atom feed</h1>
            <p class="lede">This is a web feed for feed readers. Copy the URL below into your reader to subscribe — no account, no email, no tracking.</p>
          </section>

          <section class="sec">
            <h2>Subscribe</h2>
            <div>
              <p class="prose"><code><xsl:value-of select="/atom:feed/atom:link[@rel='self']/@href"/></code></p>
              <p class="soon">Paste this address into any Atom/RSS reader (NetNewsWire, Miniflux, Thunderbird, Newsboat, etc.).</p>
            </div>
          </section>

          <section class="sec">
            <h2>Recent posts</h2>
            <div>
              <ul class="postlist">
                <xsl:for-each select="/atom:feed/atom:entry">
                  <li>
                    <time>
                      <xsl:attribute name="datetime"><xsl:value-of select="substring(atom:published, 1, 10)"/></xsl:attribute>
                      <xsl:value-of select="substring(atom:published, 1, 10)"/>
                    </time>
                    <a>
                      <xsl:attribute name="href"><xsl:value-of select="atom:link[@rel='alternate']/@href"/></xsl:attribute>
                      <xsl:value-of select="atom:title"/>
                    </a>
                  </li>
                </xsl:for-each>
              </ul>
              <p class="more"><a href="/posts/">← All posts</a></p>
            </div>
          </section>
        </main>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
