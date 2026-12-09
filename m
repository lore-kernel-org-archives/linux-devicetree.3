Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830617;
	b=FwxoONFyrpQOlBrNLPM3o7hOKzBcYXs1Mbv1f57hydDHPfFrmH7QfI1NYdCLGTSCHKzo
	 rDwT+V7bICx4iYvHopvQog8ODAWhUcK2yX9EvUHhzKJFUmngz5IqfN3Hs8XNVgS1+auIz
	 7oH/4k8vSKHOKPI+M4DDmalSOCMCvSmbEq9A7ksnt+g6IUxoSkNBwT/sxgrJpG+K8v2Zd
	 JPiItkFEQpe6s3DphjatewZiBxxGksjssu8LrWq2do4sDpuzcaeLPMnc80T8iT8ZuLsmE
	 cFFjiYFOnrSsNVEgPdFRrKWOTiCE+Rgg6uH0LlGzLQ/LnMD1QnFEXYnX8sEoVE+VHDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2aOV6ErW+HBB8nx7f9u9bK/ODSSEIlbm+t084jOew5Q=;
	b=XWTNR4PD44TNa4VdrUbycBFX3OqXERzt6ctPFr3CnCWUUbJ7woarwas5uMTjCQR2T/dM
	 qK22Y4T5XQCkATagQgPSsFAYmHHrYiK9PZndqlgrPYpdonJB6xP/JxD2x9GPnlGcO8Zkw
	 6HYx/GJC/bCcxGyu7Ixy6MpdRazOJzouAnyjBFHBQsLJNdhny2vWNAvX2USTsdTX9jTv7
	 w0wU7LryvVq4LVUbU815GbeIW6C6x+WIRDjIwsQ69Uqumqznn5ekZEtERqIs+KDp5Ja7Q
	 YAKlW9R+3AftV2+6pFMHJbehaOJPA9ayPQss1g3HWS/XXKM27ijPxCiixpqAyfGljoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkw2axz1;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6030606A33A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6030606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkw2axz1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14523825e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830613; x=1797435413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2aOV6ErW+HBB8nx7f9u9bK/ODSSEIlbm+t084jOew5Q=;
        b=fkw2axz1O3Gy4MQdg3oOAB3KPpn6OcCBX6jsdAhiqaKGdqAA8ixw26AmKntIj+N5MF
         b01MYNPs0HGToJewYmj76nQG/5JEzENRwOzqkFlJl9tfv3SCIL+VqUvaeoGyUrSagh0z
         vT8VKdjAj8Hq8mZtoJDVaeMe4PB4ec4Jc/AT5IHTSGaW9L4OKJUMzz9AWAGWQWF7kB7V
         AybWzOYQtpZUm7i+VHCdk/4W7qw+IVtKIWgoCZQ1toKH9Bv8MS+JW1o2OCZs3TMtdRIP
         OolFFWADm3d0qvZiZraUOsbHCeWUesPnK/TsBAfR4fvZJT55+FQaXt2QpqFl7gRiPnZD
         NO3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830613; x=1797435413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2aOV6ErW+HBB8nx7f9u9bK/ODSSEIlbm+t084jOew5Q=;
        b=vxGETSbvm4jrbe23vrEVIE94ilObOLm8gF++IzoTiNtnQ1HbqXRW/mGuRY7zveMfoF
         T21LEOBTuhP5DgDkdllvHOcMOWuNxjufO2Fvg+YaGQlfeJvIscnpMyTtQPG7RzZDoH0O
         /L59zmz1doNGqg5Xmf+rJcLwQpSDd+hPzW4FIvs9qPrGb8JEXgLA3sMhfMdGAwKTrX/f
         +L/8bUBBxGQSSI6dg6fCnIfBv6bn3PNMfAhOCQlVNRlof97ENx2qMzf5rl07+OB6LSa0
         s7L/agsJ0oAXPSUDALUOXyUOMRnmq1RVFtQANmZ0Gj2HhXN3KdhXeFPErgUejv26+eNr
         lT3A==
X-Forwarded-Encrypted: i=1; AL+hErGxQcgcGZXvuNfLtEv9CM8gUgmyXLGwztsr1nwwnl+Fuz+8pcaqCDr3Zn6QEQ7DrWofxqpSn2u68HUU@vger.kernel.org
X-Gm-Message-State: APuU4Z+DqZPGxDck5rst5Ex5QYjsL1ttNcyYaZSyPv/U9hy1e0Fa/6ay
	fWPS88cC0/1ZH2wiWW7RWgiFI1WdwbYogLYNSKWwDD6u8bxOoJhQuTqE
X-Gm-Gg: AZFdTZctYeuw33W2Xx/+q98JrjUdZrO/k95LvciGCv6xFaWbCcoiTRoCech0IfuTwva
	GxtB/ccJPMIqjxUCWZ3g95cFnF2Ji2fESRvREQQeLMbTg8FQ3F+Ll0sq3t4GlXSnvImNzXt8Abf
	gi9Kna/YiqdgsncOpZPfn2NaMMnd+pFV6IDc/seqWLgQKNC2N6ffhVoomaKgBCrUWHHmlzZHNj1
	KGKlBEKh0vwzH+/kkV/YLO9B/ZiSm5VgwuAfGTcEiU1sXk3/sNr8y7DjKsovaTJXgeEuiGUMQgf
	2jXCmB/fnj5aOIWdS5aBEFKWdOYtEkaNp15CWiJv8n6E0rw1IFSEQapeNSPhhlYU2g4B3nBRR9j
	N7btXgcmHKBA0dXEvHAuHzsVCorzDi43moZsxbT67xYZ0SnRUkMX+CzQ7yoEmFAGwn2nIZKycGw
	+4OSX+GMZPPfQHaGVgToagGq22J5rvfRw5JLyPPDQ/OTxepLNiPsyiM5YyzdXtnwISToOTF1A61
	+524Kjx/ekTC3nkuOaxSXl18OIDVF1yHQtaczU8l2255LuGBJxziII87Bgaxh869ecbCVMaLHXl
	blPNrDQenMzXWHvlJYBEA3KuzmeWCXqyOU2u6xgSO1ZouEwDjfudNAJqu1s4CNU1YGMRtN216sd
	muAYJkHdpot7bdzEInIXAPrnKOdI0Yg4OjBYPMH5PTB7UikWQUKLHw2nukrYENf2xe2HmlZCr5r
	2MX9XPTbnbR3ft
X-Received: by 2002:a05:600c:540e:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bc0ed0dd8amr52495045e9.4.1796830612964;
        Wed, 09 Dec 2026 07:36:52 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:52 -0800 (PST)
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
Subject: [PATCH 4/7] arm64: dts: broadcom: Describe the D0 stepping by default
Date: Wed,  9 Dec 2026 15:36:24 +0000
Message-ID: <20261209153639.727669-5-pbrobinson@gmail.com>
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

The bcm2712.dtsi describes the C1 stepping of the SoC and the differences
of the D0 stepping are applied as overrides by bcm2712-d-rpi-5-b.dts,
the C1 stepping is only found on model 5B rev 1.0 boards, with later
revs, the 500 devices, and the CM5 all containing the D0 rev of the SoC.
To make the dtbs more straight forward flip the description and put all
the C1 specifics into the original bcm2712-rpi-5-b.dts so we don't have
to keep overriding the now more common D1 stepping for the newer
5B/500/CM5 boards.

There's no functional change, the generated .dtb files are the same.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../boot/dts/broadcom/bcm2712-d-rpi-5-b.dts   | 18 +----------------
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     | 20 +++++++++++++++++++
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi     | 20 ++++++++++++-------
 3 files changed, 34 insertions(+), 24 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
index ae4b7c587dbc5..3f8955560c82b 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: (GPL-2.0 OR MIT)
 /dts-v1/;
 
-#include "bcm2712-rpi-5-b.dts"
+#include "bcm2712-rpi-5-b.dtsi"
 
 / {
 	compatible = "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0";
@@ -9,8 +9,6 @@ / {
 };
 
 &gio_aon {
-	brcm,gpio-bank-widths = <15 6>;
-
 	gpio-line-names =
 		"RP1_SDA", // AON_GPIO_00
 		"RP1_SCL", // AON_GPIO_01
@@ -40,17 +38,3 @@ &gio_aon {
 		"PMIC_SCL", // AON_SGPIO_04
 		"PMIC_SDA"; // AON_SGPIO_05
 };
-
-&pinctrl {
-	compatible = "brcm,bcm2712d0-pinctrl";
-	reg = <0x7d504100 0x20>;
-};
-
-&pinctrl_aon {
-	compatible = "brcm,bcm2712d0-aon-pinctrl";
-	reg = <0x7d510700 0x1c>;
-};
-
-&uart10 {
-	interrupts = <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>;
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index bb06c5ffc823a..344b7bfe331d0 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -7,3 +7,23 @@ / {
 	compatible = "raspberrypi,5-model-b", "brcm,bcm2712";
 	model = "Raspberry Pi 5";
 };
+
+/* The remainder of this file undoes the BCM2712 D0 stepping defaults */
+
+&gio_aon {
+	brcm,gpio-bank-widths = <17 6>;
+};
+
+&pinctrl {
+	compatible = "brcm,bcm2712c0-pinctrl";
+	reg = <0x7d504100 0x30>;
+};
+
+&pinctrl_aon {
+	compatible = "brcm,bcm2712c0-aon-pinctrl";
+	reg = <0x7d510700 0x20>;
+};
+
+&uart10 {
+	interrupts = <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>;
+};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
index edae2f3584a8d..29f68ed22d1fd 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
@@ -2,8 +2,14 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/soc/bcm2835-pm.h>
 
+/*
+ * This file describes the D0 stepping of the BCM2712, which is the one found
+ * on the vast majority of boards. Boards using the earlier C1 stepping have to
+ * override the few nodes that differ.
+ */
+
 / {
-	compatible = "brcm,bcm2712";
+	compatible = "brcm,bcm2712-d0";
 
 	#address-cells = <2>;
 	#size-cells = <2>;
@@ -260,7 +266,7 @@ mailbox: mailbox@7c013880 {
 		uart10: serial@7d001000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x7d001000 0x200>;
-			interrupts = <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>;
+			interrupts = <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&clk_uart>, <&clk_vpu>;
 			clock-names = "uartclk", "apb_pclk";
 			arm,primecell-periphid = <0x00341011>;
@@ -277,8 +283,8 @@ pm: watchdog@7d200000 {
 		};
 
 		pinctrl: pinctrl@7d504100 {
-			compatible = "brcm,bcm2712c0-pinctrl";
-			reg = <0x7d504100 0x30>;
+			compatible = "brcm,bcm2712d0-pinctrl";
+			reg = <0x7d504100 0x20>;
 		};
 
 		gio: gpio@7d508500 {
@@ -305,8 +311,8 @@ uarta: serial@7d50c000 {
 		};
 
 		pinctrl_aon: pinctrl@7d510700 {
-			compatible = "brcm,bcm2712c0-aon-pinctrl";
-			reg = <0x7d510700 0x20>;
+			compatible = "brcm,bcm2712d0-aon-pinctrl";
+			reg = <0x7d510700 0x1c>;
 		};
 
 		random: rng@7d208000 {
@@ -328,7 +334,7 @@ gio_aon: gpio@7d517c00 {
 			reg = <0x7d517c00 0x40>;
 			gpio-controller;
 			#gpio-cells = <2>;
-			brcm,gpio-bank-widths = <17 6>;
+			brcm,gpio-bank-widths = <15 6>;
 			/* The lack of 'interrupt-controller' property here is intended:
 			 * don't use GIO_AON as an interrupt controller because it will
 			 * clash with the firmware monitoring the PMIC interrupt via the VPU.
-- 
2.56.1

