Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665927;
	b=WCLg3GIDb2YxQMLEuu208Qs8rVv5kHJQ9zbHCWTrfdb2Xk14L6odXcXDcsbtfid/s/Yz
	 YhaXF370KOUAqaBIqC8JBnC0aSE9JWLf84g4ikvrIdqf9eQy1/8UMSAKN8PmJMMoHDk7W
	 XoCjU63OJAKeTZVkR9glwV2fWl452x8C5RzTQ6RmjWfeLStiP54WwwrBA6Si6oF2RDwc/
	 oOkGhdzXo7nei0gyMcBKCdQV9BGTFbng8UvMEDk/QO/+qzeKfG3VV+GbhBBsKBDzWwdD0
	 KdVwBLrQByZxUABdRc26/TuOvF6aghO9YvT/2Xh9Ph1/miJUKJzVdt0ho+KOd3iMOXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UpPdluRTvqYxUknlGI9bva5BQY2bQ6WugoAXefCEBu8=;
	b=BiUv6ZUvKJhXs3sDx3vdhjO/ITri4IprQS10vpvM5Y2aGEMpEIEXTZr+E2R1IQsXa1vH
	 BB4SRTbYmJkeduUiUscyyy2x02PAW8q6MxN9m1bHOTn62TDl2kyc2mmjsrTzjNcriEGBb
	 koVYWaz8kmQvES0mCNaVk8tFf/pxaOPCtxSl2aptI2pERdXxHzu5/J+MomChseN02s7ot
	 ERvqcJtQpffNJ4AOcbRak1u3d9wbWTSP5iTHdB1zd+WeCeO7t1zSghxUa8xgr/ua3khHg
	 MSraxNiyN585zSWT4RUgH0qtKtp2IrUqntc1EIOfySUbN+8uMhWdMyzgbOky5K+rW0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gqEc1k/h";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953C4606A338
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 17:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953C4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqEc1k/h
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8629fc8ad64so1869089a34.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665926; x=1797270726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpPdluRTvqYxUknlGI9bva5BQY2bQ6WugoAXefCEBu8=;
        b=gqEc1k/hDmy4fL5+KGM9CSGLo86cY23CCBQr65jIyXWvlEcEDiovgZqgC84sGtRKKH
         RFaxKeLQDMicwat1tB6n14YA1mrLjSUaLdO0aVVnlQLO8R1KVS+LsKEq/XgVEKVmY50+
         IDBSB+f6z7XOyzvwfQXP27ER+c1jgQ3WFOeiV9e+iaMO+Z3Jg/VvbBVW3jNDFWlLMG7o
         l08dBoQ295LlCfy09HMKfSFQRYwipkxjjKJAHliIYlJKWWMFif3Jr4VMy4KyRU7X0x6m
         PBHGailjX6yJ13KauNkL1btczwHdIRky0lBxEijz8AKM8vpj8SB2poDezbxqYcR3DTPs
         WjEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665926; x=1797270726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UpPdluRTvqYxUknlGI9bva5BQY2bQ6WugoAXefCEBu8=;
        b=WyoflH+6eVTNpzgP4mXpsv5SogpXJmM/NWOIJU4HnjWge7owuMbhHL12WcwAICJnf1
         X6lCDA/uCaNfCnIGzPd5Ez78SCejdsKh8ZcgizNV49r9pEneUrvnkfBfb5pgGB7N1hh6
         giRBw20X9CQR0vlA4yVD9H8Z3LuOyRLOWAgH/aS7by0k875v/Zw+HMt4yxTHVwjMTuLu
         rErP4DR55drX3boKywibYFvtRJTwW5yZtOWWf1xT0wXvBCx5lAYsp2MrbRSwgMZ42w8O
         BWlGCZf7scU3VkfBhc1wYTVFznJbekGW/5/fWsB3KQqOr7vXastxTbpRkME7v6M4XaOi
         rsoQ==
X-Gm-Message-State: APuU4Z8m39xIzm+RSdyouZ426z9CbjoPjP0/9M9/BnrxLAUaiVVLkGvC
	qd9MKVHKHcvXRSQZozIfkFYyRJibdyJyThBLc7Y2DKQBPu2LEY9NcosX
X-Gm-Gg: AZFdTZfpoKg1jrQICKkJa4GC6lezkvZWTnNUyGRJ11nGLrUAL5HEAqFLewUP8LfZYn1
	EwSElM3TAlDmExJ1LxRlEzu+s/4+bodLcEtbzYGScT2JsZrbJq1+2vgjNsr2UgskBRbBuiJe6Qd
	QodItPZzxoAGpP1Qzjgo0Jb9F6n107r9TxtGnQbrigDoDylzlRTczX+Lj2G9nRbT6t3P80mSubq
	kr10GY23dpl3ULGDwKsacc2izecnQtxaWc1IfS+tOeCq8NdV93A+Xs5TQ76k3w1sZ2nJ6fqvp3h
	B7IaQ4HBuN3Rpp3/l65vOKw3cHZ9CqQUfhsG+caD/5OEWhWEuM7Qn3Cgftu1+wxxdoABloAzgbX
	bTNUKA0lQZ4JwGmSl9BCabkKtX6SBedzBhhwHrc2GB+2OzGjoEpAMbgtUhrSV85gZp1NqA+kQFL
	F248XMq4ndqmlzPdV5qH12syYOdntkrrKiTSgNjBpjzWojJbbB/tpQqjuvFMNbnAQlFoZa33KDV
	TeCSqeajG9vAhmvhQK3I0jWWHFVhnAlzI4RFnS0OGwtil/tjOR9EPom+QRmXLR6sK8x5siSOCWN
	sH9dBws6QPlo2BVcL6/dx2EQruQU3Q==
X-Received: by 2002:a05:6830:270b:b0:844:4959:e840 with SMTP id 46e09a7af769-863f8a30082mr10763568a34.21.1796665926340;
        Mon, 07 Dec 2026 09:52:06 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11215911a34.18.2026.12.07.09.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:06 -0800 (PST)
From: Chris Morgan <macroalpha82@gmail.com>
To: linux-rockchip@lists.infradead.org
Cc: devicetree@vger.kernel.org,
	shawn.lin@rock-chips.com,
	linux-pm@vger.kernel.org,
	heiko@sntech.de,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	sre@kernel.org,
	t.schramm@manjaro.org,
	xsf@rock-chips.com,
	Chris Morgan <macromorgan@hotmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH V6 1/3] dt-bindings: power: cw2015: add cw2215, cw2217, and cw2218
Date: Mon,  7 Dec 2026 11:52:00 -0600
Message-ID: <20261207175202.3423121-2-macroalpha82@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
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

From: Chris Morgan <macromorgan@hotmail.com>

Add bindings for the Cellwise cw2215/cw2217/cw2218 i2C interface
battery gauge. It is similar in function to the existing cw2015 but
with a different register layout. Each of the cw2215, cw2217 and cw2218
only really differ in the minor specs and the hardware ID they display
when queried. shunt-resistor-micro-ohms is a property in use for
multiple devices so not appending a vendor prefix to it.

Update the minItems and maxItems for the battery profile so that the
cw2015 continues to have a min and max of 64, but the new hardware has
a max of 80.

Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/power/supply/cw2015_battery.yaml | 41 ++++++++++++++++---
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml b/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml
index f7bde324153d..2db80287def4 100644
--- a/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml
+++ b/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml
@@ -14,12 +14,13 @@ description: |
   phandle in monitored-battery. If specified the driver uses the
   charge-full-design-microamp-hours property of the battery.
 
-allOf:
-  - $ref: power-supply.yaml#
-
 properties:
   compatible:
-    const: cellwise,cw2015
+    enum:
+      - cellwise,cw2015
+      - cellwise,cw2215
+      - cellwise,cw2217
+      - cellwise,cw2218
 
   reg:
     maxItems: 1
@@ -32,7 +33,7 @@ properties:
       back a test report with the binary blob.
     $ref: /schemas/types.yaml#/definitions/uint8-array
     minItems: 64
-    maxItems: 64
+    maxItems: 80
 
   cellwise,monitor-interval-ms:
     description:
@@ -43,12 +44,42 @@ properties:
     minItems: 1
     maxItems: 8 # Should be enough
 
+  shunt-resistor-micro-ohms:
+    description:
+      The value, in micro-ohms, of the shunt resistor used for sampling
+      the battery current.
+    minimum: 1000
+    maximum: 50000
+    default: 1500
+
   monitored-battery: true
 
 required:
   - compatible
   - reg
 
+allOf:
+  - $ref: power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - cellwise,cw2015
+    then:
+      properties:
+        shunt-resistor-micro-ohms: false
+
+        cellwise,battery-profile:
+          minItems: 64
+          maxItems: 64
+
+    else:
+      properties:
+        cellwise,battery-profile:
+          minItems: 80
+          maxItems: 80
+
 additionalProperties: false
 
 examples:
-- 
2.53.0

