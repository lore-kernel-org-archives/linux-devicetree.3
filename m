Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510845;
	b=vwOTQi49ed5i4YDGQd0PDt0eUo7Esr9K+J2k6nMuYz/RGe0Lt3gchV1hCnmReihiWr7E
	 eICDYY/6Ey+ZRl/QO6fVMSwOHGvrzr85rZZJi5J/9D850RgEi28QdxMDfCRk78RZ9KUvw
	 f7FZuCCLhJqMXFam0zSQZcNgK7X1VadrjWoP0/38xZ/Iq2TheV+ZgGKJKjAjOo63uUSKy
	 WUyeoiIpYnwJ3/1WZuM+mmRnnhlEaF0wZZHtGh35h/8N8S18YpZydceOkKXK00MIhfLLN
	 6sEpxHmOLkfFVQA5jLinWYVGpYiPwREubXBF24FG1H9qHJliBUX8HInoq/dt+T1pBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510845;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jrnB6/h3f9n8yPNJVEdQqhxwdjhzZ+PKjrXi/6doMcg=;
	b=CvKh22sKQFdfF2sQV9B9suL/ze8Ghx23NYwpq2+uqCCzpBxBZwIgmWCeXUYXI+DJCEf5
	 +sg1V5AQ1SMI1hr4qYRKTMQLsmR1btl0rg7IRNjJLYsZO/fiFgvi5Ca18jq+omvOkMMhi
	 ZC8GpeQma8rjHKpOyq1tMYXFm1kMXBrcaJ8iNj1xuiH/IXnwPUSA8FgDVSc51mh6rKeUg
	 E8JPx9BnX4oY3mALx92NRoBZQrdHcg6Fm/aEKQI4TiGO9mHUt5Mj+f0lzuICFSKERqEPl
	 MTiPuy7CxgUIxIBGSgALMc/BSCsnWwLDSDbo+sBY1EWy4HKfnq4kboVmH6RUqsfx66A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=PJOBWdLV;
	arc=none smtp.remote-ip=95.215.58.200
Received: from mta1.migadu.com (out-200.mta1.migadu.com [95.215.58.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67E4606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=PJOBWdLV
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UN3vLbEAHCjLcvH64onFklAFkyZN7n8CQHgY8j+UFe8=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797510842; v=1; x=1798115642;
 b=PJOBWdLVKSnLN/xyDWKFPg8J8Obc3GX4O0ugKBwtwSR3Sy4Y4/5vToEohHfm3IQSKgGEINmM
 o8X6GsPPHXsgYyks1V2p/Mgj2y6JtC3ifoUjIfpeUF3IUjn7EhxORCG/lL/JXqbwdbmRwu2wQpO
 ikePm6Ghz8m7ptBmOPomqtvyFOtJtsdMRSjKJJQAKr3TG9LRahupccQBepr8LbHSTFGcAkzLu9Y
 EqY3KGl2Dq5d1Y6bbHWB9tru196M8j8VblrcOUqlA8wLbEFhI+35eNMdcRPoo82WuYfbCcw67aS
 rqe0o17r34AtG/CDmxAuQ6bkOrdnwyR3TpEP3kB6cVEeQ==
X-Envelope-To: devicetree@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id be2325949e15eeaf;
	Thu, 17 Dec 2026 12:34:02 +0000
X-Mizu-Trace-ID: be2325949e15eeaf
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K
Date: Thu, 17 Dec 2026 14:33:14 +0200
Message-ID: <20261217123324.454337-3-david@daika.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217123324.454337-1-david@daika.dev>
References: <20261217123324.454337-1-david@daika.dev>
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

Add initial Device Tree for the Xiaomi TV Stick 4K (codename soul,
model MDZ-27-AA), an Amlogic Meson S4 S905Y4 based streaming stick.

Hardware features described:
 - 2 GiB LPDDR4 RAM
 - 8 GiB eMMC storage (HS200)
 - White PWM status LED (PWM_G)
 - PWM CPU voltage regulator (PWM_J)
 - UART_B serial console and SARADC
 - GPIO hogs for onboard MediaTek MT7663U USB Wi-Fi/BT power and BT reset

Note: USB controller nodes are not yet present in upstream meson-s4.dtsi;
when USB support is added, the Corigine xHCI node will also require
usb2-lpm-disable for reliable MT7663U operation.

Signed-off-by: David Lishchyshen <david@daika.dev>
---
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 192 ++++++++++++++++++
 2 files changed, 193 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d81..4c60ef19e4f2d 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -89,6 +89,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxm-vega-s96.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-wetek-core2.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-s4-s805x2-aq222.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-s4-s905y4-khadas-vim1s.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-s4-s905y4-xiaomi-soul.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-sm1-a95xf3-air-gbit.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-sm1-a95xf3-air.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-sm1-bananapi-m2-pro.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
new file mode 100644
index 0000000000000..16b25681f3bee
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2026 David Lishchyshen <david@daika.dev>
+ */
+
+/dts-v1/;
+
+#include "meson-s4.dtsi"
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "Xiaomi TV Stick 4K (soul)";
+	compatible = "xiaomi,soul", "amlogic,s905y4", "amlogic,s4";
+	interrupt-parent = <&gic>;
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	aliases {
+		mmc0 = &emmc;
+		serial0 = &uart_b;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x0 0x0 0x80000000>;
+	};
+
+	reserved-memory {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		/* 52 MiB reserved for ARM Trusted Firmware */
+		secmon_reserved: secmon@5000000 {
+			reg = <0x0 0x05000000 0x0 0x3400000>;
+			no-map;
+		};
+	};
+
+	pwm-leds {
+		compatible = "pwm-leds";
+
+		led-0 {
+			color = <LED_COLOR_ID_WHITE>;
+			function = LED_FUNCTION_STATUS;
+			default-state = "on";
+			max-brightness = <255>;
+			pwms = <&pwm_gh 0 5000000 0>;
+		};
+	};
+
+	main_5v: regulator-main-5v {
+		compatible = "regulator-fixed";
+		regulator-name = "5V";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+
+	vddao_3v3: regulator-vddao-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDDAO_3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&main_5v>;
+		regulator-always-on;
+	};
+
+	vddcpu: regulator-vddcpu {
+		compatible = "pwm-regulator";
+		regulator-name = "VDDCPU";
+		regulator-min-microvolt = <689000>;
+		regulator-max-microvolt = <1049000>;
+		vin-supply = <&main_5v>;
+
+		pwms = <&pwm_ij 1 1500 0>;
+		pwm-dutycycle-range = <100 0>;
+
+		regulator-boot-on;
+		regulator-always-on;
+
+		/* Voltage Duty-Cycle */
+		voltage-table = <1049000 0>,
+				<1039000 3>,
+				<1029000 6>,
+				<1019000 9>,
+				<1009000 12>,
+				<999000 14>,
+				<989000 17>,
+				<979000 20>,
+				<969000 23>,
+				<959000 26>,
+				<949000 29>,
+				<939000 31>,
+				<929000 34>,
+				<919000 37>,
+				<909000 40>,
+				<899000 43>,
+				<889000 45>,
+				<879000 48>,
+				<869000 51>,
+				<859000 54>,
+				<849000 56>,
+				<839000 59>,
+				<829000 62>,
+				<819000 65>,
+				<809000 68>,
+				<799000 70>,
+				<789000 73>,
+				<779000 76>,
+				<769000 79>,
+				<759000 81>,
+				<749000 84>,
+				<739000 87>,
+				<729000 89>,
+				<719000 92>,
+				<709000 95>,
+				<699000 98>,
+				<689000 100>;
+	};
+
+	vddio_ao1v8: regulator-vddio-ao1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDDIO_AO1V8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vddao_3v3>;
+		regulator-always-on;
+	};
+};
+
+&emmc {
+	status = "okay";
+	pinctrl-0 = <&emmc_pins>, <&emmc_ds_pins>;
+	pinctrl-1 = <&emmc_clk_gate_pins>;
+	pinctrl-names = "default", "clk-gate";
+
+	bus-width = <8>;
+	cap-mmc-highspeed;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	max-frequency = <200000000>;
+	non-removable;
+	disable-wp;
+
+	vmmc-supply = <&vddao_3v3>;
+	vqmmc-supply = <&vddio_ao1v8>;
+};
+
+&gpio {
+	/*
+	 * The onboard MediaTek MT7663U USB Wi-Fi/BT combo chip requires
+	 * power-enable and BT reset lines to be asserted high to enumerate
+	 * on the internal USB2 bus.
+	 */
+	bt-reset-hog {
+		gpio-hog;
+		gpios = <GPIOD_10 GPIO_ACTIVE_HIGH>;
+		output-high;
+		line-name = "bt-reset";
+	};
+
+	wifi-power-hog {
+		gpio-hog;
+		gpios = <GPIOD_6 GPIO_ACTIVE_HIGH>;
+		output-high;
+		line-name = "wifi-power-en";
+	};
+};
+
+&pwm_gh {
+	status = "okay";
+	pinctrl-0 = <&pwm_g_pins1>;
+	pinctrl-names = "default";
+};
+
+&pwm_ij {
+	status = "okay";
+};
+
+&saradc {
+	status = "okay";
+	vref-supply = <&vddio_ao1v8>;
+};
+
+&uart_b {
+	status = "okay";
+};
-- 
2.56.1

