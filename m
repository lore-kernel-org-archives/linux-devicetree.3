Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511869;
	b=4yItsmvDoznWyQqYMM6ih1oLkopIgB7Iz2rGS//oE8zAw83nYnfmGT7YY5EFOJtzTMO6
	 sUcuWj6hTLGIl7G4UX7UVNpuN/7s0HfqhVa6gkgmJm+QHMlbooQlrD3LOtfxslObDJmmE
	 3uOGPwSt2OexxKeH5YB1oEEM1cuiS9UC6cDyMR858FRnOGjQY6oQxsZHDvClJdzKx9n9q
	 eAFx1J8+zybzsQSskZ/4EA8pK6XGDdMLLq1mtmWAaMore5/4Ml4GpsS15e7PtlS9P1Qnj
	 A4QcMINqGJzIPlcY2qc84a5j281DnDe2fA411GUgrwUexpdkDPIVCfxQsPYkJhkTY1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
	b=QiBauoyfHJsEwLJn937iUdkKmVJVBkicD+ZBEKAalAPH3ISRZrX/4NhtGyxbVllQKFMY
	 uBxcMGK2V66nsYALN7GPaD24fL65OQvlsye0XKG+IOokF/v8Cvpx3kvNAAZk8PdisSW1w
	 xPkie+SUu1VLWLd1yJIQt3irggvcZg9evrd6nU8V+XZba9tEc1PDfFLf//BbWW8Qp3/2Z
	 E+3iC0a3wtoc2nzmRuI9QeogaMbrnkRHyiwH0nB6RUKMIdtHZBYI9eG+MB1LEjCssmGGM
	 ZvuC/qt3pO1IAvnSIp01fWbBWcJAXqou/Kd6hQ6hkUPkrFaA0XxrkhjfVXhNRgGkJmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7ZnSCM3;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE027606A68D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE027606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7ZnSCM3
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso531544f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511867; x=1798116667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
        b=V7ZnSCM3/G3WCZcEGjjnmw2SJIjcvtP9FWuCxrNVITXIjc/cG0kBWRpAPzdY0aTuZV
         i7hzQjrRejYhlz5zp72fTIQwGt3x2ZNHk0tyaNh7CtOTMCfwDSsEnJMn7E9HqCqhtjLo
         Ic349su85Vz3XWIxE1+i3lcpBdqE2lmJPa0Wz4IlOrDAJP7UxlqgZYsshwi/PVJ8m0Kc
         LV8zPMzkL1VoAl8I+U++Q1N7E66wPr+h4Xfecby9xbZsTMnCyE7cVJlDwlnfqhO8FFTS
         o6HJYY1W8WBEGyu6+F4Hglzi1ASHxD7Or4JFOfqN3qkkzjHZTG48jjnH/Is7nRYXBemj
         /0fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511867; x=1798116667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
        b=qPGrQb8GIRrMeWkU4Lxlkgt8KJ5Iuq+JxPYbILYY9WWiYV7UjWdja9WT3Zipa47Cq9
         ifrZP1bLkg62DBjdjFd3r1t12UbF0xjTXC4Ca/9Au+CL0/gJ4Kril7nisQTFl5V7TSOX
         t40uwkXkH8rn2dvjtBHBKrr+JmKUTBQoTDte3jJaYRfaL16Bbo86N+iFD8iWa3iIW4OQ
         CVM8CWAc1qXawfyd2jjOCKxHhbIHUk7QozRL4pDFeK2u4pCMTiysqmOk4qCE6NHboMKN
         EbHaupAqfHYmYryatQk7w3i600E3680oml6w4yt3ONIv16utZvm8o7UmgUY+ALS6rKt5
         RgTg==
X-Forwarded-Encrypted: i=1; AL+hErEOqQxRzMTzFnPaSAIfhwY6XeLdtX+egMU/jFhCtzPyPeS4P6jaVBYwtj5b0zH1wBkksmVcjIU3fl+m@vger.kernel.org
X-Gm-Message-State: AB4q+uHktiUHctMAniUCa3P0U7YjV12WHPsggocNfa6eoC8VMiBkervE
	SmjzREZ2A72OdGaNcyzGqECNGQFePeQkB+GGxRY1sATV9Dz3ey+nAZuk
X-Gm-Gg: AZFdTZeneQBwRHSVhRCQPACSBM19gng8aLXoBNqcY2VexRTOA+U15MtAXwEYPcSnJIp
	v28SD4rG4foCeRwKSqyT45rlNwErVlAWnR9E06PPGpRg0Ay+X9JTs1hVymueILXESHyVjFU9Sjt
	T/X5rmCebEKhz5FuyqNW6tgZs0Cfogv0rm/SDM3UNHxLe61aov5Xeu95j57SQxXV1rVFcb1V0c1
	c8jpaTHh2Vcl06/8u3kIX/u6SXlhmUa9/6v1vw+CbtU5MIZdmV2z53gLx3meuPEBAcVYVV3Ro0v
	koTTftmyVeJsXKGuHg0ZVO2NqhXzHR4btsh5KWxtpCHKl6ndzSg6ZdVfInH/RlEnIFsDFKGEZSN
	g4ifUNAXUegKJshhscrAsFTt2ecUEWI8eu05isgOvPtLdnm979aMeFuz8rnCQaqDbRttzjU00Cr
	JEnXq2zpRr7ACvsAt6t2iaK9MvVKORIEC9o5q4KXXFfIAWMuSMIJwmy7A4Ay9aOtk/DmAXZlNoD
	2RKG+6avdeFfcyT/btCcVQH4sljvImuhPfcUMJgd5n9V6TQs3ezxw7rvyQj6YVyJtaaxM7Kzxx2
	VXIioq1POSUAhq2+OcBHgOVwlVg+lbT9pe+EhePIvF2o+XqGPW0MZgDUAI0nnsfcLhgjIvVi2BX
	VDq94N19wNYYKVDxhao2wu4DGqyEXu8UJjpJsEayjR8/aMeMCKFdkA4w6PYBcA6Rshnlk4aHOwB
	c1/51sfhstXYs=
X-Received: by 2002:a05:6000:240e:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4ec1fb49425mr3358004f8f.57.1797511867223;
        Thu, 17 Dec 2026 04:51:07 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:06 -0800 (PST)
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
Subject: [PATCH v7 09/19] ARM: dts: imx6ull: Add DART-6UL on VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:05 +0100
Message-ID: <54269fe4e4daee1cae1de6471e2b727bd4d92570.1797508448.git.stefano.r@variscite.com>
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

Use the i.MX6ULL SNVS controller for the Ethernet PHY reset and
RTC interrupt on the DART-6UL with eMMC and microSD.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Limit this patch to the basic i.MX6ULL DART-6UL board. Handle the
   VAR-SOM-6UL pin muxing fix separately.

v5->v6:
 - Split out the i.MX6ULL module and carrier changes. Include the DART
   board with eMMC, microSD and WM8904 and its Makefile entry here so
   the ULL wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  1 +
 .../imx/imx6ull-var-dart-6ulcustomboard.dtsi  | 18 ++++++++++++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts | 19 +++++++++++++++++++
 .../boot/dts/nxp/imx/imx6ull-var-dart.dtsi    | 19 +++++++++++++++++++
 4 files changed, 57 insertions(+)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi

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
index 000000000000..58019e185887
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,19 @@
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
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ull",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
new file mode 100644
index 000000000000..369d5d452913
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -0,0 +1,19 @@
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
+&iomuxc_snvs {
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+};
-- 
2.47.3

