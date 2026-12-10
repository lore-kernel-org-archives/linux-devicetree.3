Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910533;
	b=VhxVRZlvW3FqbcKAgkyVLfe9sSqwRJE1cMbv0TCOTLJXH4vBebGvr2u6/DibVLMeRP9N
	 K21NoxbLWe7HTfp/x8Z6z0cN1QsLypEimnzChwd/pi8l1t4SPMmzKb9fgtm63L0KQXqF2
	 YetQ2RQte21iJt0Fsb8+bsHaAVXgzrnrnJ7iN3hIiVXNCdOxIF84qDzJOsCHdlyVQvDSY
	 69X1UdCQU0Ft9kol45vqUfFRru7u2pJUps4oJxre4fdBtmOJFwTPmkC5RgTOCrIuIUWcl
	 5pv07+g167+iHvkjqkarbFq9QPCPx1dq+Z9yQNpI+uhvEW30OKrZl0gK/+GUE8/OpJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910533;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=Gpp1Ptu7Ai5Af/alY9g3XT5N9eOyIdCxN5G4kPobj3Y=;
	b=ggNJ8A1DEACwB/0jgWKLLGT78RHswMWpcnkweugCJBgxMj5rBNyUG+y0mO0ZF3nYJnq+
	 nniSPsx0Mnvi9qYXawWyAefMRJSL8fiN7Js1/a5W9jtz3FRCL8rUZ3L4iczV5jgjfOMaK
	 xSV7OwyXAKsEYXYaUmWOGPVHAqiDP5+xuGq8g6R4exQ90C2QwzYC+aPUmuHO6iUfZLd0g
	 8rE1vhXxdSdn4WxqTdlFJT3mlGhX7XmBsF/JHd1V8wCrEmrr9GLZzFHdrptqupuBlU+Z8
	 IAN36RrOe3uM338EaEv+wcisVGj4AiWfN4DQlJXadCEg6UQsvIYodb/PN8skmyfckJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=s+YvKGrq;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEA3606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BEA3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=s+YvKGrq
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gpp1Ptu7Ai5Af/alY9g3XT5N9eOyIdCxN5G4kPobj3Y=;
	b=s+YvKGrq3WIORg8+30wj1nlm1KrcOjMW/qiMwZjghKBz/iRfN+ibIzzLoV1ou3Vm9jV0W9
	EU+1JtfALUVZcov6TTVadzMZkOnZjd63lYV8t2+b5IJ66EUjAQCBS7xmo6QR7Bz9eRRmID
	PIObohtwP2M5P41dnyryoWAqy/3ZP1woZNW4fNMOxorPtV0261+GG8CbO/lQJQpjr8Owut
	VpnYSxGdUyM7ZmyJewvrMyPvGZjLem2uXmF/fgLG/IAWdJxue1kmNa+4HREUJ82S/Vl5Gu
	JgxY25YC4ZJkzTOcfOzhKj3STxkEb2csdBbZ+3q6nPKgDs1EGNsVY1qtWdeVcg==
Date: Thu, 10 Dec 2026 14:47:59 +0100
Subject: [PATCH 4/5] arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in
 HS400 mode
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
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-4-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1804;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=UZlt5G5i+M1mVLaSaXiK3z3UitzMtzExTHTbziwgND0=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7c7sE++KDqVb5U95nsN1duG1ud5HpqaH5e/R19ucp
 58pYrO1o5SFQYyLQVZMkUWK3+K1rVmsj/yx6iiYOaxMIEMYuDgFYCJHPzAyfO8TKVrcFnm07WbM
 OtZrK28YNOTpiW5Y9raMM9J1uWtbO8M/C3+JwDUG/s9k///yjfoWz6qxNWtfkuWZ66ufJp0KWr6
 DAwA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The USDHC1 root clock is left at its default of 200 MHz. In HS400
(DDR) mode the driver divides it by two, so the eMMC bus only runs at
100 MHz instead of 200 MHz.

Assign 400 MHz to the USDHC1 root clock for the SL and OSM-S modules
to get the full HS400 bus clock.

On the OSM-S i.MX8MM this raises the O_DIRECT read throughput from
160/171/174 MB/s to 233/271/283 MB/s (128k/512k/4M block size).

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi | 2 ++
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi    | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
index 06b6de220a803..9306a86e2a28f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
@@ -427,6 +427,8 @@ &usbotg2 {
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;
diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
index dbdf503980fe7..4c83c367ae443 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
@@ -207,6 +207,8 @@ &uart3 { /* console */
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;

-- 
2.56.1

