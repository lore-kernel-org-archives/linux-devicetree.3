Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413551;
	b=Iwqa6vUNv1kemMLpYaEUSJk860bn1WJCsCbxa+NBLb8JYZ6DoOI1JkXbjjTVNI/0Xjja
	 15/y7nETgP+G1nzxCcao7zR4942lryxLrTZtao0lbSEK3Dn7iN4wDt8OYlOjpMLKslsdj
	 Ovirv+FjRm+MSuhAFe+Uts4CiY4XyWR/q/rDwVMwIz9i6s1K+Vksknw7+dLDL5mBPcIz6
	 XIJyOjCb0n6nsLKGtk1JBwTLhYSYlLq6mUj2vEyVVSXtcBy2/NuFjdvLTdtgfxtcY9pUc
	 won/IwXd2P6POVjbWfRT2d34R2is+nHNINibJDR3OFdNkmfrfs5xBmQn25c2NxLpP+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
	b=cMXCtrxrufL+O43FrKo77+xn0/bkho3HrySboGo9iD+I65YjxK+xdZhXaWqQjUP61pfu
	 Yrih/yOJ/Bqz04T99XxE3ouh6C2wuJHHFDdOVezVTU2pr82UB17H7PGrNDIFvmhNy8DCc
	 1eRCYW5bNdKRqkZKApwvUdtb3m+WnTze+E/QVZqGB4wUEiobFrgMAJRI8YpaL6SP5V5Nf
	 BYIV3z90lRbV64c2JnjQtP71oEvQHMlZee/n8bKbdbcK62kasqkF4ocsaLTdMUVHUL9mH
	 wmzoJve65+eeqXtEwK5tYgGbDZBffdtGmUPMfmMU1+BqeWGhFiwXtxsUBlIoqgW5dZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBUKIjTA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A695606A32F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A695606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBUKIjTA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1128386f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413549; x=1798018349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
        b=SBUKIjTAR/cEoK+6435kUxpRltYZQxyJEU2c6ov88G9MMnMjQpO4C8cYNoEkksWLsS
         4wDwdkrTLvyXvOYCm3NEiy/aQIgpbsiqSqzqwUfQtlP9/a3KFL6o6/EfA5hm9EBVCbkj
         bNbC40TvyjYpqx9YHV6A6tMyAUnTyYEgRBG1KnOFngeL92P39OsQiboAlp2weTj5t5b0
         aLWZzw/TRCQVCam8NCW6dbEuqp4vxodalfrwvt5mprrp/wvyeVfbUaowFWaEa388EwqJ
         w8CvmVlvsqgktjDadHqkADEABXAYxSYA747PUr0HSjEO9N/1tlLwbRk0zTRR9HdAGzFR
         K3mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413549; x=1798018349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eb3X0UWihXRWJmxVOh8SZVhSg927KJ0SAXsVmXPSu7c=;
        b=hnHF7s2/LuODxfiacsaO6gLCAx+W8qDnq6MN2I9naYRWj/5IM3EemLvo8Pc3hn6KD3
         6cFtgheFvKyvR3NP826jB2YLzcLzHk7KZ1jLzscj5CTphy/qLSVhmx6G5ikQ1kkjxHy9
         3eZ9rs5u9siaPiQsYX+a/TtIFRyAAu2zCFKTdTCibow+eJ6P/9cDmK7v1MW+e4922vLz
         egWIdVYudvQ5UNbcSQe1MTH/ko5WIggp/+vLYHYGwMRXn+hOzuCXrkvya9pI9146HVbd
         84+xnsSS2tDz/fwXd2YeoVMEzIKT6QfEh7xmSfgTyyHOPAizHTBx429Z/d6S+BQ6yFAl
         3lUQ==
X-Forwarded-Encrypted: i=1; AL+hErFkYNq1ApAOgNvrgAVgb31MmLNrh+S387iRJX+KAnjvwpPyZKeWsfxI5mydyGv6HSsh6Qw/vyN3D9QU@vger.kernel.org
X-Gm-Message-State: AB4q+uGneG+lTX6g9W6UZ6lGkn9hiwi4UfAPl51LOiEHkY9cD0H5GrJ/
	5jZY0iSx/CsCKNUY9bxEVHBiq0l86M7S7V9kuxLFkOmXPq0+gMImaXQa
X-Gm-Gg: AZFdTZe0y9bNAKJ8m2pt8sZcxtcHzbRzX8/c6b8p1hQ0Fkz9dqlFaa4zg3fkE7yt331
	oPt1z5nb3yMFGdLYjxd/3NFKVlhH8OXBkFPItDyfHhzXdFfdz6AdzqROo3n9aCCFBXm3cn/aXNg
	HMR9ooMtEjTnjbt0JTxkdxl3U0MC8L8o+ouaxGbFSAoyhDm92IPvTQrFvip3s+kxBJJhtsyuBUd
	bVZOgewgCw1mW7jOzZuQPjBNfdavCKdSQgdt32Kw6SaikjWzirsGZnNGfAYFHO4o1GpSj0xfyMt
	BPnhaGK+hRZtLhA6U3OdMbGzuPv1tFx3TtS6wiyopmwJ0UkT3h8VgUFWOOdaF4SRiBdswcau9+g
	gQ+iyeWbtQrzpvltwMOerR50uUzuesQMrYUhPTHRjuVC3DrKFDuhIUmvEXOG2Vh7o108rKRA5Xm
	oGZQ9tXf3xHmeQ2mXaLlayL3ZImZ029g2qfkfrXVg1LRc8LDKpTptS8YqsrM6oBWvypwZaDIIB3
	5LSZJnmzbm1IOTaYHSivTl9fvD2UnvsnwE/nM6BjzFK20FeuzrRG3FlMiB5lT4I4Xt+AXWJ8unX
	BYvL+b7peJ3SMShCxKVS1Z2ZXhgJ6/QiiaiojsBjf7LzHz8N4jq3ZMOxMolnf6nkDwBiwS2TzqA
	=
X-Received: by 2002:a05:600c:c166:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bd9368c058mr33670505e9.3.1797413548765;
        Wed, 16 Dec 2026 01:32:28 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm45428235e9.6.2026.12.16.01.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
Date: Wed, 16 Dec 2026 10:32:23 +0100
Message-ID: <20261216093224.1123412-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
References: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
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

Add a binding for the pin controller in the CHIPTOP block of the
SigmaStar SSD201 and SSD202D SoCs.

Each peripheral has a mode field that selects one of a few sets of
pads. A function is a peripheral. A group is one value of its mode
field, named like the datasheet field: UART1_MODE = 4 is "uart1_mode4".

Only the modes whose pads are bonded on the SSD20xD package are listed.
Mode 0 gives the pads back to the GPIO controller, so it has no group.

The compatible names the SSD20xD family, like sstar,ssd20xd-gpio and
sstar,ssd20xd-timer. The SSD201 and SSD202D report the same chip ID
and differ in the DRAM in the package (64 MB of DDR2 and 128 MB of
DDR3). Their device trees already share one dtsi, so a compatible per
SoC would not tell them apart.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Add the file to the ARM/MStar entry of MAINTAINERS.
- Explain mode 0 and the family compatible in the commit message.

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        | 88 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 89 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
new file mode 100644
index 0000000000000..a59ba5bebb3f1
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/sstar,ssd20xd-pinctrl.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD pin controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description: |
+  The CHIPTOP block of the SigmaStar SSD201 and SSD202D SoCs routes each
+  peripheral to one of a few sets of pads. Every peripheral has a mode
+  field: 0 leaves its pads to the GPIO controller, any other value selects
+  one set of pads.
+
+  A function is a peripheral. A group is one mode of that peripheral and
+  is named <function>_mode<n>, where n is the value of its mode field.
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-pinctrl
+
+  reg:
+    maxItems: 1
+
+patternProperties:
+  '-pins$':
+    type: object
+    $ref: pinmux-node.yaml#
+    additionalProperties: false
+
+    properties:
+      function:
+        enum: [ fuart, uart0, uart1, uart2, pwm0, pwm1, pwm2, pwm3, sdio, i2c0,
+                i2c1, pm_spicz2, spi0, bt1120, ttl, tx_mipi, eth0, eth1, ej,
+                dmic, i2s ]
+
+      groups:
+        maxItems: 1
+        items:
+          enum: [ fuart_mode1, fuart_mode2, fuart_mode3, fuart_mode4,
+                  fuart_mode5, fuart_mode6, fuart_mode7, uart0_mode1,
+                  uart0_mode2, uart0_mode3, uart0_mode4, uart1_mode1,
+                  uart1_mode2, uart1_mode3, uart1_mode4, uart2_mode1,
+                  uart2_mode2, uart2_mode4, pwm0_mode1, pwm0_mode2, pwm0_mode3,
+                  pwm0_mode4, pwm0_mode5, pwm1_mode1, pwm1_mode2, pwm1_mode3,
+                  pwm1_mode4, pwm2_mode1, pwm2_mode2, pwm2_mode4, pwm2_mode5,
+                  pwm2_mode6, pwm3_mode1, pwm3_mode2, pwm3_mode3, pwm3_mode4,
+                  pwm3_mode5, sdio_mode1, sdio_mode2, i2c0_mode2, i2c0_mode3,
+                  i2c0_mode4, i2c1_mode1, i2c1_mode3, i2c1_mode4, i2c1_mode5,
+                  pm_spicz2_mode1, pm_spicz2_mode2, spi0_mode1, spi0_mode2,
+                  spi0_mode3, spi0_mode4, spi0_mode5, spi0_mode6, bt1120_mode1,
+                  bt1120_mode2, ttl_mode1, ttl_mode2, ttl_mode3, ttl_mode4,
+                  ttl_mode5, ttl_mode6, ttl_mode7, ttl_mode8, ttl_mode9,
+                  ttl_mode10, ttl_mode11, ttl_mode12, ttl_mode13, tx_mipi_mode1,
+                  tx_mipi_mode2, eth0_mode1, eth1_mode1, eth1_mode2, eth1_mode3,
+                  eth1_mode4, eth1_mode5, eth1_mode6, eth1_mode7, eth1_mode8,
+                  eth1_mode9, ej_mode1, ej_mode2, ej_mode3, dmic_mode1,
+                  dmic_mode3, dmic_mode4, i2s_mode1, i2s_mode2, i2s_mode3 ]
+
+    required:
+      - function
+      - groups
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    pinctrl@203c00 {
+        compatible = "sstar,ssd20xd-pinctrl";
+        reg = <0x203c00 0x200>;
+
+        uart1-pins {
+            function = "uart1";
+            groups = "uart1_mode4";
+        };
+
+        sdio-pins {
+            function = "sdio";
+            groups = "sdio_mode1";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index d8493a7a2c692..52b064c9bcc18 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3331,6 +3331,7 @@ T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
+F:	Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
 F:	drivers/clk/mstar/
-- 
2.53.0

