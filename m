Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765256;
	b=GO8Rthh6zbSle8FjX7zVo445ikvkZf3yRBWAAH792SIxwlLQ4L4XpF4PPoUHMS7YG+gp
	 AqqWChy3OPda8SwYQdYCgdBYK026NVSW/f64kv2UNfVfmlGlbxq1FqTiXyx1b0U6ebFxx
	 53r3UgZ5sotZQIY4yP13IWZIcXztviBgKhbqz+Og3fOBSwVkunw1M+T8bqbuX/wiEdzNw
	 rbgpiD/0FINbbjGvObkO8uwkFUhBmoAlQV1b/nQWbb/xYiiGPGPbBjbBBOE6AdaM/1TUd
	 EtQe7plbDmZt2iOFeNdNG1EmhrGrrHei4sTUoxliL51XHvPqgOb1DCYwWcbta60ZLuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1mvoKRXy5LMrjLQXXhB53JGouSKP8p/DWLTmgO2c+Qw=;
	b=wjJBmfT0zVE+b8ixSfJ+Pa3T3mTJUHg4R0fzwGocg8DtLJWRafrWj3zdDCBu/Xt0SHOG
	 BO7biJJfiWUM3euPisjbKmXaOSDlNSpEVKmmhpOaz2PKz1PVQdiFXU2STVTG8uLkDlpSf
	 D+XFHQCaa/LI4UWXjd+AExI7HG5Nbfk/LDjawVcS12+zbVjl5gp+cFB1ewO9h/75AS8Wq
	 YuV2Pu9ANNsteUPNupzqaTJz9HX5n3LlEVibi/cYksBHmpJZZswdNP2NEdhPeCYkUeZAX
	 0szQT498/bbbmERT/WwxT5UbWJak3XVvSTRCzDXTAHaqYVLJFeUx+V6+KUI9t3JKRhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMhu0mTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F573606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 21:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMhu0mTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC2071F00936;
	Tue,  8 Dec 2026 21:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765256;
	bh=1mvoKRXy5LMrjLQXXhB53JGouSKP8p/DWLTmgO2c+Qw=;
	h=From:To:Cc:Subject:Date;
	b=ZMhu0mTIRo7ttHBwoL233wUtG5z6u9Vi9S5e2rzb+SReQ45ZQUtclTo5xb84128P8
	 EtLoo2uIZCSDuLarTD5riEooQ/poT8gElj+c5vW1z0nUP4x/tWScKPcWwCewWpmJqW
	 hxMwm+j9+E4eLRvzm3H0UL9PesWAg/lzq1GlpMs9B89Lzn2LFF7lJs6E7kYfmHimvK
	 sYBBzXmMlhZVW0lMuw/deHO1ycRSW5iOQIegQ2sOrn7ofzYbE4HOcQ1wh9RTVcaJnC
	 WD5vRay5kL0p/hlKOI0zSk+YNHjl8KfE9CJgS4jWhoLKmm/1xNM9SUGTX7cOoKlAs9
	 hadqCc+EZUzeA==
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Conor Dooley <conor@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
Date: Tue,  8 Dec 2026 15:27:26 -0600
Message-ID: <20261208212726.2578180-1-robh@kernel.org>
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

Remove "reg-shift" from the Sparx5 DesignWare SPI controller node. The
controller uses reg-io-width and num-cs, but reg-shift is not part
of the binding.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 arch/arm64/boot/dts/microchip/sparx5.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/microchip/sparx5.dtsi b/arch/arm64/boot/dts/microchip/sparx5.dtsi
index fd3311b22ebc..f4c4a6c13dcb 100644
--- a/arch/arm64/boot/dts/microchip/sparx5.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5.dtsi
@@ -178,7 +178,6 @@ spi0: spi@600104000 {
 			reg = <0x6 0x00104000 0x40>;
 			num-cs = <16>;
 			reg-io-width = <4>;
-			reg-shift = <2>;
 			clocks = <&ahb_clk>;
 			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
 			status = "disabled";
-- 
2.53.0

