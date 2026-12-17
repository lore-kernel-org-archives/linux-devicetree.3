Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538374;
	b=xfrCE1VVZbjVuf0VEeeKuk1srKXNYYjfLZlkmLmflUqoHbhrHNfPHhMDsfjSihLhdWei
	 PcascYNqzxQi7NV9Pq6xc8so3kgIiXA0flSS9TkJ9j937NDDDYD7Z/xG7r/lsW8qhhfay
	 2pz48yHlGv28ag5Uc522HrxlyKJHE3Dnj30cf3kUtNK9XI11Zs6dQCIBgIy6ec/5+nIzq
	 MdIz2m94yztUOp/fwQlhQN2OftOikzpUkIt5hl77Cp7SgnlVsNUhe6ArXLKbTsbKNgKOr
	 vQpeklHDVGtoMNXilwdfoIC97oLDPtQx4fFWZRbOUxnyUB2HWLe548oHYxOhMEovO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
	b=MpQQ1GDSoKeLosE5/I4CIWkzFn+8q/f5GEp9dN/MRnAraShSE6BrQ8v/FdMaSaD10HD0
	 nYEsI0ild0Gnx8GisvbAoJ47C0Sp3eSQVlstIcAe4CiP2Hgec3BDkIl3Bkqr8zJzXMQJs
	 L19DMpt7/qNgDomrdgF8hjQdqEmnSso2yjO9Cjmb8rbvAbcb6j/7UIRKxBx97AmGdFKw0
	 k78GD74i1+EzynikNA7sKrnuSQ1pddJxnI1/kCkev0HvzbQxRpOdg5HWhPicnno2zzfOr
	 jm8acr2fmjA+NRcSPb9fpHA0t5cIZQLDNkNpGXdMScZZbdFWRr5yJLKa4CF1/GhKmRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A4TVYHcJ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4450E606A68E
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4450E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A4TVYHcJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc28257948so9398225e9.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538372; x=1798143172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
        b=A4TVYHcJd2OOXnTht30yOvnR14UExpkP//8/IdCLp2Yf942QJNFNR3JEG/oLZ5oCH1
         NRWWAqztK28enWTV2Wu+smXqlB4NdukjoQzd3gLp8AmgEfElr06Dxm6XRt7zetU0Sxgy
         P0AV8WnzwHPWngHf8gW+JSKy/KY7Nxh1liCNg83aTO1LZt6rq7kZwYHm5OLP08OBjy1g
         zYqPkd7IToPcMHjXhjmSAO9G7MRfH9TNeAH/ieR52uT5u2EUk5IDTY3PoES6gJp0nO4E
         Z1UBiR5nfSaeb06GRLitzdMqjVGOnK9O75PMryX1Ed6ed4+Ah4F0kcnMEW+6Ja3A1fW+
         4sYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538372; x=1798143172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
        b=ncJdWVV7YxjHjxOwu/YbTMwuZIRJ/tNpkgKFbaJHraFnmzGrm/IMil0kG9VFKDK+ry
         qdUwj9rg+US2SlxBOYIAaEkycuGGs8tIR0eQ3XzTVFPNPaDTDO7nRr7GdUM9Hp4rr+Wz
         5DAJoqiADF+MvdDmbRgMKVlWeSzPSd7obQ1tHxYUsff1iol8Ff0XRkQjbj2CZl/O92j4
         h4cGlBsrm3KBo7sE1PoNkoG5luDzMXSZph+g6y/vLYl1EaXwrw4GKLsSlw32tfi+wz07
         DZq7ynXp4I+FvkytRW65XM5Cgn+3a7Hlu+dNwP0MLRa0ODGPuCrPoXecOCw8VY7IKpUJ
         JFGQ==
X-Gm-Message-State: AB4q+uELKBlAL+ZsHSHUOdZOSlvEkXN2einPAwHR0vbD0Y1AifGiFEOU
	U2OKXbeuUjhAfhPSOjCAPnqApxeGVCimehzfOD5ZeZe4SFLd5mw9JTrPMpcWX1Tv0PE=
X-Gm-Gg: AZFdTZf06eRUjv1/kGv16H+cwmV9HtKgTpGf+iIhRMeILx8JaPzQiBykYpJYvgS+hQv
	SjBnj1g0TgFG5l5D1SMoTX6oa8gFDui7dInVylRswAHVjSSE78aMwR7U0xP5P6cUz0gBgpgoJNk
	cHNZIrgd4PYcQJ9zVaeQMbnSX4WDgtaGSquxVhi9x3a4p71uu4x5ZLg0RQLgpZ0liIDef8OXJNz
	MDpzWkDCM38Wdz3HXDCfycdOlF9xhioZPPDlx6Pl1O/RrzwJqPLM3g1pdpq5/OKPfC642CNwADq
	/oEHujFP3pFo0B/XKRSzIOWynJ+ntZ169elfWURvBjcQdxWpLcMJHB7LWHo/0knFUGtdSdOomUR
	DHLsUhwa7DiLfHvLK4gYEFpaor4zkVTx9H2YBftjGFdyDM9lhitXxBLXY1nHem24Vb2Pw+yEmfq
	yyq3czRYebmB8suZ4t7l2IFwUYD74eGa5AiBJDzueabBB6EV0AnaiQ0+WwyrsjrgDCLjJVrHcFq
	xSVsokMY9apISywzh1bi+R1kCnBdkDzmZwibiuHR8w6IkNwYZpgadFIS3GJMl7P9E5bWG++Zx8x
	sQjRUrrKj3sRKdCU3RqymXKqoPm451Batxf/mumGOQr7LWXVwLm9xm8pGSOJm1qMra6C8Q==
X-Received: by 2002:a05:600d:10:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bd9e0cc90cmr45149115e9.17.1797538371811;
        Thu, 17 Dec 2026 12:12:51 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm231971535e9.0.2026.12.17.12.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:50 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:43 +0100
Subject: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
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
Message-Id: <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3896; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=eilfiDYRPy0esYFlXSCWhDXadlJ+Tobn8s5q2c7LNak=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvb38qUuHE8JDpgzqeLsqoKuW0eCTv5IuutcqTZ1o
 oPhk9lFHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiIeQojw/ImgX06Ncy5Sbta
 bk+LcMlq5NFJcnibMuFxFue7pFmeMxgZtijcWHVnruTqPyeWWfsuDRO7ddU/Wyj17K7uVz36X9W
 EmQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The A733 has five SPI controllers with the same IP as the A523.
Like the A523, one of them (spi1) also supports DBI mode.

Add device nodes for them, and the spi0 pin groups on port C.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 92 ++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index 108eb3103109..d1988d7930bc 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -197,6 +197,22 @@ mmc2_pins: mmc2-pins {
 				allwinner,pinmux = <3>;
 			};
 
+			/omit-if-no-ref/
+			spi0_pins: spi0-pins {
+				pins = "PC12", "PC2", "PC4";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+				drive-strength = <20>;
+			};
+
+			/omit-if-no-ref/
+			spi0_cs0_pins: spi0-cs0-pins {
+				pins = "PC3";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+				drive-strength = <20>;
+			};
+
 			uart0_pb_pins: uart0-pb-pins {
 				pins = "PB9", "PB10";
 				function = "uart0";
@@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
 			status = "disabled";
 		};
 
+		spi0: spi@2540000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02540000 0x1000>;
+			interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 23>, <&dma 23>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi1: spi@2541000 {
+			compatible = "allwinner,sun60i-a733-spi-dbi",
+				     "allwinner,sun55i-a523-spi-dbi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02541000 0x1000>;
+			interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 24>, <&dma 24>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi2: spi@2542000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02542000 0x1000>;
+			interrupts = <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 25>, <&dma 25>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi3: spi@2543000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02543000 0x1000>;
+			interrupts = <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 26>, <&dma 26>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		gic: interrupt-controller@3400000 {
 			compatible = "arm,gic-v3";
 			reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
@@ -736,5 +813,20 @@ rtc: rtc@7090000 {
 			clock-names = "bus", "hosc", "ahb";
 			#clock-cells = <1>;
 		};
+
+		r_spi: spi@7092000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x07092000 0x1000>;
+			interrupts = <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_SPI>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 53>, <&dma 53>;
+			dma-names = "rx", "tx";
+			resets = <&r_ccu RST_BUS_R_SPI>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
 	};
 };

-- 
2.53.0

