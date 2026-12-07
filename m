Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667975;
	b=nH7ZvomN8dpUZuKiele1ItFM9eUsa5nm8iROYF1ee7ZBBiudMa3Tt19vI3mB/t9VwQF/
	 2+7QXTqW4oCi1s0CiCdj6I+JtXkqY5/PnbMhnNPmuvCqwNh+JQCRTxfKq/500pSSrehrV
	 Ao2q1MrTB+BwR25j3QQsdCAkL2BnG5xA2K18jcLSTDZETV/oxpTQsAsTewprpweHbZyaS
	 JHXhTccAHyJMPspIh9L4RhFzbJgKmlKC1pkBoe5KgIzIPMQfJV4eSoFNqc2e4meYC0xur
	 k+m6qWIWsXYWqX2zdn1onHBEH93ih4SYLl/E9O2E6+XymeYpTKdaeaViLSkAnz3BcCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YjwRcqcxuqzeAtdV3975/2Z3FBsV4ygkXP+S2Xp6owM=;
	b=eLX+kNgxNIY7jGpJ6G5jNV9MKjgzhoMJg5i4lhF6wNkXUKXqmab77J0FDpKSxiHZDX/k
	 DY456GeHdH0tgIB9HllllSlzjwQrViiDVBcXGQb4IULZ3WFsPxh5I8eBlWJ1QUfI6bK7J
	 Kiby1C+upbrBWRx72i6/PdxPDnjy1a0adiN4/MdWXurkVxLEpo6kgfnLzUlSwNVjOPBjD
	 kcKTYPmkQHVAI4serQgRhPp6RbymV6bkI0hpZxB2kZOXSuqWvm1gupFko9d1wFUNVhBSJ
	 uw28r+VCgYyNxWL5rINwLQcuQ3aj5cj1mKI92YB52Bzp7tDdNSfyS5lk+KiBdJF9e6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3XbAyFy;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86A560A262E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86A560A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3XbAyFy
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so24103f8f.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667972; x=1797272772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjwRcqcxuqzeAtdV3975/2Z3FBsV4ygkXP+S2Xp6owM=;
        b=A3XbAyFyZGLiJyxreC6ut5d6eZsg2a7qmOeMlFF+05dLHwJzpKkocGxNHvHYEftLrs
         9CXeHV2GZuA0USMjxNYh871HRzZMEbh0xz7VonsqSwNI+BKSQnthp//v6h2LoY4FPX+U
         ta3eD0pPUl4nx067FsGX3HqoG2VmhoeEOscyhaS+Jilk5SrpWPd7Rz7FC34OVR7ja1dF
         KZBnBnMywmVJTpZmvYXI4Yu5jt41ItShvC5mxMCxZaseB7zBWti/yUhE866sqYm3k666
         F3L/VbU31TLiT0gN5wofKhA4RDlMwykj+X2KI9UXJirtIZhtjya55yWBh7tWVesG0sDp
         Y10Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667972; x=1797272772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YjwRcqcxuqzeAtdV3975/2Z3FBsV4ygkXP+S2Xp6owM=;
        b=e7XO6X2nRUCUk44kDB6ZVw6sMNvXjaVYM9EbEpBw7JwadRav/KHmtYhNb4zGyKrTMC
         rUtevK2/bwGQGZ0dOfbi0uK63MkGRrCx7yzMLRaFf3jfKoC7tt+Bi/FC9+nxuJxajgt8
         yzoskHLJaiSuiyLmQTeiJpA41SIjxpz8ePmNw2lAo0curkWTJ45QvIsT5x5y6cOs8/wX
         XV3oXbGTRRjhQsNaIEMUl+si4EVYGlunoWjuJ6h+TaQ0n/Ee32n/o+oUgRLltikcQ0DZ
         mO9wjPVTEjZrGQW49vKbUA5FjAtNVVmUGKtrqg4o/ehnHKQGZRJFOAhLShOiteAk8QVG
         P+Yw==
X-Forwarded-Encrypted: i=1; AL+hErHYM8kW1Zh59zgDr47BbAx1iNuwrvxXh5ZUlblwzvQp2niwnTleHlVcqmNioTozcWo8VniF9lJwEiI3@vger.kernel.org
X-Gm-Message-State: AB4q+uEMw6bFrmOl6JflaKoSNx6BZkUaOQo0MPLFwerhLwMW4/pXZBbP
	ULFsVFZ81vTnk+JRirCUCoOwXCh4b9tw0Cw7WULyOfDSji3xWOz9lbCb
X-Gm-Gg: AZFdTZd/Mi9YVkF1yk34RtFQ1iukusSn3yzZ5nBW2NFqIDnLYUTkile9o0/62QBIkhe
	OMGV++J3bci6tZ+FuSmhWmJrP8Y8XeTnqa1pmjmWA4cvfx3y9jC3obgdk1SCy86ibqzozQj7NEy
	GzA8LrzFGZkfHXNOUyyaSogyB7nNsuG59WDNXxInzSVz/tfBse4EwE4GzxZdLSU5/nn0NF4Fe5y
	UYolml6gQEGGfnRvOShnSTbzXj+Ntu5VBjub+zGHyKxP4cpK11q434gv0PP2iTCIlebX9nkLHye
	6zCTDM60vtQf93uAyx0IE3t+OiDqcrHEHpmKmaPUfGqsJr6L7zNKDzxTgHNxF+h5uC8yyX/xBpn
	jA3YvmtTf5HY8JhJ9EuAwwzX16C50X8Tmg1uvBrf5BzAqbGBelVu4fbVqt+PC1MHoK4BD6vlKmr
	us+ajVYx+inqEwr9L+IQSKbhaArRLYuM3b+88ljQgxWz2bb0ONaJ3n12fb+PT+alEkvMOGybsxd
	0YRk+rG5qP36vohq0AiYRGxz32qg2nJDVTfjHOLGIPAQ4B73GVkJ9hjAb0owShEh+HHHK2fFYKf
	GrtUYZzuMLw3JKPrBwY3LMsQ1RWFgag3WOGVDD5sB6rnrWnQP21od/TPqCigvy2AzzE5US/BQAG
	wl2hQdXt+GOp4nAOKJSRRs/3/joPLUS1CRfJTCg7EWEMTM30ivqnwApc=
X-Received: by 2002:a05:6000:2c13:b0:499:978:251a with SMTP id ffacd0b85a97d-4d1ebca05c4mr21169602f8f.54.1796667972105;
        Mon, 07 Dec 2026 10:26:12 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:11 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: [PATCH v6 07/13] ARM: dts: imx6ull: Extend Variscite support and add a DART-6UL board
Date: Mon,  7 Dec 2026 19:25:50 +0100
Message-ID: <5458b5451db33f14f6e790a216bddc974af6a9bb.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Set up the i.MX6ULL module and carrier SNVS pins under iomuxc_snvs
and supply the ADC reference on VAR-SOM. Reuse the DART carrier
description with the ULL pad wiring.

Register the eMMC VAR-6ULCustomBoard with microSD and WM8904 as
the first board using the DART module on this SoC.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Split out the i.MX6ULL module and carrier changes. Include the
   DART board with eMMC, microSD and WM8904 and its Makefile entry
   here so the ULL wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  1 +
 .../imx/imx6ull-var-dart-6ulcustomboard.dtsi  | 18 ++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts | 21 +++++++++
 .../boot/dts/nxp/imx/imx6ull-var-dart.dtsi    | 44 +++++++++++++++++++
 .../imx/imx6ull-var-som-concerto-board.dtsi   | 38 ++++++++++++++++
 .../arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi | 15 ++++++-
 6 files changed, 136 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index ca8a9383ce9c..784b69026af2 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -636,6 +636,7 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-tqma6ull2-mba6ulx.dtb \
 	imx6ull-tqma6ull2l-mba6ulx.dtb \
 	imx6ull-uti260b.dtb \
+	imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dtb \
 	imx6ull-var-som-concerto.dtb \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..bc975ffaf372
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite VAR-6ULCustomBoard for DART-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/var-6ulcustomboard/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&iomuxc_snvs {
+	pinctrl_rtc: rtc-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER7__GPIO5_IO07	0x1b0b0
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..42ff7e589f54
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ull.dtsi"
+#include "imx6ull-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-var-dart-lvds-panel.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ull",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
new file mode 100644
index 000000000000..4f8d570f5fe0
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULL
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
+&iomuxc_snvs {
+	pinctrl_brcm_bt: brcm-bt-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
+		>;
+	};
+
+	pinctrl_brcm_wifi: brcm-wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
+		>;
+	};
+
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+
+	pinctrl_wifi: wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..38845763ebd1
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite Concerto carrier board for VAR-SOM-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/concerto-board/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+/* ttymxc4 UART */
+&uart5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart5>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
+&iomuxc_snvs {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index f120b1dca75c..ac41ffd353f6 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include "imx6ull.dtsi"
@@ -14,7 +15,12 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
-&iomuxc {
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
+&iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */
@@ -33,4 +39,11 @@ pinctrl_enet1_gpio: enet1-gpiogrp {
 			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0 /* fec1 reset */
 		>;
 	};
+
+	pinctrl_wifi: wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
+		>;
+	};
 };
-- 
2.47.3

