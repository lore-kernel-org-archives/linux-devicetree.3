Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063641;
	b=1wbXXSxeVIp9gem7EYNClUDHjTZNaUHx0qMwORpiRDMkhHB13rYMXZ67xzAdh2BvYpAy
	 XDkN8iK9Tc1uc7thGJofiIw3b9VoU18NTKf9EfcI5sTSRaqkW0mFrKnKAp6mLLsRtQ5yE
	 3JcZknmKTJYXcNC0XQet9nDTVinznPy2R5TLkF7HXG/hzJXsmDvEGRuV7isyBzhouhkF4
	 DFgBxytoFl5cPnQY96DQNoYm8eUvsZccjJXqQqHZ/9Nh0XXHA9nKKtzJBpH0kzMgVeMtL
	 cIOY3KntqLeA5XBvv+fHg45BKFywbJfqAHilaD2QmcfnxG4TctqPJUJN5hbTjg4xNMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tHAs+cegKQZFtUNijNeYjOGmYGp8mrCUfXb9p1HLEMQ=;
	b=MVh+SPkEoZIQh6vapBTxYMKmi2fQkLuQpdMw0V3JJ/IvV5T0WVjb/ZNbY11f76BkObdk
	 iKkze3+5JucnRvoBOFx0Ym88jRAzfxFcMN0rSIhjNRw24zRYTrJPiWShLRbm648f+180Q
	 2+0rC+v9YLZGOtmndSVOrRSxGgHmhCQLhpTES9HsPjcuiRi5I6oriu+Txu0dz8wG6qmw5
	 ZX1SsoJhP2ntzNrq0rhpY0VboqY0yhpbLWJTYssfxSb0aA9ASnKh644mJkxyUhzsMqH6w
	 6AWZMSnAWgOyvCPqXba2owWTtAqhb89MIIELXGyCzf4csP6fBX0cycaRLsei0DQmr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9goLAUI;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC81606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9goLAUI
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1613235f8f.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 14:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063639; x=1798668439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tHAs+cegKQZFtUNijNeYjOGmYGp8mrCUfXb9p1HLEMQ=;
        b=R9goLAUIiSmKSXbY7uXGdf2cwOBpeISXGppY/v3+wcAzW5VCPjMLui3alklMy1yPzU
         acoOn9UFVI4iJgWYbm+LCEx1KjsGTHpt45X8ODPOOvkHiwyeVKjesvN7T8z+2Oe8v+75
         V/KWNJ0onwT9hXFN9+a4F3rSwDmPRp3ePoATXFaxl3D6MDgeL3ngmIqYCdmJDt0ZSLCQ
         tkSS4THdQL6MmcphvWrBj7BHw/zyiZYNLaiWm85FUcbrTGjM039FnFyO9LKeIab62ecO
         YNlc6qomKMH2ozNFCD5+GprOhSOjh2PZ5fMPFsvyurgDsEf7EuEqtcn9KwXPGgCrm94/
         FDqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063639; x=1798668439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tHAs+cegKQZFtUNijNeYjOGmYGp8mrCUfXb9p1HLEMQ=;
        b=cmxJCJug+RPbyPrXy+Evg/8lmLneY+7GbNJLROlz3aOBx1fXDjhjloHYQN07qR3rda
         0F+Rlk8fWevSArSUkRLvP8oQWYrzHN/BouHHM0tE67cy6rsgNanFUK512MIWkFlkAsEk
         ndXoITwzc39YXNoWc/ehh65fMzoszrl3whDbnP6dZ1Uf2quoQqclFIZym121BOVVfH8D
         WeDQeCbL3KQSTaZSj6gconwP4BV0DCc2AGcvHyBPTyjOTD8HFn/VYpK7Bs80cosaNdJR
         iSWlAmiKEWxiQx9zYi8kcrzTZYXlDid2vnEk0r0f3opXvNvSYxkL3L2E50GEgQ/5npE5
         r/fg==
X-Forwarded-Encrypted: i=1; AL+hErEeleGEfRxftjRI7UraVdSLeuOlplOAuAGbvoZc9xlkLhk5IeOt/VAwf2/U7uobcJCmNvYwNk/2QToS@vger.kernel.org
X-Gm-Message-State: AB4q+uHdMqIWAjyWaQNZh6nFNAx7Madh3hPg8BGO7BdqbZjr4Nzpp+Uq
	K+6dhJJRt6OxICKRxcxvLOUpqZFi5AOJLbEVlKfXxrjJPnNPJtOyxO7+
X-Gm-Gg: AZFdTZdJmHxkK6CPbTv1lshPWxpMmyiWgmKKj4Ukhh+h8zcFOCl1noPlGHyIBO/T4fG
	u+0My6TKeGDHM1x/ODjX+WCtACNP/7xwm9s/LOQq2+MDxTeTOhMLIDcrEEotg1D2IpdU2Su6OT1
	bQAaTCWctxMV8XK20VWKkOHXmeP2NaaGj6liKe7C945qVNgVy+Ecs2wp+pH2CegBlexkbAFg6Op
	sAW/a/nTuvrrtDgcl1zHsOjfwFxmTHkDVAscluN4T1otHdIE42PyrKm8SInFwdppTxI6HVvF+sI
	rfkB2a1eJeXpwI8AsvAocQfzXpMEoFKJQdG24BmZIA+5YhUg43jwxYgWQ7ypxCfUmeEALIuABrx
	FwD4l5ghyCPiQ0jwe9hMkKjLvRNNt3vA7PnM4GKnLStW3xKNxkLbHhwEra4UwxP9OtBCt33/MA4
	27zjfXL1lQHBmwCMGkkrgi6PzQKUIKOQaiS/0X1lY4KJPMljWojpt4dB0fd/hZFrXbijmFT+EzP
	5xEFvlGfWe3GWN0BzjJwyeTm1Un60px2BdYZToeHxhLUmhrSd6QkdTvGycylYE3BEWUfCVqF1mM
	IDGYQBTYosi023VU5PiNg5pu7jYX4s0bLBJW9MVRFHcjMS6IIXwIwrFrKVATMgNKaKXNTgw9aF9
	cLbo1WecTvQOQhvchv3jP/xsDb5NNmFP+F5gCSg4Y5QtbnGkFL22hangc25X3AYgrgelR5mzbXt
	Yhstti99o18WRR76BsdaEw4tco7c8Kug==
X-Received: by 2002:a05:6000:2f89:b0:4ef:e174:88e2 with SMTP id ffacd0b85a97d-4f00dee9eb6mr12626225f8f.23.1798063638572;
        Wed, 23 Dec 2026 14:07:18 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:18 -0800 (PST)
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
Subject: [PATCH 1/7] arm64: dts: renesas: rzt2h-n2h-evk: Share GMAC1/GMAC2 pin groups
Date: Wed, 23 Dec 2026 22:07:03 +0000
Message-ID: <20261223220709.169970-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The GMAC1 (ETH3) and GMAC2 (ETH2) pin groups of the RZ/T2H and RZ/N2H
EVKs differ only in the PHY interrupt pins.

Move the groups into the common EVK include and let the board DTS
files select the PHY interrupt pins. This also allows the ETHSS mode
overlays to reuse the groups.

Split GMAC2's MDC and MDIO pins into a separate group so that the
Ethernet switch can reuse the remaining ETH2 pins.

No functional change.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    | 115 +---------------
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    | 116 +---------------
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 130 +++++++++++++++++-
 3 files changed, 137 insertions(+), 224 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
index d21367cef534..84b9d535d6fb 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
@@ -59,6 +59,10 @@
  */
 #define USB_OTG		0
 
+/* PHY interrupt pins of the GMAC1 (ETH3) and GMAC2 (ETH2) ports */
+#define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(27, 2, 0x0)	/* IRQ3 */
+#define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(31, 1, 0x0)	/* IRQ13 */
+
 #include "rzt2h-n2h-evk-common.dtsi"
 
 / {
@@ -253,117 +257,6 @@ can0_pins: can0-pins {
 			 <RZT2H_PORT_PINMUX(24, 4, 0x19)>; /* CANTX0 */
 	};
 
-	/*
-	 * GMAC1 Pin Configuration:
-	 *
-	 * SW2[8] ON - use pins P33_2-P33_7 and P34_0-P34_5 for Ethernet port 3
-	 */
-	gmac1_pins: gmac1-group {
-		irq-pins {
-			pinmux = <RZT2H_PORT_PINMUX(27, 2, 0x0)>; /* IRQ3 */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		md-pins {
-			pinmux = <RZT2H_PORT_PINMUX(26, 1, 0x10)>, /* GMAC1_MDC */
-				 <RZT2H_PORT_PINMUX(26, 2, 0x10)>; /* GMAC1_MDIO */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		refclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(34, 6, 0x2)>; /* ETH3_REFCLK */
-			drive-strength-microamp = <5000>;
-			slew-rate = <1>;
-		};
-
-		rx-pins {
-			pinmux = <RZT2H_PORT_PINMUX(34, 0, 0xf)>, /* ETH3_RXCLK */
-				 <RZT2H_PORT_PINMUX(34, 1, 0xf)>, /* ETH3_RXD0 */
-				 <RZT2H_PORT_PINMUX(34, 2, 0xf)>, /* ETH3_RXD1 */
-				 <RZT2H_PORT_PINMUX(34, 3, 0xf)>, /* ETH3_RXD2 */
-				 <RZT2H_PORT_PINMUX(34, 4, 0xf)>, /* ETH3_RXD3 */
-				 <RZT2H_PORT_PINMUX(34, 5, 0xf)>; /* ETH3_RXDV */
-			input-schmitt-disable;
-		};
-
-		txclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(33, 2, 0xf)>; /* ETH3_TXCLK */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-			input-schmitt-disable;
-		};
-
-		txd-en-pins {
-			pinmux = <RZT2H_PORT_PINMUX(33, 3, 0xf)>, /* ETH3_TXD0 */
-				 <RZT2H_PORT_PINMUX(33, 4, 0xf)>, /* ETH3_TXD1 */
-				 <RZT2H_PORT_PINMUX(33, 5, 0xf)>, /* ETH3_TXD2 */
-				 <RZT2H_PORT_PINMUX(33, 6, 0xf)>, /* ETH3_TXD3 */
-				 <RZT2H_PORT_PINMUX(33, 7, 0xf)>; /* ETH3_TXEN */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-		};
-	};
-
-	/*
-	 * GMAC2 Pin Configuration:
-	 *
-	 * SW2[6] OFF - connect MDC/MDIO of Ethernet port 2 to GMAC2
-	 * SW2[7] ON - use pins P29_1-P29_7 and P30_0-P30_4 for Ethernet port 2
-	 */
-	gmac2_pins: gmac2-group {
-		irq-pins {
-			pinmux = <RZT2H_PORT_PINMUX(31, 1, 0x0)>; /* IRQ13 */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		md-pins {
-			pinmux = <RZT2H_PORT_PINMUX(30, 5, 0x10)>, /* GMAC2_MDC */
-				 <RZT2H_PORT_PINMUX(30, 6, 0x10)>; /* GMAC2_MDIO */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		refclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(31, 0, 0x2)>; /* ETH2_REFCLK */
-			drive-strength-microamp = <5000>;
-			slew-rate = <1>;
-		};
-
-		rx-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 7, 0xf)>, /* ETH2_RXCLK */
-				 <RZT2H_PORT_PINMUX(30, 0, 0xf)>, /* ETH2_RXD0 */
-				 <RZT2H_PORT_PINMUX(30, 1, 0xf)>, /* ETH2_RXD1 */
-				 <RZT2H_PORT_PINMUX(30, 2, 0xf)>, /* ETH2_RXD2 */
-				 <RZT2H_PORT_PINMUX(30, 3, 0xf)>, /* ETH2_RXD3 */
-				 <RZT2H_PORT_PINMUX(30, 4, 0xf)>; /* ETH2_RXDV */
-			input-schmitt-disable;
-		};
-
-		txclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 1, 0xf)>; /* ETH2_TXCLK */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-			input-schmitt-disable;
-		};
-
-		txd-en-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 2, 0xf)>, /* ETH2_TXD0 */
-				 <RZT2H_PORT_PINMUX(29, 3, 0xf)>, /* ETH2_TXD1 */
-				 <RZT2H_PORT_PINMUX(29, 4, 0xf)>, /* ETH2_TXD2 */
-				 <RZT2H_PORT_PINMUX(29, 5, 0xf)>, /* ETH2_TXD3 */
-				 <RZT2H_PORT_PINMUX(29, 6, 0xf)>; /* ETH2_TXEN */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-		};
-	};
-
 	/*
 	 * I2C0 Pin Configuration:
 	 * ------------------------
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
index 9d54e7650957..6d6cf3457d6b 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
@@ -74,6 +74,10 @@
  */
 #define USB_OTG		0
 
+/* PHY interrupt pins of the GMAC1 (ETH3) and GMAC2 (ETH2) ports */
+#define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(17, 3, 0x0)	/* IRQ15 */
+#define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(13, 7, 0x0)	/* IRQ14 */
+
 #include "rzt2h-n2h-evk-common.dtsi"
 
 /*
@@ -340,118 +344,6 @@ can1_pins: can1-pins {
 			 <RZT2H_PORT_PINMUX(12, 1, 0x19)>; /* CANTX1 */
 	};
 
-	/*
-	 * GMAC1 Pin Configuration:
-	 *
-	 * DSW5[8] ON - use pins P33_2-P33_7 and P34_0-P34_6 for Ethernet port 3
-	 */
-	gmac1_pins: gmac1-group {
-		irq-pins {
-			pinmux = <RZT2H_PORT_PINMUX(17, 3, 0x0)>; /* IRQ15 */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		md-pins {
-			pinmux = <RZT2H_PORT_PINMUX(26, 1, 0x10)>, /* GMAC1_MDC */
-				 <RZT2H_PORT_PINMUX(26, 2, 0x10)>; /* GMAC1_MDIO */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		refclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(34, 6, 0x2)>; /* ETH3_REFCLK */
-			drive-strength-microamp = <5000>;
-			slew-rate = <1>;
-		};
-
-		rx-pins {
-			pinmux = <RZT2H_PORT_PINMUX(34, 0, 0xf)>, /* ETH3_RXCLK */
-				 <RZT2H_PORT_PINMUX(34, 1, 0xf)>, /* ETH3_RXD0 */
-				 <RZT2H_PORT_PINMUX(34, 2, 0xf)>, /* ETH3_RXD1 */
-				 <RZT2H_PORT_PINMUX(34, 3, 0xf)>, /* ETH3_RXD2 */
-				 <RZT2H_PORT_PINMUX(34, 4, 0xf)>, /* ETH3_RXD3 */
-				 <RZT2H_PORT_PINMUX(34, 5, 0xf)>; /* ETH3_RXDV */
-			input-schmitt-disable;
-		};
-
-		txclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(33, 2, 0xf)>; /* ETH3_TXCLK */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-			input-schmitt-disable;
-		};
-
-		txd-en-pins {
-			pinmux = <RZT2H_PORT_PINMUX(33, 3, 0xf)>, /* ETH3_TXD0 */
-				 <RZT2H_PORT_PINMUX(33, 4, 0xf)>, /* ETH3_TXD1 */
-				 <RZT2H_PORT_PINMUX(33, 5, 0xf)>, /* ETH3_TXD2 */
-				 <RZT2H_PORT_PINMUX(33, 6, 0xf)>, /* ETH3_TXD3 */
-				 <RZT2H_PORT_PINMUX(33, 7, 0xf)>; /* ETH3_TXEN */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-		};
-	};
-
-	/*
-	 * GMAC2 Pin Configuration:
-	 *
-	 * DSW5[6] OFF - connect MDC/MDIO of Ethernet port 2 to GMAC2
-	 * DSW5[7] ON - use pins P29_1-P29_7 and P30_0-P30_4 for Ethernet port 2
-	 * DSW13[7] OFF; DSW13[8] ON - use pin P13_7 for IRQ14
-	 */
-	gmac2_pins: gmac2-group {
-		irq-pins {
-			pinmux = <RZT2H_PORT_PINMUX(13, 7, 0x0)>; /* IRQ14 */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		md-pins {
-			pinmux = <RZT2H_PORT_PINMUX(30, 5, 0x10)>, /* GMAC2_MDC */
-				 <RZT2H_PORT_PINMUX(30, 6, 0x10)>; /* GMAC2_MDIO */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		refclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(31, 0, 0x2)>; /* ETH2_REFCLK */
-			drive-strength-microamp = <5000>;
-			slew-rate = <1>;
-		};
-
-		rx-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 7, 0xf)>, /* ETH2_RXCLK */
-				 <RZT2H_PORT_PINMUX(30, 0, 0xf)>, /* ETH2_RXD0 */
-				 <RZT2H_PORT_PINMUX(30, 1, 0xf)>, /* ETH2_RXD1 */
-				 <RZT2H_PORT_PINMUX(30, 2, 0xf)>, /* ETH2_RXD2 */
-				 <RZT2H_PORT_PINMUX(30, 3, 0xf)>, /* ETH2_RXD3 */
-				 <RZT2H_PORT_PINMUX(30, 4, 0xf)>; /* ETH2_RXDV */
-			input-schmitt-disable;
-		};
-
-		txclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 1, 0xf)>; /* ETH2_TXCLK */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-			input-schmitt-disable;
-		};
-
-		txd-en-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 2, 0xf)>, /* ETH2_TXD0 */
-				 <RZT2H_PORT_PINMUX(29, 3, 0xf)>, /* ETH2_TXD1 */
-				 <RZT2H_PORT_PINMUX(29, 4, 0xf)>, /* ETH2_TXD2 */
-				 <RZT2H_PORT_PINMUX(29, 5, 0xf)>, /* ETH2_TXD3 */
-				 <RZT2H_PORT_PINMUX(29, 6, 0xf)>; /* ETH2_TXEN */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-		};
-	};
-
 	/*
 	 * I2C0 Pin Configuration:
 	 * ------------------------
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
index 224d133e3a0f..ff5e43ac9348 100644
--- a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
@@ -189,7 +189,7 @@ &gmac1 {
 };
 
 &gmac2 {
-	pinctrl-0 = <&gmac2_pins>;
+	pinctrl-0 = <&gmac2_pins &gmac2_mdio_pins>;
 	pinctrl-names = "default";
 	phy-handle = <&mdio2_phy>;
 	phy-mode = "rgmii-id";
@@ -258,6 +258,134 @@ &ohci {
 };
 
 &pinctrl {
+	/*
+	 * GMAC1 Pin Configuration:
+	 * ------------------------
+	 * Setting                          | RZ/T2H      | RZ/N2H
+	 * ---------------------------------|-------------|--------------
+	 * Use pins P33_2-P33_7 and         | SW2[8]: ON  | DSW5[8]: ON
+	 * P34_0-P34_5 for Ethernet port 3  |             |
+	 * Use pin P34_6 for ETH3_REFCLK    | -           | DSW5[8]: ON
+	 * Supply 1.8V to VCC1833_3         | CN40: 1-2   | JP9: 1-2
+	 */
+	gmac1_pins: gmac1-group {
+		irq-pins {
+			pinmux = <GMAC1_PHY_IRQ_PIN>;
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		md-pins {
+			pinmux = <RZT2H_PORT_PINMUX(26, 1, 0x10)>, /* GMAC1_MDC */
+				 <RZT2H_PORT_PINMUX(26, 2, 0x10)>; /* GMAC1_MDIO */
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		refclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(34, 6, 0x2)>; /* ETH3_REFCLK */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+
+		rx-pins {
+			pinmux = <RZT2H_PORT_PINMUX(34, 0, 0xf)>, /* ETH3_RXCLK */
+				 <RZT2H_PORT_PINMUX(34, 1, 0xf)>, /* ETH3_RXD0 */
+				 <RZT2H_PORT_PINMUX(34, 2, 0xf)>, /* ETH3_RXD1 */
+				 <RZT2H_PORT_PINMUX(34, 3, 0xf)>, /* ETH3_RXD2 */
+				 <RZT2H_PORT_PINMUX(34, 4, 0xf)>, /* ETH3_RXD3 */
+				 <RZT2H_PORT_PINMUX(34, 5, 0xf)>; /* ETH3_RXDV */
+			input-schmitt-disable;
+		};
+
+		txclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(33, 2, 0xf)>; /* ETH3_TXCLK */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+			input-schmitt-disable;
+		};
+
+		txd-en-pins {
+			pinmux = <RZT2H_PORT_PINMUX(33, 3, 0xf)>, /* ETH3_TXD0 */
+				 <RZT2H_PORT_PINMUX(33, 4, 0xf)>, /* ETH3_TXD1 */
+				 <RZT2H_PORT_PINMUX(33, 5, 0xf)>, /* ETH3_TXD2 */
+				 <RZT2H_PORT_PINMUX(33, 6, 0xf)>, /* ETH3_TXD3 */
+				 <RZT2H_PORT_PINMUX(33, 7, 0xf)>; /* ETH3_TXEN */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+		};
+	};
+
+	/*
+	 * GMAC2 Pin Configuration:
+	 * ------------------------
+	 * Setting                          | RZ/T2H      | RZ/N2H
+	 * ---------------------------------|-------------|--------------
+	 * Connect MDC/MDIO of Ethernet     | SW2[6]: OFF | DSW5[6]: OFF
+	 * port 2 to GMAC2                  |             |
+	 * Supply VCC1833_2 to ETH2 MDIO    | CN9: 2-3    | JP35: 2-3
+	 * Use pins P29_1-P29_7 and         | SW2[7]: ON  | DSW5[7]: ON
+	 * P30_0-P30_4 for Ethernet port 2  |             |
+	 * Supply 1.8V to VCC1833_2         | CN39: 1-2   | JP8: 1-2
+	 * Use pin P13_7 for IRQ14          | -           | DSW13[7,8]:
+	 *                                  |             | OFF/ON
+	 * Use pin P17_5 (T2H) or P03_1     | SW6[1,2,3]: | DSW8[1,2]:
+	 * (N2H) for the PHY2 reset         | OFF/ON/OFF  | ON/OFF,
+	 *                                  |             | DSW12[7,8]:
+	 *                                  |             | OFF/ON
+	 */
+	gmac2_pins: gmac2-group {
+		irq-pins {
+			pinmux = <GMAC2_PHY_IRQ_PIN>;
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		refclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(31, 0, 0x2)>; /* ETH2_REFCLK */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+
+		rx-pins {
+			pinmux = <RZT2H_PORT_PINMUX(29, 7, 0xf)>, /* ETH2_RXCLK */
+				 <RZT2H_PORT_PINMUX(30, 0, 0xf)>, /* ETH2_RXD0 */
+				 <RZT2H_PORT_PINMUX(30, 1, 0xf)>, /* ETH2_RXD1 */
+				 <RZT2H_PORT_PINMUX(30, 2, 0xf)>, /* ETH2_RXD2 */
+				 <RZT2H_PORT_PINMUX(30, 3, 0xf)>, /* ETH2_RXD3 */
+				 <RZT2H_PORT_PINMUX(30, 4, 0xf)>; /* ETH2_RXDV */
+			input-schmitt-disable;
+		};
+
+		txclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(29, 1, 0xf)>; /* ETH2_TXCLK */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+			input-schmitt-disable;
+		};
+
+		txd-en-pins {
+			pinmux = <RZT2H_PORT_PINMUX(29, 2, 0xf)>, /* ETH2_TXD0 */
+				 <RZT2H_PORT_PINMUX(29, 3, 0xf)>, /* ETH2_TXD1 */
+				 <RZT2H_PORT_PINMUX(29, 4, 0xf)>, /* ETH2_TXD2 */
+				 <RZT2H_PORT_PINMUX(29, 5, 0xf)>, /* ETH2_TXD3 */
+				 <RZT2H_PORT_PINMUX(29, 6, 0xf)>; /* ETH2_TXEN */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+		};
+	};
+
+	gmac2_mdio_pins: gmac2-mdio-pins {
+		pinmux = <RZT2H_PORT_PINMUX(30, 5, 0x10)>, /* GMAC2_MDC */
+			 <RZT2H_PORT_PINMUX(30, 6, 0x10)>; /* GMAC2_MDIO */
+		drive-strength-microamp = <5000>;
+		slew-rate = <0>;
+		input-schmitt-disable;
+	};
+
 	/*
 	 * SCI0 Pin Configuration:
 	 * ------------------------
-- 
2.56.1

