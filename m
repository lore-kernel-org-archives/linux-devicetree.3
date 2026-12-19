Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695821;
	b=WVfOqSOut6guAVinV3ULUEetaGf1p/FDsRzl0P2BN/t8EotmK40KAwgs1+9A12FG/tHG
	 EQ5StUcg/+HLtv7DIecHHj//E6g5pivrJfoJoO/obdHEgCebUGYXoE040hex7DHe4XAXS
	 raLLm6pfdDZIbj/yIMBQ+gHGPZUJfkgKP1rj7z8i0+/52wLqb6+Ehfl2ZicXlokv3XHtx
	 ZrUUzYOCwJoDrrZLT9ZetKTdSYe2yIKJVf5aM7HuYIPdKzd5dvVy7SV3PLIM9MOv5aneM
	 nM5gcxhvSNyVVyXV89EnuQbHW3EzK5PuZA1CdZboLx6vKK8AT0qN8ecRHIVepDskQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
	b=cXUnKvSQh4pvXiYlMdR39AjyWfnW5zdZDcqd1SH1A0s5zTOhN0tBL8DPLjt4c2oIXB9O
	 nSLHqCD4Aa3eDJOPxQbQHFUSP1Q2ccTNrg4/fiRVBLTawsgi8L41u2juZeLsz0PubXqhY
	 c7jEx71Fa20tiAe3skJFmrMZGlUpU9ifngDn3GMtdsQ9c2x+tEH7XyXNVCac94q+B1KPf
	 dOlL1zXsdFCSEeGtqwiykQ5z9f9ugqQOlYAjgmRhhfOixesboanF5G/RobU8pOkdQW15d
	 JPFRX/oB57S/bBzEx5YXH5WpnJ1HRm9oTXaGQ7WtGzKuAdRSO6BTQjRW5CiCJ7GlV0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdGiCAKz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886B3606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886B3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdGiCAKz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so17381705e9.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695819; x=1798300619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
        b=SdGiCAKzCYmZ842cMdjsSrAXGQgO+BdfriiEVQyb4xQr0KYwRkUNUBWoj+3sdQLSIw
         Vc61W/ay2IZ+tIMELJSgmAJNbG8ksp7rU2+TrxC1IxWVQ4f7YT9yVIODiGuZSiFNGmg4
         f88yLdE3hJpZex80zugHngbCGzWBKOXy63X1KzWmarHbUbvhLFyOTAtQUbqE/994LyDS
         ZxmzXjibPMEqAjzVxlURNm/nmwC1YyE+IrDVk5QLdR+5fsZGdr7JI4Ds/XLgqAdEqQDz
         8QM4fUL5qc6Qifb6RfVNZu6F/IoRoGmL+MtUxM75zxWxBnemfgakXb54jYTy73s3l8wc
         7xkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695819; x=1798300619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
        b=IvEwdIXySSyUa+mlpnhjY+9EmkjJs2YO74a7KWFr5Zs3jV+8nh0+TeNJ/+KRxGOuX+
         3v4+7yRLHPK7l+bBhThQbrzam9f5K6U1MUWICqskpokm0aRaubFa8/zt3CkrQZRPbJbb
         Btjvz05gzGriFg0CHUJOlG+1VibIEZoFTSFKAlPmTj2e1klknOBSpYRKHAD7TgFGuWsh
         WNkMSotViHGmcNeueOHv2hL+VNdWE4dP8lWgOzYAxqKGakhAm7NpodxUGjRR0wvptC7w
         7OJ4StCdcghXad+lkPKMmDI0SvT81uro72Ig+YMh3/KDZjalidlrxIG91QDj591kB+qK
         VZPw==
X-Forwarded-Encrypted: i=1; AL+hErHqgUuiuWj5+2wCIdt1z6D1QBDM35VWDZCzjpYC8PDkOsRa38pDSKd0hofzbi4p0HMDCR9YCkIabhqp@vger.kernel.org
X-Gm-Message-State: AB4q+uFAIy2UmcO0ZvM6Ji31qjHdQ5kw4jqWcWBefiMUcjvevBTWhtRi
	nyu6IOEEU4Bawr/kkAWnqb2QEClXKuwRbTKPnzs+0zxpy4k7l1Tex/fa
X-Gm-Gg: AZFdTZcm1vc/blOsYaP7SnQlWnpcpYCh39dXZhq8d8/v1QvWW37vwYfucNw+6NlMOWY
	5wfNqvX++CWROGAtwBVBWZTdJxyJR76+/hIkRJhSbRgD3rKRgSMDWD8BzCyKvw5R6s7Mkp2jTGC
	1nm4MAq4Yb/GSZhaCMIhGNyUB0fhKLj+1qpYPabwRfaGs5rJEzOxNX/udhRox0hiMplr2njfBdZ
	EyD8az5XRTslO+Up04u4kgRS2KCz99itah+x3GUJ9rmGvKvojoEul6IpXkkAqW0Axp53Lo+zWrX
	yXmrqmVROSzUKRiVI1QlV9Cl1VxuXJfVm3VFC7/ssUtEhZYssT0f7P0Ait+tU0pGcaYb2DBPJiq
	OgtIm9NMOz9hCTYvgUcxD1KtBW6agxvY3PC4VU/Oq+OTn+3yLuGFWCGdRFMstymfRB74MB66Pee
	Y/dumNkaUaA56qKeWiM7ZIOL/JE9o9EdK+wJBHxbUzT0KExxeeNk59yfr8hjYCiZ2n+bZzLl5Qf
	HGiGl54Vl2C6/VvoUb6ArpTkDJWRplPcVrDWK6D1853mmA5rSDZfBfeiBoy0sZbrVFoJFcXp9R1
	FBtjRH6KmCuZa/1DC5pCxWx6BRSpZQV0COBsYfpZfBH7KtAHG2rFFQGynLPON4iIeZU=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr25116195e9.1.1797695818893;
        Sat, 19 Dec 2026 07:56:58 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:56:57 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
Date: Sat, 19 Dec 2026 15:56:51 +0000
Message-ID: <20261219155654.97927-2-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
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

Describe the RTC in the always-on domain of the StarFive JH7110 SoC.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Hal Feng <hal.feng@starfivetech.com>
---
 .../bindings/rtc/starfive,jh7110-rtc.yaml     | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml

diff --git a/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
new file mode 100644
index 0000000000..ec69203f46
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
@@ -0,0 +1,86 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/starfive,jh7110-rtc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: StarFive JH7110 Real Time Clock
+
+maintainers:
+  - Hal Feng <hal.feng@starfivetech.com>
+  - Owen O'Hehir <oo.hehir@gmail.com>
+
+description:
+  The RTC in the always-on domain of the StarFive JH7110 SoC. It counts BCD
+  time and date from a 32.768 kHz clock and has an alarm, a frequency offset
+  adjustment and millisecond and one-second pulse outputs.
+
+allOf:
+  - $ref: rtc.yaml#
+
+properties:
+  compatible:
+    const: starfive,jh7110-rtc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Millisecond pulse
+      - description: One-second pulse
+      - description: Alarm and calibration events
+
+  interrupt-names:
+    items:
+      - const: ms-pulse
+      - const: sec-pulse
+      - const: rtc
+
+  clocks:
+    items:
+      - description: APB bus clock
+      - description: Calibration reference clock
+      - description: 32.768 kHz counter clock
+
+  clock-names:
+    items:
+      - const: apb
+      - const: cal
+      - const: 32k
+
+  resets:
+    items:
+      - description: 32.768 kHz counter domain reset
+      - description: APB bus reset
+      - description: Calibration reset
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/starfive,jh7110-crg.h>
+    #include <dt-bindings/reset/starfive,jh7110-crg.h>
+
+    rtc@17040000 {
+        compatible = "starfive,jh7110-rtc";
+        reg = <0x17040000 0x10000>;
+        interrupts = <10>, <11>, <12>;
+        interrupt-names = "ms-pulse", "sec-pulse", "rtc";
+        clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
+                 <&aoncrg JH7110_AONCLK_RTC_CAL>,
+                 <&aoncrg JH7110_AONCLK_RTC_32K>;
+        clock-names = "apb", "cal", "32k";
+        resets = <&aoncrg JH7110_AONRST_RTC_32K>,
+                 <&aoncrg JH7110_AONRST_RTC_APB>,
+                 <&aoncrg JH7110_AONRST_RTC_CAL>;
+    };
-- 
2.43.0

