Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552305;
	b=TZK9shlths3SFRCl+XgGTbznpdFpu3Cg8xpxi85Pzq/5nJ75z/iQS4Mi9GviB8UH1d+V
	 YJ5H6VfyJX0R2mMVyBkobT0O6MeNHK499E+EHNBa3SHCQHuOPfNktITX0fRBWptALAqna
	 j4pT9cTSLhB0h0iwNXdtSVL7RC/0Tfu6WnBwfPIJ9QtBTw6/et+d5ih0pqVB3yYXEZz2L
	 RwB90mzlx6bAg4J4OQZF3F5LkHRgJa7k8x7+/+P6mwpn0rnF1Pnm/Al26KVXAemz+IsqS
	 H8PfrijxZ7ooSmfo/1pqXmnoz8u/r+1JDui15opwkCvlQ7M6YexK3N/jXr9FHojfsRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=;
	b=vTcVIVRjMWjurYGzY3ujXVZvmB4TPUkbPJr8YjBAU0xsRWUKyeYRw26domab8G/WQG1Q
	 IQNLb4cwiwwBWVrGmL3bv9bpl8fRMZyFEOLAIaio6mUb7RiCTeCmEq/PKHBYRlwqeKqjG
	 g6wJOas4EWkWc9FqXU6KUtUqt+ytSO5PyUdmBDLur9Hm7+jsQBs/C8SxPuFtS8GDHd7RM
	 d7LPdCI8lA3vhU96/Dynhc4w0iknPZkR4ouQJ1T1Ps+69b6U8DJ1zWU9IJnws4kbSmTf9
	 hBC91hPAsLhBJduVSzdWLvObE7L8sK91PU9efeyze03cmzQZbw6nr5iJA926MzmWJxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jzufJjuX;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C342606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C342606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jzufJjuX
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso13791802eec.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552304; x=1799157104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=;
        b=jzufJjuXXYhh2vlu8HjlSMluWAABkZr9pMEXJgfM68B1sSJJOQ0Qer0PRDMTprisHz
         3R1gROhJm79UJSNDPjgwiWcYOgPAz4CgTL2ybUIIvYs/nVASlzu9lva94FNXaq2ZOGhT
         Xr6zMcNMYNUT2beTx2CYKs8LAbjxQV760XTVJV4rw7nzyRH/xe2EUVXQueC2UAPS1ajq
         5u0YbMdqFqUq5X9EnqqrDgJ2kBhoF4RXp0pUt+b7f1ZlF515uxlT1x1IvowE/zz3ArDk
         1npgODYq9WvZSZf0Jw5d/bXuszcK12DvT0OkJK8tTlj44yq1Ou8rAMtK+v2NI0e8/8bz
         2YCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552304; x=1799157104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=;
        b=c41+f8/UcnvgZQ6L/mhBNcHpO+iLcXKOXUHXByhaWZW9h2bU+SjOFf+rQLNZeg58pc
         uw3US01WWMuHVfmjeKIE/JywSkJ94sGQWWPBwfYtvFYQ8pk/fUd0sJlTtgAoKsmTsu6H
         67vG7dpdPSxQzy+GHkGfKNp8TQJ2Dtl/OjxsHdLv80B4NIQ/gdGGzdYSwyDoMaXAC5xQ
         Oy85LMTgeFyaH38WSphxm1fR1iZx/9m/c+t1xiLyu0shiPjh3wA8UxOSuatkzGqeWkAK
         pFaSZrYNsYZQDN3sRHzkGfXY5B9mxFP2ldsM3xUM5ko16H5QnonSjkrq96/Z3NLMqtfv
         wleQ==
X-Forwarded-Encrypted: i=1; AL+hErF9485YszKzYsSkrLAwi6haUfeZ0Yb/nmMCJh+4h0c8LZt6ujzhVKZqVzq48QfMPAAYrMBysk9gED6z@vger.kernel.org
X-Gm-Message-State: AB4q+uFuNAqPwBxpcsA1xraMyQ97acFXNhi108DMXQAt5+eLX8Yau02E
	jmZNGA3tGWqGrYWCWEGSBUt30WlaCqPHJY0/0TZDd9kRP5xRMGmisWHBmRYUG2YKm04=
X-Gm-Gg: AZFdTZeZd4xZxUJePUmMVYoSwQYxppxvwCRKLAGIa/zuhPp9OTRugaJJas/BR3jQL98
	xJ04swtIV4KH8PC5Wdr2nnm5rj9XyHz5oUGlGn8e7PO1eFSiWdX4dbeItKTTAbLpyA/2pSrVmoY
	Z4NnvX3KgTgaGO/3dOmpHmFcwT2hhFJtuD4yGL3Y/1c1W5oXwHRZ/JvwdNqdxba8qPC3XqTCTM7
	npW7oD+I5okBoi8QPM2GJizU1e5F5r/j974Rvnq705v5AWnOem8xg9WAyowLuDVyk5ksO3Ti+B/
	mR9ioZj6CEMRGRYW5NpM6pO925xfgpK3+H3910yxMDKdywHuuSTwW6DtwNydqdtfYF/X5nHwopc
	akUcG293MA+rpX6REq9sjb0qXwPyeTw5LGveCS8k2VIbpkMfDMtMM6tEqJ95ny1VulvJ3uNloNW
	Ye7BPywccdBiU+QUyl/JDBWMdEKcVdmslaei3knkjDRbPWkG5p0PjGJmQxIcO7MSMWMmtD1hMu4
	c99yR58M0eM15EA7cZ1Sktl7lWvYZAMe1d7G+zz2iQfRzzAlOAfkHU1WC8RFmFUcSPp0BY35CK5
	Vfu3X23L40Q0qIaPe26IESQM+4M10KAqJ1T2T1duEuupThe8sCc06zb71L6iOVBxM+euCoZIFAp
	l/NuO
X-Received: by 2002:a05:693c:a78e:10b0:38d:4026:f22 with SMTP id 5a478bee46e88-38d40261122mr10869634eec.11.1798552304187;
        Tue, 29 Dec 2026 05:51:44 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:43 -0800 (PST)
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
Subject: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
Date: Tue, 29 Dec 2026 15:51:04 +0200
Message-ID: <20261229135107.209293-4-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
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
system-led to led-0, the node name the gpio-leds binding expects. Add
color and function (the LED is red), and keep its label, so that the
LED keeps its sysfs name system-led.

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    | 23 +++++-
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi | 82 +++++++------------
 2 files changed, 48 insertions(+), 57 deletions(-)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
index d5c5ffc20565..95595e5cc187 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
@@ -8,6 +8,7 @@
 /dts-v1/;
 
 #include "sunplus-sp7021-achip.dtsi"
+#include <dt-bindings/leds/common.h>
 
 / {
 	compatible = "sunplus,sp7021-demo-v3", "sunplus,sp7021";
@@ -23,8 +24,24 @@ chosen {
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
+			label = "system-led";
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

