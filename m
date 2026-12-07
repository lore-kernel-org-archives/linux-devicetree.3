Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679673;
	b=VEwUNqG6MQMGKG7mLVvEPoslsCKJ7HFhbRfv9UfWwy4GgYdqrVuFGXajyt8hTPs6sr8U
	 +CQ8zhO2Wb/pu5FCHS0pdTutBv4BCp+S5rxLhWPgXVhU+VrF1uYzanVfna2zE/1RmSusI
	 usj8x4uywKzT9QdffgQ0NyVa71yhG0JJuL5wF25wGnwRlr+lqTXtc9aPEgVzUk/QV5q+2
	 ikeEgf7nXQ67kOSi9yqjyyBmDNJBr4ClPvD+Cx4UsRNkhk/xdaQKy2CObpQDHREtiIjtN
	 eiFeHR40yDidwGbRa31QBowr5meH9eeFARqkSNUQ5dvWwz/VA/fhueChawW92enWotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Rg7qlg2dZ85UzefSoAHS3I6rvcKaygkk1hiBP8qjZg=;
	b=scHeijacZMaKWml56od6b31moaocEFkZkjNwARpgyCnpZSAVsP0TkH6hOhjg1skLKYT8
	 kXF0uYPBynwhYyqmS0TH/Y8wskOkDp154dUNZxO05PWlCPKw0AjtydY10+21hD1OEn3fM
	 JO9nzetlaYM8PsQdzIXA7tUfpMtJrvKfGizrtnnxg5BX61Kz8agZs5YiZIkMiMPP8bUTA
	 xLhHIRYqHq1w+0Gb7f6NT5dGeo0iOAquOknNnhWFXPwsoujNbVCroYXdcH36UpiepB4va
	 /VmKo7xkQVjKKdCEf0ufCUkWmz3pKVG/T0aTqOWkAtSeckujBEYHr7NFICNHr4dRMGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBtuIK97;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CFE606A33A
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CFE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBtuIK97
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so5625268c88.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679672; x=1797284472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Rg7qlg2dZ85UzefSoAHS3I6rvcKaygkk1hiBP8qjZg=;
        b=uBtuIK97ZsfJGNZSHjumpVw+xC1RUtESw7o7rxM1+m7c3io+R+LgswGMyZ1dwQrKg0
         pHidFzcrhgMc6ItjldWHYiIklqNV/nNisctCqFAWLgC7BK4NFDH2FcYr1LGMhTI65J2m
         RkDinOAqkOwBpTlxEEZQzNkknTfMyMbI0zcETvd+7z1Iv38rzeuPbNTXHlo5eqK95+Ih
         P7U8pKeHSLK5gHn3fBL2cI2TVLS/W9FoFTPoHEY36y1bPKm621oNEl/h6W1ZLKyAPG7n
         BgVF2BP9I5ABbrjYEUwW1L4B4cXPYub9fsTJttUPe9BMyQ8/PvFqjqH6ry+n+ypiM/ux
         AJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679672; x=1797284472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Rg7qlg2dZ85UzefSoAHS3I6rvcKaygkk1hiBP8qjZg=;
        b=gI5WfGkrZE0VPX0b4He7iKscM+D7WEgRzi12UmDVNMGJIG66ZxU9/dxTXu2kdSU4PA
         NWpyM6Reajzb95tglgO/uu6ugG3NA/LnesYepUQWzYuCVhS/+6AUi+S4hjxjT5ky1zZ+
         0shfgCV1j8V3QYP8sCsXQxzAq31z3yPVU9SVL/fvtHGWcF4WJZbPvsJ8+AWIu2pCVZ9N
         QsOx/TBbgQsNt9Enn/yESOMpiAIe52z72+GfDvr3uEzopRIvVZ90VA1TZN03/mKyoDuc
         IjWQEitJxIAk9JkwUwH3fVXhJFjW/xY4ypwW67VrdbRZ1ChxOy5vvr+ZIh9ungy5AgMF
         LDHw==
X-Forwarded-Encrypted: i=1; AL+hErFpUSxITxZiS0cucdpThMhZx645ro8616PQ4cFasml0b8n7ajOwR7kGfhzGCQsUkvfuXgYuQ5dDXRg1@vger.kernel.org
X-Gm-Message-State: APuU4Z8u6ZLRBZz7IB/KrpoQCZzSA3TlmXEoyNkvJYWY7KJhj1SVBM2K
	9SMnAs0JVfzFU+DkI6NeiPeZcP5LKvA/HSSozK2rXREHZnLXAljWEheW
X-Gm-Gg: AZFdTZeLfQPAicJEL+V6a/9hGXBggczRDwToJtLRfZetQ1X3xwcrO8BnH55oxLB7Thh
	WfWX18AcQQXX8HmQvw0a6v7hAct/P1TfnTCM4BC06ceMHFRqasNC7tcea7sDLFjJJmgAbJ34M/3
	jmYBDDmdeAs9DhosILjGZ0z5MYkbqZ8Kc90qJjUEUkx0fZ/6LaNUrA2QtTQVBsBXACnDNJk12T5
	iG0mkW3E1srIPWTMfAurF6HpfbJ4QiEh17u18m/YRLjRLcB9mc1PUcY5jyiy1i2Uk/6RvGRn1nq
	dQYovOU0WnuGeuBUDezF/n5+C2vwC+TOpqrgH/X9OsFib4g7HXqJbbPgcPceOnJcNPLb7eYK38o
	dGsUZhw1w9rz/Z5ty0ntftmHYJID3lnK3Z3g3LxS9tZfKJZnedsMdrXbXmkpcpj8muQxzUXGypt
	D+L/RhRlp4XSl9BonUVPo2/N7F/Rv/Yeta8O/gRE5lnE2j94KKcMrMd0hdBQTH9OEhN8oftuymt
	uPTmaiZxcm0kHYV/FVRTZkg5dC4PQDVZeux3OLCUPQUiUQcyUnLHA65KNYGhbKIONgJkCEmna9y
	eeLFvWGaE9zHtU96C0NgVZNrUO45ymqHNAQd7fxC3mV+BNxM8upuaVv6e0sWrQ==
X-Received: by 2002:a05:701b:2704:b0:151:2e62:fe6d with SMTP id a92af1059eb24-1b5d7125d62mr11916618c88.22.1796679671509;
        Mon, 07 Dec 2026 13:41:11 -0800 (PST)
Received: from shaunak ([103.174.30.139])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm34651803c88.3.2026.12.07.13.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:41:11 -0800 (PST)
From: Shaunak Datar <shaunakkdatar@gmail.com>
To: lee@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Shaunak Datar <shaunakkdatar@gmail.com>
Subject: [PATCH v2] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema
Date: Tue,  8 Dec 2026 03:09:50 +0530
Message-ID: <20261207213950.415419-1-shaunakkdatar@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Convert the Atmel SMC binding to DT schema format.

Changes during conversion:
- Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
- Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
  ranges and the ecc-engine child node, as used on sama5 SoCs

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
Changes in v2:
- Drop the ecc-engine child from the example, its compatible is not yet
  documented in DT Schema

 .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 99 +++++++++++++++++++
 .../devicetree/bindings/mfd/atmel-smc.txt     | 22 -----
 2 files changed, 99 insertions(+), 22 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt

diff --git a/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
new file mode 100644
index 000000000000..d9c6e9a75bd1
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
@@ -0,0 +1,99 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/atmel,at91sam9260-smc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Microchip AT91 Static Memory Controller (SMC)
+
+maintainers:
+  - Nicolas Ferre <nicolas.ferre@microchip.com>
+
+description:
+  The SMC registers are used to configure Atmel EBI (External Bus Interface)
+  to interface with standard memory devices (NAND, NOR, SRAM or specialized
+  devices like FPGAs).
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - const: atmel,at91sam9260-smc
+          - const: syscon
+      - items:
+          - enum:
+              - microchip,sam9x60-smc
+              - microchip,sam9x7-smc
+          - const: atmel,at91sam9260-smc
+          - const: syscon
+      - items:
+          - enum:
+              - atmel,sama5d2-smc
+              - atmel,sama5d3-smc
+          - const: syscon
+          - const: simple-mfd
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  ranges: true
+
+patternProperties:
+  "^ecc-engine@[0-9a-f]+$":
+    type: object
+    description: PMECC engine (still a .txt binding, mtd/atmel-nand.txt)
+    additionalProperties: true
+
+required:
+  - compatible
+  - reg
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: atmel,at91sam9260-smc
+    then:
+      properties:
+        interrupts: false
+        clocks: false
+        "#address-cells": false
+        "#size-cells": false
+        ranges: false
+      patternProperties:
+        "^ecc-engine@[0-9a-f]+$": false
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/clock/at91.h>
+
+    smc@ffffc000 {
+        compatible = "atmel,sama5d3-smc", "syscon", "simple-mfd";
+        reg = <0xffffc000 0x1000>;
+        interrupts = <5 IRQ_TYPE_LEVEL_HIGH 6>;
+        clocks = <&pmc PMC_TYPE_PERIPHERAL 5>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+    };
+  - |
+    smc@ffffec00 {
+        compatible = "atmel,at91sam9260-smc", "syscon";
+        reg = <0xffffec00 0x200>;
+    };
diff --git a/Documentation/devicetree/bindings/mfd/atmel-smc.txt b/Documentation/devicetree/bindings/mfd/atmel-smc.txt
deleted file mode 100644
index fd62add38a79..000000000000
--- a/Documentation/devicetree/bindings/mfd/atmel-smc.txt
+++ /dev/null
@@ -1,22 +0,0 @@
-* Device tree bindings for Atmel SMC (Static Memory Controller)
-
-The SMC registers are used to configure Atmel EBI (External Bus Interface)
-to interface with standard memory devices (NAND, NOR, SRAM or specialized
-devices like FPGAs).
-
-Required properties:
-- compatible:		Should be one of the following
-			"atmel,at91sam9260-smc", "syscon"
-			"atmel,sama5d3-smc", "syscon"
-			"atmel,sama5d2-smc", "syscon"
-			"microchip,sam9x60-smc", "syscon"
-			"microchip,sam9x7-smc", "atmel,at91sam9260-smc", "syscon"
-- reg:			Contains offset/length value of the SMC memory
-			region.
-
-Example:
-
-smc: smc@ffffc000 {
-	compatible = "atmel,sama5d3-smc", "syscon";
-	reg = <0xffffc000 0x1000>;
-};
-- 
2.53.0

