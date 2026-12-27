Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396060;
	b=L7bZ3rxi/SqaZimp4yx/WQf22pGPl4HHw+9kMsQdIF7DtjnJKKEDyWCgVvFA5USu/5nU
	 /1XqE3hblRcEVh2t8igasTjRAP6i0jRkLy8wDqnG5PCD3d9UxXRJdAOoq6tt8gzfUvJCa
	 9povJGh9ZHSF94BGfHwKiuYpdWaOq6JUbVTIj5KbMEf0QfGcOAi4TSryVn+zkSTNUfOlE
	 s4dvv4amXTT9vvcdaVucjXxewOvhwJujhUhwB26/XrPjKIFzmbUX7qrIa3jcYPun1+Xn2
	 AC2RwIvPSO/hNW59uCHhPCNzHpK+osBTSpggxQ5wPy+n+vLOLjdidxBR+2Kfl5xvuIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FI3V5XbiGuch5Mq9WA60Pd0PXyCLbHKyHC1+jt39fg8=;
	b=Do6nyJw8d1M7PG05OLwzGq/xN+Jz3RMWXuAK6mgYLRfNLsqNtnPmmncKUC7BZdHTaznl
	 0SMBjRAx14LqUP2WZYuS434lCPlSoyX6kQllym09oKW5656disPMatW93k5LB6ttyLs+X
	 LYDRwKzdTf15wfCphrHGVTammiepm9wn791Y/ZCeZm7sBRVEEONEr7Rw/UWykcWYTibY3
	 tATN9Pt9iiydc5TiwyW4F/mOv1HWRZXTMI+mpNcokTUH7IZ9pKpNEN1sy/FZ0eeTnzUjq
	 cWsuMbhRIODYaPyfYQ/zCf/ts6W0v1a54Y7i5l2RsYi15bHuCwIYQudJywwiVdJolFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/72egf4";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2525606A31F
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2525606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/72egf4
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so2870534f8f.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396058; x=1799000858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FI3V5XbiGuch5Mq9WA60Pd0PXyCLbHKyHC1+jt39fg8=;
        b=P/72egf4JP4CWi91RyTFrVz0rQOeyzETtHap2I4bZB0H0xdqjJbDB/iIQz3M3flWgl
         /hEomUvE/HCV8DX/I4IpUL8AiE3idNQOiXd5BaBZtrBwxgPaoTkB+Zg+FzOK8B4Lu6Wo
         Tj129etyqeME275oZX41dLmH1L0Z1bohlmhKLPzhFmegW69XzUzKQBGdGypfnZ3brqc/
         pvTaT0Kn+KindTIFnuoZ6BPVQB2lX7SmL8A6zftzd1s3OXkYYbElrx/BLVSQ2qtiqlET
         awWFa+ieqJxWfLdChoOv3LYCEe0quiDYUpNb8kBVvES0xSyPyTYr6/jcrosqwiwog3yB
         mSdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396058; x=1799000858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FI3V5XbiGuch5Mq9WA60Pd0PXyCLbHKyHC1+jt39fg8=;
        b=hrNyoStAOKYUFgmLh7o6ADqVaursSYHekK1N5fBCFVihQ6IkO/u5TtDSRcSFNA//hu
         SzIQ5WqFMO3UXGRbdxRqXvgg+4oGC5qk2uY3+8OLfh3gfd3XKQd5LSbnAfybPR8SC0lj
         XsXE/gRgTnX7AdUUHXwzHACmS4QoulvI2j3hNS5mQtjmLXOh441ZYmcJrwGrWYrHn0iE
         N/6fM8mxyu0qCnzLRFzBSJyRvBpJksTd5PIFSpral7dZWyFvCIbutVZUEqUZJBxZ/66Y
         XTrXq8FHyAz73pszEeV+nqrnlxqYV4nVTnPx/NZ0uiXby2QZCTgsFR94VICTSeYxJTMt
         8pMg==
X-Forwarded-Encrypted: i=1; AL+hErHXShzIQfiNivR8YgHN4JigFmFtHrUOuKgGnHMyz4ipf1F8SdU8aOJyZKLrdOqwVPOzDpvW+fXlwO/6@vger.kernel.org
X-Gm-Message-State: AB4q+uHLv1PZ639I1sCsa+NFVmOAbKCGmJp10UQWL8WJy1EVVvQq1nNJ
	TxL99cMle1/JV6+HJV06br5PkNHzHzHoM5gfw1guL3zzAfQURwilwyyT
X-Gm-Gg: AZFdTZeOqTuPgk14wQKVY/LgUcgM6Qqe3lBgeVOtd1wBysHV16v/CcUB9YFIXh6jUXo
	hMo3WIS/PN5TeqfsESQdWXVYP8aJ3Zh+V+8xDFasWqaJLJ/F9cmDrZLg/R1qTJx4yHHARTCfZAs
	EZ2U++pWlXAcByD/AkE2ym5fqWXpMtAjbO7S/iktjz2UtDmhSlYKzM631cGECORgw0o5QHv3hzP
	yKyhwxTeX9AYq5docikc5kx5XTxP6FSSZteL1EyTocvW2swxjmvMMLWc1drTszw62jbB0b0TNMY
	BWGlhXcQAaWUgNamIbAncjLx7C8bds8gzHPZHS/mgOe0csFZfCx4pyL1kZPpPVkPq+2gFzKp+RY
	OYhHjkAlShZyeWG0KP52lQbRs9A3uO9jGOVryziKcMXcdLJqc8PaLtTHoN05CG1gVJRcOm0O1Cf
	8uuPp4/JM2hCQ5XUyLrclEqJBicKrTNlnb8ve3h83VU/yOcMKhttvN/p95mK6i2HRT9E3a7ivGh
	e8y5+OG9Pb1bLGqKLsGl3l9t9ifhE9h+pFwSYDR4E4BShcpEpTMn/ra75yjBaO5qI7NLnmbkdoJ
	h6QhT4w/6Mk2eTJQpJ4QDm09KpYl6TGuhrNBQiY4BQ052uxYzNd5mNQOycaMxewioFBP1LJo0pT
	Q3iTu4tZEYulsRKLMNIzTTM/GMN/mNkRIUq/6j75djE3Cu0sQFs0UOW8ny+pqvD2QUwG+2yZUFG
	1RNgS2ybe4K7lqtuYAssw=
X-Received: by 2002:a05:6000:18a6:b0:4f1:5c65:3432 with SMTP id ffacd0b85a97d-4f15c653688mr11326823f8f.33.1798396058193;
        Sun, 27 Dec 2026 10:27:38 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:37 -0800 (PST)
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
Subject: [PATCH v2 5/7] arm64: dts: renesas: r9a09g077: Add ETHSW node
Date: Sun, 27 Dec 2026 18:26:42 +0000
Message-ID: <20261227182644.3573308-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add ETHSW node to the RZ/T2H (R9A09G077) SoC dtsi.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - no change
v1: https://lore.kernel.org/all/20261223220709.169970-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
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

