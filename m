Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511864;
	b=y3YyiTj2zdvimgbE40Rad5X5/RpGOrSRy+LuRtKpmQemMat3w2AEoz4GT4lKOFCDH6i2
	 NzpW+vLAU2TLgQCfyAuZgtLPbVFwQMdrC2Xx0PoeFmwN6qrRuab6WXe0LkPPmatXMJoSP
	 pXzVwN2k3FrAA/Y2JKG0o1MZTHgUQWLgpLvFHxm/awJDVRccnFWMvx5OUX491dhvCmzgW
	 FFnkGmC7OZ2m4y7kg60d6sNCXS6kh3R/w0SAt+G+ZXetZjk1LsvOEzJVjAG2DcaRI5vjI
	 H5rQNPzYQjuOYHkLVzGPzxoNRyQ79Rs/dfHN/KM9y5aJv8qtWAiMYCH+m9x7aFRM6FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ITqsl/UllAH47JEE9Q93M7rAVoaLwEJtYg4DTRMkXkM=;
	b=ZeniKdl2r/8QBT1dlEpy177FYU4DDhAGMnwQ+uQiKbKilEqMEHzWuHyxU0ogYyuo/YJg
	 hEQkshFqN5VDzboGl4K+CYkVIMUPNBTijGo/hvrrvtM6AYFmQccxxreoRgsDyk14TeVjY
	 VF3H7WWeiycCY7P+JDA1+DjXFWGmQFSdnwqKgEkD46EkhnCbZnkyMChVwJPoqGwIiGyhQ
	 rgCMyfT4gU2rnQqeG/ToGN6WhJfF8gTWJLC+lkmkzsvcpd0nMrCvJA0+duz6rjHsXMZ+N
	 vybQwsGMsaqZ8gDNP6hWPQqQ1V2Jc8QLHd+50E85uMHLOVSmRiy0/lrc4oKFObXo2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGr6YxIu;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82FC606A68D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82FC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGr6YxIu
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so378154f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511862; x=1798116662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITqsl/UllAH47JEE9Q93M7rAVoaLwEJtYg4DTRMkXkM=;
        b=GGr6YxIuDPdUCbqIp4nv5ac0S2Oz/4P6gQl1bP1/9OGqyPcORZvaMBS6d5benmr12o
         sSqnnvbbdoVOpaMxMQrdr3dpPeEXKxWS7uxNzqTi5JCf2G4LLdrCBJF8JWT9tMwUHr7U
         sX6ICw5ptk24B+KotMhUR5ib5VZSFAVY1teo1VMK0/lfnSB4TmHHaT61fl33tGWQOEtY
         ZnND7Oxb477LBm83sQ9R+ehEuYHjIMowwV4g3aG5oTnkt53Ce8pc2ZrQMm0zQ2WjNymf
         HZkKXyZTL5mddoWizPPcJe4uE3VCybbjtpmliWGgeD0luqBbjFQU2gV0wNBFWuo3HyR0
         4X+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511862; x=1798116662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ITqsl/UllAH47JEE9Q93M7rAVoaLwEJtYg4DTRMkXkM=;
        b=IeJJsineuQ488GNjr83PT0LYQxm/hZnfCGq8cVDxbRBD1D0+FXw4zbWBpxMoVrxOgi
         l5Tf5yYNl6unhFH3a2zMfQ7demT7dm6vUz/HoC5LxX725JCeYUbXFm6tETZ+w/IA1ft1
         KrihTtHJX3GdzU6DlnGnX1FtEsHk4wKXUMj3wQHhJ1GgPlu3oD3RvJAXQ5DkZwYYpxos
         ASQMmr4AJEdYZhwJGwY52jIcdOW66lhRjcNns/kHo2GnbRThIquw47fN+RydoimBijfW
         CedZI/fdByJxnpWwrPzbvObOtpZ1/VSp2BjiFzRn+YlKttMl3kXBLx8div9DAVoGs5SS
         CQfA==
X-Forwarded-Encrypted: i=1; AL+hErEDoKQcnq+F2YJY6u5cNkG311A5mQx7TU1B/wDJteR5WcafF5q/6yf/wc93NoDX+uCBXurFxxXxHAL4@vger.kernel.org
X-Gm-Message-State: AB4q+uFwsBNQ0puVkvmKo68yDGuRRTx01SV/RlV2UHR9OTqfF4B3P2v5
	cwbDm7GDIiLuP1Bfr2ZbJClUDw9y7hPh3wa44QMFCw8V6MFFjdw+0bZB
X-Gm-Gg: AZFdTZfKwk/pDgqaNssY8aj9Vf9UwQQ+RC5OreCevboaEt2MgFkZioAPUMNKiw/LyAe
	8bpqZRUvsrsh2NRC0bvouKRJFCStw+vFKoZVRDWjlo5PWPu8Xzx0MFAeEzKSQUZ0JF5HN4clUHf
	ud1pyVsvHcsmjDEPZt6ZaOUigqO9BMaApA1ijVwVionbgzqLN4eJ1XBOlCLDsNfb8WA1tApERi7
	QgkXzYYpYnVy0K9Ifm5Q7tSlOQGZ9DxpxHbonleXNx+hMKHM8YF86EHzMWa/WVlbVUiUVh6OW5v
	/I+c5ulJvT4F/0qJdoLpUiqHhgPk6xXpWSwJTSMWGc5fuUcZ673n8Af0NH1ynyXjTZp2Zl/+u7Y
	KO/1O2H2RMLzWtxlY5suuttsQ/LLExTPVKMIzuuhnEOeYSNHwLa6xUY4gZXevZJSF6BcEf2/Sbs
	VieASGa24vLy80mEiBXI6kIHAHt5ozQTQDD7XF7zRg3w7LqeChviTXjnICwLymqkuGGTHH08jzM
	5C13k6r584D38cy+7eFflCo5Le0ieraQGaxxgp/DsptQXYx4CEpnG+RnKwvcbR4MoNMoPf8fvu/
	92gvN9q3g8ixOhLzTeoL5d9rLFmk7bXQMgtT8gVLAZmuxjIH5bkXd4SOpA4+7xLFGJS5hoOmH1P
	6igehs6nSiylNv6MfB1qWmezzenZLnYzkGOnLTCormK112HFZAQY/Qfqj8iVQ/6cyt3Q1nBTDjr
	Zt5zowo5P4J6k=
X-Received: by 2002:a05:6000:430b:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4ec1edcb44cmr2860136f8f.27.1797511862037;
        Thu, 17 Dec 2026 04:51:02 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:01 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>,
	stable+noautosel@kernel.org
Subject: [PATCH v7 06/19] ARM: dts: imx6ul: Fix RMII reference clocks on VAR-SOM-6UL
Date: Thu, 17 Dec 2026 13:50:02 +0100
Message-ID: <7e203702f54a85fe6ab13699ee5c30dc3bb6caac.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

The SoC supplies a 50 MHz RMII reference to each PHY through the
corresponding ENET_TX_CLK pad. Both PHYs are on the FEC2 MDIO bus,
but the PHY at address 1 gets its clock from ENET1 and the PHY at
address 3 from ENET2.

Use the respective ENET reference clocks and drop the fixed 25 MHz
clock and the Micrel 25 MHz selection property. The old combination
happened to give the same clock select bit in the Micrel driver.

Fixes: 9d6a67d9c7a9 ("ARM: dts: imx6ul: Add Variscite VAR-SOM-MX6UL SoM support")
Fixes: 44b96e7a389c ("ARM: dts: imx6ul: Add Variscite Concerto board support")
Cc: <stable+noautosel@kernel.org> # Micrel PHY clock selection is unchanged
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Use the 50 MHz RMII clock from each ENET interface and drop the
   fixed 25 MHz clock.
 - Move the PHY reset timing changes to a separate patch.

v4->v5:
 - Share the PHY reference clock with the Symphony carrier.

 .../boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi    |  3 +--
 .../boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi    | 15 ++-------------
 2 files changed, 3 insertions(+), 15 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 6b1e34347bec..4ac5e9b8d7ca 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -34,11 +34,10 @@ &mdio_enet2 {
 	ethphy0: ethernet-phy@1 {
 		compatible = "ethernet-phy-ieee802.3-c22";
 		reg = <1>;
-		clocks = <&rmii_ref_clk>;
+		clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 		reset-assert-us = <100000>;
 		micrel,led-mode = <1>;
-		micrel,rmii-reference-clock-select-25-mhz;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index f0ed71798617..63e8c6b393f8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -7,15 +7,6 @@
  * Copyright (C) 2026 Variscite Ltd.
  */
 
-/ {
-	rmii_ref_clk: rmii-ref-clk {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <25000000>;
-		clock-output-names = "rmii-ref";
-	};
-};
-
 &fec2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet2>, <&pinctrl_enet2_gpio>, <&pinctrl_enet2_mdio>;
@@ -30,23 +21,21 @@ mdio_enet2: mdio {
 		ethphy0: ethernet-phy@1 {
 			compatible = "ethernet-phy-ieee802.3-c22";
 			reg = <1>;
-			clocks = <&rmii_ref_clk>;
+			clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <1>;
-			micrel,rmii-reference-clock-select-25-mhz;
 		};
 
 		ethphy1: ethernet-phy@3 {
 			compatible = "ethernet-phy-ieee802.3-c22";
 			reg = <3>;
-			clocks = <&rmii_ref_clk>;
+			clocks = <&clks IMX6UL_CLK_ENET2_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <0>;
-			micrel,rmii-reference-clock-select-25-mhz;
 		};
 	};
 };
-- 
2.47.3

