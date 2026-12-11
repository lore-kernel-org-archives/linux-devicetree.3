Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004547;
	b=ujqmpCapg98L/qCRh5Wu9Ns58IPp/fly8wZKq2oEVyvdc2bNZ94ZTdn4Y5O4bw8Wicym
	 zJgndPD9ZTya9co7kOJ7lRDiPm8yj1fXzE8X4yEzH8wWU+xQcSkjL4q3n0mRwDE+TMBQ0
	 yqqJYWkQhLHCJJf4avgiviRetnnQkXZWyTMTp6jPQJMZ4qs+5w1gWX2zOv7Qfa5s4GGg6
	 P4MzyII/lB2ZJvyZz5VSGBGbrFiqgkpjemTDjiJLLcqPOn0Ix+aSF/g4TJbtnc/f4UyYk
	 Q23hYNlhbG1bF1Cnes4+euXv/51DCiybISjrUb6QPREloVE1uKrn4K50PiuBDeYoDAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ueeJRnh70W+In8vG2zIpj6jQRui2YOxHK1vDfyVRr0=;
	b=mkrL/e7fWjz/mxyj0RrDXFtCM3oxumZEiciepvIkedU2VswW1Q3JQhXUUGPxuRg+qhgf
	 Je3TVeP1Gp8BUC79cWq1xVvcOBTFIvyM3524rViYsBWhLCIGW4cPL1NLIpuK7eQEwbXLn
	 W24BFfzHXu/9Ua3eKrU96ZPS2+P0Gj6sowOflR3DSFh+atSbLA7hEk8ZZesW9pxiJMfS1
	 gAejJmxrbVsOCdteRroYPoKAg5pK9uSyQsBVnRZwjNMgC/nbSl8OH4BUXzvbp3MQuSYcD
	 MgjwuhisfncuEZYsbHsjISYI8ELrVXmJuVvt2zqhTTRIbl6ei7tMJ7lrTN1rqThccbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYBTFMxP;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9186C606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9186C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYBTFMxP
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so1967440eec.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004546; x=1797609346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ueeJRnh70W+In8vG2zIpj6jQRui2YOxHK1vDfyVRr0=;
        b=PYBTFMxPrADWxRPor26Wvsc6a+udzlvpOzYv3MLNk8YFQE/U9SfO7zCwgv4RgOgEkb
         p4mlzY0dVOpUvJG9ko0SncYM3QeGKAf/wNyZjUh5nKC1wcUoie8Q5dLagLYKboLCCn+3
         s1T7BGBqATbzqmw+iq3G7dHEZk9cf6nb8+arRgVmaELSGnm2JDETPegredZ+G5cKkGtq
         jOxhm3FdxFaeZrslxcUlA2zxejlROTM/T0P2YtaY5M+foviGy9yulvCnC6ed2wfwZgCd
         7xL0hIQFKoy4rONTnehNLRTAckRm5pGmgBDjt2hlK9vwvPxc0sYWk9NDwgr/UL92Crxa
         HlFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004546; x=1797609346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ueeJRnh70W+In8vG2zIpj6jQRui2YOxHK1vDfyVRr0=;
        b=y23aj3gKlLtso7R9SugGu9EYIukRkQdS0UfMPss2zRtQNAFSgaMrN09ifhgxa2dWHe
         DZFZAYOx2JbzU7hdqIF5y2W0LZxFbAhviFQ0penskxlUyI+F0fBONdUbj0UyCY1N0sBm
         tgHeUW/SieyVoZvV1kvM+4PwN67zJaS9SwO6U9DZjRQNaM6OjztxVU50H0s1qdkJwMeZ
         6PNwuBjgY5MBbJamA56FS1O2unCJ1JFJv0py29iuEQD7FsorSIKWrBc74FwZnX5obfFF
         pd/NIPlc0csB/KNmZhPKLdQLsuCBMYN3nmLAjhI5tQDI+XGSPciZJh/OSU/81B3QKcHX
         3hzA==
X-Forwarded-Encrypted: i=1; AL+hErFJj/6r+bmVc7Yb5Ys/yFIWfPPGNhI9EP64OfGMQOes/4vFj6WNpi2Ry7qmkxcoHt9ZkzmOWghySlmi@vger.kernel.org
X-Gm-Message-State: AB4q+uFu8jXX4pmnK33GYzicThQ5O5vo/CQsSf8a/1dk+n4gUpRgaI2F
	6oe/Juaw2Z4aupZuUsVmUnli+oxAW6FQtkkXZjuoP2nz7WrOjwN+vC0Sd5ULfA==
X-Gm-Gg: AZFdTZfE6EITKmuEWUkmMYXaSD1Ic1yMn2/Vl7NjmqA+pMVMFSL9ceXBMSqdfLPoizf
	016S84onxw70ypkivkIuXx/L9wi5IcFtTA9Kp+MCu/ZmWxxxDA4Nw/wiIduRlmYuixAaPmzGB63
	/MXTYSJhwuTzVjfUQZmwFQFRGiCkYgmD2CEpXy2ecq2B/gr4bGUS/IMZaeptXLpU4fbT/yWeoVI
	WnQzxQHgegeQNWeAG0rS7Ja02igiU8zPzrGKlR7nNyaMv3lu9DC3RENbytTJbkQG0yhU+4ytTB3
	QuFF8bgZ227t97HWmvCGDinOSPa9Q8ayUVFxFtlDgHz1OXM+43CzIhtzcRqvu7jvc8wHhZxLf/o
	6YoVMGJDE1fapW/qrqqUwV1t/ExUehK82riAoOgZFyWGYRRqCzjPigWiNUwZcrDWz3uQVeHe9Sr
	BDYWIEsHlVAz6nl/kRm0U5LFxPCW4UABpEnjiWtcpEAOWA6XnrxaTU5BGEBaATtnCV4jOqrFC+G
	fIPCz41WBhMxkf1HPVkooWFh3JVQDi1J9fgNEVGWL15586eVF8xC9fZdKaiy7uNP5auEZC7aUp8
	BTQk0C5DSweMngi/72BUo7aApAiXZJpx5VZLs4Bh7rh/0udVm1w8xgrCEWZ9nO1aLYPRHIjxCrW
	EsOp4yis6W3bivEL0yqKGDrY=
X-Received: by 2002:a05:7300:2148:b0:381:9593:9984 with SMTP id 5a478bee46e88-389e3660ef3mr3245730eec.37.1797004545513;
        Fri, 11 Dec 2026 07:55:45 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d7c5sm8985608eec.8.2026.12.11.07.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:55:44 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: gary.bisson@boundarydevices.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
Date: Fri, 11 Dec 2026 12:55:35 -0300
Message-ID: <20261211155536.916824-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Nitrogen6 Lite, Nitrogen6X and SABRE Lite describe an MDIO PHY
without a unit address or reg property, which causes dt-schema
warnings:

mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property

The PHY samples its address straps at reset, and the jack LED wiring
can affect the address. The mainline U-Boot v2026.10 nitrogen6x board
code has a probe mask for addresses 4 through 7:

https://github.com/u-boot/u-boot/blob/v2026.10/board/boundary/nitrogen6x/nitrogen6x.c#L287-L294

Describe the candidate addresses in a shared include and retain the
RGMII skew settings at each address. Omit phy-handle so FEC can attach
to the PHY found on the bus.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../dts/nxp/imx/imx6qdl-boundary-fec.dtsi     | 87 +++++++++++++++++++
 .../boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi   | 23 +----
 .../dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi    | 23 +----
 .../boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi  | 23 +----
 .../boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi   | 23 +----
 5 files changed, 91 insertions(+), 88 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi
new file mode 100644
index 000000000000..a3e1394b9cc9
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-boundary-fec.dtsi
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0 OR X11
+/*
+ * Copyright 2013, 2015 Boundary Devices, Inc.
+ * Copyright 2011 Freescale Semiconductor, Inc.
+ * Copyright 2011 Linaro Ltd.
+ */
+
+&fec {
+	mdio {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/*
+		 * The PHY samples address straps at reset. The Ethernet jack
+		 * LED wiring can change the resulting address. Exactly one of
+		 * these addresses is populated, so FEC selects the PHY found
+		 * on the bus without a phy-handle.
+		 */
+		ethernet-phy@4 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <4>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+
+		ethernet-phy@5 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <5>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+
+		ethernet-phy@6 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <6>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+
+		ethernet-phy@7 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <7>;
+			txen-skew-ps = <0>;
+			txc-skew-ps = <3000>;
+			rxdv-skew-ps = <0>;
+			rxc-skew-ps = <3000>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txd0-skew-ps = <0>;
+			txd1-skew-ps = <0>;
+			txd2-skew-ps = <0>;
+			txd3-skew-ps = <0>;
+		};
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
index cebfd622df68..409fc889fbcd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
@@ -4,6 +4,7 @@
  */
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -181,34 +182,12 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
 	/delete-property/ interrupts;
 	interrupts-extended = <&gpio1 6 IRQ_TYPE_LEVEL_HIGH>,
 			      <&intc 0 119 IRQ_TYPE_LEVEL_HIGH>;
 	fsl,err006687-workaround-present;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi
index f8a7218b13ef..5cdca81b8773 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6_max.dtsi
@@ -4,6 +4,7 @@
  */
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -322,34 +323,12 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
 	/delete-property/ interrupts;
 	interrupts-extended = <&gpio1 6 IRQ_TYPE_LEVEL_HIGH>,
 			      <&intc 0 119 IRQ_TYPE_LEVEL_HIGH>;
 	fsl,err006687-workaround-present;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi
index 9fe52e0ca7aa..9de171a2cede 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nitrogen6x.dtsi
@@ -6,6 +6,7 @@
  */
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -255,34 +256,12 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio1 27 GPIO_ACTIVE_LOW>;
 	/delete-property/ interrupts;
 	interrupts-extended = <&gpio1 6 IRQ_TYPE_LEVEL_HIGH>,
 			      <&intc 0 119 IRQ_TYPE_LEVEL_HIGH>;
 	fsl,err006687-workaround-present;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
index 308db8af7371..d7c2785ba9b1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
@@ -9,6 +9,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/media/video-interfaces.h>
+#include "imx6qdl-boundary-fec.dtsi"
 
 / {
 	chosen {
@@ -283,30 +284,8 @@ &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
 	phy-mode = "rgmii";
-	phy-handle = <&ethphy>;
 	phy-reset-gpios = <&gpio3 23 GPIO_ACTIVE_LOW>;
 	status = "okay";
-
-	mdio {
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		ethphy: ethernet-phy {
-			compatible = "ethernet-phy-ieee802.3-c22";
-			txen-skew-ps = <0>;
-			txc-skew-ps = <3000>;
-			rxdv-skew-ps = <0>;
-			rxc-skew-ps = <3000>;
-			rxd0-skew-ps = <0>;
-			rxd1-skew-ps = <0>;
-			rxd2-skew-ps = <0>;
-			rxd3-skew-ps = <0>;
-			txd0-skew-ps = <0>;
-			txd1-skew-ps = <0>;
-			txd2-skew-ps = <0>;
-			txd3-skew-ps = <0>;
-		};
-	};
 };
 
 &hdmi {
-- 
2.43.0

