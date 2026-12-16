Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420683;
	b=QsndQFN1X4+em6T/dbk3Z4xxOa5gTXq11mknCgUptcQgDm7F+p6vPqRx6TJySAXVCcot
	 n5W8kCk2YcMlOpKIgFdbDJfVlXz//C8NFywmxSktgVdt2G2ko8C8pfib4Q3YWvaYfl9so
	 VzAWnbyHdzSpcRSQgEh9YClgsl8nR9wBGM51FqzB6I7cnk4PvIY3fVSc4kJm2cCPUh/yB
	 jr9gPkJrd0SxJFal3OgKBYHR3S/j+yzIcmoZtZyXOMji9d6uS+IUWYNO7rHvj5zLrZlq9
	 BrZgg+yo16eT8+NcU+12WTk9W+pB72zuId6Sg8VMyKMT6QKlGa3ETYA3tYPdhRwIz2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420683;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4ojwedSAxLheMozMj59rrLrQQQNlwrWi7PPxPongmo=;
	b=JY8G6aX+IwcMh2CmqEkSCRfCZBKZLJWkv0UDeTClIid/ybY+eBUZpGmB0robUZy7oAMz
	 PlfFdNL5Y07U6g+CDzxJt5PIV9poE62JctWT/AHH3jPtT1k1N+v+MoGEjNMEI5wWIlINU
	 xhh7TbXFbfqV/E4LnCMH5RgfF7IZF8uiH1aUs3mVokBcSF3jj7wwCVuLmmDuJB4PL6XAF
	 wU4IZxbTjiZ7Iya+aL1HfwS/H+fLndZG4wPXS9bxAcVWDruPdtmUYYGtVah9JMbE60TDZ
	 ehKKn5TcBdvmIl1Niddi640Z3FOSh22NF7bJC8/tq+Z8LxWZhRbyJMhWGK6x0crnk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=bVzb71Eh;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14C8606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14C8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=bVzb71Eh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=L4ojwedSAxLheMozMj59rrLrQQQNlwrWi7PPxPongmo=; b=bVzb71
	EhRZXYp8nUPrEhWwUC+gIU312MOvVOK0uS3BxJVbaRi+zoeq0PB2C6NCrhOWgGFA
	gpYNXR/wFNXqZ1jKCbOD0LT+qTIK2w7OlyJ8r2Z6JQ1D/BbGIIxmeybYPWtmDYvE
	p3qiyvOplUqBtNpjdeDCOSJ2CiSa8VqEkCGHZSCtIgftJ/kjhzr7VOLz3/FoiHPU
	uGvImpmaquDxOh6pT27L3wkbMiLHM5pn5Y/533TFKzfTxMh+3jDZPmKmoaxcD0vb
	93xEXt4JQddV/HkDvUzx7fv08B5S6yZ7DjcdStxf299hU97QtSblpiylz5WMVDUG
	ojKHgQZWekmm7otQ==
Received: (qmail 1024983 invoked from network); 16 Dec 2026 12:31:18 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 12:31:18 +0100
X-UD-Smtp-Session: l3s3148p1@z2QMnb5izpsujnvj
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
Date: Wed, 16 Dec 2026 12:31:11 +0100
Message-ID: <20261216113109.5510-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
References: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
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

And with it, the family compatible for the Gen5 family. This instance
utilizes 2 resets, but only 1 interrupt and clock.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
index ffafe9a6d3f5..8f0faec932e2 100644
--- a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
@@ -26,25 +26,34 @@ properties:
               - renesas,r8a779h0-wwdt  # R-Car V4M
           - const: renesas,rcar-gen4-wwdt
 
+      - items:
+          - enum:
+              - renesas,r8a78000-wwdt  # R-Car X5H
+          - const: renesas,rcar-gen5-wwdt
+
   reg:
     maxItems: 1
 
   interrupts:
+    minItems: 1
     items:
       - description: Pretimeout, 75% of overflow reached
       - description: Error occurred
 
   interrupt-names:
+    minItems: 1
     items:
       - const: pretimeout
       - const: error
 
   clocks:
+    minItems: 1
     items:
       - description: Counting clock
       - description: Bus clock
 
   clock-names:
+    minItems: 1
     items:
       - const: cnt
       - const: bus
@@ -83,6 +92,7 @@ allOf:
             enum:
               - renesas,r8a779a0-wwdt
               - renesas,r8a779f0-wwdt
+              - renesas,rcar-gen5-wwdt
     then:
       properties:
         resets:
@@ -90,6 +100,23 @@ allOf:
         reset-names:
           minItems: 2
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - renesas,rcar-gen5-wwdt
+    then:
+      properties:
+        interrupts:
+          maxItems: 1
+        interrupt-names:
+          maxItems: 1
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
-- 
2.53.0

