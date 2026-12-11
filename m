Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022147;
	b=W6KPsrBkoTQoGCphkwlmTL62S18Uods8TdvkU/c/UNA7UZAYSBMqH/hG+aaX6LvV9x64
	 EqxUCE9Drcx26bC15TsbKQ49tMA3BfvB8/tuLbuqFqBOstow8aFT8b6lDbvp3x/PcDpEx
	 ML9uUoxHw7xXkGebKIJ3slmEze0CbF7Jh7RPx1aCRjG7WsqxWru82AfVHHc9fP5IoW8z6
	 nMIRTA638cTuX40OurEMHiacXJB6R0RJWMB1HTkmQLXfEaAvn8zQzbMfmg1x9O2bucSpR
	 59QeIQbdcFZDypY9j9WZGHdCZoxD/VnBp4g4JpIXdeC4P4RDKLqthGKqW+pS8QpId9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
	b=HZkQXM9gQu3LBhhWHdug0JfYc7H1Rx6Yw1xwufjtMeekbvSLvYE+Y7E0heiXSKYM6sby
	 PWx/pT/2QqbtWNdcTZtZzRkQPm18Mt+8fYJhYx+rW/LFrWgh3MH1XEyp6sqW5y2bWluLR
	 GUK8/dFmDI11FL0WJVKls/sCXJmCgjfJOmefM+n7+28R5DV6RJbNRSMXczZ/r3+qfEMXJ
	 GN97RozNzhFC6TDqxhyUiMTgY9dUOIvaJguSd+9BEVWC8eKs5XCkf2E3VvPSUKD9jFOF+
	 H4b2Z9DCqM7sK/bm6dwQ77U4/yBQuekjKdSvk0ET/HVPGsiPxjPWmgTnOCjgzfPIMzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUxNExhh;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FA5606A33C
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 20:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FA5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUxNExhh
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso9984915e9.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022146; x=1797626946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
        b=dUxNExhh9em5/nUAXwa9GYffqDEA/yrpmgnCKqebDiEDZIzFKA6+WFzkLBbLBo9HFn
         pXyUd6LN7BMsWZxrofexPgOM0YxyUc5OWiEpBz/l6cUWN1Y/SCxBwv/ombXEpaCt/LG3
         utdysrMBG2YlLJDd6Ua/QLt3YF6sFZRQJI4JbbHFcHaW7Vciyv8cEc6ls8P36P/LEdRx
         YcT+jJeVHG1vf6XsKlScQRhhiATXq+lOpwWF5LQr/x9SzhYE1Rn59HejXFjfDjrqOURZ
         qIGI+aZGF/h49ni/ueNwlihTXHdcQT2IUtHaMTNZZDtSn2IQbNw2rbBtXt/Trhk0Of0E
         ZjqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022146; x=1797626946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
        b=cR1KRH3vRP6uiOaDblkMo40kQYixh8s8XFHy31zdYW1MGAo/M53ke7aI68MSN8ocr/
         BNCNISSNxVm7vd/SpdQ1tBFfULzM1E4RKURjMZ2ZdolrNFeKDBPEXV8O1/lNZxpEqblQ
         KKqLAqsUPgdVixmz9j9RQJPeSZVMcIsgtD4rt9KtRgY2AAHrY89DSw/ibx/mU84xxedM
         yPzk2tmAPnxckwlB5tsXe2VeWuDUNAWdZmgR5vTtVZX5kW0iTen/4x1N8UtPKqVlyZzX
         gOlKcVlb031jLZauvA8cWXxCQJVjq/P0VbxGywVLAn1gt4B3a8sCsgtrMp6n/jJ6nsnp
         tRWw==
X-Forwarded-Encrypted: i=1; AL+hErFIdGZGtkHGpJAFVg3VFyA9nEcPksgVbETPGIt2Nw59UeMfSVuMrR0NYvnCyi5f8dg3TKgMqKI+95nN@vger.kernel.org
X-Gm-Message-State: APuU4Z8KzoSfxu1PCKcj1+yt+40qA/VUKd7bg0GJutsrB+lVVh1i9yT9
	j5/JPvylzx0JJ8fQizoGJyoijWb7t0cQ/QigkHA9ftsgBrdW9fetSqwN
X-Gm-Gg: AZFdTZeKLyA0uRW2O6IQA/qQo/7WSSBL0kdZ6t3atfcamckyfi3ZUErLD0dDsqRdN61
	mZSFLY55qSkAChMgQvf3ubnMRntrwD/9NFtQLNc4TnQVZbg0uZivOpFiEPKVKyryNlAe+SBPiv5
	gNSoHSJfGXhz/KtAAQ0yiXnpSnQIojgw5ZIgj8gNeg9hkVuTqOcKkUPif9kiW1x+6wPLThn1tG/
	BUqJFTuEviqkiwhm4wfdprsDYveFMRcyeypH8SeeMKhdVJ7XDgB0rNE/6tx58DX8WzjoWpZuUuT
	z3ejw0YHRY7rMNdR7NN8jpz5lynpBeFDXiJKSRtZwu4+oPGmLDe/jTM5m6S3IADN9UPsmqTnHRH
	Dq2Skm+RndY4F6+qQmuZsMbrL+DUEhPQlzzA1VEmlAbGxVtN0Fvwg5a4LxtDJcArztWZLTNz/4u
	1BBfO9rrx4rSuUjN7tfIuEoms1EYQwGQG+M21Q5RFkcfxp8H+SeAXKrYpxaxol0yDVW7MamxfkN
	t2HY01JGE/9Qm2jAIbQyli2+U2H9YL1uW+Q6wLpEbaMkFcLcGBfug5lVSmS6z7/tm0CW8Fzohe+
	1J37ktHg8jdO6RdN06roTkzxceqikwyJ53UjXOjfCiBoCX4t2LU=
X-Received: by 2002:a05:600c:34c8:b0:4bc:587:fd64 with SMTP id 5b1f17b1804b1-4bc27b89375mr85589495e9.24.1797022145754;
        Fri, 11 Dec 2026 12:49:05 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
Date: Fri, 11 Dec 2026 21:49:01 +0100
Message-ID: <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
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

Add the binding of the controller of the boot SPI flash of the
SigmaStar SSD201 and SSD202D.

The controller has one register range, with the FSP command engine and
the QSPI read settings, and a memory-mapped window for reads.

It has one interrupt, raised when an FSP command ends.

It has two clock inputs:
- The SPI clock, from the PM domain. It is the flash clock (SCK).
- The clock of the read window, from CLKGEN. With this clock off, FSP
  commands still work, but a read from the window hangs the bus.

Add the binding to the MStar/SigmaStar platform entry of MAINTAINERS.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../bindings/spi/sstar,ssd20xd-qspi.yaml      | 70 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml

diff --git a/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
new file mode 100644
index 0000000000000..fd33dee946023
--- /dev/null
+++ b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spi/sstar,ssd20xd-qspi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD SPI flash controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description:
+  The controller of the boot SPI flash. Commands go through a small
+  command engine (FSP). Reads can also go through a memory-mapped window,
+  with data on 1, 2 or 4 lines.
+
+allOf:
+  - $ref: /schemas/spi/spi-controller.yaml#
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-qspi
+
+  reg:
+    items:
+      - description: FSP and QSPI registers
+      - description: Memory-mapped flash window
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: SPI clock, the clock of the flash (SCK)
+      - description: Clock of the memory-mapped read window
+
+  clock-names:
+    items:
+      - const: spi
+      - const: mmap
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    spi@1f002c00 {
+        compatible = "sstar,ssd20xd-qspi";
+        reg = <0x1f002c00 0x400>, <0x14000000 0x1000000>;
+        interrupts = <GIC_SPI 5 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&pm_spi_clk>, <&spi_clk>;
+        clock-names = "spi", "mmap";
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        flash@0 {
+            compatible = "spi-nand";
+            reg = <0>;
+            spi-max-frequency = <54000000>;
+            spi-rx-bus-width = <4>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index ac2d63d9a085e..609b3f96bb69a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3326,6 +3326,7 @@ T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
+F:	Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
 F:	drivers/clk/mstar/
-- 
2.53.0

