Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830615;
	b=GBHv3G6c4oTbOBY5FpM4aqxFY4XW5dWJDYPX+k/vDDDssOYNpTeLbQ6UfinCtiMYTOvE
	 ityGrEz7fcwwvLfP7A8Te+bwtAQBnlvFhTSJVuBnuE8ncVEUr+115UlLAfsNY0cl8aPN6
	 qaSsm0F9ELrQITXX5Ej+40l8AyzfgPUsNe2xLAGHk1hNGh2e6lt6QmhquFXWCQid5p68A
	 NPPouLIRPo9S8qkZusZ8pYKwMGeeb3K6k0YD+GVqoo+AwvvvlOaaAS/ZpfUNmaSjAgvBO
	 ItFbNGQr88PzTfpgy4Luzz9ICZec1IHkg1v2rquWoKQNEVsxlSOlLlC2H3Dt98Kefng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ogx53TxoWmP6PMXlTWckiHUSXG8oKQxpxUqFUOWVLww=;
	b=M5rs/YhHdZWIQeKNzA9z0weVXZpwdSiPya27xh2xKsmmhxnbVLTQim5yR4+N78MWPJS9
	 Rz2efAlDG3aU8Zkwf0WRS3MyGvvnOoSCshYBFz/OJX5Y9QQLWbsUefYTr2iTn559HvLMn
	 WKzSSPBVGhqrJnWcwozIKMhIF/a5VJNGZQC1WYOEsvg65I2WmmxOhOt67Z+0bFy7AKjfK
	 VWTa74RehoAjyDRBMfele0gD19Roka3xpfkwTwd7g7DdMPtin0Pl5t7W3qa/sYKOSdaNn
	 nQTXespxeIId/eJRccfF9WECJSmFP58ySWlLNEWMxR1G8z4KI3hkyiAevId2XOu9OeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEqXQkCv;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDEE606A33C
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDEE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEqXQkCv
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso10807325e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830612; x=1797435412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ogx53TxoWmP6PMXlTWckiHUSXG8oKQxpxUqFUOWVLww=;
        b=CEqXQkCvrBHb+IfyGca5tFu0T4e5N1MnHzpDkSaSKUFSaeV+5DJw2OW6gUBRuziVhO
         Bhvfdk07ZN1WziU/AYPyeiT5gwSl3g44CVhvp/MQ+/m+ou116sbFuxM/FNrNSzruiA4l
         k9k3NmNZYDQRTB2GixFvw8o8/p8gpqipozcBYmHNGA0xU3sKbG1BbvSB3bFY4EuEP7GO
         xGHDJ+PkJbVQA/MChDRrXCVGdGXX/peZFFRMbzEHE7mm5O57t9SPfNfKdR+sOdD0h9GW
         0LgYNSh5A/0c+2zPC/8yZl1BNGCMPYJfI4NXFry8EvGlTPqX0QQBX65GMgCPslVmCRc1
         MW4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830612; x=1797435412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ogx53TxoWmP6PMXlTWckiHUSXG8oKQxpxUqFUOWVLww=;
        b=h1X7vb1f1pmCP+vnvDqkzD2u7MijZ8PRcBjOazBGYvzM3zCKCXcXdfuS00M2q51zW4
         F9d/MK9L8C2zqEu8XKDF5UyEwqxTGBeTqSgu1iKZUpgF7N+5pXJ1SyxBx8SGXaUm24EM
         yIRbqwxpUuvZBkH+Wb3b7FCSax39d4cgQaXIZW/mMOlTvcTIB0UGr6q4D0m+DRL1oQQP
         1U7Ne4z2kGYtnNeNxYwhiYz/UePQQOocAFJ/58aaeNr48D4jBZIj0eBEFngl26Wi6fxf
         4mSrelhUhr35XJDZBShGiffpY3y5CS4Qaj7uJDt390NRW4G8b1iQLLOMUn/z8JtTZwqf
         ZayA==
X-Forwarded-Encrypted: i=1; AL+hErENozWxXo1wTUEjEYKCC6keBzr4kCKkRERLW3XXJ8dHZte471gNwWFA4/otvHP1UcnGqWZ7ESr8h5ct@vger.kernel.org
X-Gm-Message-State: APuU4Z+WMMYUmbddfwwpwToZjDRrePDq/0WxBWdEiH/4xUrcQMz6wtCH
	Wu+IoAEllyVBjaDORMv6vsKxcJNUwYNBlQ0d1cQ9p3ReXpo+TO8kcH2D
X-Gm-Gg: AZFdTZcAGHnAEGTGs+GWuN+mEXzPtoRs4l1oQCX88voF57aL5fpl0l04B/wjxJswvv4
	Sa+R4gPaEC6HYb9YMLFSiweFtfITdqXtE2+JxV/QW0zQnsl4n0GVtnctPKr9ZjXYkZBvp4Dbdlo
	D4/xu6v6ASCfKC/GJc5aDRAGEoJBuJc9NllbnXk8dUh8vyCJadMDbzBVgx11JsZDVfKtHZlfbeW
	/AO+lYwWIIadShfgCI1gJvGUPrMT5lhe578Iww02+7HeGpjDagDgKWYo7umYOsab81hsz9lw/kT
	lGwSonWxPjXM/OznmiL1ptv++If1aSx9w9Mqhuw+wxhWikvKEDEc3ZBE7Resg4AXvr8RjR4jsMn
	dowiMLi9848aRXNCqcIqI7u6MLKat8QzydLHA//ZpMnHXq19Ae021Pa2VLn+k6Kus4E/Ak+WuiU
	eKnLXS6ZjHi0KSrKBfZ19Jl6+rKHOaQuSqTpfEw6YFWwZN1I6ASCD42csIwpejTngsvr5vevpAf
	tt0ohQy5fbAOsHmsMI9XNwBIkQYh8aVU7wTP18aLUGGwkWiTbmJ7dov3HfhZdlHzCgtQJolL61k
	2+3U577E1XEX49TFFLMVHVos7CJxSf9LNGbqwz6rn+pFP0VKAL9Cn1xqoHFNDNAwg7s8cwvnp6q
	DdoaKJmlqgz7nv+yTH9L0pcnP/wCEmz3Zue7vmfACIB6PTf4pjEmz7out3xuLB87h1gC2Clh60q
	mNHSw/aDVvtN2A2H1a7FXyhRfFCc7SSKQsUA==
X-Received: by 2002:a05:600c:a00d:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bc0ed28b87mr62571725e9.31.1796830611710;
        Wed, 09 Dec 2026 07:36:51 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:51 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 3/7] arm64: dts: broadcom: Move rpi 5B description to a dtsi
Date: Wed,  9 Dec 2026 15:36:23 +0000
Message-ID: <20261209153639.727669-4-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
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

The Raspberry Pi 5B board description is split between bcm2712-rpi-5-b.dts
and bcm2712-rpi-5-b-base.dtsi which means the D0 board includes the .dtb
and anything specific to the C1 or D0 steppings apply to both. Now the
base pieces common to all 5-series devices are in bcm2712-rpi.dtsi, make
the 5B common stepping neutral pieces a standard .dtsi.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     | 94 +------------------
 ...rpi-5-b-base.dtsi => bcm2712-rpi-5-b.dtsi} | 91 +++++++++++++++++-
 2 files changed, 91 insertions(+), 94 deletions(-)
 rename arch/arm64/boot/dts/broadcom/{bcm2712-rpi-5-b-base.dtsi => bcm2712-rpi-5-b.dtsi} (67%)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 9bfa333199823..bb06c5ffc823a 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -1,97 +1,9 @@
 // SPDX-License-Identifier: (GPL-2.0 OR MIT)
-/*
- * As a loose attempt to separate RP1 customizations from SoC peripherals
- * definitioni, this file is intended to host the override nodes for the RP1
- * peripherals, e.g. to declare the phy of the ethernet interface or custom
- * pin setup.
- * All other nodes that do not have anything to do with RP1 should be added
- * to the included bcm2712-rpi-5-b-base.dtsi instead.
- */
-
 /dts-v1/;
 
-#include "bcm2712-rpi-5-b-base.dtsi"
+#include "bcm2712-rpi-5-b.dtsi"
 
 / {
-	aliases {
-		ethernet0 = &rp1_eth;
-	};
-};
-
-&rp1_eth {
-	status = "okay";
-	phy-mode = "rgmii-id";
-	phy-handle = <&phy1>;
-
-	mdio {
-		reg = <0x1>;
-		reset-gpios = <&rp1_gpio 32 GPIO_ACTIVE_LOW>;
-		reset-delay-us = <5000>;
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		phy1: ethernet-phy@1 {
-			reg = <0x1>;
-		};
-	};
-};
-
-&rp1_gpio {
-	fan_pwm_default_state: fan-pwm-default-state {
-		function = "pwm1";
-		pins = "gpio45";
-		bias-pull-down;
-	};
-
-	rp1_spi0_default_state: rp1-spi0-default-state {
-		function = "spi0";
-		groups = "spi0";
-		bias-disable;
-		drive-strength = <12>;
-		slew-rate = <1>;
-	};
-
-	rp1_spi0_cs_default_state: rp1-spi0-cs-default-state {
-		function = "gpio";
-		pins = "gpio7", "gpio8";
-		bias-pull-up;
-	};
-
-	rp1_i2c4_default_state: rp1-i2c4-default-state {
-		function = "i2c4";
-		groups = "i2c4_2";
-		drive-strength = <12>;
-		bias-pull-up;
-	};
-
-	rp1_i2c6_default_state: rp1-i2c6-default-state {
-		function = "i2c6";
-		groups = "i2c6_0";
-		drive-strength = <12>;
-		bias-pull-up;
-	};
-};
-
-&rp1_i2c4 {
-	pinctrl-0 = <&rp1_i2c4_default_state>;
-	pinctrl-names = "default";
-};
-
-&rp1_i2c6 {
-	pinctrl-0 = <&rp1_i2c6_default_state>;
-	pinctrl-names = "default";
-};
-
-&rp1_spi0 {
-	pinctrl-0 = <&rp1_spi0_default_state &rp1_spi0_cs_default_state>;
-	pinctrl-names = "default";
-
-	num-cs = <2>;
-	cs-gpios = <&rp1_gpio 8 GPIO_ACTIVE_LOW &rp1_gpio 7 GPIO_ACTIVE_LOW>;
-};
-
-&rp1_pwm1 {
-	pinctrl-0 = <&fan_pwm_default_state>;
-	pinctrl-names = "default";
-	status = "okay";
+	compatible = "raspberrypi,5-model-b", "brcm,bcm2712";
+	model = "Raspberry Pi 5";
 };
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
similarity index 67%
rename from arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
rename to arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
index b6d1d1ecbec2b..60a6f683d1ffd 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
@@ -1,13 +1,18 @@
 // SPDX-License-Identifier: (GPL-2.0 OR MIT)
-/dts-v1/;
+/*
+ * Raspberry Pi 5 Model B board description, shared by all SoC steppings.
+ * The RP1 peripheral overrides, e.g. the PHY of the ethernet interface or
+ * custom pin setup, are kept together at the end of this file.
+ */
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include "bcm2712-rpi.dtsi"
 
 / {
-	compatible = "raspberrypi,5-model-b", "brcm,bcm2712";
-	model = "Raspberry Pi 5";
+	aliases {
+		ethernet0 = &rp1_eth;
+	};
 
 	gpio-keys {
 		compatible = "gpio-keys";
@@ -182,3 +187,83 @@ &usb {
 &pcie1 {
 	status = "okay";
 };
+
+/* RP1 peripherals */
+
+&rp1_eth {
+	status = "okay";
+	phy-mode = "rgmii-id";
+	phy-handle = <&phy1>;
+
+	mdio {
+		reg = <0x1>;
+		reset-gpios = <&rp1_gpio 32 GPIO_ACTIVE_LOW>;
+		reset-delay-us = <5000>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		phy1: ethernet-phy@1 {
+			reg = <0x1>;
+		};
+	};
+};
+
+&rp1_gpio {
+	fan_pwm_default_state: fan-pwm-default-state {
+		function = "pwm1";
+		pins = "gpio45";
+		bias-pull-down;
+	};
+
+	rp1_spi0_default_state: rp1-spi0-default-state {
+		function = "spi0";
+		groups = "spi0";
+		bias-disable;
+		drive-strength = <12>;
+		slew-rate = <1>;
+	};
+
+	rp1_spi0_cs_default_state: rp1-spi0-cs-default-state {
+		function = "gpio";
+		pins = "gpio7", "gpio8";
+		bias-pull-up;
+	};
+
+	rp1_i2c4_default_state: rp1-i2c4-default-state {
+		function = "i2c4";
+		groups = "i2c4_2";
+		drive-strength = <12>;
+		bias-pull-up;
+	};
+
+	rp1_i2c6_default_state: rp1-i2c6-default-state {
+		function = "i2c6";
+		groups = "i2c6_0";
+		drive-strength = <12>;
+		bias-pull-up;
+	};
+};
+
+&rp1_i2c4 {
+	pinctrl-0 = <&rp1_i2c4_default_state>;
+	pinctrl-names = "default";
+};
+
+&rp1_i2c6 {
+	pinctrl-0 = <&rp1_i2c6_default_state>;
+	pinctrl-names = "default";
+};
+
+&rp1_spi0 {
+	pinctrl-0 = <&rp1_spi0_default_state &rp1_spi0_cs_default_state>;
+	pinctrl-names = "default";
+
+	num-cs = <2>;
+	cs-gpios = <&rp1_gpio 8 GPIO_ACTIVE_LOW &rp1_gpio 7 GPIO_ACTIVE_LOW>;
+};
+
+&rp1_pwm1 {
+	pinctrl-0 = <&fan_pwm_default_state>;
+	pinctrl-names = "default";
+	status = "okay";
+};
-- 
2.56.1

