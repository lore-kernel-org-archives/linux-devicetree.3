Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633957;
	b=cHEU1kg0uKC8XwobQYpR/u2fxm43+42gXrs+HO02FCZQXve0ZG6K++yd46ZdJOQuZdMu
	 POJhu00M9/WjTyw9AjLTcNteYb4dY3E/vUG7dt1Hj5TGqNtDP+QGEz1vKNsU9wwAzszre
	 XRJpqcMgqFFP2ObkID1psAhAK8XRx8L4tQsP3fFZYX9FCKsD9TwSHbggLp4Z7+SgxCfQO
	 7mMrEY5mM3kHbqc8wVmqCi5ltHpt7auVD4q559uMpEzxSzRdzVq4g7fX5YW5grDljz+Vf
	 kqpMLp0Z95Bqyk8yqRMCPAinwWiQ0RApSxt/Jq7OL33Jlcs/b0v90Mxwg+m42Xjtdig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=;
	b=IUCtoIhWYIilBVthDiNU4FY6ukSin6GRXc19CQSTXgediLDZb2M+HWMU5dd3a7uxXcrs
	 0WCV1BTCKMWGSGD11fgCKsotQqnHTibROsqzEeYffaQqeCtzji90kVsdC7P3I1pNKw79L
	 60syVX/Dwxe9L9XI2k+WFwC9gqPKxfKuxF3Y5tza3kgcP16UPPOPhSO5r9A2jfF6+3/g7
	 6Cw3GBLhA4JVUvYWxbmbc8BBYik4pjohJrbAP7sdG3/UUltrSsj+4ozciPI72/zZAvl8e
	 PIOsPvKnQ8bYYsZT5RFhAzXXDx/B/fJiVqoB6e0lBP/ObQIEsIp+MRQVJBUC7BCScIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfoVZSaW;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBBB606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBBB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sfoVZSaW
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2591213f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633955; x=1797238755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=;
        b=sfoVZSaWtbx34l7yzXBY0m3ZK2AShWG7X/ybFjpx1oDloyvMhiOpcboJsttXLHdd6x
         +9hx6/HsKABNqoShOCCJMzwkv3Sc3VRULq4KJWgOpNAiq27t6jlgWhd5rVAmjuMMR+1O
         hY9B+ipN4CrrAWYSWF8EWt2aGmzNV52XYeHO65d6Cn3NgkSnzrc4/ib41TJUXnYTK2II
         SEFLQvH8vF1mvTuYA7Zuf6rlSyxEf7TwfL+xR/xQDlIPMJfZ95rg+7mR/5qJSNxqaCmM
         /zZ3TGc2ZRoU8e92ten1VdwySvLVkebwu32ZKyU60zhr+6T3+26UIaq1i9Nw/w/y1ncN
         7eWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633955; x=1797238755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=;
        b=rGQ1fJKgAy+QNOdVjYjRqCp7hnGLUtwJUoGgEdHOHTYxUBfJBuxq6HyTGdrVDYUusz
         jlJVS99eL9LbtwoGczNhvm22OWmTqB5kFDLJeV5C1FTxSoSdfMIGN6rB0BPduffbr3cN
         QQV3ZBhRq+cKgqdD84jfXinvRciuOO2ZSpIFaJKgzoNKkDz+AwEkzW842yjf5wuscUSO
         0DC4yR70RpBLLeXUSLpvA6D8s1QjCxXLIgpZezNYH8kPiX4w7/Sc8Ev4JP/Pt4hJLvKK
         cvORTEVYopUgAiiNnRlwqc04LJSSMs6NgxnuHwWvVH7hdy9gcUVaLb9KUt3qhxwIbLYa
         /9HQ==
X-Forwarded-Encrypted: i=1; AL+hErE1O9cgZ7ZTaH9eZUKsTiRiHh3Qi7elqAOUeuPrFa3wj+hV3Xe0J9QUQRcJGuaS3RgoMPE+rdZ+5CsG@vger.kernel.org
X-Gm-Message-State: AB4q+uGIQupLvDdolShcIRU5rGMC935fpOkfrSnzrY4tYKKU+4vaAe9h
	tcr92GS7JOFPco3Eaa7OOPLMPEHrUOb4tMzMkpIhfNPjgcWARVkMNaKwDXx1S23cYvw=
X-Gm-Gg: AZFdTZcv0pd5Pl2y99CYLN74x64Tcn1tjlm5w1X8v7l6IhdgbYEQNA4k+LdG75LBZnx
	MnkksgjYVlKhuthsxxUZAQQn54fbKG4M7ld7mJBLD5UHtUYjcn0XLyvqOHja4gSN809Mtsv+T+O
	l7k41dOxrLsG4vKoXL0NjSvOvzy9pK7joS8Ye4a3Sq+N8lbHQy/HBV4yqyr6J7i0ArqWogE4gPY
	4Z8l1rv/F2qZEkJG99HgL6rimHSfmVIOAxzd/DQoEjh1nfZ74PWLs9nkWhj2dIfejTUNK5BIa+U
	2ikX5l+4fvl4zlvN4KuWJ5wf1hbXmHCNCwrdZ6lcVIXQpVqOrLUtKg3N/IeYe0lCJptIfH6ZTAc
	i69XJXA4yFt78QIMnvz2jB4CNtx2oXtcuOo3QuFKbD6+f3E7MxdOwau39zWiZGcc1xTSGUqO5K+
	VNSOIKfwoRkAFS54SERNS35xKMIkjkgkENqEBi7rlE5oSXtgkGIwG4hbG/dFnjaDTmHglPrhdVv
	IJ1Qg6dxUjpVJ0EqXK2XRBLctLq6Lo3KRvCI+pC80O9MYGIRYOd1Hr4MJkt7nswVR1kS2TJg9Rh
	7jOqAcNY9uhontrMwWMLSJhCGQv37lsFbsEQEhc0EWkhZbNRFIVLXWwFRuGwoYpTkb5ffSRmSua
	1oq4u3rw=
X-Received: by 2002:adf:eac2:0:b0:4a9:4dfa:c151 with SMTP id ffacd0b85a97d-4d1e974dfbemr14899333f8f.26.1796633955583;
        Mon, 07 Dec 2026 00:59:15 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:15 -0800 (PST)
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
Subject: [PATCH v6 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
Date: Mon,  7 Dec 2026 10:58:45 +0200
Message-ID: <20261207085848.397481-4-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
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

Add a label to the gpio-leds node so board DTS files can override it.

Move the memory node from the DTS into the DTSI; this chip has the RAM
integrated and it's not possible to add external RAM.

Remove three board-specific pinmux nodes that do not belong in the DTSI:
- emac_pins: Ethernet pinmux, unreferenced in any upstream board DTS.
  Will be defined in board DTS files that enable ethernet.
- emmc_pins: eMMC pinmux, moved to the LTPP3G2 board DTS.
- sdcard_pins: SD card pinmux; the SD driver is not yet implemented.

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |  4 -
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi | 74 ++++++++-----------
 2 files changed, 32 insertions(+), 46 deletions(-)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
index d5c5ffc20565..d764fc1f946e 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
@@ -23,8 +23,4 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
-	memory@0 {
-		device_type = "memory";
-		reg = <0x00000000 0x20000000>;
-	};
 };
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
index ae9bbe0320b8..9963501b6a41 100644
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
@@ -84,50 +89,10 @@ pctl: pinctrl@100 {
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
 			leds_pins: pinmux-leds-pins {
 				sunplus,pins = < SPPCTL_IOPAD(0,SPPCTL_PCTL_G_GPIO,0,SPPCTL_PCTL_L_OUT) >;
 			};
 
-			sdcard_pins: pinmux-sdcard-pins {
-				function = "SD_CARD";
-				groups = "SD_CARD";
-				sunplus,pins = < SPPCTL_IOPAD(91, SPPCTL_PCTL_G_GPIO, 0, 0) >;
-			};
-
 			spi0_pins: pinmux-spi0-pins {
 				sunplus,pins = <
 					SPPCTL_IOPAD(26,SPPCTL_PCTL_G_GPIO,0,0)
@@ -291,13 +256,38 @@ uart4: serial@8780 {
 			pinctrl-0 = <&uart4_pins>;
 			status = "disabled";
 		};
+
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
+		};
 	};
 
-	leds {
+	leds: leds {
 		compatible = "gpio-leds";
 		pinctrl-names = "default";
 		pinctrl-0 = <&leds_pins>;
-		system-led {
+		led-0 {
 			label = "system-led";
 			gpios = <&pctl 0 GPIO_ACTIVE_HIGH>;
 			default-state = "off";
-- 
2.53.0

