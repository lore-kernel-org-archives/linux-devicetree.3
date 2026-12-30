Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672937;
	b=0OLbq0eW5LmXzNNOttlpSUjSDxXlSCDKpKNAQjHbtQajba86lMvmnS5lEDrq3DXILu0e
	 qd6U860fyqCRHE9QqKElga2NEOg97wWJJEtVc6SLzERe8yIzxbNBCT62YUvOOW1bGCN1Z
	 wKJGq2Y2XalJyN6X9fzUkIcK0oSt9nH+ECd3su0GMpoZUT3XOZTiM4vbOHQR7I2zNqNat
	 +D0TqVRrpf5ONz2j7K/AvB7RM8IRMbWT6KSp/ZnbquxGgaALU7SLRR//SpgheuU4rqA2M
	 LDpBSASdNLAFXv+r5E0hrzbZU+2Bgmen04ORrQD/PDBH62A6Suhdqrh9DfCrhuiNb+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672937;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=9ZQpCHQ9btAO/dXPv0pEtryXFATnW6y15+03vxJvfbc=;
	b=DlEyGsZyV/+raVUOQ78Y31fWBauZG7EK4fAkMtuK3deukycJ50B220glnyFW4eJFJJTO
	 on4aIMyPaL1dw2dtbWwK4lgYx9Eiv4j0l/7bns8rhMyMeTqmOknm58aKbrp9xRnUqycAq
	 Lkgew8jIXBXs2JstOaDqpvJtgTUbFRQ7gJj/G5EcId+Fw9dl+nSEE+o/PS3hl00c4FJlP
	 4fCIjRQL3DstJWJ1pS4Jt4K2G79mW7J3iPU6OEvLLPvdfr3+zMYZU39Hzn+Syp/wKzEiC
	 YYKEDCmdEcfBG8sacKZhpNlMJYp7fMp8GyrkL00aASBUa9h3AFBJCLzTVWuZcQgybsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=bHzzuASu;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F792606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 23:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F792606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=bHzzuASu
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 04A2E108AA0;
	Thu, 31 Dec 2026 00:22:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798672931; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=9ZQpCHQ9btAO/dXPv0pEtryXFATnW6y15+03vxJvfbc=;
	b=bHzzuASuFqhOZpIppSl1s0AUF6TV1EBBaV+CWlRJSUBRS1h8jY3iWyCOHfSesRNEA8sLSn
	A1qBlfQwqU/WBCPdbCeBENxh4qYO7PDSiv26vYMuI03CYLyqv1srsTWfJQvicLP8Q/NLBt
	POPfqVKDHfuyOpELnNQozteylbsLSU8fd5DPAX61SIPfeQrJjlVKvqQCZADo5495NVwSkw
	nPBMltbgMiq9kRrirzTb+cRwqneqp014ytKzhJNh5GXQr8ihWl25oGZbNM8+MMKVWo0gSj
	d1BcAWx2iOnMFR92MNj8RK9OBty3f8DkpA0RU0XBZjjYp2QB1AvHlItYwpeP5Q==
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
Subject: [PATCH] arm64: dts: imx8mn: Disable RTC pull resistor on ifm VHIP4 EvalBoard v2
Date: Thu, 31 Dec 2026 00:21:49 +0100
Message-ID: <20261230232205.376943-1-marex@nabladev.com>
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

The ifm VHIP4 EvalBoard v2 is populated with on-board pull resistor for
the RTC nINT signal. Disable unnecessary in-SoC pull resistor.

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
 arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
index ddfab6e2795c9..49f9b8398cad9 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-v2.dts
@@ -211,7 +211,7 @@ MX8MN_IOMUXC_I2C2_SDA_GPIO5_IO17		0x1d6
 
 	pinctrl_rtc: rtc-grp {
 		fsl,pins = <
-			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x116
+			MX8MN_IOMUXC_SPDIF_EXT_CLK_GPIO5_IO5		0x16
 		>;
 	};
 
-- 
2.53.0

