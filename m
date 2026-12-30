Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665777;
	b=Ziablr9XedpSp03br7vhLx6Lh4u8zSrITd5n5Tbm8OOJlJEBPuvErqIOHrYru4b4vyYS
	 zBs7BZFkhITY0p6CJ3dQWs6pxrYFI1gCrWxVdQ3jc09fTUHGotdLPtuVFe+511xeXyzpc
	 +2Ejy/5lU8S0Dx8gq06akzEgOGhscYK2SXei5bcJQY1Lrm5jb172j7TPVkDdkpuRxn2kM
	 utxxwDzXiU2jGiOh742CwDS5umsxiIUc08YAPXYBe6KgE2pJp+TehP1dBIjvnixS8XqIA
	 sguTC0jNtKhZL18RoLBsGdwjmsDG94iXeatNMEnPctuqeVyvEjKnrYLjCFYPOZUOhSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665777;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FO7wV1Gw37ez7OkKccdPVNVFcsJogWnSSVxbgyBAiIs=;
	b=E5uYCcygXyl3RWxD2OmABDGgscPc2MzQgf2jCOKpsEGEgXAfW3rEKK5pAL50mgs5Ne7l
	 CdkVgnhEuxMbEplK7l0rxIOE/gEi8KBpab7pPuFh39plxmx8924y0yF2XQ5YbngdntcUc
	 afNosJyImPCMQij+j+2W+zyz4Xx6KTqFFAyi6vPcRigqmlSBF5fwE50uZjqA2jYYkC3ds
	 iBT9oT94PJmW0z3W1Bsu6sylYvgH+SgjM+8ID6FokFDtWcOhRNCoeEE/wlgE7V2E1d5pm
	 lW+0a7z2RW0wMduQvhdZ6W0/vaDHAOe9nMtUJxUx/YRhm4PdeBwAVDCoLYFPjLAKwUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=IljsY1Kw;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0740C606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 21:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0740C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=IljsY1Kw
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0E1C310D189;
	Wed, 30 Dec 2026 22:22:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798665770; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=FO7wV1Gw37ez7OkKccdPVNVFcsJogWnSSVxbgyBAiIs=;
	b=IljsY1KwE6Yj5Z8K34J7D97O8xG73ss+QebtIUJhwlw6KNPCeikuPjfYRmkeefeSVEocfu
	y/+/qXZaCVWP59sOlXmHRrwonHgON6+KKF/xNyqPujAITmoI1ua2Ozl5ljXpRMf4hh2VDf
	UJv+M8Hu7uacJFhxs411rzP3lzvHOplTM6dW0gPK1X8eBJsSKczj9fxUuY1PbYej0kZIjF
	zVG/6A3SF8yLIMm3OtQYBJe0ukXapRZgrkdqEGrg+zLyo7U/0Kx8K9Ks77Bts/FivoF9G2
	+ChZWv+852wCxx8EzwAn4AY9G5QsYaIYkAn3veOM9HX4kosCttVGmLFItxjw1Q==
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
Subject: [PATCH] arm64: dts: imx8mn: Fix LED pinctrl name on ifm VHIP4 EvalBoard
Date: Wed, 30 Dec 2026 22:22:19 +0100
Message-ID: <20261230212246.346447-1-marex@nabladev.com>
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

The pinctrl-names of the /led node contain superfluous "extended" entry,
even though there is only one pinctrl-N property in the node. Drop the
superfluous "extended" entry from pinctrl-names.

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
 .../arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
index d420ab398b22e..5cb7f0af29c17 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
@@ -61,7 +61,7 @@ button-3 {
 	ifm_led: led {
 		compatible = "gpio-leds";
 		pinctrl-0 = <&pinctrl_gpio_led>;
-		pinctrl-names = "default", "extended";
+		pinctrl-names = "default";
 
 		led-0 {
 			function = LED_FUNCTION_STATUS;
-- 
2.53.0

