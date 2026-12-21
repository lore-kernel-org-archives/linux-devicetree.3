Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870887;
	b=uZAjHN0dW4D7SebJInUvNmT0CUVFWs+sifhNuTNC90t3DE+9liQqAkafXPBfDmHa2XW5
	 ANEcnEOcIkG5iSd8oZqGFsmFu6s0LxUZ9g2ET5gZYaO5VN35c07w0YWl2K4FVq97bmYLX
	 rDaGX/5AhqmBmEyTlzU89yT6jnUVLGehtHJjvxZuQ5065v8RVY2YzCCiyFmGagjqGT4d+
	 umJzPt6l4xdpUAYcfgxrt7kTsPeLaITZD7GXz9m7TjIvHw67jVpzaBtBansPrund8bM7x
	 RPCAg3HrUq1PlKDNAQ8rMKV4o5zHB0bGszcywBALNepEQNPTd/YYhGABgMZNIN0G2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YhSQFbG4Sm6DxoW70nSchiY8w+7FGcR8Y4eBZrsOBrc=;
	b=BYmebEJCxgG1JIkFkLHTNj1ybuU60BuRR/SxEbRhpS7ELdDq1c6RgQgDhzUJ4rhcSz1U
	 xL+efIr0jtXfolOQtB9InXl68lVRthr9LZ3MS/zsc3AhI7NGPBv9uA76sBwKJK0hO1fJn
	 BqumzV/FcColKL+qHnJIz/eqqhdSnV5L6FBTzrE6MWI/axwWTPL3qMrLkr8KM/tR440bZ
	 Sjb1z3PvgArIPX/5hAk+EkTwV3EUt1QtafLEfGML3MKAuTD/PCbKIEQRJTOXraKvSIPh2
	 +QUXAybTrPks1kGI+gFthWdtO96zUjStf1h+HQCXZvYNEVMGoEWVPxRz4uetZfdpKcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p7zH/Nn/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631F3606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 631F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7zH/Nn/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so3595845e9.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870886; x=1798475686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhSQFbG4Sm6DxoW70nSchiY8w+7FGcR8Y4eBZrsOBrc=;
        b=p7zH/Nn/XtDoXPRF1nviwlck6rJ+xXmHzN0z1NnppL4c6tOi76wRqQK4dJRN8dN+FP
         0pdWAXq6DZABiPqLCr9jorjtGKZ25Bb6PzDPBEv4FI/V8lEKE5alWAEl0NFmMlwvIM7i
         04688dbBbPwQiLU4ev4Otk+iNu5EFlhrCGSaxYgqt8+vEuUizjNIPUFKHiccw13e4aqk
         mrhLWg6ZCA7TXMMw8YW/+wD+uO9UDfChxtoVD/MtAmEvLEvtZ7/mi/tDiroMnSKlk3JD
         EMb2EdVH51oPgpHZJOlU5JRltzulOT8qY7EvG2IjYuw3MR+V+M1VDh5prdjn2cHDfQc6
         ZRwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870886; x=1798475686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhSQFbG4Sm6DxoW70nSchiY8w+7FGcR8Y4eBZrsOBrc=;
        b=EXNdntYsLWHVWuQO+cAO6PBA++sEGyz7j0OcvImeWZWQaNmwuj6/LwlrvBxzHYlntC
         H9j/L82llhCL3b3wE4wkZ2SBIAiIapl03FLHowMAdHpLuicdCVVuvuBmLMx+PeeJn5BN
         4B9V2Fh/lJ+mJ5RRX42kR+m2RMLx5njZrsezI1jA9NBFj3yXemDJPDtjPK+DP7E3getA
         8U+5bNjC8cMiIu+Zvs77YadJO9TovZiFOzBQxxtqNDlKFBeDFeTdQ7KPKKMgEUKxpKb1
         mJbufuVAym18nw3Vrv6RcMfL0aOIezeSGOfAJzEC+oNwzgnLtXUEHloBfCJLZs8QcpNk
         6F/w==
X-Forwarded-Encrypted: i=1; AL+hErFFCUKYWwuJJAlYTc2SjvE67Bi1Pg1C3DUbl/PrlGIbmJioLpxOrsOrufhxxhHiozNJqP9PnPVqUtkH@vger.kernel.org
X-Gm-Message-State: AB4q+uF+rdLkehAsQDJxnpgX2kFouTUOq0F/h8IydvsdUr20MowoTVqz
	afBmhslU177TZUdOvYObOHJFkx9FhqQFEaLDiullmRKeuNIEyLsRP4ri
X-Gm-Gg: AZFdTZfJyMDA+JbKu0V0TFUpY48SyYEK8v6tthimpN+kTQ2fUyDT3xq+QZ4diswOvW1
	8RFjJp0/UycfesuUagB9FHD771NHadds3Ckg7yizNrBsuV31ozWGzPEwJchMIgWw2jS+FBVNHXw
	y3WatrfiygKXa7Utk+oaKAhGJwGXUCTk7sIV1sMm6Cuc2faZ0Sfv525OGlufgMUP4VlMJPG7VwX
	0J4zjtCVUs8sXhX0F7EXKnyEk10hg3vtW5e26wfMNcM2MrS+1TgudAa3jakw0SdYSL+NYNhtuxb
	PH7ZRFSjc3VnpMneDgMX26RiOPFpeKLkeFz3eOW7Kdob4kLKLpt0sd8Dzj0RxYNHBtGMqIu5rQG
	V+YV15IpxfH+DtEJs+LGu8xmLh9Td0Vhcat3bsQjLad6D2Crg9P2gSrbrZSdE4AulBSIlBFHN/T
	n8aolWKJtmPz6N+pdtWRmxav0Rnr1BZ6uNlHZXdeXHsPSIWOFCWLZVvQl5gNK4+z2CLQpxbNrYi
	VRtJuG6PzncUPq/bT1LlYoV+eSaHTMdsx4Z544ISN1gpSJzOcr+u2XKQPWY9zRwjy3wsXqOJ63a
	mu++ljWuVFLyQ8CaL11dLO3ysKE8+X/refamKiI6uwZu0Q+3mJfAjgbOt9i7S5VyA9hebqP1T9T
	IEISyijiCw9cqApQO1WEs6aAYJwtgvXxk0t/wRbQC5aWC15L+Y+NTMTDfRkYg
X-Received: by 2002:a05:600d:650f:10b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcce39365mr7983985e9.14.1797870885466;
        Mon, 21 Dec 2026 08:34:45 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:496d:f2a2:f82:e7fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de514sm17762483f8f.35.2026.12.21.08.34.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:34:45 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH] dt-bindings: thermal: marvell,kirkwood-thermal: Convert to DT schema
Date: Mon, 21 Dec 2026 18:36:40 +0200
Message-ID: <20261221163640.15639-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Convert the Marvell Kirkwood thermal sensor binding from txt to
DT schema. Also fix the SoC's name typo (88F8262 -> 88F6282).

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 .../bindings/thermal/kirkwood-thermal.txt     | 15 ---------
 .../thermal/marvell,kirkwood-thermal.yaml     | 33 +++++++++++++++++++
 2 files changed, 33 insertions(+), 15 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt
 create mode 100644 Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt b/Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt
deleted file mode 100644
index 8c0f5eb86da7..000000000000
--- a/Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt
+++ /dev/null
@@ -1,15 +0,0 @@
-* Kirkwood Thermal
-
-This version is for Kirkwood 88F8262 & 88F6283 SoCs. Other kirkwoods
-don't contain a thermal sensor.
-
-Required properties:
-- compatible : "marvell,kirkwood-thermal"
-- reg : Address range of the thermal registers
-
-Example:
-
-	thermal@10078 {
-		compatible = "marvell,kirkwood-thermal";
-		reg = <0x10078 0x4>;
-	};
diff --git a/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml b/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml
new file mode 100644
index 000000000000..4e8e439f89d7
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml
@@ -0,0 +1,33 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/marvell,kirkwood-thermal.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Marvell Kirkwood thermal sensor
+
+maintainers:
+  - Lorena Tanase <tanaselorena3@gmail.com>
+
+description: Thermal sensor found in Kirkwood 88F8262 & 88F6283 SoCs.
+
+properties:
+  compatible:
+    const: marvell,kirkwood-thermal
+
+  reg:
+    maxItems: 1
+    description: Address range of the thermal registers
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    thermal@10078 {
+      compatible = "marvell,kirkwood-thermal";
+      reg = <0x10078 0x4>;
+    };
-- 
2.43.0

