Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507824;
	b=YBvaJWiwIFhQwwEOyFJsDZA+hQmdd5CtQq492torojJlumICrzSjqhYVu8WYvJOUjZoA
	 G+HXqiTAMONnWJh9Z+txZfWxBR28WiF6yc0dx/pc7D1g3M74jbaUQ6OnSu5IBJnFDYInZ
	 sqVSoH/fWtu29o85TE7jn3PgC17/creDMi10iqWuOm8Jv6sQ4HUqAhlGyI6IH2zn/ckHB
	 xVsuYEF1B8NTlao/blnucgLfx8vlTJ4gKuv2b2mPWzxxohlFMZTRbTASjUJM6POxDV5fv
	 xaTpurEdgkjENkR0E3cduqknO8K5dAPIV+w5IvE7CHowqI1UxDVasnJXxcuGOzRJBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507824;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=viiRtndpaEezn4zX5GvB89VXTHfWWd5LJI0vN1WN5ss=;
	b=bVQ/NAx/MHurY8c5PsxuTMrXk6+KZOD2AbGVZKiHBNv35r6JCq2ZHKmm8I4baGa28w7h
	 L7E7cQMMIZNDkUfk62oSiuyjjtspyhSU+brq9QFA53B7U9ionn6RrDayXt90OeHxOmFpY
	 pLOuM31dXsQ8JiijXqtqpt86rLYqXnW8RkIKooUW4AiB/mAlPyZCRyGhlBzvCcyJRFLrS
	 f7u+mqnQq+BquLoVysxdCCePJM90EEcPXV0pAFTd4VyNWk0hmVJRTOA7br8PaOvssG7gz
	 HLHsY6Wf4YP53QN6E8eYtK6uRdqaB7OdrArqn7Ji1l4uSqIqKRK6MqBHUnPA+dIiN0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BfMTSsXi;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B42A606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B42A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BfMTSsXi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=viiRtndpaEezn4zX5GvB89VXTHfWWd5LJI0vN1WN5ss=; b=BfMTSs
	XiHr0lTBSRsgSZlFBr06UmpXlRxoEF9zn0VkWQMezrlKOzKxEd59EHCLn6/y4Muv
	B20eLSwcQgiCGbkMlFdDJl9EpeSEDdMdmc24HciNz4JZB+sU3M6uXTl+tYjagALa
	8ZJC5nMjLfMEnJnX3BPvcRhKM5ae5bKueMHJrDEbuejFTWMojo4JPzZylprguwnd
	3bBf1BJr4gZZoMZIIrEHU5s/NeceqxRMNNK+ZBHu6WZNvjjGwQWbbWIxRoWBlS5m
	uw6I5fiwvyyNc4RcoOnzU7kgS0Dza/I2wxN9MYxJUWRx2C+b8joFDsy5k6yy+ZAL
	owkkGeRZ6PvqfS3g==
Received: (qmail 1983961 invoked from network); 17 Dec 2026 12:43:38 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 17 Dec 2026 12:43:38 +0100
X-UD-Smtp-Session: l3s3148p1@oTUB59JiWMQujnuN
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
Date: Thu, 17 Dec 2026 12:43:30 +0100
Message-ID: <20261217114329.21153-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---

Changes since v1:
* added tag (Thanks Krzysztof)

 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
index ffafe9a6d3f5..fc235fba4171 100644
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
@@ -90,6 +100,33 @@ allOf:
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
+    else:
+      properties:
+        interrupts:
+          minItems: 2
+        interrupt-names:
+          minItems: 2
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
+
 additionalProperties: false
 
 examples:
-- 
2.53.0

