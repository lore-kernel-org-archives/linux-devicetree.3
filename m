Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205612;
	b=BKTxeBAnaMk5F/BOSXQbW/ydW3zPl33nV2V00lwB4k9r/blga1kjLdgj8f/glAaK7c9v
	 e7fxX2TiItQ22kCgBnPHXJf1ifcWgaG7CfC7YdsIkSIFBeOsvu5PQzFN4LqmrQVJIlk4w
	 j93TVuKDSOnQ53HVh+YiVrzNjHn7ksdw1JQ0hWSoYL/gjDlpgwy4L8p3CFpddkx0idR/K
	 ckdNWwz82578epec6OKmvdz1CtOls0sfUyUmkzJWQyIuSKsWaUYuv4pDldIk6tpPgYQbm
	 e0PBU7kzqNwCzUvoLwFX66mQbYtwcbCZUhL9PWgT31FnTkswHsShB3bh+oAGdV2EIhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=;
	b=bIK/FOB+EjmwWuNQDZ50yrTIkJO5DtJdsMHPUYjJYpTr3gzzMZ9IjathTDrcv5vRqsca
	 ciush3VqAb2w7UxeMULWTQkNc5h05TY6pCvHPKBwBq5EmLFfTm+HIp6lDBSTTDuyWJxMC
	 ud9j5thfzu9VRHRXTLS9JxQptZrDVtv1gjWUf9S/bd1ivpEv2cL6IN3XIyfPyDlYKPrCd
	 Dw28hVByc5dCiW3DdXbVKBEGCD7TCOyby6qXKHsqVlxltmrSZcWastPl2XAMTabkR8Iai
	 Ix6fMIehd32lR+RPbj3QSyS4OkAQFyevqFXQh9yPKZcBUwWu0GsnM6XYydRQMR5VRTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVmEMaOI;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D6A606A684
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D6A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVmEMaOI
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1733817866b.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205610; x=1796810410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=;
        b=ZVmEMaOI89gY4302ankhcTw4Mg6WebNjNex0JHy177VWauGv5YZsbk8WZyyuwnfcxg
         ceIKgSB0wga+SgV4d5z2Vaa4wseTmc5G7GEOe2hDwhzxeTAZNEg1nIFhqYOAxjW/15so
         +ruBgz7DTJAQY+PsKpmIScn4Z/VpKnF3oLyz03limtS4Ij3x0BqwP7jGivZUDSOoSMTC
         yta+1UNrinMifzXHESFu0G5VBDCNdnl5/RtF8dBoKrL2igKlsjDgaT0BU18jkCULq4SL
         blUaDwPyDqe2IO4V6rV5EqEpU/jH7MSfQzD1swtCSjwei2o4qJ2uavTRIgfWFhbNuzKn
         1FxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205610; x=1796810410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=;
        b=wqzmHOCvJCilmGp49FH6HscNE1fTjtf37e+lhJgjulA84i7e87zkqnk1aCenOp3d4q
         QgEuUMVzxEALjw/fgVXrPIKlzM0dqeORGIRdmNgrzNEcgWhnzYf0Jfnao9obZ2ajHKr9
         XqSHCYu4M9PPPfEJvBAQKQRYPE6Z6SPkahQvjLuw5yIieA1juZMwMe9m5Sh5bRTQQDSV
         /6xZ1dZ3uzTB6qe6zrM8rcOjxy7w5uujbTGR6kzGPe4hUP9KAaFIcvRBZwdhch6QEEfP
         Z2AI13od3dihj8fvMGRuFckKQJErqFP/MHSE+innRxIHs4i2WQX6pdKmbxw3rQWw/YS1
         arIw==
X-Forwarded-Encrypted: i=1; AL+hErFjxz+WBnZxMLuvFOpeNGd65xWi19dcu1GGyfpis3urXtrHjpMrhsm+pAWEc3qKvfTtJh2fVmKGwaM9@vger.kernel.org
X-Gm-Message-State: APuU4Z9F58zYoS6KTELLLN5GnmzFfnsLbVKXUDf2S9I90CUlamSmMRmW
	NSGyFy/fwGC1ihJGqWq78ni5rHw7CpdNMrZhQfMkPUMRp+0gStYBv4hh
X-Gm-Gg: AZFdTZctQ/SxIQLSrqtHKN51bzrtlvpwKiDJ7oOHfvmDKr+nFqGKjFmfJP4LHxhkoJ8
	KG1OEYR8mI/Ht3uTmznnPamWIqujG8tY9wCbzcSZEhvUcN4bmCqupDLYUzbS0kVKLFHbOwkk0n/
	L8DD1Rt7pmaGymO39gEdCofwzUI/bEPyTut0f4Y0RGXIYDfzSP5MErEqa+GyUF8u8/MKZxoTz5b
	8YAi/3/Oqyy7p08kEFmLignzwDWXD6O365aWIdVCxg+L9wshIZlclt6WjauBs9pAy9lSU8Gn8Lz
	adPbY1dkO4EOwB+xCLDHmAUHa4aWjJoOiAjl9wRaG7+drTN4pl08sFLxcSPRY/jx0S09MHUpu7B
	EyTTm9vskN0RrvHN2nk3I3X3XIUEUUpjhOKDjnNU5mVWHVMOF1P2WA/Bex53wDEfS5gf4fBsrbj
	47Z24o+U3M1dYHAep7FHb1eB2ABpkvSAjcEAaSRWDiYLImYLdsQYz0QBkLurnJ2wyB/MWfYxPkt
	EqKVJS7b58EDgZ1IjYx3h/s/ScW3LUOcsA65smTJN7MTqZfRKkdpptgxZYvwds2P15SyMZyisp1
	UHrIul2pPNsxTqtEsBnSGWriWd0qa6WHrb7kdnPl
X-Received: by 2002:a17:906:3b04:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c513ab47f35mr2478920066b.35.1796205610104;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1313240866b.62.2026.12.02.02.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1
Date: Wed,  2 Dec 2026 11:00:06 +0100
Message-ID: <20261202100006.157858-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202100006.157858-1-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com>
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

The TP-Link Archer AX6000 v1 is a router based on the BCM4908, with 1 GiB
of RAM and 128 MiB of NAND. Describe its buttons, its USB ports, the four
LAN sockets on the SoC's switch, and the bootloader and firmware
partitions of its NAND.

The case numbers these LAN sockets in the opposite order to the switch
ports: socket 1 is port 3.

Port 7 of the switch is left out: the crossbar can connect it to the
SerDes, which leads to the 2.5G WAN PHY, or to the RGMII pins of the
BCM53134S, and bcm_sf2 cannot route the SerDes yet.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax6000-v1.dts       | 113 ++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts

diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
index 9a8461d91c8c..2fe00776b59f 100644
--- a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
@@ -5,6 +5,7 @@ dtb-$(CONFIG_ARCH_BCMBCA) += \
 				bcm4906-zyxel-ex3510b.dtb \
 				bcm4908-asus-gt-ac5300.dtb \
 				bcm4908-netgear-raxe500.dtb \
+				bcm4908-tplink-archer-ax6000-v1.dtb \
 				bcm94908.dtb \
 				bcm4912-asus-gt-ax6000.dtb \
 				bcm94912.dtb \
diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts
new file mode 100644
index 000000000000..145e52e05ee4
--- /dev/null
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0-or-later OR MIT
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+
+#include "bcm4908.dtsi"
+
+/ {
+	compatible = "tplink,archer-ax6000-v1", "brcm,bcm4908", "brcm,bcmbca";
+	model = "TP-Link Archer AX6000 v1";
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00 0x00 0x00 0x40000000>;
+	};
+
+	gpio-keys-polled {
+		compatible = "gpio-keys-polled";
+		poll-interval = <100>;
+
+		key-led {
+			label = "LED";
+			linux,code = <KEY_LIGHTS_TOGGLE>;
+			gpios = <&gpio0 22 GPIO_ACTIVE_LOW>;
+		};
+
+		key-wps {
+			label = "WPS";
+			linux,code = <KEY_WPS_BUTTON>;
+			gpios = <&gpio0 23 GPIO_ACTIVE_LOW>;
+		};
+
+		key-restart {
+			label = "Reset";
+			linux,code = <KEY_RESTART>;
+			gpios = <&gpio0 26 GPIO_ACTIVE_LOW>;
+		};
+
+		key-wifi {
+			label = "WiFi";
+			linux,code = <KEY_RFKILL>;
+			gpios = <&gpio0 30 GPIO_ACTIVE_LOW>;
+		};
+	};
+};
+
+&usb_phy {
+	brcm,ioc = <1>;
+	brcm,ipp = <1>;
+	status = "okay";
+};
+
+&ehci {
+	status = "okay";
+};
+
+&ohci {
+	status = "okay";
+};
+
+&xhci {
+	status = "okay";
+};
+
+&ports {
+	port@0 {
+		label = "lan4";
+	};
+
+	port@1 {
+		label = "lan3";
+	};
+
+	port@2 {
+		label = "lan2";
+	};
+
+	port@3 {
+		label = "lan1";
+	};
+};
+
+&nand_controller {
+	status = "okay";
+};
+
+&nandcs {
+	nand-ecc-strength = <4>;
+	nand-ecc-step-size = <512>;
+	nand-on-flash-bbt;
+
+	partitions {
+		compatible = "brcm,bcm4908-partitions";
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		partition@0 {
+			label = "cferom";
+			reg = <0x0 0x100000>;
+			read-only;
+		};
+
+		partition@100000 {
+			compatible = "brcm,bcm4908-firmware";
+			reg = <0x100000 0x3900000>;
+		};
+
+		partition@3a00000 {
+			compatible = "brcm,bcm4908-firmware";
+			reg = <0x3a00000 0x3900000>;
+		};
+	};
+};
-- 
2.56.1

