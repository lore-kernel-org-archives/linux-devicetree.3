Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830612;
	b=puW5VBXLUoctNq0uWD0lhEym8fnxHYqElQXIEi2XxVn23B7P5Jc8/YQzhzhrhpxVAyv7
	 wdTZ6MWHmUA67sUHTbEtEGa1Nnjg2kGmtKbrGdy9aI3mPphCFTD57pIPMSxeUEa8f6lzn
	 Hx/ECvog/AeoftifyscyI+PDanL37Tycf3N10+l0Y23oOsaTasb7FoCnrfSr7x/V/c0TO
	 833DdoZLtpxOBRkZfboM2W3ZAyanbbwLSr9hkLFoEAtTB49d7g9BP8+AONYs/jAvQqvoN
	 jmQM1tXKeBeUJDzWdSbCwL79z/L2V4AaEF5KubZ0gJetDdB3F/VNHo0IyKol9a9G8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=37UbDeemHnmM9KYO8yo3kkIRlinugilUGjkD8lbd7cE=;
	b=bnBO7Gfe7yntv+6joJ61iOCinFh4hOX7tvMc782ql1My2VpHqzyhwPdQ2hNzZSxaFNg3
	 rwnwurgf7b9yhsMWNfTPhjoCidAqGGro50MmAJVTHGoKwEGVV6PHP/nXAN6PxuUwIdILq
	 suc+ro+po4JPsWXNEV5J/hipN7CLGh+GUkoRMy6RanZGduODcMNcrYkADTV9iZ2eTYSFx
	 a0AXruwZF4U0AOOH9qMnxWw+/JJufLES3hX1jviw9bWf+SklwJ+CG5vsgPgQ8OCf5V6UN
	 uLDjDfftEBPKe5dw6ntW+WVvxi4LKhr0xTa74YCEYMSMAMN0MXG8+5wPn+OMLUYgGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zo8UXBci;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A2F606A33F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A2F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zo8UXBci
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so7400525e9.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830610; x=1797435410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37UbDeemHnmM9KYO8yo3kkIRlinugilUGjkD8lbd7cE=;
        b=zo8UXBciUKbTtmwiVZigGQUdptP3uFKiuLTIGd7PHKJTc5zd/ZcBawb2t2R0JGx277
         GhGS/0ty0et4U4TxNgv0rMimDI5o0mt2g+KsTc49Gdsw0wngxOzexP3yWdR9FPFfBPLf
         FIfQuYBDf01N8gG3McjVpaUwRykSxn97DoGlE178kIs7UD7M+emV5dTwWOeHBv6A7rmm
         yoLl5Ohjt1SHyCBV2RZieYU3lEIqwHIivQ+GN77JbBsNixAoKPUjiAdIorK66rWpUui7
         G+NAu2bnBudP9hXUjFiBvMUcoaZNNhyqf/5pautOYUKdm8uTNvtyLfMns7k4PT+Hmt7/
         RAyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830610; x=1797435410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37UbDeemHnmM9KYO8yo3kkIRlinugilUGjkD8lbd7cE=;
        b=2rzSaWwebC4l4QWSPKEjOuxPnzmmR3i9bUxE2sR7QLfZNWiL1u7Tcs8cVWta1bJoad
         kmsYLfq6xyFOaSJC+g+Xpx8icd/pHwmiJZJ9QCFIQklash0eDQ1T7SToNlu02jtWqzPQ
         S6zAoiN11HBgmlmdF/j/6Ls0zjdLo43vlGGI3f6sOYeq6jXC4/nzfo61GEONPLp9rjsk
         hKdyY0HTir6UvEfrNTIFfY2wZsagASCctbQ9ReFB0jKivu7I8ZaoPzUg2XNvK5znTCd+
         XlTtvdDBKhLbOCakZaruaEPlbrGJXIcOGFby4bGFKiYmJH7Vrn32EMKvzG/B1WgakVGN
         AvEQ==
X-Forwarded-Encrypted: i=1; AL+hErFcdZgkGFU7ujT7bPMVy/peTiLYQzG/4NDQOY8z0JHXI1EoKBnSvGrDPOqTcgOaFe/3gS0Aj6Ok5wJa@vger.kernel.org
X-Gm-Message-State: APuU4Z/bLQkQ10jGt9DlZASDIdfn5OSbtPoB7zvdFPy6MFu2zGCtMvQa
	4jUAgGRHwqT3ohPzOzh49Nw6vx3Zm2ymZXGsHYhPyZErLqtNxUxVeXiib3aI+A==
X-Gm-Gg: AZFdTZeL0WIFdFz4Agfj1jDs62+LBGF7ftOHnRjk+iUwmVCJdyIGS/2G/2aOXGA2bJj
	FClRwn4AvnAfoXWt5ParZ/307vEoAL8oXQR/bD+JgbJl4USWIKjDj9fb0WFnwaC8x9SbwX0ZwPu
	KP2+CGYMXjzuAUwdobp18YcmHhmx7XypfvI5OecjZK3dFMghgw+afVsPXS78Q6Y4vA+6Q0HsdDV
	egM24QxLTEmtDrzKL6+kvhChQsJKvTgH+5WqRJ1hJqFPXNnkVPTmqmpslW2pQ9RBxX2NUnBeO1L
	qtVNBDxWhUy8G6K5+1dPIiE6qyIiYWFeRri1b2G6N8dnHXXtygj2NodEDZ1RjTpmgSHFtZkinau
	1YbhKvBNnuWnTqLhaHO/NmB/zrscfnPIr6pQXhLO9y2I+WuLtlsLbBxotLl0As/O9Y5tTAT+Qyx
	gIDLV3x5uJtbZMBEmwaEpyfEptoJmi4BFcKVDviIlulNnqRk/NxZVVyP77QMfjxZrZSdhUhO6yl
	kI1y8AiXtNg3d1Myx6536Ia3KwbVTFmKAJ3PXz2o+2JkzcACZnGXrWOCNOlOxT/zZbNzMT9zE+x
	VTTDXode88VMDsqHVcZYYt3ds+NGkuP6pYvnTJXXbDbg6012iiGhnbZrDHWEbN9otu5JsJU0AYP
	14pU4xdgwLwSYqRWGM6KYIZD+4ZvfdXf1aamj0Qfkbttivs55mK/0gEB9FmsRf8fYdwN9c222Ao
	J5HCqVa1/urRO0
X-Received: by 2002:a05:600c:870c:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bc0ed3e11cmr59400175e9.33.1796830610446;
        Wed, 09 Dec 2026 07:36:50 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:49 -0800 (PST)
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
Subject: [PATCH 2/7] arm64: dts: broadcom: Move RP1 instantiation to common dtsi
Date: Wed,  9 Dec 2026 15:36:22 +0000
Message-ID: <20261209153639.727669-3-pbrobinson@gmail.com>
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

The RP1 southbridge is attached to the third PCIe controller on every
BCM2712 based Raspberry Pi so move it to the common while the core
Ethernet MAC clock rates are a property of RP1 so move them there to
reduce duplication across the various 5-Series devices.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../dts/broadcom/bcm2712-rpi-5-b-base.dtsi    |  4 --
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     | 42 -------------------
 arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi | 42 +++++++++++++++++++
 arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |  4 ++
 4 files changed, 46 insertions(+), 46 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index 5664aae9993ad..b6d1d1ecbec2b 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -182,7 +182,3 @@ &usb {
 &pcie1 {
 	status = "okay";
 };
-
-&pcie2 {
-	status = "okay";
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 75b262e292cdd..9bfa333199823 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -18,34 +18,7 @@ aliases {
 	};
 };
 
-&pcie2 {
-	pci@0,0 {
-		reg = <0x0 0x0 0x0 0x0 0x0>;
-		ranges;
-		bus-range = <0 1>;
-		device_type = "pci";
-		#address-cells = <3>;
-		#size-cells = <2>;
-
-		dev@0,0 {
-			compatible = "pci1de4,1";
-			reg = <0x10000 0x0 0x0 0x0 0x0>;
-			ranges = <0x1 0x0 0x0 0x82010000 0x0 0x0 0x0 0x400000>;
-			interrupt-controller;
-			#interrupt-cells = <2>;
-			#address-cells = <3>;
-			#size-cells = <2>;
-
-			#include "rp1-common.dtsi"
-		};
-	};
-};
-
 &rp1_eth {
-	assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
-			  <&rp1_clocks RP1_CLK_ETH>;
-	assigned-clock-rates = <50000000>,
-			       <125000000>;
 	status = "okay";
 	phy-mode = "rgmii-id";
 	phy-handle = <&phy1>;
@@ -70,11 +43,6 @@ fan_pwm_default_state: fan-pwm-default-state {
 		bias-pull-down;
 	};
 
-	usb_vbus_default_state: usb-vbus-default-state {
-		function = "vbus1";
-		groups = "vbus1";
-	};
-
 	rp1_spi0_default_state: rp1-spi0-default-state {
 		function = "spi0";
 		groups = "spi0";
@@ -127,13 +95,3 @@ &rp1_pwm1 {
 	pinctrl-names = "default";
 	status = "okay";
 };
-
-&rp1_usb0 {
-	pinctrl-0 = <&usb_vbus_default_state>;
-	pinctrl-names = "default";
-	status = "okay";
-};
-
-&rp1_usb1 {
-	status = "okay";
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
index c8eda8ebd3280..016c357eb1514 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
@@ -93,6 +93,31 @@ &moplet {
 	status = "okay";
 };
 
+&pcie2 {
+	status = "okay";
+
+	pci@0,0 {
+		reg = <0x0 0x0 0x0 0x0 0x0>;
+		ranges;
+		bus-range = <0 1>;
+		device_type = "pci";
+		#address-cells = <3>;
+		#size-cells = <2>;
+
+		dev@0,0 {
+			compatible = "pci1de4,1";
+			reg = <0x10000 0x0 0x0 0x0 0x0>;
+			ranges = <0x1 0x0 0x0 0x82010000 0x0 0x0 0x0 0x400000>;
+			interrupt-controller;
+			#interrupt-cells = <2>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+
+			#include "rp1-common.dtsi"
+		};
+	};
+};
+
 &pixelvalve0 {
 	status = "okay";
 };
@@ -101,6 +126,23 @@ &pixelvalve1 {
 	status = "okay";
 };
 
+&rp1_gpio {
+	usb_vbus_default_state: usb-vbus-default-state {
+		function = "vbus1";
+		groups = "vbus1";
+	};
+};
+
+&rp1_usb0 {
+	pinctrl-0 = <&usb_vbus_default_state>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&rp1_usb1 {
+	status = "okay";
+};
+
 /*
  * The debug UART, i.e. the interface with the system console. On the
  * Raspberry Pi 5 it is on the 3-pin JST-SH 1.0mm connector labelled "UART".
diff --git a/arch/arm64/boot/dts/broadcom/rp1-common.dtsi b/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
index 980a5f3b231e5..a581b520370ea 100644
--- a/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
+++ b/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
@@ -254,6 +254,10 @@ rp1_eth: ethernet@40100000 {
 			 <&rp1_clocks RP1_CLK_ETH>,
 			 <&rp1_clocks RP1_CLK_ETH_TSU>;
 		clock-names = "pclk", "hclk", "tx_clk", "tsu_clk";
+		assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
+				  <&rp1_clocks RP1_CLK_ETH>;
+		assigned-clock-rates = <50000000>,
+				       <125000000>;
 		local-mac-address = [00 00 00 00 00 00];
 		status = "disabled";
 
-- 
2.56.1

