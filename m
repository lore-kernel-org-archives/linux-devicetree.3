Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526882;
	b=Qw8fLNKsbKFCA8V86HSZz3252B6AI7BM5Fba3yS2X4FXiSGbCtHIf4xMVFDmH/pPgsBD
	 WbzR+kSFHx6UydYD9uvkiVcvJ1MjY2SnvPqM0LM8bQrL4mUZXtqqrfWH1RwSUDlNkagbb
	 S8gKXjv64OCMBQCDuPuGfr9laXUBdz3u/GI1HX6ea8oR6CVYP7IuY6DFmd523lAE9ouO0
	 ZrW7wqtXsBVzV1Jq7B6KhACme2IYeADd2eGpnpnc7UCuEPN2k3Ar2qsa7thF6edFnI2Ol
	 xrDnrb1NOWtd/f5WFpsqxzfJTpMTZqV87vPnjfEjSUIDDFqs+ZeDZyRbb2+xqwwPS+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526882;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:Received-SPF:Received:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-CMAE-Envelope;
	bh=2ebwJjDm+rEwwe12Dxa9H3ITgW8oBUJDH7Mcix0qDpQ=;
	b=Lk9ReEU55k5xaKV+zEo2b9xtIjc1UUKpOAkZWukQTbmr6nx9Ev1pXMnJIb86NlDRUItE
	 +JCfhvlCsbjQ9G6bA+nnBVp/2shxNcVAMiwKZ1GRzKsHjjVeSpbjICzVEgDazJAVThM+C
	 7SDLeV0L/JumOYFKWGisW8SMZSMJnZQXSQUrM+AZNmVZp37tlL+YPvcvXwLzyHEAteHyJ
	 aY825nDU+iRIymo0XO8JbMjZFpQA4xXk6qQ5oENcy94RHC1tskM+nKl/XioJV391Wy5X4
	 3rGyaAsiLm/H528OPM9qQOxHAyrIWy+FryhIYo2y4AMvjTkwhJpIwT3dX2qEUo20CXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ronetix.at;
	spf=pass smtp.mailfrom=ronetix.at;
	arc=none smtp.remote-ip=92.204.71.251
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net (sxb1nlsmtp02-04.prod.sxb1.secureserver.net [92.204.71.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95C6606A334
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95C6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ronetix.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ronetix.at
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eEpvxYoH0VYepeEpwxcKNx; Thu, 17 Dec 2026 17:00:12 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=d6tgWhjE c=1 sm=1 tr=0 ts=6b24151c
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=LW9cNjHqm6Rms-ohjTEA:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 7DF4BD053B;
	Thu, 17 Dec 2026 18:00:11 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B4012C2BFE;
	Thu, 17 Dec 2026 18:00:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797526810; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=2ebwJjDm+rEwwe12Dxa9H3ITgW8oBUJDH7Mcix0qDpQ=;
	b=R9ADXAdLDfhINJTqzMcKlp44RL9AoCzE4vn6QqnsMv5wD6EVSByqpfYamwEE1PO8wJh9IE
	tbrhr8K5zO9snwN/nqZADpKRGO6kps+0teHM6KdXDMcBqmh/7+gUH7y6gb+g+OlyXL1xD4
	dH701KdIrv7r2ykglXtWbejCCM/o1Y8rg0rSz6V97RdOcG34+495SqxygGkF14b8IkNWRj
	40UsSCxnjjYO61UkaIDAN2NskDZ3dRHND0cWwlxSuP20K+diliyMsZfRfKpXROdWaTaJlY
	SXE2KkCrTfpWmJmqC9HqFbcPYOh+D27PaTEgzPw2QNNf2Ozm5sKnUmVnLZZQpg==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ilko Iliev <iliev@ronetix.at>
Subject: [PATCH 1/2] dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
Date: Thu, 17 Dec 2026 18:00:03 +0100
Message-ID: <20261217170004.835405-2-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217170004.835405-1-iliev@ronetix.at>
References: <20261217170004.835405-1-iliev@ronetix.at>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfMUbrElXE/TGSlM7ZdBZ+wzJI43yw/ISeVj/kC4AR5z26jGZ6E0egzC/gJZ9y6p4vMROPF8FFsERmNBK5yTIILrBrAFjaWGlG4Wz3r96Ib44FTIdzM7l
 9KtLHRngVtaRUmoQxXRsdeR+zMA5rHa+iaZXF1E74m14zpUHIR29skA/NKkhvWq/5RIUve3QbfQFYQndey1h2eYdXjoc1E52dwP7fuW4A58+8kfJ+PGNOqpa
 EG87k6rrFIxOHfMujs1XGo2Gl5za7V5/iH0uFL+XEh2IduGz0PwB7tt0l4vijdiD3f69OLqVifslGlf8rVDutwsB1Lx7kymDC6KdHmWUFnD7at8XrplnkDoG
 t79h/svPZAEOP7CcOOwWhvaxWRdrlVbPgq9FJCGqQ5XRyUBh8+SGiKAlX6xnzd8MiJzZqEBeD5V5VVK6/AUQnb7kWYwBxeT8Jn9YQx+pX72xC7qAfE5hxhXa
 hAObcWh3L1ayf7PImOsa7eThV94FZQw14BWNR18/f8zlSdz4kVa1wXR2dm+EIiZFSzX1wI7XTRgqybTdXny+rzQiaF1Bvhzpde0esg==

Add compatible strings for the Ronetix RNX-iMX93-SMARC, a SMARC system
on module with the NXP i.MX93 SoC, and for the module on the Ronetix
RNX-SMARC-CARRIER board.

Signed-off-by: Ilko Iliev <iliev@ronetix.at>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f..b4dd47379 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1790,6 +1790,12 @@ properties:
           - const: kontron,imx93-osm-s    # Kontron OSM-S i.MX93 SoM
           - const: fsl,imx93
 
+      - description: Ronetix RNX-iMX93-SMARC SoM based boards
+        items:
+          - const: ronetix,imx93-smarc-carrier # RNX-iMX93-SMARC on RNX-SMARC-CARRIER
+          - const: ronetix,imx93-smarc         # RNX-iMX93-SMARC SoM
+          - const: fsl,imx93
+
       - description:
           TQMa95xxLA is a series of SOM featuring NXP i.MX95 SoC variants,
           designed to be soldered on different carrier boards.
-- 
2.53.0

