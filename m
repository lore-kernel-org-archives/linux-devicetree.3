Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987328;
	b=IMBlROPX58+UD7O11RFMW3YMntT3lLAoymGgj2q5LWOs3RnA9kl3/f8fCaml1+gbsp8K
	 LOpOsdkSg62q2zXSj8b0kwQDJKqDpmGK/9LtNKUHtEYGpUMFjyKNO4aTNpDiyd1+SUSWL
	 7BNxHlE8qqaTvrbZR9VNlWwlwtcxasWMGu6DHZXseBO2cFa4jnwnrsGrG4KD1GKO1nRyI
	 s3L9OW/yppCIseuOyyXJYpr9uoKDNjUinNHzZIpg6dPs3VBtVMeB08xwH6QJeVYwuQOQK
	 wH3IPpzVYFoAPWXM+E9+rUNkBUnAbV4SWflcS5ZTZWfnbURQM9MHKoDEFqtxYo8jG7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vruWj76fxPf3uixDH1kwQJfPQR+vTkwxOwPZcKLvAWQ=;
	b=tgnKJvTuDdmhMPjc0XOvqeQj/0g3tWT1W4AUJIIWgPOfDJsZJAa0nQ1Yi4BrhqBpAltB
	 lZ8SMUwkMG4/gCWiY8B5LuQQFhFoKnAKX9ED8tFgSb+9yUQx+h0vEyZkjEoupV5FvuAmF
	 xPxWzgY3QqvsjZk1fntV9Dd2R0dSjeZ046HeO5Y/vksNcxWWAiwUX9U4gcTZMPc6fx8ei
	 7DCxUm5ggL57RaMrfIPhzvN3ENx46fGpe+GbtXJyxfV/n8cxi1YQCsrfhtNGhK/QERasd
	 yktgsNGRgGES8jC3VVnulgrgpHtHoadr7yzoH0bU0KKprpJoAs8PuQ/REum7vjesGHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XzTmPW/k";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ACE606A335
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 21:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70ACE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzTmPW/k
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so80241005e9.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 13:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987326; x=1796592126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vruWj76fxPf3uixDH1kwQJfPQR+vTkwxOwPZcKLvAWQ=;
        b=XzTmPW/kceh+2Y8RuulqSpYmK3jyxum/j6cmw+4XtXudZjsNtjD2OegAsGm4jE8nCD
         w7pRIP29ZJQ6N8uQMhUrcmUTL6B+LQSpUs3oVo4TitQrv4fKApA7Jy8kvQvHkjRx91Py
         H/U03xTqjrWqrAb2Ptr2ztdO1qzdcvFeFlIcwUYl3ZQaArWUrz0p640pZamh0gfMWfza
         3B6V/08BIEoPKV5+5L92yr7El1HBMYxcwzoZWM6qwyQj5tv4q7TB4+Nv0HunlHbr0K+J
         ENDT0OUYh6RWU2KxJ2/mlggXB6qCgebIs+H3drJ0dcae2rwsm6pdqAxe37Pl2sejCeEA
         wneQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987326; x=1796592126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vruWj76fxPf3uixDH1kwQJfPQR+vTkwxOwPZcKLvAWQ=;
        b=WnisEU35ZN9YBFeDcgq20pwdejQko0KNLy08ktGZjN+/5+BkeVqS4IWa1Tn4bMeekV
         Jw2eh5IzCdaJ2kkkE36bZe1BPNzAOMV4y9KScbXsMBozWQkDVtOUOrW9LWXExEXMem2H
         FISMXNT4nhR+0rTUCuyD7we3mlq5XLQ7IsEk98RvPebqm7Ev7W/x17tXz+ARV2ElLeB8
         APRgurY7q5Yntlg5zl8PAsSonhQBtSl05WTjFTUUw9hmLKTyV9uwg3oobzt7rXGAwTbu
         xEy4SzGc7Y3/gFBKrnGQvecq6ZAg8K+RE7ed0E3NUS+yEiTfzwCwQ7PC1NXf2bXPWm+c
         E00Q==
X-Forwarded-Encrypted: i=1; AL+hErFM7Ppvr09AHqRJaD2ZEHjixBErhlx1COEdNZWlWNa6giziaRYG39mKulgbx6DjSL7P90TNVzIi3xKG@vger.kernel.org
X-Gm-Message-State: APuU4Z+NktIuOXTC/OX/fMu2PVhNQTEI0X0fdM1Qc3F7C+OLUT0xNhvc
	S56dXrp/sSfM3yF06NO08ObRVH3NXD49Cu7Ig6pzeqnPxHRfi2ZDWu5O
X-Gm-Gg: AZFdTZe9fmh37C3Kuvh07UzeaL3RJWZsE8eua5EKFaUzEMtxC7aeBIfZNYxaiZRIKRz
	ztkIBiJsXG0ZCMHUvDKoq218tZt7pcsLFbdRkZ1Mdg0oCQmHs/X/Mzw3gUlPE1LHm3TyE4KfCUy
	7iLsOW31PLNqgsiA47L38BfowZCRgz+rvbDDeXMIPTLLrOVTqwuY4HDLAKWM7aUPX4wYYEWo/eC
	gAal6SF5vBB1oQMRkYWRf+w4duESH6MeCHgl1BA7o3tV5OF3yMRHBmA4VDQtOa4wkTGxvz9b+cb
	PW4Tb6zQhFTqX1Ga0RcyRwBSKDggUD32pTi89C07hMxqbQ1grp/uPh2aP20BEHSKIfjIZ5Lu4Sw
	tjvlVUkttguR9nd+3XDqUXqeUSSomWM1T7YfjhG7emgtywkLvakcr34LPmrvnl8FBJ1Y2/Gcta6
	nVyzq0bqGxCQigtKX2chHQ3bPD4msWKqt/lWHmhq6Zs8K4fseLRCymB0SdBUCl/UxVX7CPxG/WR
	1GsE/rPIRCG2C9yZYTe7Pryr84xOGgqBnL165j/zkDhxbepH1yq6aM3UhEKQiaa/Wi1AlqA2ypx
	7glDafOSTD2iPdCV+MyDwkCeMT6QO7Jvg0OJlklwjdPdD1F4f4UgBEnGRVNMC87utcWA4lqmiJ9
	L+6tC2Q6GQBbQGR64R/QBB4syfr31yFsJ8A/7+DF5C0pKnJ1vDYOCuRF4tNGj/rj7rJVKhqkyf3
	8zA7wTFA==
X-Received: by 2002:a05:600c:3508:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bb88826921mr630172035e9.5.1795987325651;
        Sun, 29 Nov 2026 13:22:05 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm580735205e9.2.2026.11.29.13.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:22:05 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk@kernel.org,
	conor+dt@kernel.org,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	maddy@linux.ibm.com,
	sashiko-bot@kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Subject: [PATCH v11 2/2] powerpc: dts: fsl: Add support for WatchGuard Firebox T30
Date: Sun, 29 Nov 2026 16:21:48 -0500
Message-ID: <20261129212153.2663628-2-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129212153.2663628-1-lefteris.koutrakis@gmail.com>
References: <20261129212153.2663628-1-lefteris.koutrakis@gmail.com>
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

Add initial device tree support for the WatchGuard Firebox T30 board
and enable building firebox-t30.dtb under CONFIG_MPC85xx_RDB in
arch/powerpc/boot/dts/fsl/Makefile.

Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
---
Sorry for sending v11 so soon after v10. While testing v10 on the
board I noticed that the reset button was missing, and dtbs_check
complained about the name of the NOR flash node. I preferred to fix
both now rather than have v10 reviewed as is.

Changes in v11:
- Describe the reset button (GPIO 1, active low) with a gpio-keys
  node. Checked on the device by reading the GPIO while pressing it.
- Rename the NOR flash node from nor@0 to flash@0, as required by the
  mtd-physmap binding (fixes the dtbs_check node name warning).
- No changes to patch 1/2.

Changes in v10:
- The LED on GPIO 4 is the front-panel "Mode" LED, which shows the WAN
  connection state. There is no USB LED on this board, so use
  LED_FUNCTION_WAN_ONLINE instead of LED_FUNCTION_USB.
- Collect Acked-by from Krzysztof on patch 1/2.

 arch/powerpc/boot/dts/fsl/Makefile        |   1 +
 arch/powerpc/boot/dts/fsl/firebox-t30.dts | 396 ++++++++++++++++++++++
 2 files changed, 397 insertions(+)
 create mode 100644 arch/powerpc/boot/dts/fsl/firebox-t30.dts

diff --git a/arch/powerpc/boot/dts/fsl/Makefile b/arch/powerpc/boot/dts/fsl/Makefile
index d2cc8e1f007e..8b5d0ac0ebad 100644
--- a/arch/powerpc/boot/dts/fsl/Makefile
+++ b/arch/powerpc/boot/dts/fsl/Makefile
@@ -44,3 +44,4 @@ dtb-$(CONFIG_GEF_SBC310) += gef_sbc310.dtb
 dtb-$(CONFIG_GEF_SBC610) += gef_sbc610.dtb
 dtb-$(CONFIG_GEF_PPC9A) += gef_ppc9a.dtb
 dtb-$(CONFIG_MVME7100) += mvme7100.dtb
+dtb-$(CONFIG_MPC85xx_RDB) += firebox-t30.dtb
diff --git a/arch/powerpc/boot/dts/fsl/firebox-t30.dts b/arch/powerpc/boot/dts/fsl/firebox-t30.dts
new file mode 100644
index 000000000000..f5d75e81819a
--- /dev/null
+++ b/arch/powerpc/boot/dts/fsl/firebox-t30.dts
@@ -0,0 +1,396 @@
+// SPDX-License-Identifier: GPL-2.0-or-later OR MIT
+/*
+ * Device Tree for WatchGuard Firebox T30
+ * Author: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/leds/common.h>
+
+/include/ "p1020si-pre.dtsi"
+
+/ {
+	model = "Watchguard Firebox T30";
+	compatible = "watchguard,firebox-t30", "fsl,P1020RDB";
+
+	memory {
+		device_type = "memory";
+	};
+
+	cpus {
+		/delete-node/ PowerPC,P1020@1;
+	};
+
+	lbc: localbus@ffe05000 {
+		reg = <0 0xffe05000 0 0x1000>;
+		ranges = <0x0 0x0 0x0 0xefc00000 0x400000>;
+
+		flash@0 {
+			compatible = "cfi-flash";
+			reg = <0x0 0x0 0x400000>;
+			bank-width = <2>;
+			device-width = <1>;
+
+			partitions {
+				compatible = "fixed-partitions";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				partition@0 {
+					reg = <0x0 0x20000>;
+					label = "nor-cfg0";
+
+					nvmem-layout {
+						compatible = "fixed-layout";
+						#address-cells = <1>;
+						#size-cells = <1>;
+
+						macaddr_nor_cfg0_1830: mac-address@1830 {
+							compatible = "mac-base";
+							reg = <0x1830 0x11>;
+							#nvmem-cell-cells = <1>;
+						};
+
+						macaddr_nor_cfg0_1844: mac-address@1844 {
+							compatible = "mac-base";
+							reg = <0x1844 0x11>;
+							#nvmem-cell-cells = <1>;
+						};
+
+						macaddr_nor_cfg0_1858: mac-address@1858 {
+							compatible = "mac-base";
+							reg = <0x1858 0x11>;
+							#nvmem-cell-cells = <1>;
+						};
+
+						macaddr_nor_cfg0_186c: mac-address@186c {
+							compatible = "mac-base";
+							reg = <0x186c 0x11>;
+							#nvmem-cell-cells = <1>;
+						};
+
+						macaddr_nor_cfg0_1880: mac-address@1880 {
+							compatible = "mac-base";
+							reg = <0x1880 0x11>;
+							#nvmem-cell-cells = <1>;
+						};
+
+						macaddr_nor_cfg0_1894: mac-address@1894 {
+							compatible = "mac-base";
+							reg = <0x1894 0x11>;
+							#nvmem-cell-cells = <1>;
+						};
+					};
+				};
+
+				partition@20000 {
+					reg = <0x20000 0x10000>;
+					label = "nor-cfg1";
+				};
+
+				partition@30000 {
+					reg = <0x30000 0x20000>;
+					label = "nor-mfg";
+				};
+
+				partition@50000 {
+					reg = <0x50000 0xc0000>;
+					label = "nor-bootopt";
+				};
+
+				partition@110000 {
+					reg = <0x110000 0xc0000>;
+					label = "nor-extra1";
+				};
+
+				partition@1d0000 {
+					reg = <0x1d0000 0xc0000>;
+					label = "nor-extra2";
+				};
+
+				partition@290000 {
+					reg = <0x290000 0xe0000>;
+					label = "nor-backup";
+				};
+
+				partition@370000 {
+					reg = <0x370000 0x10000>;
+					label = "nor-ubootenv";
+				};
+
+				partition@380000 {
+					reg = <0x380000 0x80000>;
+					label = "nor-uboot";
+				};
+			};
+		};
+	};
+
+	soc: soc@ffe00000 {
+		ranges = <0x0 0x0 0xffe00000 0x100000>;
+
+		gpio0: gpio-controller@fc00 {
+			#gpio-cells = <2>;
+			compatible = "fsl,pq3-gpio";
+			reg = <0xfc00 0x100>;
+			interrupts = <47 0x2 0 0>;
+			gpio-controller;
+		};
+
+		i2c@3000 {
+			rtc@30 {
+				compatible = "sii,s35390a";
+				reg = <0x30>;
+			};
+		};
+
+		i2c@3100 {
+			tpm@29 {
+				compatible = "atmel,at97sc3204t";
+				reg = <0x29>;
+			};
+		};
+
+		spi0: spi@7000 {
+			flash@0 {
+				compatible = "everspin,mr25h256", "jedec,spi-nor";
+				reg = <0>;
+				spi-max-frequency = <40000000>;
+				m25p,fast-read;
+
+				partitions {
+					compatible = "fixed-partitions";
+					#address-cells = <1>;
+					#size-cells = <1>;
+
+					partition@0 {
+						reg = <0x0 0x8000>;
+						label = "spi_mtd_0";
+					};
+				};
+			};
+
+			slic@1 {
+				compatible = "zarlink,le88266";
+				reg = <1>;
+				spi-max-frequency = <500000>;
+			};
+		};
+
+		usb@22000 {
+			phy_type = "ulpi";
+			dr_mode = "host";
+		};
+
+		mdio@24000 {
+			switch0: switch@10 {
+				compatible = "marvell,mv88e6085";
+				reg = <0x10>;
+
+				mdio {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					switch0phy0: ethernet-phy@0 {
+						reg = <0>;
+					};
+
+					switch0phy1: ethernet-phy@1 {
+						reg = <1>;
+					};
+
+					switch0phy2: ethernet-phy@2 {
+						reg = <2>;
+					};
+
+					switch0phy3: ethernet-phy@3 {
+						reg = <3>;
+					};
+
+					switch0phy4: ethernet-phy@4 {
+						reg = <4>;
+					};
+				};
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+						label = "wan";
+						phy-handle = <&switch0phy0>;
+						nvmem-cells = <&macaddr_nor_cfg0_1830 0>;
+						nvmem-cell-names = "mac-address";
+					};
+
+					port@1 {
+						reg = <1>;
+						label = "lan1";
+						phy-handle = <&switch0phy1>;
+						nvmem-cells = <&macaddr_nor_cfg0_1844 0>;
+						nvmem-cell-names = "mac-address";
+					};
+
+					port@2 {
+						reg = <2>;
+						label = "lan2";
+						phy-handle = <&switch0phy2>;
+						nvmem-cells = <&macaddr_nor_cfg0_1858 0>;
+						nvmem-cell-names = "mac-address";
+					};
+
+					port@3 {
+						reg = <3>;
+						label = "lan3";
+						phy-handle = <&switch0phy3>;
+						nvmem-cells = <&macaddr_nor_cfg0_186c 0>;
+						nvmem-cell-names = "mac-address";
+					};
+
+					port@4 {
+						reg = <4>;
+						label = "lan4";
+						phy-handle = <&switch0phy4>;
+						nvmem-cells = <&macaddr_nor_cfg0_1880 0>;
+						nvmem-cell-names = "mac-address";
+					};
+
+					port@6 {
+						reg = <6>;
+						label = "cpu";
+						ethernet = <&enet0>;
+						phy-mode = "rgmii-id";
+
+						fixed-link {
+							speed = <1000>;
+							full-duplex;
+						};
+					};
+				};
+			};
+		};
+
+		mdio@25000 {
+			status = "disabled";
+		};
+
+		mdio@26000 {
+			status = "disabled";
+		};
+
+		enet0: ethernet@b0000 {
+			phy-connection-type = "rgmii-id";
+			nvmem-cells = <&macaddr_nor_cfg0_1830 0>;
+			nvmem-cell-names = "mac-address";
+
+			fixed-link {
+				speed = <1000>;
+				full-duplex;
+			};
+		};
+
+		enet1: ethernet@b1000 {
+			status = "disabled";
+		};
+
+		enet2: ethernet@b2000 {
+			status = "disabled";
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		button-reset {
+			label = "Reset";
+			gpios = <&gpio0 1 GPIO_ACTIVE_LOW>;
+			linux,code = <KEY_RESTART>;
+		};
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led0: led-0 {
+			gpios = <&gpio0 2 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_ORANGE>;
+			function = LED_FUNCTION_STATUS;
+		};
+
+		led1: led-1 {
+			gpios = <&gpio0 3 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_STATUS;
+		};
+
+		led2: led-2 {
+			gpios = <&gpio0 4 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_WAN_ONLINE;
+		};
+
+		led3: led-3 {
+			gpios = <&gpio0 5 GPIO_ACTIVE_HIGH>;
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_WLAN_5GHZ;
+			default-state = "keep";
+		};
+
+		led4: led-4 {
+			gpios = <&gpio0 6 GPIO_ACTIVE_HIGH>;
+			color = <LED_COLOR_ID_ORANGE>;
+			function = LED_FUNCTION_WLAN_2GHZ;
+			default-state = "keep";
+		};
+
+		led5: led-5 {
+			gpios = <&gpio0 7 GPIO_ACTIVE_LOW>;
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_POWER;
+			default-state = "on";
+		};
+	};
+
+	pci0: pcie@ffe09000 {
+		reg = <0 0xffe09000 0 0x1000>;
+		ranges = <0x2000000 0x0 0xa0000000 0 0xa0000000 0x0 0x20000000
+			  0x1000000 0x0 0x00000000 0 0xffc10000 0x0 0x10000>;
+		status = "disabled";
+
+		pcie@0 {
+			ranges = <0x2000000 0x0 0xa0000000
+				  0x2000000 0x0 0xa0000000
+				  0x0 0x20000000
+
+				  0x1000000 0x0 0x0
+				  0x1000000 0x0 0x0
+				  0x0 0x100000>;
+		};
+	};
+
+	pci1: pcie@ffe0a000 {
+		reg = <0 0xffe0a000 0 0x1000>;
+		ranges = <0x2000000 0x0 0x80000000 0 0x80000000 0x0 0x20000000
+			  0x1000000 0x0 0x00000000 0 0xffc00000 0x0 0x10000>;
+
+		pcie@0 {
+			ranges = <0x2000000 0x0 0x80000000
+				  0x2000000 0x0 0x80000000
+				  0x0 0x20000000
+
+				  0x1000000 0x0 0x0
+				  0x1000000 0x0 0x0
+				  0x0 0x100000>;
+
+			ath10k: wifi@0,0 {
+				reg = <0x0000 0 0 0 0>;
+				nvmem-cells = <&macaddr_nor_cfg0_1894 0>;
+				nvmem-cell-names = "mac-address";
+			};
+		};
+	};
+};
+
+/include/ "p1020si-post.dtsi"
-- 
2.53.0

