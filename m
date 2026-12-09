Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830612;
	b=2AMnFHMzRDC2ywTzABCxIHqzdGGLxXv3PLVswXf6aQVCkERYo97pjiKFS/YXzvQO3ihi
	 1GVWjXS1RHtlcEjoK092nc5Em54f8xCrAqUaGYczJO7bq3XnD7DZxM4f5JzeBLLEZ9J10
	 hVechTL2fdMyu5N1ZTIXQwz+lFMWH/4sk2G5E5ZZxh1cCq076BJ4IabCSxLG565shNrve
	 VnKJn+lT2LgOy8K177fA030ic7brZlyKEZPzXeD75jCeLtx3H5aDOohomM99KdNdZIWBD
	 0YKWC7f/1SS8tV7xwnbHeMblONcKwm5KDxgkqLl3cimpiO57EKmnh+hRqYZxBUpFN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZZ5ZnXJQ0eFco+yxmOCNSiTL+M4WkZVLTW03WLWYC8=;
	b=3rYw+cOFaaeWVYkg1/keSkCElTNhIuNVaR2NoZX4clqtz1YYscJ4Tf4Uyd/cB/G2SsO3
	 8nOogbLvmp7XMnSUWYQGxSdwj5HP5dJ1y+qPIXKsZE9cwEPaDyiF/jvlSfPN/T/oPtDHo
	 4Ihx1B0vtv9OZk069TRfWp0Nm0qyfHB4pjmHXn/ugbxuE0xMvQ9OrKfYZTkm+bdGC4kcn
	 Ett2oU0GTqPCKtAjg/KOpTzHu+P4LZO2lGS69EmQfnP/MMKAmXnuHT3Qi5rGaCYMekn4Z
	 C5IjoANRHBJrRJSA0v7UNHln0oXSoRcAjvMYoq3L3iDCttfvSwUhQ8j7GMHAZWNW2ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2S63nV8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A500D606A33B
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A500D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2S63nV8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so6363715e9.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830609; x=1797435409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZZ5ZnXJQ0eFco+yxmOCNSiTL+M4WkZVLTW03WLWYC8=;
        b=c2S63nV8bXSFCwiRgU7aPFQGQxM6kHFbO/DGTkAuTfm6KP3kxk2zneaHVxaTJOWYRM
         +Y1Zq6B2TYv12wSVMbmNjFzuF8y0ZFzid77YPP1+c9SxIy0hOEajsl1BSB4xrrFMFKCj
         BWjGDeRk0hiFzKihV2iMV/xNj+bEpmHSR3KEazNg23ckmVv4IiCS4kgNfLrGvQgtIGD0
         +R7IXSWss0WOTb2dhNuNJcvYHDJUNrk+yCt6cPI7SJIEmIgJaSc5jXUFENgmoeiJiMBu
         OctOQzlgcWzgyLHbqYG33SGRbdWUVQuqUsqOj6K8AXvTs7MFybqXkLFq/I44M2ZvMjAJ
         w4Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830609; x=1797435409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZZ5ZnXJQ0eFco+yxmOCNSiTL+M4WkZVLTW03WLWYC8=;
        b=UeO3HtFdRS5xnaSXL6YcgNQoEd477Djr2fsfptb2VDo1567CMDBTQcEO0tVNwSMrMk
         ih0YRh7IZs86kWxXKI17INH8J8IRSt4DGE+0CasFhzgtrN99LVsuRTnM2A9OOhKqWowx
         rEh/a1y8oxgexps4qWatmWFJYgyDhbXWqDcr7IDfAhCdQBrhwS5xWEOTT0JK0Cp2nYrg
         BUyTR26rPtpBmWZFT/BW7fYNj1q+NF5RdP/n3HaRAIqXM3aZVb2YOP+UuRHT8vgQFe57
         O2oMZs2E7lMvmJf/wKXAnfq0MlmStKZe4WxQOs14iI6Op9Dpv7APpCFJDlVJY+aXo6/W
         aDTw==
X-Forwarded-Encrypted: i=1; AL+hErHtnCEN5rj75Da9jRkDvjfO1jUCslx4ONhaN6DjhgYI5eTH2WVmx/4QrWfZ+la7ZiH+r19Js+Gjm0ZI@vger.kernel.org
X-Gm-Message-State: APuU4Z/76OZnpYL2ktVWYxNwSbke6irsDRsKYMKRcNN4WGkIwm3yIauX
	plwc9p2p5ET7Efa7GLTqwNgSNwyaRx8z5xNJbMq1HhLFqtMf/Vds+p15
X-Gm-Gg: AZFdTZe79uESSdSXV+kzgoYNxPNS2baC/zpKLUHsjQThLn4rgYOF1X7DlmhvQ+Kiw5K
	lW3k3xfksewpNCuhnym53OOqir2C7KESSJaib+T9di0B2Nmgt50f8sdOWQgE/MdtB51md0WUHY8
	Q26ex1+2CgbGvK0A0tlB2vVKOFpF0+Fx0Y5yQHW+G0NBMp8kXN9sojZspythuiYQqNX3ab5Md8m
	rCgktu4Iypo+xv4+Hd+yMNN5ZGzCGVf0BdWrQ/TN8oqIjuV/wI9Zg19SV9YD/06dnNqPcqlS5IN
	FMiSqN0P8BzL87BepW2dr01cjAUK2JdG8ixTBvc5ngYHJ/YDfBE6U6LFSq5TvZ+GI17GHkcsvlN
	qRmn7guUSJSl8H27Z21ZFHh9WTkuFGL449uMvZdctmkGBHbkbbKO8nfI+0jC2aoRexntkcCR8Ag
	vhqj9tZo5CXr2/2TXHYupgaVOwZEO2VuQs7mr+mQHaY6W4uqV+gVHA6qzxWmlS/JYdqwbYDmcA7
	uN5er/7BAork9RiStSIIhu8ROOTVCC9Vb8OBubhGcAEDY4O1MR/XY8lZy+TaWU6M4JkFaN8Qb5n
	LYGZIN0rz3HXk/6SBneqgmrcDLTmQToROiLe/zEUai6KbBAF2w5apGMloT4DHJkNpIFBMywSH7/
	rWChmmLyQu9dtnN5SpvnvTTZzJrPP7NkfHwm/e5LnBnWv8vn0T9lql/xV4gzKsHRtpxkhr5kyXP
	hktCzmwzlyuMuX5A==
X-Received: by 2002:a05:600c:1989:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc0ed1bf00mr60632655e9.13.1796830608858;
        Wed, 09 Dec 2026 07:36:48 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:48 -0800 (PST)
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
Subject: [PATCH 1/7] arm64: dts: broadcom: Add a common Raspberry Pi 5 series dtsi
Date: Wed,  9 Dec 2026 15:36:21 +0000
Message-ID: <20261209153639.727669-2-pbrobinson@gmail.com>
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

The -base.dtsi contains that are common to every BCM2712 based
Raspberry Pi. Move all the nodes that are generic across all
of the 5-series devices to a bcm2712-rpi.dtsi to allow minimum
duplication across the various dtbs.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../dts/broadcom/bcm2712-rpi-5-b-base.dtsi    | 110 +---------------
 arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi | 122 ++++++++++++++++++
 2 files changed, 123 insertions(+), 109 deletions(-)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index e5030da60f9e7..5664aae9993ad 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -3,34 +3,12 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
-#include <dt-bindings/power/raspberrypi-power.h>
-#include "bcm2712.dtsi"
+#include "bcm2712-rpi.dtsi"
 
 / {
 	compatible = "raspberrypi,5-model-b", "brcm,bcm2712";
 	model = "Raspberry Pi 5";
 
-	aliases {
-		serial10 = &uart10;
-	};
-
-	chosen: chosen {
-		stdout-path = "serial10:115200n8";
-	};
-
-	clk_rp1_xosc: clock-50000000 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-output-names = "rp1-xosc";
-		clock-frequency = <50000000>;
-	};
-
-	/* Will be filled by the bootloader */
-	memory@0 {
-		device_type = "memory";
-		reg = <0 0 0 0x28000000>;
-	};
-
 	gpio-keys {
 		compatible = "gpio-keys";
 		pinctrl-names = "default";
@@ -45,30 +23,6 @@ power_button: power-button {
 		};
 	};
 
-	firmware {
-		firmware: rpi-firmware {
-			compatible = "raspberrypi,bcm2835-firmware", "simple-mfd";
-
-			mboxes = <&mailbox>;
-
-			firmware_clocks: clocks {
-				compatible = "raspberrypi,firmware-clocks";
-				#clock-cells = <1>;
-			};
-
-			reset: reset {
-				compatible = "raspberrypi,firmware-reset";
-				#reset-cells = <1>;
-			};
-
-			power: power {
-				compatible = "raspberrypi,bcm2835-power";
-				firmware = <&firmware>;
-				#power-domain-cells = <1>;
-			};
-		};
-	};
-
 	sd_io_1v8_reg: sd-io-1v8-reg {
 		compatible = "regulator-gpio";
 		regulator-name = "vdd-sd-io";
@@ -105,18 +59,6 @@ wl_on_reg: wl-on-reg {
 	};
 };
 
-&ddc0 {
-	status = "okay";
-};
-
-&ddc1 {
-	status = "okay";
-};
-
-&disp_intr {
-	status = "okay";
-};
-
 &pinctrl {
 	bt_shutdown_default: bt-shutdown-default-state {
 		function = "gpio";
@@ -189,13 +131,6 @@ emmc_aon_cd_default: emmc-aon-cd-default-state {
 	};
 };
 
-/* The Debug UART, on Rpi5 it's on JST-SH 1.0mm 3-pin connector
- * labeled "UART", i.e. the interface with the system console.
- */
-&uart10 {
-	status = "okay";
-};
-
 /* SDIO1 is used to drive the SD card */
 &sdio1 {
 	pinctrl-0 = <&emmc_sd_default>, <&emmc_aon_cd_default>;
@@ -241,33 +176,6 @@ bluetooth: bluetooth {
 };
 
 &usb {
-	power-domains = <&power RPI_POWER_DOMAIN_USB>;
-	status = "okay";
-};
-
-&hvs {
-	clocks = <&firmware_clocks 4>, <&firmware_clocks 16>;
-	clock-names = "core", "disp";
-	status = "okay";
-};
-
-&hdmi0 {
-	clocks = <&firmware_clocks 13>, <&firmware_clocks 14>, <&dvp 0>, <&clk_27MHz>;
-	clock-names = "hdmi", "bvb", "audio", "cec";
-	status = "okay";
-};
-
-&hdmi1 {
-	clocks = <&firmware_clocks 13>, <&firmware_clocks 14>, <&dvp 1>, <&clk_27MHz>;
-	clock-names = "hdmi", "bvb", "audio", "cec";
-	status = "okay";
-};
-
-&mop {
-	status = "okay";
-};
-
-&moplet {
 	status = "okay";
 };
 
@@ -278,19 +186,3 @@ &pcie1 {
 &pcie2 {
 	status = "okay";
 };
-
-&pixelvalve0 {
-	status = "okay";
-};
-
-&pixelvalve1 {
-	status = "okay";
-};
-
-&v3d {
-	clocks = <&firmware_clocks 5>;
-};
-
-&vc4 {
-	status = "okay";
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
new file mode 100644
index 0000000000000..c8eda8ebd3280
--- /dev/null
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
@@ -0,0 +1,122 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Common to all Raspberry Pi boards using the BCM2712: the VideoCore
+ * firmware interface and everything that depends on it, the display
+ * pipeline and the debug UART.
+ */
+
+#include <dt-bindings/power/raspberrypi-power.h>
+#include "bcm2712.dtsi"
+
+/ {
+	aliases {
+		serial10 = &uart10;
+	};
+
+	chosen: chosen {
+		stdout-path = "serial10:115200n8";
+	};
+
+	clk_rp1_xosc: clock-50000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-output-names = "rp1-xosc";
+		clock-frequency = <50000000>;
+	};
+
+	/* Will be filled by the bootloader */
+	memory@0 {
+		device_type = "memory";
+		reg = <0 0 0 0x28000000>;
+	};
+
+	firmware {
+		firmware: rpi-firmware {
+			compatible = "raspberrypi,bcm2835-firmware", "simple-mfd";
+
+			mboxes = <&mailbox>;
+
+			firmware_clocks: clocks {
+				compatible = "raspberrypi,firmware-clocks";
+				#clock-cells = <1>;
+			};
+
+			reset: reset {
+				compatible = "raspberrypi,firmware-reset";
+				#reset-cells = <1>;
+			};
+
+			power: power {
+				compatible = "raspberrypi,bcm2835-power";
+				firmware = <&firmware>;
+				#power-domain-cells = <1>;
+			};
+		};
+	};
+};
+
+&ddc0 {
+	status = "okay";
+};
+
+&ddc1 {
+	status = "okay";
+};
+
+&disp_intr {
+	status = "okay";
+};
+
+&hdmi0 {
+	clocks = <&firmware_clocks 13>, <&firmware_clocks 14>, <&dvp 0>, <&clk_27MHz>;
+	clock-names = "hdmi", "bvb", "audio", "cec";
+	status = "okay";
+};
+
+&hdmi1 {
+	clocks = <&firmware_clocks 13>, <&firmware_clocks 14>, <&dvp 1>, <&clk_27MHz>;
+	clock-names = "hdmi", "bvb", "audio", "cec";
+	status = "okay";
+};
+
+&hvs {
+	clocks = <&firmware_clocks 4>, <&firmware_clocks 16>;
+	clock-names = "core", "disp";
+	status = "okay";
+};
+
+&mop {
+	status = "okay";
+};
+
+&moplet {
+	status = "okay";
+};
+
+&pixelvalve0 {
+	status = "okay";
+};
+
+&pixelvalve1 {
+	status = "okay";
+};
+
+/*
+ * The debug UART, i.e. the interface with the system console. On the
+ * Raspberry Pi 5 it is on the 3-pin JST-SH 1.0mm connector labelled "UART".
+ */
+&uart10 {
+	status = "okay";
+};
+
+&usb {
+	power-domains = <&power RPI_POWER_DOMAIN_USB>;
+};
+
+&v3d {
+	clocks = <&firmware_clocks 5>;
+};
+
+&vc4 {
+	status = "okay";
+};
-- 
2.56.1

