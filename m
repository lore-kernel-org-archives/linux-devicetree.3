Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950176;
	b=xGwjPzq4WPN6/zejSLh6ZJQluRJRv7Zg8hgCLYSh1nq58ZclcyM1lJDfIYE02NImmOd1
	 pgb9hBIJdEaEPC461XDmd5ShfbvY5V8bwNjKzLlExk8P8gFdY4QibtBww/w3t05wCVlwM
	 Lx3AfUmCir/VRuanaBb/hrddpU6CgP2vG0SFutYgOQvZSqnyWjIHclJ81F+c3XJq8S6KM
	 trH68rPO1BoRnkedFsd5gJcQFikFfVwhBzpiZOKiNiSi8RdRZ5SwdS0HccO6vJ0qkbR7g
	 rmyckGMGCe4riMVarVJkt0PZEpTcNkY7kn7CSuFMV19fv1/MiEXNgwPGkEMbD8bH75Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=G2dnP1mtTrM6j3xYZUXg4q5Zd80tikxljPhuxN9bQEg=;
	b=GzMwzBRER40ncv6MIPL3Yx9pSK1iJz7djAnYrLs8JsFBgxXGWbtY9UTR/XAMp4jZa0zN
	 JFBTTGvY7cehhuxJP60hKO6LOXshJZKHbj/a51dfYTcEdHHfxgI0phOzI9D8j/6yhSmZJ
	 AYi4AgYqhS466ilFzHYGyOdjvb3hJBDuzvLL6cnO6lIJ2FmdOs9AuGTa03CAY75ElgjmR
	 9lNWTZAbicFCPwVb7IVo7qeDyM7dRa8NordqiPjciyRwI6sNv2TRWcfYUWMtNQlsvRlXm
	 VzNxN4Q7+otk7pzFSd2FUIZziZZFM5Vw1tHfwdsTyKTOeOJd9stfyKuD/cMNbisBCvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQGJ+IKf;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B4A606A329
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B4A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQGJ+IKf
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo252020f8f.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950174; x=1796554974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2dnP1mtTrM6j3xYZUXg4q5Zd80tikxljPhuxN9bQEg=;
        b=TQGJ+IKfBLdG5det6f61PEKgYsXtx8FvAWGSHltwa9dkeY7/E2oL35dJCH4yLr7F/N
         nNeK2bQjdRV4o41Dw3PF+J1zuASvCrZxZfiZ41Hd5fv+K78ywGBjiU8h9DTIpMljinMZ
         V3+gUnRge+Unfmzh/G2r9mt4/aPzQydKhrCQisikVJ9C8OsKQsPdtIP5XjHvXfzddNyJ
         Dlt6r6T5q+EpdbsigJOdYHbTmLXsd74BAO7R7t0c466GTDxyvmtaH/Ehm0rxdfSWk+0a
         mkmaUeZDFV9MJP24EbrwGMog9U5VkPWgOoli4N7e4fIhStJIdcrNRToRUiiGjb8ZAZKF
         UJwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950174; x=1796554974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G2dnP1mtTrM6j3xYZUXg4q5Zd80tikxljPhuxN9bQEg=;
        b=1p3kfNlLiCqJTrg4vxsBxW/dIMYI0tPTNmrHmJv7LcPu8NeBwfVs1wgplfDkD+tX7B
         vnxzMVCRPLkClZ8g9CWkmR5oZ6TBj7zFVzVUdSIHQQRuuyLHJqPez6E3pu//T6MztS3t
         mnbyIKAvtOk/YXnuGD1hRCPYvaa40WIrMuu0XPkn3TSKsWSh3CbFyQMmSu1CmdsZ5qW1
         4PpEVwaFjhiDnafC2HVivU4XYZs3dKCqCjUIULtSv9JWG4Qa/HMe2DKm0tTLiO1J0cgj
         QPxyktQMIoG8KOwH5vhu0uqPA5c2wt8lWuLFX1a5Gxliek9GipyKnLTCGskgMReIemqz
         H1SA==
X-Forwarded-Encrypted: i=1; AL+hErEDKdq2XvZE7OWau5vgbE+0FHUcodfUKjPA7Qb97EhpE/0/qhk85JQHNWy3rO4zuhM8+qK51PjaYMkk@vger.kernel.org
X-Gm-Message-State: APuU4Z9aNKUiJXSaxb9/VqXizZqxKhLuLpiaOUBr8QmRLg9AzXOl/VZQ
	SH+8U1K1uppN2Z1fu6mMAdqU1LRuvYLOvwNodJKTNyBxy8RHIu3KJDEO
X-Gm-Gg: AZFdTZeSyK8Ioj1U77EbR3Tn+7q+1T01u5cCwFbINpkAOX56OlHrgzHnqMSbsVqCQ3g
	WVXsZx2o2f2oE+wdxpuLfAGQODK+QkTnwSLl+BErH9D0t1hfmFmPDCifeYWTThUeIsiUawMprZ4
	24+/2dKCAhau83HzcvhrEM+vDDAWxPpBlH9PI6f1Yjyy0m2fiJXX/uNNvBDsG61ChYS7Pre0FCO
	L1mz0LJFLfDNqY20iG1ZDRX93XkbCZOSWBoPQNF92H8B67f3m9qpD7yGt2jxCdQknikrT3f/7Dg
	32CItw9Ba7ZhwSpqlxa52MDGlXRA6YqQ50PZT5yYlY5FM6TFjWAsVw9PonEk4Y+1kRAgIDBmBKz
	LAoNYfTRRRfCYVbKzD38ZGa83NgQeT4X/WZjfJ4yN+3e1ai7FHUHkJxbCC+6gksRPbyUtX1P279
	8aGl8yzTXmG/VzaQXUhRsHduhIAVAGlIKMqxDjjJEpIx9as5+lOJpG9lotpwNIqaQvdx96FRLXW
	jdmSw99pWvn8w+HCQzq5ib0UDRRbq/Y6x/JKTIZr+LN4um3JuWJv0tJ6cVw02LCDdnb4ubE6h3X
	/6YZhwIEFbyJvyd6GFuvFnYmrKExktabGPJMJzi+MV7fcXhFYU0DgPBccOM76FUJ+Df2RQR2jP1
	D/h2ySlsvpA==
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4aa545e244fmr81352504f8f.7.1795950174060;
        Sun, 29 Nov 2026 03:02:54 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:53 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 29 Nov 2026 11:02:51 +0000
Subject: [PATCH v10 1/4] arm64: dts: renesas: r9a08g046: Enable TSU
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
Message-Id: <20261129-usb_rzg3l-v10-1-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
In-Reply-To: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=3889;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=9cKpsZxTPu0mhKtlsxs89EaB/H5jXamA8+oYAdMYvuo=;
 b=kBFawQ9AiHPy4HxX4ELmQhMFlsM5wDBJ8/kSWbbWS8sNb2GRlyjT+9slDv/sO86HKvOPSVWF1
 2K++p9ooI+aAb9o/VUGDW/w7CVnOlXms85X3HZ7sCdGpcyVUusvLHPB
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add #cooling-cells to the CPU nodes, and describe the ADC1 (used
exclusively by the TSU) and TSU nodes along with a CPU thermal zone
using passive and critical trip points, with CPU frequency cooling
maps for thermal mitigation.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v9->10:
- This patch has dependency on [2].
- Updated the IIO channel to map to the hardware channel
  specified in the TSU node.
[2] https://lore.kernel.org/all/20261126134826.46044-1-biju.das.au@gmail.com/
v8->v9:
 * No change.
v8:
moved from [1]
[1] https://lore.kernel.org/all/20260925061617.127349-8-biju.das.jz@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index b710f47d3f03..953f9d0b0637 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -186,6 +186,7 @@ cpu0: cpu@0 {
 			next-level-cache = <&L3_CA55>;
 			enable-method = "psci";
 			clocks = <&cpg CPG_CORE R9A08G046_CLK_IC0>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&cluster0_opp>;
 		};
 
@@ -196,6 +197,7 @@ cpu1: cpu@100 {
 			next-level-cache = <&L3_CA55>;
 			enable-method = "psci";
 			clocks = <&cpg CPG_CORE R9A08G046_CLK_IC1>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&cluster0_opp>;
 		};
 
@@ -206,6 +208,7 @@ cpu2: cpu@200 {
 			next-level-cache = <&L3_CA55>;
 			enable-method = "psci";
 			clocks = <&cpg CPG_CORE R9A08G046_CLK_IC2>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&cluster0_opp>;
 		};
 
@@ -216,6 +219,7 @@ cpu3: cpu@300 {
 			next-level-cache = <&L3_CA55>;
 			enable-method = "psci";
 			clocks = <&cpg CPG_CORE R9A08G046_CLK_IC3>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&cluster0_opp>;
 		};
 
@@ -381,6 +385,37 @@ scif5: serial@1004e000 {
 			status = "disabled";
 		};
 
+		adc1: adc@108c0000 {
+			compatible = "renesas,r9a08g046-adc1";
+			reg = <0 0x108c0000 0 0x10000>;
+			interrupts = <GIC_SPI 378 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&cpg CPG_MOD R9A08G046_ADC1_ADCLK>,
+				 <&cpg CPG_MOD R9A08G046_ADC1_PCLK>;
+			clock-names = "adclk", "pclk";
+			resets = <&cpg R9A08G046_ADC1_PRESETN>,
+				 <&cpg R9A08G046_ADC1_ADRST_N>;
+			reset-names = "presetn", "adrst-n";
+			power-domains = <&cpg>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+
+			channel@8 {
+				reg = <8>;
+			};
+		};
+
+		tsu: thermal@108d0000 {
+			compatible = "renesas,r9a08g046-tsu";
+			reg = <0 0x108d0000 0 0x10000>;
+			clocks = <&cpg CPG_MOD R9A08G046_TSU_PCLK>;
+			resets = <&cpg R9A08G046_TSU_PRESETN>;
+			power-domains = <&cpg>;
+			#thermal-sensor-cells = <0>;
+			io-channels = <&adc1 8>;
+			io-channel-names = "tsu";
+		};
+
 		i2c0: i2c@100ae000 {
 			compatible = "renesas,riic-r9a08g046", "renesas,riic-r9a09g057";
 			reg = <0 0x100ae000 0 0x400>;
@@ -1494,6 +1529,37 @@ stmmac_axi_setup: stmmac-axi-config {
 		snps,blen = <16 8 4 0 0 0 0>;
 	};
 
+	thermal-zones {
+		cpu-thermal {
+			polling-delay = <1000>;
+			polling-delay-passive = <250>;
+			thermal-sensors = <&tsu>;
+
+			cooling-maps {
+				map0 {
+					trip = <&target>;
+					cooling-device = <&cpu0 0 3>, <&cpu1 0 3>,
+							 <&cpu2 0 3>, <&cpu3 0 3>;
+					contribution = <1024>;
+				};
+			};
+
+			trips {
+				sensor_crit: sensor-crit {
+					temperature = <120000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+
+				target: trip-point {
+					temperature = <95000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,

-- 
2.43.0

