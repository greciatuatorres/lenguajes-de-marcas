<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8"/>
    <xsl:template match="/rss/channel">
        <html lang="es">
            <head>
                <meta charset="UTF-8"/>
                <title><xsl:value-of select="title"/></title>
                <link rel="stylesheet" href="styles.css"/>
            </head>
            <body>
                <h1><xsl:value-of select="title"/></h1>
                <p><xsl:value-of select="description"/></p>
                <section aria-labelledby="titulo-episodios">
                    <h2 id="titulo-episodios">Episodios</h2>
                    <xsl:for-each select="item">
                        <article class="episodio">
                            <h3><xsl:value-of select="title"/></h3>
                            <p><xsl:value-of select="description"/></p>
                            <xsl:if test="enclosure/@url">
                                <audio controls="controls" src="{enclosure/@url}">
                                    Tu navegador no admite reproduccion de audio.
                                </audio>
                            </xsl:if>
                        </article>
                    </xsl:for-each>
                </section>
            </body>
        </html>
    
    
    </xsl:template>

</xsl:stylesheet>