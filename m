Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346019;
	b=N95mHDBnG+qDrM4OrHQXIPpghWfcYp0bqZzyfAFW85hy3HIrDA7KAWfXF8pwX+lUsxAk
	 fZZCmKhiPr1TYKZPNXU0o30KF5wtmci8yicGhbKN5WxZCp7d17OJbmnDK7/XjXFt5iqVQ
	 LMiTaFvtpcPdYN4bW2+vx32E99i/zkbCb4u2tBvSXEuJBa/X4hUqF0Xlcdy0eTNTjVsm+
	 j0AZvWECjjBJNP4IrTLpAL7A7jfZ128lHA8hu1/lEO+U3zm5cWmEG3MAgevLGpkmkdGHF
	 rQ7bIIFsVhjfPPyeg4Yymsi1X3sZNwg4KGy5ES3sa+UYllRkDFeumvbxqC7kGHDqGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346019;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=sOefVvE+SvaOJobhD9Lq+MQnOiA2mnMw/mo9LTW48Yw=;
	b=h5BOd/O1kFe3vcMAtLwWMqE3o52L8pq5RwLzeetWwx6+QQGiwcnbhXHvLrU+5SQ1TVK3
	 w/cc3PWNLzAMVoOTt1xy7g1QJilNMjx9xYeLkRTRXnWkFcBu4GmnUJ1he91lFxOQBbP+2
	 biL+fBQnV/Az22lt+B7CJEGXu0Lj44AwmNX4SUdXJLBb+sfOz51YII4CLz0njScGqppe1
	 rWUVTUFdkO/EshosGZEoCrNkwIo1m6l65Bs5dDSrbLQLyC9IY6wQ1pJbRNf+5v8zm9mMM
	 v7TJD0pJU+G3BoLapQ7uZZPLaWuJQfrDBLA5ULPv2zJhO1XBiBUF9t3zA824IAIdN6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RCCBqDy4;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D365606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D365606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RCCBqDy4
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CF9CB102489;
	Tue, 15 Dec 2026 15:46:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797346012; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=sOefVvE+SvaOJobhD9Lq+MQnOiA2mnMw/mo9LTW48Yw=;
	b=RCCBqDy40spNuYBI7iFTG5z9pNbBIVtO4nWpdUezMJ9r5kmZMHJ7/s7L6fTc6NGweUNm1o
	KSdeoFZ+9U4PS6HrdcQk2XAbKf6fxZE0BTrBHEbiIrbQfRMShnACJWXIh6eaVvDPQRHhi2
	N3M+fuf6ZeZcvzZqr20UyllnmpcYACET47aZvEUHZLdcwWJ3PkT1s8mtMhhsPS9DVq+1uz
	iUAlmdevQnrk/XpDI6CYRIsUVWmj6QIUomQyFj1Qjw4sGuh6z2tAzFAhI69frD+gckmlgo
	GV4vP5TsVInfvovbdNtyzu1RJD2OtBD967wfSVlTO7tFezeF8EKn4BOAuBDDNQ==
From: Marek Vasut <marex@nabladev.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Marek Vasut <marex@nabladev.com>,
	Fedor Ross <fedor.ross@ifm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] arm64: dts: imx8mn: Increase KSZ8794 RGMII TXC DSE on ifm VHIP4 EvalBoard
Date: Tue, 15 Dec 2026 15:46:16 +0100
Message-ID: <20261215144632.172160-1-marex@nabladev.com>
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

The drive strength on the TXC pad was set to the lowest value possible.
This was a workaround for U-Boot. Because of the missing driver in U-Boot
it was not possible to add reasonable clock delays, which could lead to
non functional Ethernet. This workaround is not needed in Linux because
there is a suitable driver for the KSZ8794 PHY. Set back DSE on TXC to
the default value.

Fixes: 5eb7405db99b ("arm64: dts: imx8mn: Add ifm VHIP4 EvalBoard v1 and v2")
Reported-by: Fedor Ross <fedor.ross@ifm.com>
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
 .../dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi
index c1a98ec2f4382..3ff939afa63f3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-ksz8794-common.dtsi
@@ -81,7 +81,7 @@ MX8MN_IOMUXC_ENET_RD3_ENET1_RGMII_RD3		0x96
 			MX8MN_IOMUXC_ENET_RD2_ENET1_RGMII_RD2		0x96
 			MX8MN_IOMUXC_ENET_RD1_ENET1_RGMII_RD1		0x96
 			MX8MN_IOMUXC_ENET_RD0_ENET1_RGMII_RD0		0x96
-			MX8MN_IOMUXC_ENET_TXC_ENET1_RGMII_TXC		0x10
+			MX8MN_IOMUXC_ENET_TXC_ENET1_RGMII_TXC		0x16
 			MX8MN_IOMUXC_ENET_RXC_ENET1_RGMII_RXC		0x96
 			MX8MN_IOMUXC_ENET_RX_CTL_ENET1_RGMII_RX_CTL	0x96
 			MX8MN_IOMUXC_ENET_TX_CTL_ENET1_RGMII_TX_CTL	0x16
-- 
2.53.0

