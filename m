Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064011;
	b=Pzz1gi6lxoQmgmrPFENdXbUXA7Bme3EmInhownZ3NmzW2h2IbIK6htzmy4bIbD/YUHDf
	 lYHXFwVbSdGLFU0A5zY9R5W7JjFz32xiE8T8nabga2z5YYkDBhk0Ida2OMsL2oEm76lgb
	 +8g0tlQ3f2EEAmITipAQvgIZ7iZW0V3XLfr8G/5fuiNK7wOynKmuiK2MUq5HKuM4yHAdR
	 iXyURFcmXwwli/+c3GROpaHD4dmBRlEeTMSv2hPfj0dheNoroOuUMp8nPme7FdhKWOqZ4
	 Blc+3dSwL4Xi2Yp1AYQMmjAnK+jsVBA+GRqV0WRAAlIdxxpDUBTxYvIwhq64RAOgRWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m+S6+j0ELd3QzbBgA6DXTkPp4+zUx8Fxl7cGIi7uqw0=;
	b=KIT3z+V8o0b18La1sOdxNzJp9SUjnzFFvRzax0hHvM1voZG+4mSNwUJAwipq8c2EX8nV
	 +B6UyqKh3XHQH2abw3jUOOMd8pYTlRXEjuPk1c2DQl3lDbkrPDaALhF1FTwjv4heNytca
	 sAb/czPf1tsv9w3JKsnJu47OKxblV3YTZUpz1XvYuUH6zPwAuYeZ09Fh8KPpUQlS28Uov
	 05wGH8afsz1o8Q3EALxFIUP2TFAU5QG9w+2j/bVLrN6FLvtQRBH/OkXOZ6pxSBoc5MPV+
	 ABsINff3EWtXAN2o23HKXI78UlkSA+xVtNYNWM5dw66IqKkVuenU3TDywkWIUztbiBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTGZ0Q5H;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D119606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 08:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D119606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTGZ0Q5H
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1047070a91.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064011; x=1797668811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+S6+j0ELd3QzbBgA6DXTkPp4+zUx8Fxl7cGIi7uqw0=;
        b=bTGZ0Q5H/2FtWEAnBvUK2QEEJzZMVANMSoxMTrtoQdB4P2+UU0nXEv6r0Y/Mnw5CF+
         qAKYYM68yLNV7PEcldnBo97pWauggeZd6UghV5XDUCH371Xtj2hFiFrFNpJNxpO2+hVt
         VKTiHh7q/DNcRLsYtJfqbH+uqjl9VLNo79S9TlG8THrQ2Wfc4kpKORhJjf9H/4it2fk5
         /w/ooVvFDM6BHbxPMmx2Hq2hkbgNwUK3smkU8WaJePpatxmv4b0iSKXOBdJbukLb2gGe
         R0CaT3WPVDs0Vc676uUAP/ecCgAJC0iJSRlV0paGkJBkUOgMWMWPJ9Tks7FB6ZlrwTGp
         kgtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064011; x=1797668811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+S6+j0ELd3QzbBgA6DXTkPp4+zUx8Fxl7cGIi7uqw0=;
        b=0LdanvDBaB7j7S6dlSTFvuNB0Sl1JJECFw5tJ29rpHLBZSqLbUm0S4YXZNSyD9ecPY
         ROhm3wQcLlPqvumDX7G+msSYQtmkcfQITkyyt5Llhx/0adzK6HxQKQSuW0i+1UVPKzQi
         GIFj898bD9JoJgDV0gB1bdF2BlROrvttG+YB3+MN3jLhSGESH/dc5ibh4DLMAgPQvRU3
         JAm1JRSeOW5ce1tTojuUoc6CxthaaN7DP3SL0IU4j9l3O7jts3E3vCF2yZxWapNjlHaK
         CbK+zoQjK9Kt+6So8sMaKMzfwxUNvPnNiNOTsA/gWbmJDiFbrkaBoHSfb9lXF3efTJP/
         ZP2g==
X-Gm-Message-State: AB4q+uHOdc7SQGBjxNcB1OYqYPzPKfWV1jgMSqSNChsTG93gdVkdD7Ho
	qBWvNMjxXvFkr0XSDmUyJ31ZQl4p6xp5OLG43ZMKUsh0/m6wi2qsQFcdtbCHeSgc/+qlfQ==
X-Gm-Gg: AZFdTZdoUjRRjrKF9SmGL3146K3NxGTrz12tkcR7QeAKx8fMzye6u7k2k+xxqrwoTFy
	j9kyLZP3h3ja2I0wUsGKZ/wNSy+o70gLS4470NPC1rrFFfzXqdQ1Jz+b92D1XEhHgUc5amH8E9y
	UEqhYJoqAgELjw1UBS6VIgBiQpsYC8Ll//HNjU/w1dHPdBcdtLCPaqDOF93LJ0njVlCvJycQ9mX
	8wcQtF1UAlx73hoSIN77HkgX63uS1LmFy+ogqPKNDE1LJHVC47Ih81tAmYlJg8bEcLBntznfe5h
	/qneH+96W8qE7oZ+Iei23zeTRiz0VJWCGNosIsbIxrMTy7X2uqabTFHnuAuToHq5+vR4I/DbiZk
	vld5bHpdM1JxVHoa3On/KnvUZyzhLQ97evWpCyjbQ0M1ssdB9EXHQlcv8p69dPmGgnmZIJrRoRP
	IFq3yoHuw/ohk+zHqmGV5Oyj0QEzXkYWB9LKBa1fbcEndu2dsD2voAUQeMEnidQDp9zXRJTRk5X
	c4nEXAiqBrxJq542VFM/QTq8zGmrsuQeAzLbC4/OtdSlSH8osb3TknO4TrTKrQQA6zlU7BCKQaG
	CmTdSmeXzr0Yu6mldDDqPWw3yMIyc5DDWfoBEnh4R4+zQkg8JKzXGV6AW+DbI6F0y4k5qqYeGU8
	aad9Q5D0Ye6lcecMzak0=
X-Received: by 2002:a17:90b:35d0:b0:3ac:8af9:4a6a with SMTP id 98e67ed59e1d1-3b8e06d4b5amr872429a91.42.1797064009057;
        Sat, 12 Dec 2026 00:26:49 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:48 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v5 3/3] arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1
Date: Sat, 12 Dec 2026 16:26:29 +0800
Message-ID: <20261212082629.81478-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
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

Add a device tree for the BeikeYun P1, an RK3328 based set-top box from
Meibeike.

The device tree is based on unifreq's out-of-tree Linux v6.18 device
tree:

https://github.com/unifreq/linux-6.18.y/blob/main/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-1296mhz.dts

It has been reworked to follow the mainline bindings and conventions.

Hardware description:

- SoC: RK3328 (no PMIC)
- RAM: 1G DDR3L
- Storage: 8G eMMC
- Gigabit Ethernet port
- HDMI port
- USB 3.0 via a GL3520 4-port USB hub
- USB 2.0 OTG
- Two GPIO LEDs

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 256 ++++++++++++++++++
 2 files changed, 257 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index 175c788e698a..e8d698a46b3e 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -28,6 +28,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3326-odroid-go2.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3326-odroid-go2-v11.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3326-odroid-go3.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-a1.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-beikeyun-p1.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-evb.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-nanopi-r2c.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-nanopi-r2c-plus.dtb
diff --git a/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
new file mode 100644
index 000000000000..3b741b6e1e55
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
@@ -0,0 +1,256 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+// Copyright (C) 2026 unifreq
+// Copyright (C) 2026 Jun Yan <jerrysteve1101@gmail.com>
+
+/dts-v1/;
+
+#include <dt-bindings/leds/common.h>
+#include "rk3328.dtsi"
+
+/ {
+	model = "BeikeYun P1";
+	compatible = "meibeike,beikeyun-p1", "rockchip,rk3328";
+
+	aliases {
+		ethernet0 = &gmac2io;
+		mmc0 = &emmc;
+	};
+
+	chosen {
+		stdout-path = "serial2:1500000n8";
+	};
+
+	gmac_clkin: clock-125m {
+		compatible = "fixed-clock";
+		clock-frequency = <125000000>;
+		clock-output-names = "gmac_clkin";
+		#clock-cells = <0>;
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-0 {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_DISK_ACTIVITY;
+			gpios = <&gpio2 RK_PD2 GPIO_ACTIVE_HIGH>;
+			linux,default-trigger = "mmc0";
+		};
+
+		led-1 {
+			color = <LED_COLOR_ID_WHITE>;
+			function = LED_FUNCTION_STATUS;
+			gpios = <&gpio2 RK_PC7 GPIO_ACTIVE_HIGH>;
+			default-state = "on";
+		};
+	};
+
+	vcc_sys_12v: regulator-12v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_sys_12v";
+		regulator-min-microvolt = <12000000>;
+		regulator-max-microvolt = <12000000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vcc_sys_5v: regulator-5v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_sys_5v";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&vcc_sys_12v>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vccio_1v8: regulator-1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "vccio_1v8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vcc_sys_5v>;
+		regulator-always-on;
+	};
+
+	vccio_3v3: regulator-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vccio_3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&vcc_sys_5v>;
+		regulator-always-on;
+	};
+
+	vdd_arm: regulator-vdd-arm {
+		compatible = "pwm-regulator";
+		pwms = <&pwm0 0 5000 1>;
+		regulator-name = "vcc_arm";
+		regulator-min-microvolt = <950000>;
+		regulator-max-microvolt = <1400000>;
+		regulator-settling-time-up-us = <250>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd_logic: regulator-vdd-logic {
+		compatible = "pwm-regulator";
+		pwms = <&pwm1 0 5000 1>;
+		regulator-name = "vcc_log";
+		regulator-min-microvolt = <900000>;
+		regulator-max-microvolt = <1300000>;
+		regulator-settling-time-up-us = <250>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+};
+
+&cpu0 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&cpu1 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&cpu2 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&cpu3 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&emmc {
+	bus-width = <8>;
+	max-frequency = <150000000>;
+	cap-mmc-highspeed;
+	mmc-hs200-1_8v;
+	non-removable;
+	pinctrl-names = "default";
+	pinctrl-0 = <&emmc_clk>, <&emmc_cmd>, <&emmc_bus8>;
+	vmmc-supply = <&vccio_3v3>;
+	vqmmc-supply = <&vccio_1v8>;
+	status = "okay";
+};
+
+&gmac2io {
+	assigned-clocks = <&cru SCLK_MAC2IO>, <&cru SCLK_MAC2IO_EXT>;
+	assigned-clock-parents = <&gmac_clkin>, <&gmac_clkin>;
+	clock_in_out = "input";
+	phy-handle = <&rtl8211f>;
+	phy-supply = <&vccio_3v3>;
+	/* TX and RX delays are applied by the MAC, see tx_delay/rx_delay. */
+	phy-mode = "rgmii";
+	pinctrl-names = "default";
+	pinctrl-0 = <&rgmiim1_pins>;
+	tx_delay = <0x26>;
+	rx_delay = <0x11>;
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rtl8211f: ethernet-phy@0 {
+			compatible = "ethernet-phy-id001c.c916";
+			reg = <0>;
+			reset-assert-us = <30000>;
+			reset-deassert-us = <50000>;
+			reset-gpios = <&gpio2 RK_PC1 GPIO_ACTIVE_LOW>;
+		};
+	};
+};
+
+&gpu {
+	mali-supply = <&vdd_logic>;
+};
+
+&hdmi {
+	status = "okay";
+};
+
+&hdmi_sound {
+	status = "okay";
+};
+
+&hdmiphy {
+	status = "okay";
+};
+
+&i2s0 {
+	status = "okay";
+};
+
+&io_domains {
+	vccio1-supply = <&vccio_3v3>;
+	vccio2-supply = <&vccio_1v8>;
+	vccio3-supply = <&vccio_3v3>;
+	vccio4-supply = <&vccio_1v8>;
+	vccio5-supply = <&vccio_3v3>;
+	vccio6-supply = <&vccio_3v3>;
+	pmuio-supply = <&vccio_3v3>;
+	status = "okay";
+};
+
+&pwm0 {
+	status = "okay";
+};
+
+&pwm1 {
+	status = "okay";
+};
+
+&tsadc {
+	rockchip,hw-tshut-mode = <0>;
+	rockchip,hw-tshut-polarity = <0>;
+	status = "okay";
+};
+
+&uart2 {
+	status = "okay";
+};
+
+&u2phy {
+	status = "okay";
+};
+
+&u2phy_host {
+	status = "okay";
+};
+
+&u2phy_otg {
+	status = "okay";
+};
+
+/*
+ * The OTG port is routed to through-holes on the board and is used
+ * for factory firmware download, so keep it in peripheral mode.
+ */
+&usb20_otg {
+	dr_mode = "peripheral";
+	status = "okay";
+};
+
+&usb_host0_ehci {
+	status = "okay";
+};
+
+&usb_host0_ohci {
+	status = "okay";
+};
+
+/* A Genesys Logic GL3520 4-port USB 3.0 hub is connected to this port. */
+&usbdrd3 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&vop {
+	status = "okay";
+};
+
+&vop_mmu {
+	status = "okay";
+};
