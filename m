Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063643;
	b=REBQg7HnEeAlUiND13RZRPI3fQiTGvCfBNHmM16yzHFiTryL+XYkWJijo64WjNsTcPaI
	 0S6eTG2bu0P1aOfnx3IXooBX1++6o4YSBFGOD7EJ7aYnlybhW2cmXrOSV+0iTa9VfcR8u
	 mjxF+49yuV7NXaCnsWR+rB3pTrymjQc512wVXg/PDkQKtjtfKmKoYJ04Uy4z9gRKW9sFd
	 I9HrKtmjINutpw43qc00j63fJ22q/5DoSifUW2n6lXAb1I/PY5oz2DI/NiAuLmSliNxU2
	 6ZWrLU/tVocSzVoc1IC/BSK+gURY9fsbEfpTBUvX0Qf3WwKehdyPNaQevLxUEjmohTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zA4D+8SKUgGyVfJbjgsKgeY+mdNsUV1AaXlf2Mue0Y0=;
	b=JrBPu/smQ9HzKM5ldVpxIbVJPdaa4cbpMvCVqVqvNYYtN5MTuaBtifUxLrthojRfW8tp
	 voK5F2qdOs7qER0Ms/1wY36B3+1JWUnoHJYjnM7kLkrmhbEkqV3tX29wWXrDIUzHKrNjZ
	 JUkf5RsbqUy3T5q4A4t77SWave0wFT9htxZDGdu9PcCL83+m4eIKGlLRSs7RP6ROA4DnQ
	 ABLYzrGJ3szLb3ATXAMwtaCqwvA188KCe/cnpmfGVTp1wjzh6Bqrr79LC1/NdbMmQm2Wk
	 JTZxJJIyopGrBogurNUSXs6CYozVfoCc1bqFLZEJtvNCbvORvcCP8I6j1pX0HpnZOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZf53uPq;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4F4606A69E
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4F4606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZf53uPq
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so21891455e9.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 14:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063641; x=1798668441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zA4D+8SKUgGyVfJbjgsKgeY+mdNsUV1AaXlf2Mue0Y0=;
        b=EZf53uPqUG7Qtjy7qvWbQMhryIsQFLxxHyd5LqG1goQ2D2b+90onMqmuHViHI1xgmB
         FrMuMZcN/2F2QusI9qROZqli4fU1R4pXEnlYEsvD2EcBRimlbBH9VxG3n2+Kn5R6Oo+h
         BOqbQaXr8CM2VCv6NOFEUkVCY9gOos4xKxhcfrj5vPcEuVKrxx34co84iFsJWw2yfC/B
         9IoT56+5NRYDnJC8mw53TRSFqI2MgNPiUv08IusMgy9M9mhL5bHVCmenZSfK5RZVsfDo
         sPmASnPsGBGDRUzaOtC+tlZ/g3NvU37Ds+G2LCx1mxvtjj3phF9nl8PSKy9zmMbAOypS
         VenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063641; x=1798668441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zA4D+8SKUgGyVfJbjgsKgeY+mdNsUV1AaXlf2Mue0Y0=;
        b=LGs+xkImkmet00xdy7msBvwlOn7B8qbdRmG36rdBNC2t7Qo0JBpyLe8lXrw/r0B0aL
         3iOo/iKu7CyOhKVweQBt57TH0kikIjKV9IXNsTp54yPGDLlDp6A8Xy3oinws1g1OTzWF
         NXFxNHZfg3LGm8NUhS8W5iQQXdiuQ4qDmTcdlw+elR5a8ZBn3QF9AwjMRy5lnfj0fIPR
         M/MOO1P+I2eOwCM6u9W5b3okpHIsghSSieqIxWCgh0Af5su6UhGgqO7YGwkoVNEXyxHi
         larENTaKZMRplT2/09qDdy5Eov8rUMskRp6/RmSY6yv1MAdYKnM8VXSUr7lLI7rO0OKt
         R/KQ==
X-Forwarded-Encrypted: i=1; AL+hErFQyPEPSLBu88n/f10dyIkoFisnMdXq6qWlgFjnDDVMrMnGFEUMQlrB6+Lk7nny33I1Tw0ukfFqhHAR@vger.kernel.org
X-Gm-Message-State: AB4q+uGXm0u2XlttldNwncOTGaPhzEhWumCr5WvF302eEPs51G//jti9
	Ehi8Lo53zW4V5MCdujpWj5a4B3YvosmAhcuRou+4xjzVhn1lBzgtttPi
X-Gm-Gg: AZFdTZdL1q1Z4qVRmn5QtPo+D6rsi7YG1G4BpS0BjZs1iSTb2+hC6nNTdZ20Kx1GK0n
	G+gLPKqLHP5Ae46XKwBMc2bdjkDC99uedMKa8sAeha+Eku0Mzi6Al+H9W3c/UcdCnT5I7yRxHbk
	pI9YakcV7k1eKJFfxiWy8JOBELnogOVoCSKcipS2Ja+eiCa5559vgYg9WfqkDbPpgHoVg0gJ4CT
	/TJ47B1te/zao1d3eOCS5Jxn+iA8BbKOUa3E7612LoPEpoEUAV/qtpYBU5lkdHpif01Oh4vFUiN
	uKJ5fkQUQ1b5DMJIIQA3ORvpk7cnD+A8dTxvTH0sgneFCjDjSbgNNSP4wHLbrWIO0/ujvz7oIXG
	OeD7ToO3Uf3UQqOmviQLS5SuDdQrtSauo0wWdY3bnQjdkHmJQJDkOwBOwuILQRVfJ8E+o/BE+NO
	q+0chSkkWFFyRH9HX547knSQg2Ey+S7rfhg5rmIhFG5dPjia81K8c8cADwZR0QddqBh2tJr1klQ
	tV41REh9EvMlkicGigfbCAVQDGmmi/mLy7kr5Bt9oC95D4/Pc7FD0z/lPaJymWshFDV+7DVBJVJ
	22Loqs5wSSEVaLull56QENekI5Vhl7GkaZ9ZbQ52+3ULQavydsKHMya3FmfRgbXitVpl0SxrygB
	uihVa16w2gxAKA66CsZ970lWQOlVwWN+qhMSZMlxerIE8OfbbaWJH1/m1Is6Ljdhh+gxtMsgNpo
	4i0zPeUcUssKFpyPwPv2wNZurB2vyFNWw=
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdcf85ea4amr124529645e9.1.1798063641126;
        Wed, 23 Dec 2026 14:07:21 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:20 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 5/7] arm64: dts: renesas: r9a09g077: Add ETHSW node
Date: Wed, 23 Dec 2026 22:07:07 +0000
Message-ID: <20261223220709.169970-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add ETHSW node to the RZ/T2H (R9A09G077) SoC dtsi.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
index 4904d03ca1b4..de874de60b05 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
@@ -1027,6 +1027,84 @@ mii_conv3: mii-conv@3 {
 			};
 		};
 
+		ethsw: switch@80120000 {
+			compatible = "renesas,r9a09g077-ethsw";
+			reg = <0 0x80120000 0 0x10000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 562 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 563 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 564 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 565 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 566 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 567 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 568 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 569 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 570 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 571 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 572 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 573 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 574 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 575 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 576 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 577 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 578 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "switch", "dlr", "prp", "hub",
+					  "ptrn0", "ptrn1", "ptrn2", "ptrn3",
+					  "ptrn4", "ptrn5", "ptrn6", "ptrn7",
+					  "ptrn8", "ptrn9", "ptrn10", "ptrn11",
+					  "tp0", "tp1", "tp2", "tp3",
+					  "tdma0", "tdma1", "tdma2", "tdma3";
+			clocks = <&cpg CPG_MOD 401>,
+				 <&cpg CPG_CORE R9A09G077_ETCLKA>,
+				 <&cpg CPG_CORE R9A09G077_ETCLKB>;
+			clock-names = "hclk", "clk", "ts";
+			resets = <&cpg 402>;
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ethernet-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				switch_port0: port@0 {
+					reg = <0>;
+					pcs-handle = <&mii_conv0>;
+					status = "disabled";
+				};
+
+				switch_port1: port@1 {
+					reg = <1>;
+					pcs-handle = <&mii_conv1>;
+					status = "disabled";
+				};
+
+				switch_port2: port@2 {
+					reg = <2>;
+					pcs-handle = <&mii_conv2>;
+					status = "disabled";
+				};
+
+				switch_port3: port@3 {
+					reg = <3>;
+					ethernet = <&gmac0>;
+					label = "cpu";
+					phy-mode = "internal";
+					status = "disabled";
+
+					fixed-link {
+						speed = <1000>;
+						full-duplex;
+					};
+				};
+			};
+		};
+
 		xspi0: spi@801c0000 {
 			compatible = "renesas,r9a09g077-xspi",
 				     "renesas,r9a09g047-xspi";
-- 
2.56.1

