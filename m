Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511870;
	b=elJU2YoRUx6feDJW787Z5q9AokcV6r/NZh5XRkIjZxNb43JR2IY3vQP4A8Bxk2cP3myj
	 WGaQY5kFVPzk3pyoz4Mt3ZEE9KfmusTDu54pHzkHAHxr35LzcRmWKt4iTu9ZtWnGOZvAO
	 CQ5D9Oq77jM0PFV3l80vSG275iPeMo3O7D6CENzwfjrFiBuCxOwo9SnRJxKHds0G1q5bw
	 4Zpu2Ltwe7EyArm28v9c85+68HTFSi8fW1Jb80xDUuu39OxIGjlvEc3G/woVk8oRfTHZj
	 RGuF52Xc2BlNy+XWJTmzJdeHcKJFw6mpeoYNwvlyqnV7e2LZBUtKAUDhO8WRt2Tcg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
	b=d5fnU2m+AK8hwNioZfvVg04kURZ4UTJfwwnce9D+hCjPYzpCr62C2ILjKcJ/cLnmX/fe
	 mtWIe/EFswkkeNLs1qeI6jm4NpXiAlEyyEMM9X6HBcnAZ8Zmc8Un86aCHlL6M3DBvjYgF
	 G0pIiVQSEIUHGbRIDgjhp2lJgqaKAUAq0YqH0gbTiFfiWeEAe7epIEEbeZoXGRpLcM/1+
	 dVG1MSXDLTrpNvLw8jrzy4cyOP+SpgKS8nZfgGTbkQv02tdY04tgqmUD8Yh29bDzUCorL
	 L8WRWF2yJesBnmcL3D9bTDJJUsQu2FKnN4Sr6xa977W0+7CbZ1srCvPNzfuxV7+b/kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8iuLpQ9;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E4B606A331
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E4B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8iuLpQ9
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so5040475e9.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511869; x=1798116669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
        b=c8iuLpQ9ILRU4JIPIob7ymI8GwBzwqtq7BvB+JKPm/jFMAOpFgM51iZHSSzSVoMUwU
         mg+6bqQprzi2MziNCQA5iIiSgqWY6Wm19M7polBDVXHqwIDwUAWw8gW8NBNA3Mt/kbHB
         0PuueiRqnYY7YCAoXP5jyldiUp7zQtj49LR34C88jddY+b7ocf3Nx7pAfFaszgvjUEZF
         0XVPrXakU1+bkqNOJv1zl4ua+kQBAJ+3BnXcqmkJftNq4qzoSwjxIvgzcv8Uw2vrIsrG
         2dnOirspRYdEw+DMnaHPqvSss17jYUsqnWlQGDpmfYgnM7a8TxdEdHk7t5dNE2D/YHfC
         +r8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511869; x=1798116669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
        b=pIVR9I5h36yB2PJPwTKMRg3wEf4DGV4+nvRn5zPwGkF5j6avAOGjZ7YZaDT1HDGgQi
         BWLZs35UAN7DldQOa/xB8WIazxzgq8lT0GtdgHN9MeG6LTj1fwY/fJkohmOB3byONgDo
         IqOafmkwK7IJreCBni6C6CaSpm68JXrf3V9pBAbd9bGw8uG61zR+TnyhmVnBgbMSVs0h
         BFDjKsT5tbyelQwDB9C7hSlBNQqP3dWTxD7Tps1V9Xd5HW3/swkGqwMsX2B5+yC5RWGW
         1Oh+kc9yu1iiCbsa7SL9SOW44yLv33cVTNq2INkMQXHfNr1s+yYIiqnnnWTd3YZxF2Us
         wsnA==
X-Forwarded-Encrypted: i=1; AL+hErET7BNS01INoGbvr71cftuo0lZqb3yh3ZrLoPWCx9Jf2p6kSTZhFtpAnehHYWtz+I33eFnLpftpgqKj@vger.kernel.org
X-Gm-Message-State: AB4q+uGCjOMXa8ZI56UWp7Zt3diNfZdd1oogL/q47MX7woiprJeV4yQp
	pyMbKLxCmI6THynkiAHPk0UVmXZSHvZ4rNgx+rPkbxxnzdWQ2HNWKEcn
X-Gm-Gg: AZFdTZeJ+hD0NfiynLoNEePEWujiI0KTyI/WejcoIJZOAiPzDgXS3uc4hWoXx2q5yXK
	V08yVHWs1t5cqwVQomlkS1MhwieH9+H3cYCGy2UzdMj3pOOduow/ie7GVyAWyAmK+eedQpCaKPz
	uWyNv1goRi8FfUXtLfRUb0kGT3SPRiokj2eMyqUq4bz9Zrdsws5e7aF9WzawmWyZEE9ZyhewQih
	IyHD/wPxarSWhEIG1qAo0sSXTHQVb28/B2BmiojgvD3NzI+ep8+cAgE2DfWpEDXK1+pCopVcqFq
	wMHYxnPfgBmUNecqIWGlQnu0h60+ZBkGyYMp9kLqzB3oZFhGQNwEkE1fHFIwhDF0k6IiSvQ90Pc
	RvHPOoFsdYdI5JCYvcLWD8Kwyra/kKlfeZs82zb5slbt/sBNK7vvylXhzakn1bhp/yuup4dcfs7
	JA6khiKR4jopmckPOqmU8MgO9vTlHcd9VaX0tT2zK8ZgjXoMllcOI/Mmlrtga/Db6o81Kr+Fw1v
	Cnh5DkPWi5JkcAMR21t/qTkx0Jn/w6GKFAZScqNHrgpWnFhAZdidArC0nis+4G9mYR4SHSWGoWO
	voo2P5oK8ZZ10Mrthy6ju2NEQlEx7s6EA5tN0n1P0pCJ42M51Ire20qx/PzOpQfWFIIK9/E5pDY
	EUM5ZsmB7tyAw/bPH08edIB+MCZy2g2pM/uSqmcHjAa4dmZjIDcmY/xdxkbuIuj+Ap/Yl+OP/ch
	S3SQ9a9DIIuR8=
X-Received: by 2002:a05:600c:e544:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd9e0cc965mr26757545e9.23.1797511868832;
        Thu, 17 Dec 2026 04:51:08 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:08 -0800 (PST)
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
Subject: [PATCH v7 10/19] ARM: dts: imx6ulz: Add DART-6UL on VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:06 +0100
Message-ID: <004b0068cb49db65d344597d34c78e63822c2892.1797508448.git.stefano.r@variscite.com>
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

Reuse the i.MX6ULL carrier wiring for the DART-6UL with eMMC and
microSD. Disable the peripherals absent from the i.MX6ULZ.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Keep the basic DART-6UL board here. Add the VAR-SOM-6UL files with
   the Concerto and Symphony boards.

v5->v6:
 - Split out the i.MX6ULZ module and carrier changes. Include the DART
   board with eMMC, microSD and WM8904 and its Makefile entry here so
   the ULZ wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  3 +-
 .../imx/imx6ulz-var-dart-6ulcustomboard.dtsi  | 18 +++++++++++
 ...z-var-dart-emmc-sd-card-6ulcustomboard.dts | 20 ++++++++++++
 .../boot/dts/nxp/imx/imx6ulz-var-dart.dtsi    | 31 +++++++++++++++++++
 4 files changed, 71 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index 784b69026af2..43194d511a30 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -641,7 +641,8 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
 	imx6ulz-bsh-smm-m2.dtb \
-	imx6ulz-bsh-smm-m2b.dtb
+	imx6ulz-bsh-smm-m2b.dtb \
+	imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dtb
 
 imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel-dtbs := \
 	imx7d-colibri-emmc-aster.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..c2b27175e32a
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&can1 {
+	status = "disabled";
+};
+
+&fec2 {
+	status = "disabled";
+};
+
+&lcdif {
+	status = "disabled";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..3b541625d76d
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,20 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ulz.dtsi"
+#include "imx6ulz-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ulz-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ulz",
+		     "fsl,imx6ulz",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
new file mode 100644
index 000000000000..8b4fa4e77586
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
@@ -0,0 +1,31 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULZ
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&fec1 {
+	status = "disabled";
+};
+
+&pxp {
+	status = "disabled";
+};
+
+&tsc {
+	status = "disabled";
+};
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

