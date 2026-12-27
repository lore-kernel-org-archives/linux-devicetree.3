Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396061;
	b=LmKwrgntQT74qfRHbWCyDtmd9nOjPRenutSRcyL5UNzxIcTF79aNrZhyx2aJYz2ZLfHr
	 Tcar2sSLVrDHxGhMFI9CzaUUSJr4XjiAHP4A0Q6kXxaSPEnPzlXO3BcmwQGDnl3CGTwmD
	 K35BfER4LgsBqJHA4RsBXWigTpXrveNOm/NlEIzsGSLZO+iEn3XoD5GyiNa7Jq5lxVqWx
	 WoY9z3X9YS0jMdGexSjmY693IgmswD2yopUixKb+zFsyWWCO6ZwwIbr+0DHOkF0rCvYVs
	 xTn1bYUD92esFyOxTFDmVY4oQs/bSy0PEbWALMc6O1yf+zAONUA/wBtfVlQeePjcJnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HelGfTSxpjizcWjpy0gXcvmPMkPEHOpR8IIN8v7SroY=;
	b=QtwY2SBkxymR5yB7BedeUscZwJD4tX3jwu33ZfEqB0NqGWq8x1Q9X+++6mAmbYvpGxnV
	 Yyudwukew9uNNIJ2gFxn54AgGmCCHDMmUSNqGXFw2MqppXg7pKkcH7Ha7nCjjLKQ5sSvA
	 2/L0NdGI1e7yrzRANqFlvvHMgte3RIfunl2c0BcSKujw50T4bgxhV/26ha8seDYFDbkCZ
	 uFA86rmpVMrbeaPhtZZO9Lk7nmNety8Ls955+1itQkEMdX3167T/5+zXIY57/WSQKsgFB
	 j9TqbwIizVjmLQrwUUZmNNDjIc0GPYugjhpRQWTraq7/Usqat72D9rH+68peLnMGmsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC3vWxkx;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75B8606A339
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C75B8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC3vWxkx
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so38499145e9.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396059; x=1799000859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HelGfTSxpjizcWjpy0gXcvmPMkPEHOpR8IIN8v7SroY=;
        b=iC3vWxkxYlaNEm0CXQ2b3r+c2tiddZXbl+BijdW9mEBXiT5dUAP8FbeOBPO2PrKWln
         6F8FbKYvtau/0hFzgZzy4NzbowYJ/uSd6B4pAeLQksVRudaAtt4+L6VMtjtny+tzawco
         /gu45W1eIs7lQK8dDMEyvXoYeYFza623wzd5FixdbWzi9B8XLtgpIfqDEyrSEsUiqflB
         u25GnUR/OLF5rsL1hN5nHdCnqBJGlfoKSiMiCHj5e//mS5D1VvtUUTZNgJ83X3jhqz5+
         6xPGZWD3e9flgZ583/X93AxKdiZn9k1JR2hZ/6iIrYKCqU17JuLokHPQmTDCaT/jbRjV
         23yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396059; x=1799000859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HelGfTSxpjizcWjpy0gXcvmPMkPEHOpR8IIN8v7SroY=;
        b=P3lZqWnm1ZDACiE0CRIootk25O8xyyad0lpz712yXXA8h0bZk6gafLnVKPyLaTkjvt
         RoawJwloblLWqCkQ6ySE31dHDMGOGwN3IlUKAWmbK5Ik8JDKJe6Ib1XoX07PNgPBNLm6
         LA/qDH9jwOdkrDPo6A6Fz/FGYmdQ+xPQVC2apGeWN7/wpsACHDX35mu4Sg2Z6Bf03U+L
         hGUzSzef1MLCdiI2p2Tsh7aWAgFG+6NlArXY7GNvsaHIgSObMflvGKvLft1fapFGNGLu
         gk+hSi3HKNnvpzelUOhYLDV8kIqacTErNr26nl4duLnCNhD62bomiQgclqPEuhVm+XsI
         oVwA==
X-Forwarded-Encrypted: i=1; AL+hErF1QaRena7PBJN3maC0JI6eQKLrr7Wm8tbF7dzBk7ELHmDd2WHa1jHb5ZFEB5nzwreYrn5VchFzqFRM@vger.kernel.org
X-Gm-Message-State: AB4q+uFwz8Oyf8C2uLFDyH3aNPOAHEKW5OAC8N+mgZZaYRl33TyYUNVr
	bexwgNdSG7cZyRR3BoHEXnQnM3c7hWlVYLfmBI5oRWjM4bBc0BPFblse
X-Gm-Gg: AZFdTZdsW2NYAeTM7CXYWLlIUAiHk5x1PYqF5k+qwqDo/KEzv5nS2RBRmBUbBca7wlV
	eEK4Nx5wrF6uSO+uyScltJ+KjvknucUX9oE1jnqzoSypnX+aOpi27mkv2jkCL0OIlDz6VZ3c2df
	Yolq+sGkOGlEavmQn2FQKpdxcrGa5bflTcl5D7GraWklYYWDF/NsQ4Qun21nCRt5sLQXIWGypWa
	CEVuFJT7QoOm2yqGFrPTbJZX7YBaKcWYvyANZ1q7ZxgegR48tEYkStWHHnWVz5xa5Y8GWO8dz+P
	YajkJA+TI83/JCW1laakwcORwskUtsXRzN69WqKNa4ZMjGEIuJYx6l7ZC3F33NVk5qQZAb2PRUp
	JAYAr08dIxVVHdZz498F3f+hzDHHkqoYdWk4R3qIIowD0TSqsuVtY/yjg85dm0tmiAP2FtGn2gt
	w2pUy19/GSD2/IIVf3zphvfSxPStzAG8Y0FCcUridcvL8mVCS9MDZAwABF81CLD+FAJyDY/1Mm5
	pqyal9KzvFWam87aqjGaYOf1iPLvgGXZjI6DP10kcGLO5hC+DaKffPqCdZWVRSAD5fxEQuGZQgq
	ZPiuWspu79azlZzLWJk5RI/dS4+WAW6ZWx+6YJh3z5HyHQh1gz/qe53Yqh5MZjaw/vRBW1qGjWx
	TTysw0HaCrIwHbF0MFodNh/zMCZyUpCQwmoTVd1uWkuJzesgOQFJSllzGuFvrf8OWrGC1D/xDqB
	meKyb2urJSnt0DSutIEl0=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr210379135e9.13.1798396058997;
        Sun, 27 Dec 2026 10:27:38 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:38 -0800 (PST)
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
Subject: [PATCH v2 6/7] arm64: dts: renesas: r9a09g087: Add ETHSW node
Date: Sun, 27 Dec 2026 18:26:43 +0000
Message-ID: <20261227182644.3573308-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add ETHSW node to the RZ/N2H (R9A09G087) SoC dtsi.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - no change
v1: https://lore.kernel.org/all/20261223220709.169970-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
index 1838ffe4f2e1..1a7f3090c90a 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
@@ -1030,6 +1030,84 @@ mii_conv3: mii-conv@3 {
 			};
 		};
 
+		ethsw: switch@80120000 {
+			compatible = "renesas,r9a09g087-ethsw", "renesas,r9a09g077-ethsw";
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
+				 <&cpg CPG_CORE R9A09G087_ETCLKA>,
+				 <&cpg CPG_CORE R9A09G087_ETCLKB>;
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
 			compatible = "renesas,r9a09g087-xspi",
 				     "renesas,r9a09g047-xspi";
-- 
2.56.1

