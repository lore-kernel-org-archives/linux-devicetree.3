Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549443;
	b=sEQ20YRw05viXUrouzsPK6Lf5A7Th6bXAak8cwY1Q7PoN3lm8z1YX23DS6oyg7ZVXWuY
	 hneMXMArdesPQe3uG04kwwkM8mH4ZGT9dzEuE4A2n8kBRc7fnaZSX1ZYs4mQ2r6l+J6P2
	 Uha9Br9xvSwnKvFunyBpojiIzBon6Pv7CSv86NUASZNzTN+5eF2/0BUPMJ5uPrX9F/47F
	 GRbvQ4lY5t8EFEIgw5bfZL7ZCHacUbG+1XP8NaV7x+h2Y8QdZ+ZIaFQUuruFmBHSC4kmQ
	 novpztH3ql3rNWjtAxoCEwICeEEtwZzcawAKDgn9kZ+McMDrk6U4o80ma0xmpzFM7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=;
	b=KkSVAvYvU0pg5f0RzOAoABctcAvm4/q/3yaIqml6LWY9oWDWUQ9rWDFChw9KBisimyYH
	 Fr11bQ9fY3H8UAnf1Xfd8DINKlPhxoksWz72NU48NTEzWfc9ikJg2c429o1lEoLS8W+NA
	 LXtYS6JcjNoBFsOiPDIdPSUhmbIUC30YrAPAjUsWbewQ4zEO8asvk0YonPqAFXn/mwliR
	 oP1DDJEMat+SgEk4SUF0DXk+8onkskE03OdtnV0azncpEUlugHyldLn+0+WWLESXeuqfa
	 G+P3Be5pK9Ofycz7oNd9LWe//5r3QMhxXLn4qbRDDYh6v/YPjxXYFNm0W1bW5DbXjgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f6U+rRih;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AE2606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40AE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f6U+rRih
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1946316a12.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549442; x=1799154242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=;
        b=f6U+rRihthWC5h1fXR9KE04d19h0lnnKnRJA7Uy5mELb5/6stT9axfAjbdNDOJ38X1
         j4yvDXRbiDlmgYYA1fRTctDSzcjzgXM+yPzqDm5cWJgEQAadWfnNZ1vfUSOPsU6TsuY8
         HLxqXFctmR/dlKl+8zSYyqb98i2eE7kRHcKBbXFsYLSZ/THHr0RNDt/U0KoXi8husVs4
         jQi8/ppGyL5CWWQhcfty1B+JvaIyeLNuLim1vS7fSLqL9MULVr9EIJJnyfk3lz2xxO4P
         2qWIcLBQOpFtr0GIaa5WqS7rAqDE8vPQzz7J03jKFecQA7Ij25Bqqdc9tu5doLkcPcRi
         p2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549442; x=1799154242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=;
        b=t/2RYjFINyltLtot4e+IWnFzxcZQh78L3NYKGKaPW2JtmUNWCbGM9+qyzrVoTUs/fg
         HTeTVzEWU5VoPCpC1ONcyy5MTVGOn8Wejtepzql+mv24XghFCruml5iXcl1a90Hf/0G/
         p3zoRBfHi7aUZD1DCZKE32zRxXi+78iZD5qFga4nwd1vcex2x8LLQaZ6nEnN30wDE7Wq
         wcadEvfotTQ79UpItLf59uGoOonIDRrYi5C6kzjm7xz7CX+K94GpUsji/YDcY885pVHC
         +UyZ7V6xedPMWC/F9V5pYxA/Q7mUXVhYBFBSI2r7dKhXCCaOJBbYYmgLLD+fOUH9WtMR
         4PEg==
X-Forwarded-Encrypted: i=1; AL+hErFrqQktununt1uTvB9wdSvtE0y1CSrqznZjSI+0nM6mpTD9DcxKu+Lmr79pZyuHwsPbJiQ6TrlD+we/@vger.kernel.org
X-Gm-Message-State: AB4q+uHK4Qv152TNcvimfkEXosHa9ZnARBaoAslt3SicPQCSwoPM2ejE
	aBl/YSW+AqhnnIwbb4NWEmrmTGWmnz0bxwg/EX7u9R4MRS5H22O/drtY4y6B8U7djM0=
X-Gm-Gg: AZFdTZdvyOZokcQwG7lVu0Hqt4hYVntksx+yy4c4k6/MqfgubhSBuQMbrMilSCr0i2n
	a3JlEBRZoJQsgaNEyNnfR+GxOvGttiYVV4bzUzJlHZg53hZOba6ualvoK8UWR26gu7K3jZyTRlT
	sEC7ugwJkz2F38xr3PbS0Tln1rCbwWJiXFD1rsaiLscu6AOaP65Ca/UK/kiaE4xKxmoOa88tJCW
	VwSGVJuzn3WZH44wltEuzkg8KSTqsgjW76sv9kb8uP1DTNyEl5kyELvdxOViD+5Hw/AGRb3CXNJ
	JbCOO3BFd0Lgd6EFRzFlViPi2jv0jPW0qadDmeWmGiwlXmuTU0A9BuoZr5X7laH1yBUsQmsJ6lo
	aNA+M8v+tln1oPD7ROKkvp1cPvV9O4YnxvCYD3+P5bSjdVhNORu8K2t/hk2h2g8vRtMWgzw8rvx
	PxMmjYeS+v/D2Q7AN+Xav5OPzUwE52PAafMktxoyVJIUmN9zTjsAqMW5OtpGt2mgTYGhYvIPqIi
	zwL1inPz63wr/Q+H+iFDdmehEHGVeu7KHvxIHVtrZZinHFg87+C/r2XT2XWHRLoH3i1er1hOXwA
	6WHAVNY5aENAZ4fHocpwaQMzVypYc0KtINbbVia813nONB4DXAmbMFg8jeSiOM02PpjVZY3VfvY
	pOQpi
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr9313748a91.18.1798549442333;
        Tue, 29 Dec 2026 05:04:02 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:04:01 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v7 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Date: Tue, 29 Dec 2026 15:03:10 +0200
Message-ID: <20261229130311.189856-6-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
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

Add a DTS for the Tibbo LTPP3G2 board, which uses the Sunplus SP7021
SoC. The initial DTS was provided by Sunplus Technology Co. and has
been adapted for upstream with permission.

The board features eMMC, SPI, a bit-banged I2C EEPROM (Atmel 24C16),
PWM output to a buzzer, a watchdog, RTC, and two GPIO LEDs (heartbeat
and MMC activity).

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/sunplus/Makefile            |   5 +-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 120 ++++++++++++++++++
 3 files changed, 128 insertions(+), 3 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..8c5864376b65 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3982,6 +3982,12 @@ F:	Documentation/devicetree/bindings/*/ti,nspire*
 F:	Documentation/devicetree/bindings/arm/ti/nspire.yaml
 F:	arch/arm/boot/dts/nspire/
 
+ARM/TIBBO LTPP3G2 BOARD
+M:	Andrew Gaylard <ag@ffroot.co.za>
+L:	linux-arm-kernel@lists.infradead.org
+S:	Maintained
+F:	arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
+
 ARM/TOSHIBA VISCONTI ARCHITECTURE
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Orphan
diff --git a/arch/arm/boot/dts/sunplus/Makefile b/arch/arm/boot/dts/sunplus/Makefile
index 868f2ea0c127..25ba2e530c35 100644
--- a/arch/arm/boot/dts/sunplus/Makefile
+++ b/arch/arm/boot/dts/sunplus/Makefile
@@ -1,5 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_SOC_SP7021) += \
-	sunplus-sp7021-demo-v3.dtb
-dtb-$(CONFIG_SOC_SP7021) += \
-	sunplus-sp7021-demo-v3.dtb
+	sunplus-sp7021-demo-v3.dtb \
+	sunplus-sp7021-ltpp3g2.dtb
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
new file mode 100644
index 000000000000..acb6a81976c2
--- /dev/null
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
@@ -0,0 +1,120 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Tibbo LTPP board G2
+ *
+ * Copyright (C) 2021 Sunplus Technology Co.
+ */
+
+/dts-v1/;
+
+#include "sunplus-sp7021-achip.dtsi"
+#include <dt-bindings/leds/common.h>
+
+/ {
+	compatible = "tibbo,ltpp3g2", "sunplus,sp7021";
+	model = "Tibbo LTPP3G2";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	i2c_tps: i2c {
+		compatible = "i2c-gpio";
+		sda-gpios = <&pctl 2 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		scl-gpios = <&pctl 1 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		i2c-gpio,delay-us = <5>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pins_i2ctps>;
+		eeprom: eeprom@50 {
+			compatible = "atmel,24c16";
+			reg = <0x50>;
+			pagesize = <16>;
+		};
+	};
+
+	beeper {
+		compatible = "pwm-beeper";
+		pwms = <&pwm 0 1000000>;
+	};
+
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-names = "default";
+		pinctrl-0 = <&gpio_leds_pins>;
+
+		led-0 {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_HEARTBEAT;
+			gpios = <&pctl 6 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "heartbeat";
+		};
+
+		led-1 {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_DISK;
+			gpios = <&pctl 7 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "mmc0";
+		};
+	};
+};
+
+&pwm {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_pwm>;
+	status = "okay";
+};
+
+&mmc0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&emmc_pins>;
+	bus-width = <8>;
+	max-frequency = <52000000>;
+	non-removable;
+	disable-wp;
+	cap-mmc-highspeed;
+	mmc-ddr-3_3v;
+	no-sdio;
+	no-sd;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
+
+&pctl {
+	emmc_pins: pinmux-emmc-pins {
+		function = "CARD0_EMMC";
+		groups = "CARD0_EMMC";
+	};
+
+	pins_pwm: pinmux-pwm-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(48, SPPCTL_PCTL_G_PMUX, MUXF_PWM0, 0)
+		>;
+	};
+
+	pins_i2ctps: pinmux-i2c-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(1, SPPCTL_PCTL_G_GPIO, 0,
+				     SPPCTL_PCTL_L_OU1 | SPPCTL_PCTL_L_ODR)
+			SPPCTL_IOPAD(2, SPPCTL_PCTL_G_GPIO, 0,
+				     SPPCTL_PCTL_L_OU1 | SPPCTL_PCTL_L_ODR)
+		>;
+	};
+
+	gpio_leds_pins: pinmux-gpio-leds-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(6, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT)
+			SPPCTL_IOPAD(7, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT)
+		>;
+	};
+};
-- 
2.53.0

