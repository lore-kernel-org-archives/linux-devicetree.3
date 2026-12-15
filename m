Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330780;
	b=CW2yxwCF20WRXcF32BcEx5Bn+jMp7tAQGM/8OA+EUvWStcsMWMpnZop7C+hDF2zv+49C
	 DGt7UllJeNsmCPiVaRwfvZlvl32cZgD7hSRnmBEnF3Ez4b44+NwFjlnfFrTGix0J1xdDT
	 HFtFrZcOHxV8LawOUHssSZDYHYfS77B75eC9WIaSD8XX2h/IfN/AdtgAdO6OUFO7OwVkf
	 OicPHtRPgKtk0aL10tTsyYRHCGPw3JBIIx4JJnguJ6Mdqkj0ENkBYjc5n9z6vk79QkxRS
	 dSsVHI6JYUCHQcqvgxxKBPt4u4RgiaWpCJ90BTWq3LrRCT9176EseM0j/VKfkxRmS7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330780;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=z8uHT74HdvRmBmT3N+NmRM4rJgIKQfFnM5cvrORNtAI=;
	b=hd3NGDshwsOdLxQFcAxC9Z7LQYplrMDQ6tkXxpMBvW+ukgbiJ4iX0hp2pgfsS4oyvG0P
	 iLmtG0Y9EhYkpcQjpYuKcf6CEyi2YiVp7WQCB7CqHT83UKfYU8vFDKB621ODjS4AT1TtC
	 0pgwuJY2RjeVjStnR7lY5SQSV5+bL1pRgpxNsTU761G4kcmVZ0FVdlR3h1XFcib71v9OU
	 KqLIhIa/QBcdbSENpsDzrcoXL4bRWATYyyrNRgRzHxPuEdxnpIX6/bgrZOJNjBRiF4tFq
	 o5T7xj4DfCchPmwvbqOgwl+5puuPCieZuOK1TDT55Ff6z3PHqwLucH1eJgUO1UwW7xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=15ejeQt+;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD77606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=15ejeQt+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797330780; x=1828866780;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TdUcHp/rZ5iSzmM5SYac2BBIBlFAeQIQuYb9U0AAXTQ=;
  b=15ejeQt+0GvG3aCthKXvkPn9uLKPHGVHn/XqvXDA17MmKpdLqxa5GBoU
   l9FPoHHaWpb79008For3WdkU88k80/Z0gk0K/ERCMB/uL+v4acbVHR9wr
   2kJCSMxgalKVUuA+hg6wcvOYeV6q9cUPe781qZZ86kPQrLeKZBHZTT88/
   Hwx/sgavHGTQeUwDr/IpxqPPuEOOkL+hfD6N70YY0AALy69LnDQsl8a6v
   3m2b/rtg+tXo969OiOrAmgLvPDuJMQkLC+hpac8Ty337rwpmts7RHDdEt
   f/g1JYL8hh8kuv9xx9RNFKdVbguC0gbzp0U4lcacXVYzUgnd8653ffT+V
   g==;
X-CSE-ConnectionGUID: UelDdg4jR4GN9oDAMRno0g==
X-CSE-MsgGUID: 1GhOpajzQGeDj1JxOO8NzQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="299342918"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 03:32:59 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 03:32:58 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Tue, 15 Dec 2026 03:32:55 -0700
From: shravan kumar <shravan.chippa@microchip.com>
To: <conor.dooley@microchip.com>, <valentina.fernandezalanis@microchip.com>,
	<daire.mcnamara@microchip.com>
CC: <robh@kernel.org>, <krzk+dt@kernel.org>, <pjw@kernel.org>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <praveen.kumar@microchip.com>,
	<shravan.chippa@microchip.com>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH 2/2] dts: riscv: microchip: add initial DT for Motor Control Kit
Date: Tue, 15 Dec 2026 16:02:42 +0530
Message-ID: <20261215103242.1039298-3-shravan.chippa@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215103242.1039298-1-shravan.chippa@microchip.com>
References: <20261215103242.1039298-1-shravan.chippa@microchip.com>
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
Content-Type: text/plain

From: Shravan Chippa <shravan.chippa@microchip.com>

Add Device Tree Source files for the Microchip PolarFire SoC Motor
Control Kit development board based on the MPFS095 SoM. This includes:

- mpfs095-som.dtsi: SoM-level definitions covering memory layout,
  reserved memory regions, eMMC/SD, USB, RTC, system controller,
  and QSPI flash.
- mpfs-motor-control-kit.dts: Top-level board DTS enabling UART,
  CAN, I2C, GPIO LEDs, and selecting the SoM

Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
---
 arch/riscv/boot/dts/microchip/Makefile        |   1 +
 .../dts/microchip/mpfs-motor-control-kit.dts  |  66 ++++++++++
 .../riscv/boot/dts/microchip/mpfs095-som.dtsi | 124 ++++++++++++++++++
 3 files changed, 191 insertions(+)
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
 create mode 100644 arch/riscv/boot/dts/microchip/mpfs095-som.dtsi

diff --git a/arch/riscv/boot/dts/microchip/Makefile b/arch/riscv/boot/dts/microchip/Makefile
index 43f91cbf338b..63905a9bdc76 100644
--- a/arch/riscv/boot/dts/microchip/Makefile
+++ b/arch/riscv/boot/dts/microchip/Makefile
@@ -8,3 +8,4 @@ dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-polarberry.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-sev-kit.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-tysom-m.dtb
 dtb-$(CONFIG_ARCH_MICROCHIP) += pic64gx-curiosity-kit.dtb
+dtb-$(CONFIG_ARCH_MICROCHIP) += mpfs-motor-control-kit.dtb
diff --git a/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
new file mode 100644
index 000000000000..5d76b167d19e
--- /dev/null
+++ b/arch/riscv/boot/dts/microchip/mpfs-motor-control-kit.dts
@@ -0,0 +1,66 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/* Copyright (c) 2026 Microchip Technology Inc */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/leds/common.h>
+#include "mpfs.dtsi"
+#include "mpfs095-som.dtsi"
+
+/ {
+	#address-cells = <2>;
+	#size-cells = <2>;
+	model = "Microchip PolarFire-SoC Motor Control Kit";
+	compatible = "microchip,mpfs-motor-control-kit-base-rtl-v2601",
+		     "microchip,mpfs-motor-control-kit",
+		     "microchip,mpfs095-som",
+		     "microchip,mpfs";
+
+	aliases {
+		serial0 = &mmuart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-1 {
+			gpios = <&gpio2 0 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_GREEN>;
+			label = "led1";
+		};
+
+		led-2 {
+			gpios = <&gpio2 1 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_GREEN>;
+			linux,default-trigger = "heartbeat";
+			label = "heartbeat";
+			default-state = "off";
+		};
+	};
+};
+
+&gpio2 {
+	status = "okay";
+};
+
+&i2c1 {
+	status = "okay";
+};
+
+&mmuart0 {
+	status = "okay";
+};
+
+&mmuart1 {
+	status = "okay";
+};
+
+&can1 {
+	status = "okay";
+};
+
diff --git a/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
new file mode 100644
index 000000000000..e1c4d24fb788
--- /dev/null
+++ b/arch/riscv/boot/dts/microchip/mpfs095-som.dtsi
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/* Copyright (c) 2026 Microchip Technology Inc */
+
+/* Clock frequency (in Hz) of the rtcclk */
+#define RTCCLK_FREQ		   1000000
+
+/ {
+	compatible = "microchip,mpfs095-som", "microchip,mpfs";
+
+	cpus {
+		timebase-frequency = <RTCCLK_FREQ>;
+	};
+
+	ddrc_cache_lo: memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x0 0x40000000>;
+	};
+
+	ddrc_cache_hi: memory@1040000000 {
+		device_type = "memory";
+		reg = <0x10 0x40000000 0x0 0x40000000>;
+	};
+
+	reserved-memory {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		hss_payload: region@bfc00000 {
+			reg = <0x0 0xbfc00000 0x0 0x400000>;
+			no-map;
+		};
+	};
+};
+
+&i2c0 {
+	status = "okay";
+	clock-frequency = <400000>;
+	eeprom@51 {
+		compatible = "atmel,24c64";
+		reg = <0x51>;
+		status = "okay";
+	};
+};
+
+&irqmux {
+	interrupt-map = <0 &plic 13>, <1 &plic 14>, <2 &plic 15>,
+			<3 &plic 16>, <4 &plic 17>, <5 &plic 18>,
+			<6 &plic 19>, <7 &plic 20>, <8 &plic 21>,
+			<9 &plic 22>, <10 &plic 23>, <11 &plic 24>,
+			<12 &plic 25>, <13 &plic 26>,
+
+			<32 &plic 27>, <33 &plic 28>, <34 &plic 29>,
+			<35 &plic 30>, <36 &plic 31>, <37 &plic 32>,
+			<38 &plic 33>, <39 &plic 34>, <40 &plic 35>,
+			<41 &plic 36>, <42 &plic 37>, <43 &plic 38>,
+			<44 &plic 39>, <45 &plic 40>, <46 &plic 41>,
+			<47 &plic 42>, <48 &plic 43>, <49 &plic 44>,
+			<50 &plic 45>, <51 &plic 46>, <52 &plic 47>,
+			<53 &plic 48>, <54 &plic 49>, <55 &plic 50>,
+
+			<64 &plic 53>, <65 &plic 53>, <66 &plic 53>,
+			<67 &plic 53>, <68 &plic 53>, <69 &plic 53>,
+			<70 &plic 53>, <71 &plic 53>, <72 &plic 53>,
+			<73 &plic 53>, <74 &plic 53>, <75 &plic 53>,
+			<76 &plic 53>, <77 &plic 53>, <78 &plic 53>,
+			<79 &plic 53>, <80 &plic 53>, <81 &plic 53>,
+			<82 &plic 53>, <83 &plic 53>, <84 &plic 53>,
+			<85 &plic 53>, <86 &plic 53>, <87 &plic 53>,
+			<88 &plic 53>, <89 &plic 53>, <90 &plic 53>,
+			<91 &plic 53>, <92 &plic 53>, <93 &plic 53>,
+			<94 &plic 53>, <95 &plic 53>;
+};
+
+&mmc {
+	bus-width = <4>;
+	disable-wp;
+	cap-sd-highspeed;
+	cap-mmc-highspeed;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	sd-uhs-sdr12;
+	sd-uhs-sdr25;
+	sd-uhs-sdr50;
+	sd-uhs-sdr104;
+	status = "okay";
+};
+
+&refclk {
+	clock-frequency = <125000000>;
+};
+
+&usb {
+	status = "okay";
+	dr_mode = "otg";
+};
+
+&rtc {
+	status = "okay";
+};
+
+&mbox {
+	status = "okay";
+};
+
+&syscontroller {
+	microchip,bitstream-flash = <&sys_ctrl_flash>;
+	status = "okay";
+};
+
+&syscontroller_qspi {
+	status = "okay";
+
+	sys_ctrl_flash: flash@0 { // W25Q64JWSSIQ
+		compatible = "jedec,spi-nor";
+		#address-cells = <1>;
+		#size-cells = <1>;
+		spi-max-frequency = <20000000>;
+		spi-rx-bus-width = <1>;
+		reg = <0>;
+		status = "okay";
+	};
+};
+
-- 
2.43.0

