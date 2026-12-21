Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865989;
	b=ZxKQfeMEbtFA/INfyFqHBwyWXTKO2vrp7d9JPEnC/ABdd3uoeO2LxNCVwny2Dzvez0Ua
	 kl/46WB5YCjoSt6IwIPE1NivI1q/l5aH1B6rfqBtLb99DR/C4avBZa3pGou5n1cAukq30
	 bi2h3fDKHC//sfJS/OqU5MJcnYuEkkIpS4svBrn20++B6lsV/vbA3fWiAFBFko7WCkQNn
	 LqPkl28gIQD0j0bFyflFxhI8yQNLYOOfXlB1Eoyi4rrtcZ4paJ9Io3fKYGd4a3SgLXLxp
	 IpVCe3J8wEZWZNi38S3et5OF68d0uL+1TNi2zkGSTfwRJ5rtDMzjdS7jSLEjsdl7VmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o61Lv11GgK1uV/tsvQAQaM/OnV790LsztHQ3Kit1EZM=;
	b=NPI4g65QtFtLJqohFJXZ7qPykxcFOJ4NfwUDAL9RA1/0OMwFgw1qKVrF3LcbTq6YTIfD
	 PmBhSwvYnqIXyciT7eJTvwhNYP2t6tM+GM6d6p8YTSFf9SqAT24ET4zlxrrSqVi3R3V0o
	 hbrQZT0XCRqUpPbE8FPGHPHu5fvSnoIZ7Gifid9kt52sk0NGbw8DnjxzQPXQh7edqB4g+
	 t2W/TlQcTzeIU1eMjAXm4WiZTztQ+qezSBZ0cW0Ub/3o3NlJW06m9KBVdMmIHGMmk/jq8
	 mqHxuGsZVTvgdZgQb1gPLQGgLqEbF2pF4dPbRBRZXBaZ1nfviFG4g65jq2h12R5ajAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs7W+uk5;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFC6606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 15:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFC6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs7W+uk5
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e62bd929acso2579658b3a.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865988; x=1798470788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o61Lv11GgK1uV/tsvQAQaM/OnV790LsztHQ3Kit1EZM=;
        b=Hs7W+uk5uIGyVLFWHMum2NvD/HzFK49KJnjMn7KutRC/TMCdgfvk9g9zuM1GJlROtp
         onmYCR/A4xBu+FFRethkKYQ5eT6Uexvcm1TKqHzCHvYRYhDxFxsm378vSEUIGo78TdVa
         vHX+Eubj9SbMw6ISLD4T0qOQ5e2mYqm5+GbQtpUW3X3WHd25SdJIznjEz3jhnX1Ko6aE
         OdanKLraHp9Y/LJvi11dd4Lf9hQvLOJCXxiP2s6JiwAfXpuIojfE6cYb2hzEFMl/mATR
         Qj0ULMFOzcE2n+UtB8coYq3MKa0JPosczRkG7NDT2Cv1WxXWBj6uLut1vs53zPb3/L4i
         zljw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865988; x=1798470788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o61Lv11GgK1uV/tsvQAQaM/OnV790LsztHQ3Kit1EZM=;
        b=2ZOe6Hwy3YB5dFxUcNvpu2MjkYfPV5fg5GWPWtK4ud4bfbXV6oeAY9P9cRIOEcT666
         jhJzUBA2giYXukDx0ZtyRl7MTh0oBoTHIFwQI5lQJ9USMtr4SV5FZEwvZ98b/lo08iLI
         tQGOok9G4Oqm3PZx2+zJ0yXQnrfati6kFyhRJ42uYCAVtTLu0qNBTuGYSLRgI1KPQqT2
         XXS41UH8r/+T985PJvnhYefEStMnWSOCRgYFOLJf4fQnaO8Fq3p/dJfFZhH3cZm/+SnY
         kMzYBNO578Sv7FcBiBnEa//ifNZO3PaTp0mUE06SIvo/fR2AgvEvzd200auGEJ0f/LV3
         0Ofw==
X-Gm-Message-State: AB4q+uGCbSMAL1Rj6S3k8OIgihCoJHaUjskNsOPKMlNQDfjsg7zDiaoW
	gH5+uPmpD+r5nUqku78/2Hk18ypB7MD2gnQgj8Hc4BMKaGHofg9PLYyK
X-Gm-Gg: AZFdTZd3pVNM5DLX1vrNFKJg4+pBsMASYjpZ1R/gjszRIXQAjx8uFo8DXv3txFle3e+
	QsgFRFQhoXIWnZqebOBMYiFYm/A63hTtUu0QTi2+rTQUvaOSs6RgVB6mEMmBOHbg8wERrzb0MqJ
	1QeJ5suU1Pmp9iykH/HvNVdYkVROarbiwyA+8k2AW4l/ssUaqMLTbj/lkx6yru/UU1+6RZxLfH+
	8qu6FJnKn9c6qscI87KN67HRkLfcs5ASDZwW4QKhDwgfMV8kb3SQpqVEWjCbhngcgzkts6MYqkk
	qIuE4JpnUeJbLnRg0p9H+l1WuE1+PPiG8a0lKzHsQFA1KLfCFtuFd0AEkUpnQ0Up6IPiLwNHBHC
	CKlOuBJQqPJ5VIFUWReDZY8x3tkjCLIcubtTWhWyLyRQhGVPGnhgPjgNMGY1lga5Pizjdh4BIdp
	6VeWEpAlLfNssXdDMaHrm7KcWyeF2foE5mfQ92eNJasR56yszk8/l/RJMhY2OAA7dsm1Lyvf35W
	iZ6cpH0XHJy+x8X7LfY7F6+uRXteO0hBj0S4fht5CV7NPO2Knu/r9jnKWYk9btqP9+Z6aEzo5Fn
	Ujua9LJMna4KlunU5FcB0JV6vhCwOGN3PHfYvj74kpLrsO3hq6R4kkSL7TZvVWDeiuDFoQkJwbM
	DbhjE7aXj9PkSrKeJgs1KF0Y2DGeUGc/1xfjSPQPMeEY1jLOvuFk1drGTjMQUSRRIU8ZhX93t4z
	2X1HI=
X-Received: by 2002:a17:90a:a88:b0:3bb:9f9d:e6af with SMTP id 98e67ed59e1d1-3bb9f9de87amr986246a91.19.1797865987811;
        Mon, 21 Dec 2026 07:13:07 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:13:07 -0800 (PST)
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
Subject: [PATCH v6 3/3] arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1
Date: Mon, 21 Dec 2026 23:12:47 +0800
Message-ID: <20261221151247.245950-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221151247.245950-1-jerrysteve1101@gmail.com>
References: <20261221151247.245950-1-jerrysteve1101@gmail.com>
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
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 253 ++++++++++++++++++
 2 files changed, 254 insertions(+)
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
index 000000000000..12eb7b98c2ac
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
@@ -0,0 +1,253 @@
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
+	phy-mode = "rgmii-id";
+	pinctrl-names = "default";
+	pinctrl-0 = <&rgmiim1_pins>;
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
