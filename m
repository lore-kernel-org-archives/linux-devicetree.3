Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392233;
	b=3yyBD43p2H69P/dcepS42Gab0nq3DBNLc83qiFcvbGnse1AN4KoZDzIV7i1kSC3WKT88
	 1xG6Fxl+EwiNCIO4YXpV9z/QhbL/xCvliARlLg04AwJ6y4IBqV3XaMBCKNe6eIyW09WAT
	 foVMuzaPZrv5H0nvhXuwkv6YjOvt9MJPbIqL3m+2nupn3m0vpsmOuNlX2TCDPgBBm3Toy
	 xUb+8cRpY4yi7p9mGP03Fk7XpMKWxZcyMUB/zFepX66bT7oZiNV0Y4VYte+tbFN3TALfj
	 L7g9IBVz12Hr1eyaMOvBVkx/Wrby8mHkLonub9QrCJ+R5Y89z6/xvYy+yeKYR+94lSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0tFTq9TekcgIQTQYsXDV1nUFzMyimDU3WVZGtKtb368=;
	b=4rc9KEMEq86ZLJ9IgC0IKLwHxN/+dgjJ9ZHyAEqj947vyQAC8hWj/GT2CWauWI8xbwtM
	 M+T34ULvJklBFtgBaxLMwcByK4+ytBEof90pV5TfMbiFmIUWhoSsE8VOQDIXIcZVDjnM3
	 XfGLJ41WCj3hyt3BcNJIZuHDj0/RNxy7URrqpa3s0oV5hnmQxEpjfbXOBFMMP6u0Vi3BC
	 m4RIlh4sQnWD4/UD76pWZ3HdIvCV+lJsPoLhfLzh0QGTta8F0lSDq9117JksQf4aJo/Df
	 E6wPnnJ0fIWF82JvLQ5RFK/XiJOwbRlXUxQkuqwnwiEWTlX7tSF7MuupQ32w8xVpbKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2OV0blO;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8A0606A685
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8A0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2OV0blO
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b600fae14dso457996b3a.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392232; x=1796997032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tFTq9TekcgIQTQYsXDV1nUFzMyimDU3WVZGtKtb368=;
        b=K2OV0blOmh+qQ//QiyapN8vUTyMOLA5zF8jgpVcy5/PJ3gtjrc3ZsEnUsTAB7z8aXH
         T3UjO0rvKIDaWg8HD5u6v012v9c68ESpsIDpZ2hEN8wT9wUnVNJNrRKtS8rjfSZ1tRlJ
         aL9tbcL80Ybjv2QBvGSaLsSkbDj4WcXlOCkvkQnTHnv+RRUWrJknsIlicWH+jhPolJeV
         GJkO/3+zdj5H3AV1a+Khcjhk+SSSv1YY/TRy5wdN8dNKIZ6IrVBJckxQkPakUtgidG4b
         21JbtLc4EAjoiD1GssAL+paRHJOm0N3ABK5XwjPUlVazvupHSKItAIGIMIyST9F1gU+K
         3bEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392232; x=1796997032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tFTq9TekcgIQTQYsXDV1nUFzMyimDU3WVZGtKtb368=;
        b=gq5c/Q9qWIHy2Vc/uS39abkrHJLDSqklXcRMgcwkLC7nBMy89JYBy5S1oDz0b+nCye
         30JDmugnxesGD1/RbYBaGf0XiKxqaMRWQem2jPNgTQP1Udp3ISEsN29dBtUWdY8+Ukg/
         3MLzFhkdp4bgWyxkuotvEDvjh4GR4o6QTe/TQxj9Ac1jeUBnHOFo0SanNp09Qd+lBSZQ
         mByroH60W9TqkNhDeOgzdnM8u2umHaBlHKP0tqBh0ijfwZjNzoX+NxSwg12HTF6VOZYs
         bYEy7vQ0qYXvt9NDZADDvm/s1tq8mPc87EYPtvpAeh86dgdnMaAN1bu6pmEaXUIzaFX0
         KB0g==
X-Forwarded-Encrypted: i=1; AL+hErGXB0nd4bWXuhHpDPLqVpIOIFqIRdDYT5mRehiu+x5/28603DoRl3rtPtlFHRMarEGUJbC5dxIMD6N8@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZgZTDnhNU5A5nbUUEFfpJ3Aeah+mo2cg6gnyLltZcVhKLinRa
	U5sWv3yr0Ntwfd2RSP9x3qQ3YwiTuCHFDVPubTTng51JLKlUCdxhO/Xk
X-Gm-Gg: AZFdTZepvr6qcqxJtPvifmMazJTIl87CV+6rB7CMnaCqWGz9bofTXJJKTN2lwl/Af2h
	kOeZ9tHN5Zj7yu6p14qU1g1yAlut9CHLqTn6dLWg27bG6n7yD5YZem4Vx51tvOWipDNRZb/dj3r
	m4XgTPcy0x2+fSH1ZFo1pre0XGfba1ECBXvh9/uDg9SEb9UviLiVtUZdph+MYREy6kjJXSDfYYC
	PhLAajsZ4OjyTh4xoYbet1acSeBd5iDlTUdb1m2SXf1vnamFd0k8J2pRvkjJ+LeH8VKBzcwxMO0
	2gejJykaj0r8Vo6io4xZnPNCQ+b1CD0/9N42jxFPk2QcnE979qV6oy87iv1XN/6aI6XrWN/Vibi
	/CfIf5vcxzWofwe/WbU6mdpnoIVzNioHeuNgBbDoUg5LXp4FolXKftFGLt85/bN+kHA+Xs3yOxd
	A8ar2tIkv7Ak+FX00yFyiM38UjY+tYFSpV1OIg92asJe53GElX+GepVJuw89tv8Fso6dVREKWYV
	HUO6CPmNrzyuTc0FMwArLRg03ZPYWYh+Zc9AiVg/+HlUt12e1Dt0D/twwIXX1xskOti/r91+fXr
	SdpZynkfWHKHC9EmwT+IWozv9rn5YA3maw==
X-Received: by 2002:a05:6a00:2d85:b0:8a0:70ff:aaf0 with SMTP id d2e1a72fcca58-8de2e5cd379mr1743482b3a.49.1796392232314;
        Fri, 04 Dec 2026 05:50:32 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:31 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:54 +0700
Subject: [PATCH v6 2/3] arm64: dts: qcom: msm8953: add CAMSS node and MCLK
 pinctrl states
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-2-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

Add the camera subsystem (CAMSS) node and MCLK0/1/2 pin control states
to the Qualcomm MSM8953 SoC Devicetree.

Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8953.dtsi | 145 ++++++++++++++++++++++++++++++++++
 1 file changed, 145 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8953.dtsi b/arch/arm64/boot/dts/qcom/msm8953.dtsi
index 753167c3f861903dfe6168ea672b8e487f7e6813..396472ba8f2805696f44d280873e699e7ca10c8e 100644
--- a/arch/arm64/boot/dts/qcom/msm8953.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8953.dtsi
@@ -753,6 +753,27 @@ i2c_6_sleep: i2c-6-sleep-state {
 				bias-disable;
 			};
 
+			camss_mclk0_default: camss-mclk0-default-state {
+				pins = "gpio26";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			camss_mclk1_default: camss-mclk1-default-state {
+				pins = "gpio27";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			camss_mclk2_default: camss-mclk2-default-state {
+				pins = "gpio28";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_default: cci0-default-state {
 				pins = "gpio29", "gpio30";
 				function = "cci_i2c";
@@ -1214,6 +1235,130 @@ mdss_dsi1_phy: phy@1a96400 {
 			};
 		};
 
+		camss: camss@1b00020 {
+			compatible = "qcom,msm8953-camss";
+
+			reg = <0x1b00020 0x10>,
+			      <0x1b30000 0x100>,
+			      <0x1b30400 0x100>,
+			      <0x1b30800 0x100>,
+			      <0x1b34000 0x1000>,
+			      <0x1b00030 0x4>,
+			      <0x1b35000 0x1000>,
+			      <0x1b00038 0x4>,
+			      <0x1b36000 0x1000>,
+			      <0x1b00040 0x4>,
+			      <0x1b31000 0x500>,
+			      <0x1b10000 0x1000>,
+			      <0x1b14000 0x1000>;
+			reg-names = "csi_clk_mux",
+				    "csid0",
+				    "csid1",
+				    "csid2",
+				    "csiphy0",
+				    "csiphy0_clk_mux",
+				    "csiphy1",
+				    "csiphy1_clk_mux",
+				    "csiphy2",
+				    "csiphy2_clk_mux",
+				    "ispif",
+				    "vfe0",
+				    "vfe1";
+
+			clocks = <&gcc GCC_CAMSS_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI0_CLK>,
+				 <&gcc GCC_CAMSS_CSI0_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI0RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI1_CLK>,
+				 <&gcc GCC_CAMSS_CSI1_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI1RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI2_CLK>,
+				 <&gcc GCC_CAMSS_CSI2_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI2RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI_VFE0_CLK>,
+				 <&gcc GCC_CAMSS_CSI_VFE1_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_ISPIF_AHB_CLK>,
+				 <&gcc GCC_CAMSS_MICRO_AHB_CLK>,
+				 <&gcc GCC_CAMSS_TOP_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_AXI_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_AXI_CLK>;
+			clock-names = "ahb",
+				      "csi0",
+				      "csi0_ahb",
+				      "csi0_phy",
+				      "csi0_pix",
+				      "csi0_rdi",
+				      "csi1",
+				      "csi1_ahb",
+				      "csi1_phy",
+				      "csi1_pix",
+				      "csi1_rdi",
+				      "csi2",
+				      "csi2_ahb",
+				      "csi2_phy",
+				      "csi2_pix",
+				      "csi2_rdi",
+				      "csi_vfe0",
+				      "csi_vfe1",
+				      "csiphy0_timer",
+				      "csiphy1_timer",
+				      "csiphy2_timer",
+				      "ispif_ahb",
+				      "micro_ahb",
+				      "top_ahb",
+				      "vfe0",
+				      "vfe0_ahb",
+				      "vfe0_axi",
+				      "vfe1",
+				      "vfe1_ahb",
+				      "vfe1_axi";
+
+			interrupts = <GIC_SPI 51 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 52 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 153 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 78 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 79 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 315 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 55 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 57 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 29 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "csid0",
+					  "csid1",
+					  "csid2",
+					  "csiphy0",
+					  "csiphy1",
+					  "csiphy2",
+					  "ispif",
+					  "vfe0",
+					  "vfe1";
+
+			iommus = <&apps_iommu 0x14>;
+
+			power-domains = <&gcc VFE0_GDSC>,
+					<&gcc VFE1_GDSC>;
+			power-domain-names = "vfe0", "vfe1";
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		cci: cci@1b0c000 {
 			compatible = "qcom,msm8953-cci";
 			reg = <0x1b0c000 0x4000>;

-- 
2.47.3

