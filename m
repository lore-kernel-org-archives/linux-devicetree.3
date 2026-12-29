Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549428;
	b=lGALeOBWBuykm7F9MdTJ2qzbne4JhUOgfn0a1C7SJmGHoNcD6eKO1jfou+bPG22tMSkb
	 o5DBInLN94Z9ToC+zbY0P80CMx9b6mTPs+QNmRQlUFOiqJFXQ94cnVo3wie5xToWWxjcm
	 2U7d2mHgx+LxBu4smtJk13DBOylYYFRpxLgpDsofms4JEO7Y1EOrH0dB2A5F0+D6X7dN5
	 e4dRlcVnQGFwdl9WUUSDmfdzLjY1XR/0GpwJ/KcVA7u+il6cfGll+1HGecSUjxYrbNX5M
	 bjWgXKlG6TeoY5u4xOLZzHxoJ7oORoFQNxzF6iMDsE2h6suCGUUqwlRYD/CMVIa2kJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HAGiAQHg2jxPAaISlukyMxoUv1RNDq12D1JEctsddlE=;
	b=PV2tRvaOTZ8TOpB4FPSQL+2vjNwHjv2m+VuXJWTwyvG8Te6VMlNQiY/ALI3YxSakRM+a
	 QszbGcBoV9904QxN0QMiXcWPN2gWAEOPlPokYHd+JVhoQ0EAN8uqWc7hF1bRn9BXui0AM
	 ahtfi7aYkXnT1/bKGxSVLwtNL3LqlWil9e2BQfeSn2NsRsh2tLiWx8nbhiZjso7/uyKNx
	 bOendoCaPf2mEPuTsrogXyRG/NJ9Z0+L1ySFhJRJgG+LppLB3sXWgGN5cunsxKNoU1WB3
	 hfkLql9Jy3g/KRnW1fzCpSmXn2mVTKNmaw4ZcLV+ZW2cCPf35op9p7huJQHPCgw/KKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="l9/GYnbv";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDC3606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=l9/GYnbv
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so2189943b3a.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549428; x=1799154228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HAGiAQHg2jxPAaISlukyMxoUv1RNDq12D1JEctsddlE=;
        b=l9/GYnbvQe767DsjzLe+OZqGqrxCJ52Wv6mbpG34uFLxSTd5CDnga1MHFm4MTjwrxV
         ugZwrW9dfZoHJlCWFg7SoIEgPVs03qz4VD9igPVBGJg5QXwB7ecA5TvT3DmNmqolUXJv
         xSgDGSPCaBQE4eDpy8NnSsYwaVKFgmVdyj07b0uOeObITHZgNHaZp8Uz+hDdCNJnOtgb
         SAgYhdWR0+w8hqcafW+kSyzu4Z5rWFC4LZA3fqdOmh9duSDlbT5LCq9HTSehSe+aRrfH
         rDQ3eee45lVeFBbkthHCvnrUm7d7QmaW9KdN/HkXHOc2IwkZLyuMVSZNwIeDocC87/Yd
         fdyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549428; x=1799154228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HAGiAQHg2jxPAaISlukyMxoUv1RNDq12D1JEctsddlE=;
        b=Q8vK6lDgqnMn7DGSbzA1zC38Oe8YWv/1oPJYCAN98/MQTlf4Qc/1D35+48lm5rOWZ9
         c7SGWP3jSLPz4gAqyN1pVQIlYaxw4549T2PPLO8ycrglbUH3uxDuYFrjCvASIgKiNKLD
         6lSrfQtWw8CKeg9kKRH9IxJu44LJmyxhGSHIG0hvbnaVDusVUXm0sNyG4J3lSCb8nKqM
         dCAVEBlIdglHus1bYO2VOqRgj69sYnCbPeq+rpkdBUm3ei4jGSJDGf+x48Bbfn6D8bii
         Xeu8lBWEdFjPYq+NKExpJ7VWz7xQJ+0H1r/W44HulK5eXiWOLx0UrahmssxvusDtfts2
         EmgA==
X-Forwarded-Encrypted: i=1; AL+hErGLAmTQtjE1FyQtdwp/aviucX0ERx4gZP0PCPMmmdOHWD4pTV2SZhrjUtYbywQKB45kPNjAOeuS+KTd@vger.kernel.org
X-Gm-Message-State: AB4q+uHg//7JJK6+qLc7rmxJ1NJIaKsI9RwkO4atmwR4bRwW4jFEnZcq
	swzCc9ehCPK+k8YpdTo8waiOF3qlT7kQK53DqNheFIbfcZ1pUVy4n1R6FTgfIsXNoWQ=
X-Gm-Gg: AZFdTZedDRiDxf5TzZp5Vosgx/xmaKGzum+mSwA1yS5Y/+ZyK2N29RBcg4A7M1XLtAx
	gMQ6bZanXMcfgaYobXg5ckw0x+mhhJ5X6QxcmZwyiFjnXuQaVSNIiSi6Vk+5iIwc51ElaAc7egk
	TW7lxxjy0v9FZtUP1D0TD0z3ipeRV1hvCVYE2XRIfSUujZBwDeA60sJIypeHka7N5mCX0XbbuDu
	imdC4XAc43iMgYB+GQ65klKswB8/d+8M4IytCFf9DKvhs5onaCEoAHazkBXOOvUz5plNqVz18vv
	lM/4NChApme+NTGzbe7ELZAVbekrteD/zOI2H/WswOGiW0dR8MXxrTSgEgR57atoO9ANZvyCadz
	fsAh5dqedzb7wa7IJoBGP4EMN16NW+49r8Ha/S+tVkJzoooWM+Rzee+ugibngPQfJsUKThDiTMb
	8nTICyUXTlGOQL52w9CxSKnQiHkD99mSi2StxFE7tFs1faVcsqSeMUFVIXaXenObDLURmgQTPjn
	sceHBuCs5nlfBEqzR1M9MEyo+Lhda/7Q4/u8MBi9ym5meagv5ZrQt9I03GQ18lX78mxR5v7vD4I
	FgIbgHONfZRsFrdmcK2OkyidMFvHqu2ht6B62mPxz7QaRqBePVn1MP2RwTtUnkylHO8J01ZtDQf
	SLxAf
X-Received: by 2002:a17:90a:d88c:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3bbbb456e37mr16960431a91.37.1798549427703;
        Tue, 29 Dec 2026 05:03:47 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:47 -0800 (PST)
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
Subject: [PATCH v7 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
Date: Tue, 29 Dec 2026 15:03:08 +0200
Message-ID: <20261229130311.189856-4-ag@ffroot.co.za>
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

Add device nodes for the peripherals that have upstream drivers:
- PWM controller
- Watchdog controller
- eMMC controller

Move the memory node from the DTS into the DTSI; this chip has the RAM
integrated and it's not possible to add external RAM.

Remove three board-specific pinmux nodes that do not belong in the DTSI:
- emac_pins: Ethernet pinmux, unreferenced in any upstream board DTS.
  Will be defined in board DTS files that enable ethernet.
- emmc_pins: eMMC pinmux, moved to the LTPP3G2 board DTS.
- sdcard_pins: SD card pinmux; the SD driver is not yet implemented.

Move the gpio-leds node and its leds_pins pinmux, which are board
hardware, to the Demo V3 board DTS, and rename its LED node from
system-led to led-0, the node name the gpio-leds binding expects. Use
color and function instead of the deprecated label: the LED is red.
This renames the LED in sysfs from system-led to red:heartbeat.

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    | 22 ++++-
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi | 82 +++++++------------
 2 files changed, 47 insertions(+), 57 deletions(-)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
index d5c5ffc20565..a6331087458c 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
@@ -8,6 +8,7 @@
 /dts-v1/;
 
 #include "sunplus-sp7021-achip.dtsi"
+#include <dt-bindings/leds/common.h>
 
 / {
 	compatible = "sunplus,sp7021-demo-v3", "sunplus,sp7021";
@@ -23,8 +24,23 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
-	memory@0 {
-		device_type = "memory";
-		reg = <0x00000000 0x20000000>;
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-names = "default";
+		pinctrl-0 = <&leds_pins>;
+
+		led-0 {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_HEARTBEAT;
+			gpios = <&pctl 0 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "heartbeat";
+		};
+	};
+};
+
+&pctl {
+	leds_pins: pinmux-leds-pins {
+		sunplus,pins = < SPPCTL_IOPAD(0, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT) >;
 	};
 };
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
index ae9bbe0320b8..6af90d1ba535 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
@@ -17,6 +17,11 @@ / {
 	compatible = "sunplus,sp7021";
 	model = "Sunplus SP7021";
 
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x20000000>; /* 512MB integrated */
+	};
+
 	clocks {
 		extclk: osc0 {
 			compatible = "fixed-clock";
@@ -84,50 +89,6 @@ pctl: pinctrl@100 {
 			clocks = <&clkc CLK_GPIO>;
 			resets = <&rstc RST_GPIO>;
 
-			emac_pins: pinmux-emac-pins {
-				sunplus,pins = <
-					SPPCTL_IOPAD(49,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_CLK_OUT,0)
-					SPPCTL_IOPAD(44,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_MAC_SMI_MDC,0)
-					SPPCTL_IOPAD(43,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_MAC_SMI_MDIO,0)
-					SPPCTL_IOPAD(52,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_TXEN,0)
-					SPPCTL_IOPAD(50,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_TXD0,0)
-					SPPCTL_IOPAD(51,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_TXD1,0)
-					SPPCTL_IOPAD(46,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_CRSDV,0)
-					SPPCTL_IOPAD(47,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_RXD0,0)
-					SPPCTL_IOPAD(48,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_RXD1,0)
-					SPPCTL_IOPAD(45,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_RXER,0)
-					SPPCTL_IOPAD(59,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_TXEN,0)
-					SPPCTL_IOPAD(57,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_TXD0,0)
-					SPPCTL_IOPAD(58,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_TXD1,0)
-					SPPCTL_IOPAD(54,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_CRSDV,0)
-					SPPCTL_IOPAD(55,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_RXD0,0)
-					SPPCTL_IOPAD(56,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_RXD1,0)
-					SPPCTL_IOPAD(53,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_RXER,0)
-				>;
-				sunplus,zerofunc = <
-					MUXF_L2SW_LED_FLASH0
-					MUXF_L2SW_LED_FLASH1
-					MUXF_L2SW_LED_ON0
-					MUXF_L2SW_LED_ON1
-					MUXF_DAISY_MODE
-				>;
-			};
-
-			emmc_pins: pinmux-emmc-pins {
-				function = "CARD0_EMMC";
-				groups = "CARD0_EMMC";
-			};
-
-			leds_pins: pinmux-leds-pins {
-				sunplus,pins = < SPPCTL_IOPAD(0,SPPCTL_PCTL_G_GPIO,0,SPPCTL_PCTL_L_OUT) >;
-			};
-
-			sdcard_pins: pinmux-sdcard-pins {
-				function = "SD_CARD";
-				groups = "SD_CARD";
-				sunplus,pins = < SPPCTL_IOPAD(91, SPPCTL_PCTL_G_GPIO, 0, 0) >;
-			};
-
 			spi0_pins: pinmux-spi0-pins {
 				sunplus,pins = <
 					SPPCTL_IOPAD(26,SPPCTL_PCTL_G_GPIO,0,0)
@@ -291,17 +252,30 @@ uart4: serial@8780 {
 			pinctrl-0 = <&uart4_pins>;
 			status = "disabled";
 		};
-	};
 
-	leds {
-		compatible = "gpio-leds";
-		pinctrl-names = "default";
-		pinctrl-0 = <&leds_pins>;
-		system-led {
-			label = "system-led";
-			gpios = <&pctl 0 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "heartbeat";
+		pwm: pwm@7a00 {
+			#pwm-cells = <2>;
+			compatible = "sunplus,sp7021-pwm";
+			reg = <0x7a00 0x80>;
+			clocks = <&clkc CLK_DISP_PWM>;
+			status = "disabled";
+		};
+
+		wdt: watchdog@630 {
+			compatible = "sunplus,sp7021-wdt";
+			reg = <0x630 0x08>, <0x274 0x04>;
+			clocks = <&clkc CLK_STC0>;
+			resets = <&rstc RST_STC0>;
+			status = "disabled";
+		};
+
+		mmc0: mmc@3b00 {
+			compatible = "sunplus,sp7021-mmc";
+			reg = <0x3b00 0x180>;
+			interrupts = <20 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clkc CLK_CARD_CTL0>;
+			resets = <&rstc RST_CARD_CTL0>;
+			status = "disabled";
 		};
 	};
 };
-- 
2.53.0

