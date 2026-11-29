Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964878;
	b=ENh697s5pRzkI7//N1779kd/3fJImRQPG74cFRn2eXGfjl4oCDEc3+rfZsrnyKoaSh86
	 pYj7PkLGIxh/R59HWlhXWA13g0kbnjcVSCXQlIxZ49+4U5Hq9xbDpkxPjNP8lm2W+GraX
	 UB8l8Lw48ZYWmEyvwwG88tp9AMZd9uZnJdXomZUnSP2vXUEqgE3UWS/xJ8utFw8Kw9o8N
	 ajX8uNRLdY3JQ96Jck834C9EPgavBDPqU6eu2oLgpf8LOGON5PKAV29KYkzteQ5qlDqpZ
	 zKWoG5hHdl7ch90REOrnrxOAOhrQKd9TQvQEqSxgeUVx3lAFaeD8iI3xpg+Bv/+x0KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
	b=RkXyLn4cynUdKfxsgRZ7ns9dy392bZq5oYWKiTbVs2z3adIsfkgN29Qmo3cvZFLjj/SU
	 mApzeaE/mHQV/lq5qwc79kcTsCyGshxsECpC+1OV4zyga2rYiMxetSahAd+zoJ1ecHXUq
	 fthc/OiJ2hhW7kc0l6Pde5kXSJriCCSsocmTLkrGToUCk1zacEIGS+1pNmfKhvwAaxQA5
	 u1KCEk0+rIda7fOhQjNR2tPBYUz2jhVeHQaKzAlmrO/wwrmTPS5BveYw5ULmvrQqbYJhN
	 kzJcgw+oVNhfHRP3J8st/bqyJ+yKiRYpapf1fgIjEhDp1+5lK8eNjGUuTBwB4mTOjWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=PRchsIzl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D77606A327
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 15:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D77606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=PRchsIzl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso39802445e9.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 07:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1795964876; x=1796569676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
        b=PRchsIzlPuIttD83y6eREmsiXcm2mUVZQf0CHYmtOI8iWgt4uK7YxsCnjnkgqMfX25
         OnIZbmLsuXh8dgOaurTuSdB2QtoxgpK12kU2O+wmMzmBYOisClxQIQZiOgMPiMfvWlNW
         4hGGeOz6x62PohyXznyhSh1l8wGqwOMdtgXII=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964876; x=1796569676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
        b=sdaSkmngkeTL9MQ6WUyifTNXQtdpVNLjC0Bdm+uBHb9eDa8c5+bmHFQBXNvVdLNc/y
         VrwnlCZLPTO9GYfI4XF5z/GjcMWWoN9OZU/bxaMBmMRSYdmcCbsSMD+LN4iVhyVDLxHa
         6zjsf92cUKMgTJtkUcb5Yb5y0I1aBG6fOi1t3NIToLZZkaMVfXPzN1fKns4dkkAq5WvQ
         4p7TJ/1L0ZGicrEg+OLffDd7Ur1Rwlp8sqMtSVU5YoOvQtbAAmDZGnJ2C33WTl6j4eUd
         twADBH58Bys5Y622P1FenA4jVCkFYV9K3Ejom0DHP9OhR+7Rxh82YtjCuK3cSscU0/cM
         in5w==
X-Forwarded-Encrypted: i=1; AL+hErHVBL6z5Ubvip3/K7iAjfJLbX0SsVK9DW8CKWqiLC7YL6HDnacFZKTUyz66tXI/H1pVO1JlyZPnhEtB@vger.kernel.org
X-Gm-Message-State: APuU4Z8mHn0XFRCSOf7yJ+cDNVypWJiE6YuU3bmlf8fdU9s6uWbLe+fi
	MsMddndJA1J5l9n0WyuKLueCB8o9L7oFXth3USbUL5bowyuNBlylZBKC/5XGOX1GAzg=
X-Gm-Gg: AZFdTZcI1TNK9wb8P015znmNSUo4VIho136C19/v8QK/BZdZKDj9iF+AnR0kAZ8tPIw
	x6eOnvZR6i31UykqL9Eg5exfeoqiLqe/0JLqW8ezDUoJb2uk6uO4Sr5FKQuWtoe7vVkvfx7wTRf
	fhm7raho2HIZaMmCiq7cREtOyOY8p2OpxKOwskXSKG+j+K01+hys+2NNnrAcAOzGa6AS7TXCKED
	ewkpMrJgB8JfLdlBB6osOd8/vLp1iQKyp07SHlrfDUuQiiCGUHjSypCFVAy7vjLfQl3BXl76VaR
	THs7++WQ7W7VciZQAy32Ysxg4oL2jAmZp678/UlUDrAPUJhUE7PoAfagNaRUGsfMRdb4cAv0jW2
	gB4SanQ3qibc4nxki2oSy9UJpKBPSvS27iMCEUEKtuXAKcoZglkzjEm2StQ0mmOUH55RY9cDgMB
	qpCqyocxdtAqZU4rja9//WvtbZ8zq7nNA2HKE0r4RJaMSOWw8k6TfiIlhVlR7awjH3m5MRW7i7i
	bvRApA6JxJJC4oFSLEEnCXFt15ghy4Uzca/B3AL4RqbQAbXczzfQJDFY4VN1V7sBTXimscAGNWU
	k89DR3Xe820d/tZ5/4lG+9BCLGMo65Elp5LW2zyHKZ6jhwtp9NqPTK9gnBkhNt5J59KR7d8n2FL
	M5hQ4Fx0knMEUfyIILM8E7sfPoFALH8K5ESI0Ylu2np+BWfxSoJ2rOSDmZ0SpRR8mx7RnARA7WR
	U3rmzkSQPrgAYVm+ZYoG1AmlApaQ==
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id 5b1f17b1804b1-4bb88812b1cmr604494975e9.24.1795964876150;
        Sun, 29 Nov 2026 07:07:56 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm878325255e9.7.2026.11.29.07.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:07:54 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: imx8mp-icore-mx8mp: add boot phase properties
Date: Sun, 29 Nov 2026 16:07:36 +0100
Message-ID: <20261129150750.2542578-1-dario.binacchi@amarulasolutions.com>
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

Add boot phase properties to the resources needed during the boot
process.

The i.Core MX8M Plus SoM and the C.TOUCH 2.0 carrier board need UART,
watchdog, PMIC, GPIO and boot device access.

Tested on i.Core MX8M Plus FE C.TOUCH 2.0 with U-Boot v2027.01-rc3.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
Based on imx/dt64, which includes the board device tree files.

 .../dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi     | 11 +++++++++++
 arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi | 10 ++++++++++
 2 files changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
index 5338aeb6ec92..5e96159cbd16 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
@@ -40,6 +40,7 @@ reg_usdhc2_vmmc: regulator-usdhc2 {
 		regulator-max-microvolt = <3300000>;
 		gpio = <&gpio2 19 GPIO_ACTIVE_HIGH>;
 		enable-active-high;
+		bootph-pre-ram;
 	};
 };
 
@@ -49,6 +50,10 @@ &flexcan2 {
 	status = "okay";
 };
 
+&gpio2 {
+	bootph-pre-ram;
+};
+
 &i2c2 {
 	clock-frequency = <100000>;
 	pinctrl-names = "default";
@@ -71,6 +76,7 @@ &pwm2 {
 &uart2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_uart2>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -109,6 +115,7 @@ &usdhc2 {
 	cd-gpios = <&gpio2 12 GPIO_ACTIVE_LOW>;
 	bus-width = <4>;
 	vmmc-supply = <&reg_usdhc2_vmmc>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -137,6 +144,7 @@ pinctrl_reg_usdhc2_vmmc: regusdhc2vmmcgrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_SD2_RESET_B__GPIO2_IO19	0x40
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_uart2: uart2grp {
@@ -144,6 +152,7 @@ pinctrl_uart2: uart2grp {
 			MX8MP_IOMUXC_UART2_RXD__UART2_DCE_RX	0x40
 			MX8MP_IOMUXC_UART2_TXD__UART2_DCE_TX	0x40
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc2: usdhc2grp {
@@ -156,11 +165,13 @@ MX8MP_IOMUXC_SD2_DATA2__USDHC2_DATA2	0x1d0
 			MX8MP_IOMUXC_SD2_DATA3__USDHC2_DATA3	0x1d0
 			MX8MP_IOMUXC_GPIO1_IO04__USDHC2_VSELECT	0xc0
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc2_gpio: usdhc2gpiogrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_SD2_CD_B__GPIO2_IO12	0x1c4
 		>;
+		bootph-pre-ram;
 	};
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
index 33066247cd2c..6cc02780a0c3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
@@ -29,6 +29,7 @@ &i2c1 {
 	clock-frequency = <100000>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_i2c1>;
+	bootph-pre-ram;
 	status = "okay";
 
 	pca9450: pmic@25 {
@@ -38,8 +39,11 @@ pca9450: pmic@25 {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pinctrl_pmic>;
 		reg = <0x25>;
+		bootph-pre-ram;
 
 		regulators {
+			bootph-pre-ram;
+
 			buck1: BUCK1 {
 				regulator-always-on;
 				regulator-boot-on;
@@ -119,6 +123,7 @@ &usdhc3 {
 	pinctrl-0 = <&pinctrl_usdhc3>;
 	pinctrl-1 = <&pinctrl_usdhc3_100mhz>;
 	pinctrl-2 = <&pinctrl_usdhc3_200mhz>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -126,6 +131,7 @@ &wdog1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_wdog>;
 	fsl,ext-reset-output;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -135,12 +141,14 @@ pinctrl_i2c1: i2c1grp {
 			MX8MP_IOMUXC_I2C1_SCL__I2C1_SCL		0x400001c3
 			MX8MP_IOMUXC_I2C1_SDA__I2C1_SDA		0x400001c3
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_pmic: pmicgrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_NAND_CE0_B__GPIO3_IO01	0x1c0
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc3: usdhc3grp {
@@ -157,6 +165,7 @@ MX8MP_IOMUXC_NAND_CE3_B__USDHC3_DATA6	0x1d0
 			MX8MP_IOMUXC_NAND_CLE__USDHC3_DATA7	0x1d0
 			MX8MP_IOMUXC_NAND_CE1_B__USDHC3_STROBE	0x190
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc3_100mhz: usdhc3-100mhzgrp {
@@ -195,5 +204,6 @@ pinctrl_wdog: wdoggrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_GPIO1_IO02__WDOG1_WDOG_B	0xc6
 		>;
+		bootph-pre-ram;
 	};
 };
---
base-commit: 8cfe8506008e75f27c7299715bf3ab75732ee18c
branch: engicam-imx8mp-icore-bootph

-- 
2.43.0

