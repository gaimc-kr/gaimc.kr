<?xml version="1.0" encoding="UTF-8"?>
<!-- 사이트맵을 브라우저에서 열 때 보기 좋게 표시(검색엔진 처리에는 영향 없음) -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:s="http://www.sitemaps.org/schemas/sitemap/0.9">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>
<xsl:template match="/">
<html lang="ko"><head><meta charset="utf-8"/><meta name="robots" content="noindex"/><title>사이트맵 · gaimc.kr</title>
<style>body{font-family:Pretendard,-apple-system,"Malgun Gothic",sans-serif;margin:32px;color:#222;background:#fff}h1{color:#00205b;font-size:1.4rem}p{color:#54585a}table{border-collapse:collapse;width:100%;font-size:.92rem}th,td{border-bottom:1px solid #d9e2ee;padding:7px 10px;text-align:left}th{background:#e6f0fa;color:#00205b}a{color:#0047bb;text-decoration:none}</style></head>
<body><h1>gaimc.kr 사이트맵</h1><p>검색엔진에 제출하는 페이지 목록입니다. 총 <xsl:value-of select="count(s:urlset/s:url)"/>개 페이지(국·영·베).</p>
<table><tr><th>#</th><th>주소</th><th>최종 수정일</th></tr>
<xsl:for-each select="s:urlset/s:url"><tr><td><xsl:value-of select="position()"/></td><td><a href="{s:loc}"><xsl:value-of select="s:loc"/></a></td><td><xsl:value-of select="s:lastmod"/></td></tr></xsl:for-each>
</table></body></html>
</xsl:template>
</xsl:stylesheet>
