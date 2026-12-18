Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608548;
	b=5r9GKu0wSn7nmngawT+BU9kT5s/n8glsvAOLgJ1fGM6PYwbvhR81Wad9lJFueUkdzqS6
	 FTa2eZTjiWgAP4ngvmrPVmCSkWRW6jmWOxzg8z4jjV9PtRr9APrKJmgTs7eu1ZHa+1fdO
	 /0bQ+pWYaRiZeYi+YPmEIxDmNh1o3IeSLRgzFe0iSoOPQclVkAi1FOa+QoQ/f1mfCuDXW
	 9Cp+5vS39e+0O2IYyFHVhfB5JIc+T1Ti/6GSI7gmi1JWQk3ZPkaMVwUbRWZvQh0vbzDd3
	 MpnLLjs/MYOC/hUgQf6DoQ3nf61LygW3aoOx4a5Q2P1ldTKS9C8koaTTbE6S+iCHbdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HiZnn+//AXAxUoJQQPsf4xnswcFFqFhw1lyM81fkPu4=;
	b=a0rKnmivu4ILC8VbAl0nD4WIcmSRnjMANZdKQxi4Y1kSUVJUJHfC33BJo1dH2Fn/jlab
	 Z8WeVDk4xsD7hcv/PiDV5prpInqhIFfuxFXWm+BAmpKM80N1xNcjkAlCNCoQkCGPnejGZ
	 Wl6BzvJsOPL6LBFxE3Ut1sGzq1zhen334DIEtumcLSK1C65OXKm+2ijLV/CquvSWclMNP
	 DNi/FKNUfO8QyH1LoAsaI9e9VK3idBd9I87S+rYIJRxGYGsxHSNTe2mDzwvehgraSeybY
	 GWX4hQnwSYj4VjA5hDURRvILxdJHQSK/dBzxdhkL2acz5kg6x2f+OtoIMBh0+T5FVAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6ViDB4p;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F64F606A33C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F64F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6ViDB4p
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ca0025c1so365304966b.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608546; x=1798213346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiZnn+//AXAxUoJQQPsf4xnswcFFqFhw1lyM81fkPu4=;
        b=A6ViDB4pvZCFhWt+DOUKbkASB8s4XErde7E8/MEUqP+hTIL3Q3Hxp7l/vD5u5XEWeQ
         i4hTB6qYQjtsSuLxLlOHDbArZBvw3kwFURXehEe5zYoR2Ir2KYEi4CY2CkS+UznqDHGc
         ZQYghQiX5lO8Zbv4Keq0ks8ELgcvsMrsO1DduGjh51yxZvU8zNeCEy9YLDHZAgrPImL0
         DfdEEj9MorKo6tYbFOQgX5ZgKxCJ0QH4+nYSXDEBCECTtIfQAolVOkeABhPy10j2eyTx
         J0QS2qCauom+T/7rJmWPUODLcUbMc1I5vwdGIVl76b8VzDttooam1Ax/Y04O60cnpJiS
         ns8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608546; x=1798213346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HiZnn+//AXAxUoJQQPsf4xnswcFFqFhw1lyM81fkPu4=;
        b=YZDpQOf2DIXUOTVvjeZnZFpaJlpJRXc3GhY5rAJsCWnuxZtZBiSx4Lk3V6YhMR2tQF
         sVAutIICQiyyoViAVLibYjia5JyIiy4Q3g9W4/KMWURPU/kWhTBI27Sd2JHzW/GFT8gj
         grt3hzHREo8p0MLSMwW0mPiGyP7DoJ8zwj73yOniTQkYX7dWniqtbS5+fLP3hJIhSx/e
         YAogbjJ3YT9we979x7L1ary1AsqGqc0a+6FOJJni8WIYJAwhJzH+O+Jnre8PlbMgDASL
         U86kvBK1y2rmCMXt8JQbdqK54tE1qQD82qJRYfO3XyGljodC6YiCVNMEWU04JsuhjhL+
         i3vQ==
X-Forwarded-Encrypted: i=1; AL+hErHUvyL6UVg+y7d1K50NTYKnw7Ju1yE7HCbkAlvsc7GdonLbQ+4G1DEB17haPqH+/HguFqQZh6wF0E6b@vger.kernel.org
X-Gm-Message-State: AB4q+uHIKMcFldHXiqvq+VsEl1EOGHZvlKIYq5VT01uQ4+kDHmTjcBHb
	9StO2L2iJfeekEkO3WZmgACOhz6ChJgtp3b73jHq4d2mrq7EMnFCHK3j1mxkyhzemfk=
X-Gm-Gg: AZFdTZedavT8i3zQlb4dd0JlUV1tS7wmaScG1m08dwoEJbrtzqArrtnQTyzIEoa6FdL
	8nG3qvFxd0exynpLTkKGBgnLt5z0/QxezIkcJIVnSkzodOSYStm/6x2HLZ1YGT7Ui/EI8XT9Iy9
	a2LVaGtH8x8ydBsrwMjjZH1Pp9PbaBcncSam8cb6ak7TPoh/azZhjC3DCgIYS0ur0fvjyMVSwas
	zM9LagdV0h5t8OfEAR8+8HVttO3ZAwh3n6MXmm6UKHHjOlGeyxSvmabExKwEWib8XEH7HZRvHaN
	TnXt6cs9nkxLq4OTGQNUpwvw7ihHQcRqd1GiwgpMYlL3z9WykmeZP2H1wuDfb+T5MHHrKAthMjF
	ffYw1YD7pxtpkInxWnTfx4H06EZ12NhABUHNk05HZnr1sciPoE/P+YLvEq1O815/tJqEkaJX3Ws
	Txx0pUXUVbocC0y+RJI+LzeS3ZBPjgEIPUo9OiNeKtRKhqam4oOb719bspGAVg65RqEIZz0MW51
	YdA11Fb9mCTBAjWHZF9O5G17B51Y7swZPPXQEy7xm8qoIe585pM5zxgt41PjHXwe2wa0utyTz3B
	jPSPPpEvhTEXkc3C3+8fbSud958+HS2Xjq3CcWoMYhghUJP0akmPu8HxYqAqFH3C1U7gUDX+xJI
	C
X-Received: by 2002:a17:907:8e88:b0:c55:5eb6:7ee8 with SMTP id a640c23a62f3a-c56a37692fbmr468749566b.42.1797608545699;
        Fri, 18 Dec 2026 07:42:25 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm47778066b.32.2026.12.18.07.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:25 -0800 (PST)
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
Subject: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX11000 v1
Date: Fri, 18 Dec 2026 16:42:17 +0100
Message-ID: <20261218154217.559880-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218154217.559880-1-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com>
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

The TP-Link Archer AX11000 v1 is a router based on the BCM4908, with 1 GiB
of RAM and 512 MiB of NAND. Describe its buttons, its USB ports, the four
LAN sockets on the SoC's switch, and the bootloader and firmware
partitions of its NAND.

As on the Archer AX6000 v1, the case numbers these LAN sockets in the
opposite order to the switch ports: socket 1 is port 3.

Port 7 of the switch is left out for the same reason as on the
AX6000 v1: the crossbar can connect it to the SerDes, which leads to the
2.5G WAN PHY, or to the RGMII pins of the BCM53134, and bcm_sf2 cannot
route the SerDes yet.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax11000-v1.dts      | 113 ++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts

diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
index 2fe00776b59f..44baa7023e97 100644
--- a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
@@ -5,6 +5,7 @@ dtb-$(CONFIG_ARCH_BCMBCA) += \
 				bcm4906-zyxel-ex3510b.dtb \
 				bcm4908-asus-gt-ac5300.dtb \
 				bcm4908-netgear-raxe500.dtb \
+				bcm4908-tplink-archer-ax11000-v1.dtb \
 				bcm4908-tplink-archer-ax6000-v1.dtb \
 				bcm94908.dtb \
 				bcm4912-asus-gt-ax6000.dtb \
diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts
new file mode 100644
index 000000000000..98d51737f918
--- /dev/null
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0-or-later OR MIT
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+
+#include "bcm4908.dtsi"
+
+/ {
+	compatible = "tplink,archer-ax11000-v1", "brcm,bcm4908", "brcm,bcmbca";
+	model = "TP-Link Archer AX11000 v1";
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
+			reg = <0x100000 0xf900000>;
+		};
+
+		partition@fa00000 {
+			compatible = "brcm,bcm4908-firmware";
+			reg = <0xfa00000 0xf900000>;
+		};
+	};
+};
-- 
2.56.1

