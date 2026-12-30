Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672909;
	b=fsqh5M2/ws8Kh+fK9JX6wDJzoSTtd2+/+acMzNG5LRtHVSUu+KiZoQ11pq+hJmgSRfiq
	 uHCqHd+z9VEtBirqXtU3eHUqFhEFcouMXSG9Ld4DhCeShYVxWaox5eoaJfnHDY7eCt8M7
	 ejVyiGbU4L92rOvqGG168I79TjneS/h7lXVjDMTmM2sZLFZ17qyqcEfmomYQSKxrulfST
	 lZSIvm3c5UQ6Hg/JJDqP1UzDli3d7pNpTqAhosdgxpN4JJf5NY1I9YORRj6mO+ieVrKyH
	 X2O9APAKOuaqqjRRmbFu7Q9GCwAFoHGkj+26gam0hoymAvckhOPKOoaeBm8pd3zbVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672909;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=7LTUwXcF/yHWt88rDVkdlA9ixJRCsXOTDmc0fLhWEyQ=;
	b=vr9DM645wuvi7QH7+BMfR/stECtjBwJBL/d59b08D3reB3oop3pfHpGPGvQA87x/XYPQ
	 vabmkTMGlsNiNGSNp5WTD7HsaetkQyYmu8remliw+9Eh69r5DBMhB2NHz3QVyswfoeLIZ
	 5Kp6dWH4GRBPSeXbOBHnS1TzhTh9zV0ETVRl7fDCDZqymdXtDFPJp5zsoRq6yTWl4BK47
	 0MODEXWwjkyqkqsqO/NoWZGdkc+s/YYRAEux+pNB3ZJ0LcGonpTVEsSWHmj4uATFGVVb8
	 ygHgN05fmh36aUAFVdhvXE4/7cw3Rp06pYDn7qx10+ybJl0fxNkJyHngBkCxtq2w2EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b="RcuvFVm/";
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BE7606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 23:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RcuvFVm/
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D8476102997;
	Thu, 31 Dec 2026 00:21:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798672903; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=7LTUwXcF/yHWt88rDVkdlA9ixJRCsXOTDmc0fLhWEyQ=;
	b=RcuvFVm/MoW4k/90hBgf4RQKcdKo9cw78NQLcuxBG4l7Xv+Y/RUff/H5UbusUlESvL90m1
	gBFWZrIxld+KzLJN+4hUz+94wc2+/NjQXH+pHnv3lAr4mA3zAZ/vKreVBOVaGtQ3Aed7//
	utC5qnCYPO8eh6CxsgX52tE3NE6OvqhUjkzjeTl5I7jHixIEzMkHqN8BUAmhJpwXYnVpVA
	ai6L1p1QvC3grastd5mUdK0lgpxJvszn09l9pqlKvQsUpG3iR0U7i6PpS1wz/CtSx5sB0h
	rdZT6jJd9CEwbjbi8TaMUV7iPVq4ZykKoSS9y3oc0Y2nVZCJ9Q/RK7LIwUlX3g==
From: Marek Vasut <marex@nabladev.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Marek Vasut <marex@nabladev.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] arm64: dts: imx8mn: Add missing PMIC pinctrl-names on ifm VHIP4 EvalBoard
Date: Thu, 31 Dec 2026 00:21:26 +0100
Message-ID: <20261230232135.376914-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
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
X-Last-TLS-Session-Version: TLSv1.3

Add missing pinctrl-names into PMIC node.

Fixes: 5eb7405db99b ("arm64: dts: imx8mn: Add ifm VHIP4 EvalBoard v1 and v2")
Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
---
 arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
index 9ef2bdefd1dbb..d3e77e924c10b 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
@@ -163,6 +163,7 @@ &i2c3 {
 	ifm_pmic: pmic@4b {
 		compatible = "rohm,bd71847";
 		reg = <0x4b>;
+		pinctrl-names = "default";
 		pinctrl-0 = <&pinctrl_pmic>;
 		rohm,reset-snvs-powered;
 
-- 
2.53.0

