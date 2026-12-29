Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552319;
	b=iKjn+nSN4foeyhxGI1Sj4MZIGt9/K1HpXd157ExsUHgs0x6U1FajJUfGEbMBGgtcZKsH
	 IhsTzGRiV6OqSF0OUYo7BTNm3a/3ITlGwXLVk6x6uM21qlcjC3b6rs/X8Cin7p1eqKS3X
	 3XhudAv60nZ3jJwv/26Zjxb8gzs45oF7SNaOIsOUvJvk3IajBQaD+BEG2GxqvdeZtoCH6
	 O9nf/u31YfStKnoaXIcNpdca8dmfihRYVBT/HxtJ/47Jtdigx+2Vp1hZipHwmS0NpR7JZ
	 nKIlJEeiA2Q70kX5bzNfIbNfVoBLJC+T/nNJduOLXlccsZM2oBvoT74gJq3xNWyF7nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=;
	b=jnXTjSeu5J7n9/1WrS5iLewNwnLEYFhFSJEiEUJvl/Wiz41vSwHhB4hSjXEskIF32Uig
	 hGcrkpCWXOo5yfREY021r9QlTuKbchCwNC4LbeOIoWT6+yI3IybyzMSCTA1IGix7oAsmQ
	 /TSkqbNYCn6UrS7OEsuqnQOzNXAhuQuYUzKO6m8HFbGBV24BOzqbORfPm0FHu1OQMpw5t
	 2WCVrrgm8T2WoyMrWrTRvTltDnnVspA5/HmPTIHgTu5gExUKJg+404VeZQHwBr96X7I5V
	 4as+sr5oZeni2g1L1z3BsRlK7OVHFF+sNTeRFhLS2pbX6ghjFBiOwk6VKm8Xb7nQEGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=co+kblqy;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89212606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89212606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=co+kblqy
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so7483349eec.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552318; x=1799157118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=;
        b=co+kblqyVOetIA6TJ5jR/hDMDlkh47L54Oy4Hp66ukiWXE6lOVDuwdR75quqzMDCcM
         DR2ENItTUeMDnwB0eUb75y5HeIqY5FKRpEhEqE8uqLQRWIwrNnfvqwUR8wsY7/HuIju+
         XlAlqgr3Bqjk9tz1AO3KMpboIXeKGbDVzmKI2mJNX4ufhJwoFbTt1Ww1C7bKJStj5Gso
         xv3/tmjC9FOnQRpYgdG+KNpRxkuYEZZEJYP5QklFTfFh89WnoNEGPj+tJMxzMoWew2XR
         G2gNCX+qkoJrsko/1ybZINg9F4Vug493+lXgL1uGH7zhA1TLgTlFV6oBVe7F2SZhcZOX
         vlfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552318; x=1799157118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=;
        b=lNR3DEpkAJq+nc0qxtysJra60siSwOQVbYQazx4KLD1ES/JtlVgjC/ISlZeQQLwLnF
         fKPI6Z1QdgtXjXzp0zDbFMKw6+qqIeRHI+rvsKUJ42te/epbyYsul9VSzUSJDog7kBkE
         6SOB5d2ofe83qmumf1NUG7AbLY3UyKemnAM8Jkh5c2lLiZ9H1acmlOUCZRCTHFanPGfM
         PkoRRU2ehtCI761v8d349P3GWlmw3PGbnGwfWHFfGTRO5F6WkS9/hIsfdZ763otVZSvt
         1Qad0M7QIXvKKTKTQK09Li7hrJKF0lrssdHqSXcXH5FYgA0sxHrSafcKqd1X4FsiERPH
         mVAg==
X-Forwarded-Encrypted: i=1; AL+hErEE2fNWEsMHxt3tK5Zscn7dP8yyrcaut7t3K4y+G4n4Z0lRxKDgaliVwFPV/Avr2vvQXpza9NjuYOlL@vger.kernel.org
X-Gm-Message-State: AB4q+uGmmoRD8xFRV2Bhs0lNc1qewI5t3pJgibLtAzHDY1Ez9Ny5xDvf
	DGShp98Rhhp6j2uIu/kt05DhkJZt13zX715K53GCeX+p/GeCGIwoJcS8ZJvPlFHPwk0Iec/PpPq
	OUghgI44=
X-Gm-Gg: AZFdTZdJ5TOGgIgN+3xHbqunjV1f1nlbJEtZ2rFDdpXXi7/zjMGeTe3+51viKsI5SDF
	aDRB/dXSurRCEGYWeHKkXq8NUtLwdI4qB4CLPBJLgqLQ9JRpX4miPpkNGznaIylICKf7TgKaK3b
	whkZPwEG8Aj+/dFdTeE/P/HO7RTOo/lyw4DSfdCYQ8XftvxJGMzavQD4AgtkB53j7HyPFWFJxwO
	NZDZYh0ySRb7oyU2rSGby/C9pY3FEUXT+eNLHADBMGDPn0cdf2KGLZd6iw4k22redrTd2tat2JP
	BrAapxJ+pEWxhlBWZm4gKkSDYR1REma2HQVt+nVJI32ADAPNBU0m3RL6DPVjT6eqE1VTxhk54kn
	iL5z1j+VwWz0UkbCeCxLjGN6QbSbUxQWDRB/tylaMqYt3yFqmbpG/y9SwWxJxWZEKF0odAjOAHT
	5m6fnv1FtQkADTDslwxWKlLlwIIJwPp4QOUWNaprdK+/n+2TPlUfYzKW+a4KR0Yc3L8mt3c0efX
	ef6z+EbErV86QTYyCzXjaWg47PAcT1iUG7gEOiFC/vGjESSrURlWIacyFlouJTOLn0uIeuxgvwd
	vP5xyxdTK9Bu6ybXrLiEqZE/nvdzeP5sjjdjZ3L3KL16bvMme3HUWqgkVXpmMOGdQLOGvHZ6fhA
	z0u3d0/9jT+yZn74wUk4ulGhkuw==
X-Received: by 2002:a05:7300:3b1f:b0:38d:2e62:b835 with SMTP id 5a478bee46e88-38d2e62b90bmr20561155eec.24.1798552318308;
        Tue, 29 Dec 2026 05:51:58 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:58 -0800 (PST)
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
Subject: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Date: Tue, 29 Dec 2026 15:51:06 +0200
Message-ID: <20261229135107.209293-6-ag@ffroot.co.za>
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

Add a DTS for the Tibbo LTPP3G2 board, which uses the Sunplus SP7021
SoC. The initial DTS was provided by Sunplus Technology Co. and has
been adapted for upstream with permission.

The board features eMMC, SPI, a bit-banged I2C EEPROM (Atmel 24C16),
PWM output to a buzzer, a watchdog, RTC, and two GPIO LEDs (heartbeat
and MMC activity).

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/sunplus/Makefile            |   5 +-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 119 ++++++++++++++++++
 3 files changed, 127 insertions(+), 3 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..8c5864376b65 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3982,6 +3982,12 @@ F:	Documentation/devicetree/bindings/*/ti,nspire*
 F:	Documentation/devicetree/bindings/arm/ti/nspire.yaml
 F:	arch/arm/boot/dts/nspire/
 
+ARM/TIBBO LTPP3G2 BOARD
+M:	Andrew Gaylard <ag@ffroot.co.za>
+L:	linux-arm-kernel@lists.infradead.org
+S:	Maintained
+F:	arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
+
 ARM/TOSHIBA VISCONTI ARCHITECTURE
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Orphan
diff --git a/arch/arm/boot/dts/sunplus/Makefile b/arch/arm/boot/dts/sunplus/Makefile
index 868f2ea0c127..25ba2e530c35 100644
--- a/arch/arm/boot/dts/sunplus/Makefile
+++ b/arch/arm/boot/dts/sunplus/Makefile
@@ -1,5 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_SOC_SP7021) += \
-	sunplus-sp7021-demo-v3.dtb
-dtb-$(CONFIG_SOC_SP7021) += \
-	sunplus-sp7021-demo-v3.dtb
+	sunplus-sp7021-demo-v3.dtb \
+	sunplus-sp7021-ltpp3g2.dtb
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
new file mode 100644
index 000000000000..967e2639f8bd
--- /dev/null
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Tibbo LTPP board G2
+ *
+ * Copyright (C) 2021 Sunplus Technology Co.
+ */
+
+/dts-v1/;
+
+#include "sunplus-sp7021-achip.dtsi"
+#include <dt-bindings/leds/common.h>
+
+/ {
+	compatible = "tibbo,ltpp3g2", "sunplus,sp7021";
+	model = "Tibbo LTPP3G2";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	i2c_tps: i2c {
+		compatible = "i2c-gpio";
+		sda-gpios = <&pctl 2 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		scl-gpios = <&pctl 1 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		i2c-gpio,delay-us = <5>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pins_i2ctps>;
+		eeprom: eeprom@50 {
+			compatible = "atmel,24c16";
+			reg = <0x50>;
+			pagesize = <16>;
+		};
+	};
+
+	beeper {
+		compatible = "pwm-beeper";
+		pwms = <&pwm 0 1000000>;
+	};
+
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-names = "default";
+		pinctrl-0 = <&gpio_leds_pins>;
+
+		led-0 {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_HEARTBEAT;
+			gpios = <&pctl 6 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "heartbeat";
+		};
+
+		led-1 {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_DISK;
+			gpios = <&pctl 7 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "mmc0";
+		};
+	};
+};
+
+&pwm {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_pwm>;
+	status = "okay";
+};
+
+&mmc0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&emmc_pins>;
+	bus-width = <8>;
+	max-frequency = <52000000>;
+	non-removable;
+	cap-mmc-highspeed;
+	mmc-ddr-3_3v;
+	no-sdio;
+	no-sd;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
+
+&pctl {
+	emmc_pins: pinmux-emmc-pins {
+		function = "CARD0_EMMC";
+		groups = "CARD0_EMMC";
+	};
+
+	pins_pwm: pinmux-pwm-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(48, SPPCTL_PCTL_G_PMUX, MUXF_PWM0, 0)
+		>;
+	};
+
+	pins_i2ctps: pinmux-i2c-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(1, SPPCTL_PCTL_G_GPIO, 0,
+				     SPPCTL_PCTL_L_OU1 | SPPCTL_PCTL_L_ODR)
+			SPPCTL_IOPAD(2, SPPCTL_PCTL_G_GPIO, 0,
+				     SPPCTL_PCTL_L_OU1 | SPPCTL_PCTL_L_ODR)
+		>;
+	};
+
+	gpio_leds_pins: pinmux-gpio-leds-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(6, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT)
+			SPPCTL_IOPAD(7, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT)
+		>;
+	};
+};
-- 
2.53.0

