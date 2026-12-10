Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886746;
	b=Ykfsp9AcmhiF3fUJm3XYFJJ+woyB2GU/HSqvP61g6xJXB65lIT3eEC4JJxMc0EzFHitF
	 Z0ry1NP5MBvKKrjNw0NoBBiU03Jk490T9bHCmbW4lKdkBzRbQfrVfGD1IEug94mktrgL5
	 AOMkeWkIgzZcTIkQzYhoQkLnWmXxI+qh3T9uIOI+mFO2MyE3RBQczrfcCJpTqLpiYRseu
	 9WC0+uqV+93dnriRWXxGrMzzjIwZlvianC5lIrmXg/8x0Y44gXFVE1fR5xL7qC4KW1ueB
	 vPh/dp+oqAi7NtzIK5AvCVMthLZEt8+zsInJkH177gCtfBPK/v3uSy0mjnQ/osrtCEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0P4GNpzTKeF5vdNs1BdabgADtrZGoPKz8jrpTn8sCXQ=;
	b=24VuSau9icRhNYv3QLGdp8SpEpwYIC6VV1IKWjq/4TdrjUyhwCy9vzsAX4IkQVdBVPGZ
	 r7GvGLu3wne1TmsdMctghkYdyvF5Wbnx5hYvSFNPBctXYb0SKw0tUE/v6c1SnhW0OrGSp
	 DN8Krc0V3oI1MdpwQc8uh7J+GPOw+jc1h8HUEE6dw8IZjfiB8k+rli6DWeoK1ie25qd0h
	 C81PSd3YYMKgigXZiKmLf6LPwBPmrUDCGZN5YcxtPQlVRbjAuepbNC3kUB9aHNZMHd+l4
	 r5didSZ9QXkTcIIKawc7Q6PIlTm2m4ZOsArhvJ9h+9hycYHL7trjGwlatxho/phBiiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOPS2tyr;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8691A606A334
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8691A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOPS2tyr
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so2158635e9.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 23:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886745; x=1797491545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0P4GNpzTKeF5vdNs1BdabgADtrZGoPKz8jrpTn8sCXQ=;
        b=dOPS2tyrOCzTSlqJT6xhWpDklfNoAYuIwsw0RhF5HdT7iEJeTWzlDhGk6HgjCXQ1lT
         0OPgo8IOuhdAqXJBcNEneV3g9OL/+Ja2GieBK/6jk9YIVmj6CKyDg9H8HNXsWrVgNVMh
         UkOXcCzjGX+yJA8KhUy0mcJ4/HgT4Og7vsNXNw1FRnGI3cD/Kip5gtlNVAfJ32dGfmKk
         iMDcJOidlJVPBTKKO+B1YGJFczHHtZn0wqw/X7eCAQ3Ks+LU+xwVEE0poaiAD5bGRyqw
         JIzVfQ0sQAU2lQIo4yGO7jnyuZ5Fb+VxOIIaTupDg1Yjc5NshIBkCsFtp9TxOxN50Fta
         QiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886745; x=1797491545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0P4GNpzTKeF5vdNs1BdabgADtrZGoPKz8jrpTn8sCXQ=;
        b=Jp1KzLzS5sFyFs6WKFv/PhHYMZn2FPUCN3qoercG4JLnZ05SW2b/vH7r4s0f23fS3W
         Vx/XmZcJrApr/WYUFbhYQkUDEYgJoTws69bTFUP/0SSxDYks84LaoVtc52Xrvs7c26hv
         AITGZC7dwJp1R+0teFuVuRuM4/gktmfafkN2sGqszZCfecowNvjv4vHG3Wyj5d7W44jw
         BhjoKe6od/QscaUCb6WkOaYzBPWRBnEuzAEFZLSLeSF8Fqo/6Mg5ttC4LnkNxtBoB8Rp
         mYEDzgT8mYLgRAjHYaQTw8ZiVyhyhk0pAbvyvmJ7fbN5ml4xwkgQtLDE0r/5Yr3f3fru
         k1CA==
X-Forwarded-Encrypted: i=1; AL+hErEWYWwFMfD8bu/iOcDQsZQ6Rrz8F/yA5XIrIRsHVry3kRYkutV25tkhNOwZ/VSFxd0p69YrOIVSYu2g@vger.kernel.org
X-Gm-Message-State: APuU4Z9QELxgaG+4T6vVZYnYea6NSd+Jrli/3tbniMjoDsjly2yOeU/r
	gbPh+eWq7sooo4qDi0Ls5IYHPAT6GE6KTNYa6TUsjRn6XLI1ksRy1hKRImHlzA==
X-Gm-Gg: AZFdTZdkpmO8PROTrDLKeLbyTSvjTtnirKvkLGVy7gH7r4/pE7JUKum0Fz7Wl6M2k0r
	p4HEn1VaDSa51ueumfYhQZl4dS0XwbxdsgQXG9EGzgSb0kbj6/7A8D/M9hNXMxPqWlqpcdgTbO3
	1h/Mt69+1uW2PVg39lfwhX9/TlBIrt+cUdR9XsLckPHDIUr40jM4ZupplaXWkqyAagFsY/KJytx
	egqgGrmRa/WQYOD9DBGoUdIkS6rdMPSD1PeXa+W1vUkwAkj+M6cCF+FkkFQEsFeJ0Kj80BY8ddX
	lMmgsqDRSEcJHEyPfvpkaVn0pOUNdmPIVcanWFdfWv07ZxHEF3nsw5jo6l2gfnxRPdRJNN/MXI5
	6fiXlNy++LHdRmYkcVjxKPXnCenmyDXaJI00BNhf5vm2cVL5exuK2jJPKqIej8Ap1NRQZP9scZt
	Lauv8xndfwJ9PMCJYg8bGxJPai6hAX7yFwIw6m5ORX7yrYv/iLHverae17epYhvrCPQGtj0YuA3
	VNyb9w+hB4AxCjgIcwFbXlysExCUSB7R7KMku27bIOsqJJT883WauQnFY0KrVe6LDyJNr5LefkR
	wbvYnnqeBBD7B8+zKpyz+OuEjVugtUSWFknV/0rlX9EbKHLrUQ51AwGVjM344Z86
X-Received: by 2002:a05:600c:348f:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc0ed3be9fmr85031825e9.34.1796886744796;
        Wed, 09 Dec 2026 23:12:24 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:24 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:22 +0000
Subject: [PATCH 3/4] arm64: dts: renesas: r9a07g076: Add GMAC1 node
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
Message-Id: <20261210-eth_t2n-v1-3-9ff9eaf34098@bp.renesas.com>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
In-Reply-To: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=5097;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=Rstk/riLqNTxcA73aY1pGGVwm5Mbh9ET0TQHNayBL5Y=;
 b=lnyLfbYWVubeE9VLAagMCIpMaxXh8V/Mbl2dSraLeM8tob95VgxKMEnCEHRoFpu89Bd6Q+iRh
 sL0EDBEGtmiDLuFGp5XiXR41TwbffkqVLILayaD2fu+Mn7EtEVlpx2+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the Ethernet MAC (GMAC1) device node to the RZ/T2N (R9A07G076) SoC
DTSI. The RZ/T2N integrates three GMAC interfaces based on the Synopsys
DesignWare MAC (version 5.20).

Only GMAC1 is added for now to ease development of booting with NFS root
on the RZ/T2N EVK, relying on the pin control settings configured by the
bootloader.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 161 +++++++++++++++++++++++++++++
 1 file changed, 161 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
index ec9ec25a6fe4..76e1dddf22c4 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
@@ -103,6 +103,167 @@ gic: interrupt-controller@83000000 {
 			interrupt-controller;
 			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_LOW>;
 		};
+
+		gmac1: ethernet@92000000 {
+			compatible = "renesas,r9a07g076-gbeth", "renesas,r9a09g077-gbeth",
+				     "snps,dwmac-5.20";
+			reg = <0 0x92000000 0 0x10000>;
+			interrupts = <GIC_SPI 387 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 389 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 388 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 398 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 399 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 400 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 401 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 402 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 403 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 404 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 405 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 390 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 391 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 392 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 393 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 394 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 395 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 396 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 397 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "macirq", "eth_wake_irq", "eth_lpi",
+					  "rx-queue-0", "rx-queue-1", "rx-queue-2",
+					  "rx-queue-3", "rx-queue-4", "rx-queue-5",
+					  "rx-queue-6", "rx-queue-7", "tx-queue-0",
+					  "tx-queue-1", "tx-queue-2", "tx-queue-3",
+					  "tx-queue-4", "tx-queue-5", "tx-queue-6",
+					  "tx-queue-7";
+			clocks = <&cpg CPG_MOD 416>,
+				 <&cpg CPG_CORE R9A07G076_CLK_PCLKAH>,
+				 <&cpg CPG_CORE R9A07G076_ETCLKB>;
+			clock-names = "stmmaceth", "pclk", "tx";
+			resets = <&cpg 416>, <&cpg 417>;
+			reset-names = "stmmaceth", "ahb";
+			power-domains = <&cpg>;
+			rx-fifo-depth = <8192>;
+			tx-fifo-depth = <8192>;
+			snps,fixed-burst;
+			snps,no-pbl-x8;
+			snps,force_thresh_dma_mode;
+			snps,axi-config = <&stmmac_axi_setup>;
+			snps,mtl-rx-config = <&mtl_rx_setup1>;
+			snps,mtl-tx-config = <&mtl_tx_setup1>;
+			snps,txpbl = <16>;
+			snps,rxpbl = <16>;
+			status = "disabled";
+
+			mdio1: mdio {
+				compatible = "snps,dwmac-mdio";
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			mtl_rx_setup1: rx-queues-config {
+				snps,rx-queues-to-use = <8>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,priority = <0x1>;
+					snps,map-to-dma-channel = <0>;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+					snps,priority = <0x2>;
+					snps,map-to-dma-channel = <1>;
+				};
+
+				queue2 {
+					snps,dcb-algorithm;
+					snps,priority = <0x4>;
+					snps,map-to-dma-channel = <2>;
+				};
+
+				queue3 {
+					snps,dcb-algorithm;
+					snps,priority = <0x8>;
+					snps,map-to-dma-channel = <3>;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+					snps,priority = <0x10>;
+					snps,map-to-dma-channel = <4>;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+					snps,priority = <0x20>;
+					snps,map-to-dma-channel = <5>;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+					snps,priority = <0x40>;
+					snps,map-to-dma-channel = <6>;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+					snps,priority = <0x80>;
+					snps,map-to-dma-channel = <7>;
+				};
+			};
+
+			mtl_tx_setup1: tx-queues-config {
+				snps,tx-queues-to-use = <8>;
+				snps,tx-sched-wrr;
+
+				queue0 {
+					snps,weight = <0x10>;
+					snps,dcb-algorithm;
+				};
+
+				queue1 {
+					snps,weight = <0x11>;
+					snps,dcb-algorithm;
+				};
+
+				queue2 {
+					snps,weight = <0x12>;
+					snps,dcb-algorithm;
+				};
+
+				queue3 {
+					snps,weight = <0x13>;
+					snps,dcb-algorithm;
+				};
+
+				queue4 {
+					snps,weight = <0x14>;
+					snps,dcb-algorithm;
+				};
+
+				queue5 {
+					snps,weight = <0x15>;
+					snps,dcb-algorithm;
+				};
+
+				queue6 {
+					snps,weight = <0x16>;
+					snps,dcb-algorithm;
+				};
+
+				queue7 {
+					snps,weight = <0x17>;
+					snps,dcb-algorithm;
+				};
+			};
+		};
+	};
+
+	stmmac_axi_setup: stmmac-axi-config {
+		snps,lpi_en;
+		snps,wr_osr_lmt = <0xf>;
+		snps,rd_osr_lmt = <0xf>;
+		snps,blen = <16 8 4 0 0 0 0>;
 	};
 
 	timer {

-- 
2.43.0

