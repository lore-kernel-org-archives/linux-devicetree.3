Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910534;
	b=sRF94YV1PCgNmeCHQ4eoZDWetWLfRBd7qOEeGCMJJZ/njoRUeMk86ni5nSKDwbWWM9if
	 rgalxbLgTjmHfInfmc8VYZazZsYVwn6fFu6TRasEt0+COhfFWnUnyDXofA0MSEg6XSLze
	 pdxfUiXMARamiogIhDTxsxyVWE1KLX/oAzIbsOFzJlgsgQKDxxfralrNdnmt2j2EMHRHy
	 kpv1Vwy6tUtGDJ+OPRHeE5Yj044qWxiudxKqGtuNGkMRyAiMS1xWfkb+vcyUFitDxvDpB
	 NYrB5Vgs32xTH/b2n2UH06w9GoX7m/HdlQs8429VxOj517omncMhvJyOklci3fjFMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910534;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=vzxhQ+c11OjhYn4/uOvSNaZ/T9hugYqSwmGHNVrnwJU=;
	b=KAzA29Z2vk1H3h165u7MMvyDp56lp2+u0ilt95oxcKKggfMd1Gr9SYGlHN7bI7efI/l4
	 gQwFG0AQ5AnC/gIFufgdScoIGmXW1e2xLmIXSS4U4dD+W+YYXg+dXRX3lkhK8eAiDhUot
	 Lukhj9I6r8RMx3Vmgf+8xIfOZ+KiUNvxeWt2v22nU7Vs6xOIdpUcRS5AXG8H29h0ICJEt
	 QABRHaVrslBUl6OAMLaIdJrC/fKPSebSp7aRflwV5IIdxAQJVZ9EY8Qn76+ZHXq076p2I
	 f0XYWbVqt0+eP5+dQmU28iRdj4q2Vzb0JDw5bcOUDIFvfqqToQVrbhRqxmOpXbrKlsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=Q6TkkttG;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF26606A33F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF26606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=Q6TkkttG
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vzxhQ+c11OjhYn4/uOvSNaZ/T9hugYqSwmGHNVrnwJU=;
	b=Q6TkkttGPVaEzyTMUsPim/QOB0P0TXtSvZZK+Er/Yl350zeFWqYH1oe0Va2wkdp5ZKqzpa
	3rs3PV3b1jxrTGcTUfMfASHKUKFv7D0Yt/1RLwp63DcML7hQhn/kU3MRvOkVsUxnFhl8St
	XAepn0jQKhPX0S7ShxpJZpdipwN0AJKXnRt1NSg2bWoLld/GbwXpTNFF52rHwOINJcw7Zk
	GPKcSb1KT7DybugUiq1UJn01H8CGeSqWFBAFGmgehrq4cn9gmJi7RuaOo5VED+IjRoQZKl
	wpAcwrkMxdAxeOurkCSnyvXZhfvvWyBTWM4dra6jVQzHHVEfnUbsU9Wf85bZjw==
Date: Thu, 10 Dec 2026 14:47:58 +0100
Subject: [PATCH 3/5] arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO
 descriptions
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-3-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Eberhard Stoll <eberhard.stoll@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1170;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=L3HSRwulFaT/cQUPiU7BOrsq5jy+TCXrUtxzm45Yymo=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7c5TlwuNGmZwWpbzCrxY2hT2fjXf+WqHb1Mu7nXcu
 0I4ZlJsRykLgxgXg6yYIosUv8VrW7NYH/lj1VEwc1iZQIYwcHEKwETKnjEyrGyyZX55TDil/Fxf
 2YG5NpuX7+cU/DBxTZGD4uLvW2bqFDP8r9fo+dy5c+GV/q9n9c8buIcc0bsnsPjuj7hHpbuUFe4
 GMQMA
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Eberhard Stoll <eberhard.stoll@kontron.de>

Add names for LTE_BOOT and LTE_DTR GPIOs of the LTE extension board.

Signed-off-by: Eberhard Stoll <eberhard.stoll@kontron.de>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
index 324004b0eca3e..b7559c6a173be 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
@@ -98,7 +98,7 @@ &gpio3 {
 	gpio-line-names = "", "", "", "",
 			  "", "", "", "",
 			  "", "", "VDD_IO_REF", "TPM_PIRQ#",
-			  "TPM_RESET# ", "", "", "",
+			  "TPM_RESET# ", "LTE_BOOT", "", "",
 			  "", "LTE_LED1_B", "LTE_LED1_G", "",
 			  "";
 
@@ -122,7 +122,7 @@ &gpio4 {
 	pinctrl-0 = <&pinctrl_gpio4>;
 	gpio-line-names = "", "", "LTE_RESET", "",
 			  "", "", "", "",
-			  "", "", "", "LTE_PWRKEY",
+			  "", "", "LTE_DTR", "LTE_PWRKEY",
 			  "", "", "", "",
 			  "", "", "", "",
 			  "LTE_PWR_EN";

-- 
2.56.1

