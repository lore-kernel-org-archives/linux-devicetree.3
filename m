Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511862;
	b=3QTENrEERqkz495a6QvTuZ0VaKsCRTnGJRlLml21Ggwmom6bbrUlHRa5ujCgAWef6Mh/
	 p4nKXFpKYSCfOqu+r8CxrfHfbfsSISHvraqCUCuozO7Ha9FPuXqm+oMULO3Y6zciUrkqZ
	 Lh1TtA22L00jUcTgQNRir2pvvhdiD9jlzz0lIww5qd5IBLgukDjFHQtVt8RgsN3hJHpha
	 LppKSVdnWP3WfAJO5GtZxEkefKAcVfVqaTATDiSk6+ERbjluxfuIBPYZD5XIA4An5bdRA
	 M0GP7G01wkgfQ575c4iP72iA3LprEBUDwUfzOdq/A/MHiJyqSb5LW51u/X2dtdIGY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hcDE4Rze8JXORs6mU1PUzZlQBwAt0ELwaywwH0qFLMo=;
	b=UdU49amTb7t8c8NpozI2+sKfofL02LyUddKhfWaCyURBntrQlv8f9XvgbkO12fsKo8oD
	 9pDE2L4OqBSpHrtyyfkF+tvH4nfsYTyogCYg1noJKPe4mUuKGThyrRHm/+DNOdB4Im9uW
	 rzquR7FpsbwiZv9zrecgxEnMC4vtOU18rGz461l69SkiM72RlPCmbcTN0b13AsJewhaL0
	 WsV6HEp5xzUITAe1UueIjnf5K6E0/W/3TpnmOnaY0OAgASNmhrfqW1lbs6/KBImmHfcMn
	 TYnsqTz3/8lBwwDeuKUZwZszJTUcpEW+5fyodrWQ6Ae+wDWjDLIdyW7YTQCOPysf3Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzvBpcxY;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E683F606A333
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E683F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzvBpcxY
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb549so544699f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511860; x=1798116660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcDE4Rze8JXORs6mU1PUzZlQBwAt0ELwaywwH0qFLMo=;
        b=mzvBpcxYIyEv0iCD9nUG3xoqqOJZ3t0OZlBL2PY+ZGjZ/w72+gf9eK0dFKxqttvCZJ
         GkObSClC2OSvrMopwfywP+91AEPN0boOsxhfBdSXFs4BFnwTDXHCSU8mR+Z4TsZtrzia
         5GfYtFdHCDZTRTlhWuzzZgfz9QFl6N6Dlb3l4kV6ASkI0bqyQPl0mxkxUNQt0OTOCGSk
         Hif3S8xrD/I/KL6/RZEfO1L5G2b+BiA7ijPKDUQKVjCLqK6J6eXujnE/hpEs8pSgLIJF
         NT8NS1oksDqLRMQuCgkcmknKAQAh3ZYlcJu8oiszsIamG616YdLPxYn5I63ts7asmlgP
         lWiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511860; x=1798116660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hcDE4Rze8JXORs6mU1PUzZlQBwAt0ELwaywwH0qFLMo=;
        b=YSDBfi3xcyrKHKjGT4ySQf8m+N2hrrCViEHgj+GYVEu03FZTmijARPfvdS47J2WfWP
         Y26ZWwa9dBU2uTEWPRmW0QZ2iAnxAZz+8fdn+Ezci0q0tsBXTdGmCQYHTf6WnFJQDEpt
         a+RVRPWtzuM/k0lL7EvUm99EoaFzg9AqEF/+TyzT7J5W7yXpd6VrFXLMUmqlG7Tam3c+
         wfWEzloOE8C0Xwy5Q7/1rvVLuPzQrCkZ6NFZxgJo2xMy7QSrVi/omywAS2gXGiW8Y8EZ
         wQA5m6wRFkFWugVOXkt54JmyCIJZqd31aNxSzaLg7wAjt8aFohgZVKB0PJYfqBWqeTag
         T1nA==
X-Forwarded-Encrypted: i=1; AL+hErFGzapvDK9oZlkTuWJznj6oazsfPoc3cZ7ZzMy0kacNAndlacwIkZeHK11yrki/T8SDRuya34p8M/tq@vger.kernel.org
X-Gm-Message-State: AB4q+uGjZbJJ+VGF0pYPA48jXDT/rmluWEOpmNMSLoct+Zl4/gAr1IZJ
	XLNi9+a2YvNtn9MPcH5Ko8PuZd++pJNEvQrI17NR74+Tzz9XteRw6qPq
X-Gm-Gg: AZFdTZeDNFUTWdIbUvshEKvfickjPPs+SSH4mT1UwIWiQZZ6fIsOjFe3gmiKJ/h39z0
	NFnl0mIk5udK/UisGcq5hTiTWO3BXBWAe4yBbNPGdocmrX1nkuVwrYOjgSOVQyv3zODJaAKmbTs
	9nWqUHu7n0LcgpC0Jx8DBh0cdOjzu4GHk1F8YLIz9khIX1GqgFu7izxFzUNNx6X0tuV+V5m4CPE
	08GIlNt3BllPUijLRGcUfG5Kmqxou3pAu9d9XuxpanqDGOwnN/hmloovVNoTMIDmrbdgV4z+832
	mCjAyRUxg+8ScQlGhK8NSAbOLWwUJy61wMZhYW+RO1BFCGl5WpdyaXklCOgqP4IcNF6zfZFLMod
	luayxFExx1sTmhiLPo7kRNWfYC3mpoEosHylyREic7C7+YfSImxPwfKMYGDwRVaWHY+lXGrqB0X
	bpvjhvz9njP5PvgemYjWuOXxfY3OtdCKPUddf0soOmPpZqpf1brtLer1bs7VKD4IyyoZjoks7Ze
	IujARS4idu87TUi+5rms03Ty92LVr2BC1LokAQtDNhqIAeQ2+zzECSZ3TSPHpBOgfkvjzRtcSkw
	hh9BlVdiruCwkUEnmYq0It73X7nVa9Q+xdK5LS1BY3VfrAo4vKI79xZC+v3sLkReQPDHJNxFEXV
	JoopwFElENceHmZrlomFKtpm/LUt+kIbDbimtQt4Emy27jZD/btHJsBOXJwVnEX8T9iaMoX+bD+
	e6wIiS2xIfco7SjWDnsqhAsqOdEWv9I3gKIA==
X-Received: by 2002:a05:6000:29d8:b0:4e2:cf03:59a with SMTP id ffacd0b85a97d-4ec1e800a1dmr2146768f8f.47.1797511860364;
        Thu, 17 Dec 2026 04:51:00 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:59 -0800 (PST)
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
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 05/19] ARM: dts: imx6ull: Fix SNVS pin muxing on Variscite Concerto
Date: Thu, 17 Dec 2026 13:50:01 +0100
Message-ID: <577d77ba78e95df5f03880c7a3f9f730b41a21d3.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

The Concerto carrier uses TAMPER5 for the ENET2 PHY reset and
TAMPER8 for the wakeup key. The shared pin groups use the i.MX6UL
pad offsets and the main IOMUX controller on both SoCs.

Move these groups into SoC-specific carrier files so i.MX6ULL
uses the SNVS controller and the corresponding pad offsets.

Fixes: 19435b532a13 ("ARM: dts: imx6ul-var-som-concerto: Factor out common parts for all CPU variants")
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Fix the Concerto SNVS pins separately from the other carrier
   changes. Update the existing boards in the same patch.

v4->v5:
 - Move the Concerto SNVS pins into SoC-specific carrier files.

 .../imx/imx6ul-var-som-concerto-board.dtsi    | 24 +++++++++++++++++++
 .../imx/imx6ul-var-som-concerto-common.dtsi   |  7 +-----
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  2 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  2 +-
 .../dts/nxp/imx/imx6ul-var-som-enet2.dtsi     |  7 +-----
 .../imx/imx6ull-var-som-concerto-board.dtsi   | 24 +++++++++++++++++++
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  2 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  2 +-
 8 files changed, 54 insertions(+), 16 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..b9d9acaca247
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite Concerto carrier board for VAR-SOM-6UL
+ *
+ * Link: https://variscite.com/carrier-boards/concerto-board/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+&iomuxc {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index e5637310ba63..8cc345ea1a4e 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include <dt-bindings/leds/common.h>
@@ -109,12 +110,6 @@ MX6UL_PAD_NAND_CE1_B__GPIO4_IO14	0x17059
 		>;
 	};
 
-	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
-		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
-		>;
-	};
-
 	pinctrl_gpio_leds: gpio-ledsgrp {
 		fsl,pins = <
 			MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index 725f34d6b7ee..7d0cdc863ab0 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -9,7 +9,7 @@
 /dts-v1/;
 
 #include "imx6ul-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index c249e15772b8..7b36035b0eda 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -10,7 +10,7 @@
 /dts-v1/;
 
 #include "imx6ul-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-audio.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index b29fcdc079e3..f0ed71798617 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 / {
@@ -64,12 +65,6 @@ MX6UL_PAD_ENET2_TX_CLK__ENET2_REF_CLK2	0x4001b031
 		>;
 	};
 
-	pinctrl_enet2_gpio: enet2-gpiogrp {
-		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0 /* fec2 reset */
-		>;
-	};
-
 	pinctrl_enet2_mdio: enet2-mdiogrp {
 		fsl,pins = <
 			MX6UL_PAD_GPIO1_IO06__ENET2_MDIO	0x1b0b0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..609670c03a63
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
@@ -0,0 +1,24 @@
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
+&iomuxc_snvs {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 1b7c1a3383ee..9423868d1eab 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -9,7 +9,7 @@
 /dts-v1/;
 
 #include "imx6ull-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 9c9d16eb1a11..fef072fbec94 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -9,7 +9,7 @@
 /dts-v1/;
 
 #include "imx6ull-var-som.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-audio.dtsi"
-- 
2.47.3

