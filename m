Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712362;
	b=vL8gLT8FCS467rS6m/HGqE2WHhixpSAy9+ExQXbk8UrFqenYEO81cd/V1nqtbYjYLgw5
	 3t1qbWQ3ar9DB4B56Q68nS0/llu0ZHa/mRe/+vobeSkdhOBaWNCgfNnF81FnuFiPI1OPo
	 nM9AdIH3zkA1OpOXVVvvmtl0FAXboB6A4X4CEbk23XT/usKqFo2hgKoFDGxCqJuDCvPAa
	 uObs/QHqIkdxZ9uH5VC94OXTGBzUq9ffkKzZ8JTcseHhdSAEPQjiWAPKD8/9YlGsIatjU
	 5RoJKThk0z0+4un2dQJfbth2Kxk7YZEChrXpQY38ZxbVhiFaEpzyrbXkNt88+K1YOOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
	b=D3NnQz85A1fHrvMUDu2FYsExg/gkrYHgZym1YXLNOhMgY29XgtKy2ts2FbJA4SOTPwSE
	 kwFEQ0DsPlMWdIcj7w5zOjeZU74TEk03EkOSxzmHq85HLRcIn1bPl99V4frjNz7mxwUkM
	 lsVb/hCvf6lx7T3kty2RT/Tn1mtev+QiqaQuIVP97fkjO0w/A70GS9lCQ4uesNVqvMXX5
	 asT+3HNJEYOTzG98lmG74eHRVggrEW4gYqg3BdGRatgEVNOf/uKo/3QEsA0HMnHMXT0nf
	 bLYIs5hDyp08xSROCrhaUCBUdX/7WmHjVQwW9mq3eny+Znvgs+QKeVQ/bvPpN47o2OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B/PR4O9i";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85D3606A33F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85D3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/PR4O9i
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso26206575e9.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 12:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712360; x=1798317160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
        b=B/PR4O9iGa34ldgcXpzuA7pvHntO2uKLrKzYh90XrMfUjOyZF2yBCKlC8HPxZaQ88C
         Zgl3LSVIGw6uqaPwCuK6CuJECxCssoN2rk0uliSV2ACRf1YH4ufas7CyO4/gVg3IFUet
         CEorSvn5QgJCIjlKxNkZ3WB04MQUPDskgtVBvyVMY8UUyxaDBsrLSvkDATtC59iIsMBC
         H57ipgfzazHcfCCU5bE4JPUoxwl4Jb0IyIJ9oXOE4HhJCRljXzK1M/FiUQjlnlZ1aYrz
         i6tN2pBbXMqgjMdbFmeLqw+yuiQk2vqpQ5U0KO2IU57sUbAhwLIK/z22l3EsGaJekkXy
         RnDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712360; x=1798317160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
        b=W4OTnPWrqGrAasVOc5LbRsR8xu6ZrmrksbV9zH2rAxffOI43mQqTtfvyD8yy+Bmcma
         zZAsT+0JZKaqC47rbETojVwBa4IRIkdhlGLwu/SahK7VGEPC2PhleAbMu7Lp2JpQtHkB
         xTs++wg0nXlAOjG0VInLtK5/Za0hr65lZ5csGOC2TW5xxXTmha2HcKuNJicvUMBQr3jP
         bAzRnI+XDZdeAh+5YiBj9DVtJDJq7wnE8B5qKQiYZ9Smul7BmRv/eTMCYWLQR4oFy23r
         6tVSbaEvOXkZ/0QWvJ3bilAKJuMw1b5f8etDH4z0dYvF/jqRjxHHS/kd1Z7bWLGtlP+8
         Xe6Q==
X-Forwarded-Encrypted: i=1; AL+hErGyixbcz60NRVUWm71Cna2+jbxoQQe11MlHHXchN025TpJGwkEFuRB2sEsNEHYPcSU3n/o95j25SSI+@vger.kernel.org
X-Gm-Message-State: AB4q+uF8tl44nxF0HISIOzGPgv6K1/dMAi2fBm4yku8wKjGd2dD3Cg5t
	yRlLVVfiVJ1jEmZp5oPR6eje+1h599j80ZOVvQ0BPXAomwD1jviodOwP
X-Gm-Gg: AZFdTZd8eGg4dr+KqEk4z/1obdJ3dQ8HZPI74waMLSplTpnYsUvFsFgsrTCFdDQjX7w
	wf3rSetOUw7saeuURVmOH8b0d8PbHbk0CG79H6RQXi8+6kuw+6/7trhQLIF70RfjjZfnmJirbfF
	b0c2MbOG9nshTh0hooZcGtTQ5cQQElnL5t6/P4jlVf803cqu7c+ScVJD5AH1E1+KeqWaUO4JLM8
	u7smpbycfhcjA+ij5bkzW7VEOGmtkVRzrtroUjfSVGipv1e7M/1d4WVBd4sTchBIA9zKhfrS/yy
	jgxdxdeNwT5fMZh9Nr+t16iZ5VvO13bUdnMVGYFIkkakbMoGeVWbDtRI04hiwYNz2gx8i7tw6l/
	ZvikU3eJcyAe4R7GDXDrjs0xxYi3InQiH54BnCOMp6Vy/htWA9f15OvckYby3OpluIHGZnMSQTw
	CSMFA1r8N53z59DZaMHiZS8ywCXoOeZ3WQ3wu/RE+/R/cl1awwV4zX3aZILysL0nQW67lpj07Kb
	OXkPsckM5TyrdRdgUPx9NMpZuHFgyXzeGQQ4GMtmWF61nOhumAoxg1Qfq+7c+JH0jPnAEl7q1+T
	mqYd+x5y4jch9AfLdUUI8jFjhAlSvQSjGi76iUubvuNiVlat0M/GGjBVNIoxH2JASSTdVsTaU6F
	V/TMmmWwldkFvGHQPCADMyH955btIWZoFk45OyN4APWg=
X-Received: by 2002:a05:600c:a09:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdb2552adamr45652055e9.13.1797712360255;
        Sat, 19 Dec 2026 12:32:40 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:38 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/6] arm64: dts: allwinner: a100: Add audio codec node
Date: Sat, 19 Dec 2026 21:32:07 +0100
Message-ID: <20261219203215.343285-5-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

Add the audio codec node and a disabled simple-audio-card linking the
codec's FIFO DAI to its analog DAI.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
index ba6020989ce97..6e62f2e8981cf 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
@@ -65,6 +65,20 @@ psci {
 		method = "smc";
 	};
 
+	sound: sound {
+		compatible = "simple-audio-card";
+		simple-audio-card,name = "sun50i-a100-audio";
+		status = "disabled";
+
+		simple-audio-card,cpu {
+			sound-dai = <&codec 0>;
+		};
+
+		simple-audio-card,codec {
+			sound-dai = <&codec 1>;
+		};
+	};
+
 	dcxo24M: dcxo24M-clk {
 		compatible = "fixed-clock";
 		clock-frequency = <24000000>;
@@ -476,6 +490,21 @@ lradc: lradc@5070800 {
 			status = "disabled";
 		};
 
+		codec: codec@5096000 {
+			compatible = "allwinner,sun50i-a100-codec";
+			reg = <0x05096000 0x330>;
+			interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
+				 <&ccu CLK_AUDIO_DAC>,
+				 <&ccu CLK_AUDIO_ADC>;
+			clock-names = "bus", "dac", "adc";
+			resets = <&ccu RST_BUS_AUDIO_CODEC>;
+			dmas = <&dma 7>, <&dma 7>;
+			dma-names = "rx", "tx";
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
 		usb_otg: usb@5100000 {
 			compatible = "allwinner,sun50i-a100-musb",
 				     "allwinner,sun8i-a33-musb";
-- 
2.56.1

