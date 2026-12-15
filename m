Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331421;
	b=wEaFfS5JRN7mUAXLobPwUWCYLuQfIUVyDZ4xHlFwh7HwtpCWTLNXEfkPhHLKgkrhr1f+
	 8AgGccckhuEXSCVPs/SW99r8nDPi8OEhJEDLnzo2N+MbskIIxgi5ddw6KQoZAax8O0Z3F
	 6m/FvL0IanMSN005zPhpJhzOhEDQv+yvsKjJay4c6Q+n0DmU+thwAchAZZMlLz+6BHOhi
	 xRutRQzrwy11zd4crU9kupriWZMkr82Y+RwDhf+fdO1oGKOi5NBhQC+nqh0j4HafPLem/
	 h+AJBhVU6UxRz9Gs/peJgtMlLYnRqSfQZvhCNrb6isHJj65Vv8l41+IYVEWoxMxbiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
	b=eAJfrMUKrJt5x34MegGrq97zczMwjjyAZxuVb9rdkucUMuELMzjpRgtQYqJ932/CuI6o
	 EPaFUy1FR1gCjd3im3Yk4xRrLDRNL6K5Rv6OS0fkfpL8DEebryW5RP4t/sx0/WlbA9Qic
	 WOklsrdL+7Y2BAjXCZVsoJIDHGDQJ9UMKZcFdbGDC7qrHcgFb9kTYMMhH4vN7VgOcCofI
	 aDsxLu3oi8huXqOLTEZ1qH048JpTSHzpf0tnaRB4ptz8zrpW7qrdXn3pHBvjbd8c8Ix89
	 wADUys8jJXaxo29z/5+/hBPcWCgdVB/s+XxEab9UoYHEk6/ULaf5uoHD8OuXua9a0lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PsuKYVE7;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B24606A331
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B24606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PsuKYVE7
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so339868f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331419; x=1797936219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
        b=PsuKYVE7/LzEcfb97+71A8oL0vPcto6ffInBxKSsPBs9A2XBhM2KS96THJuvA4YWOA
         xsz7SnWU9Xe/EWj39sGct5lEBeZGvxhqcbJw/vP2h6hk0TCrf4X9iXbnoGvQtrjVB5+E
         gQUH9PZQ1wXiTsyRgzhFwcO9tpReATrtRF9WDeGkTT7eRkkKNMCrXg+Dg8B4f4/a5W6T
         E5bQDFOMWF5neZcDjOf4+P+YjEwhv7AQu5Rdz3pc4KYPrBXJw8QrMaJX6A71uzW+UEAW
         7UA3ACveXI4VazqVQ54w4jEtdeIgTWdQnbeb+vyp8BuXlwNpLMPbqKpT5PBCNzfFCNKN
         1MUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331419; x=1797936219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
        b=RTeQTPxTp5N9NnJbxoLGjYorLpvrwScA1Wzt6MMEVUC2gelfSbHfLf2qzeg8jnopRo
         7sG+ChycUg1AyGPN7ThsKeyuTZUgYipXrRu9LopQVsgkxkbBI8gN9XkrlazU2dT/hyJA
         t+rV5lQfiCNKM+8RATVhjE3vOzEGqD/Rer9EtRVOrxtYTPq92Pu1T8y5L5wVkBwP38a0
         nneNIvpxPQ9Q67Bkxf6/tqc13xptbgRYj+HUuBbkbkmFcTBK3odg+gG4u+pZYhU5kG+0
         RECA9jahRGtIz3p7jU6tBYxruGKVSpFuwkfwXX8uEyHoUC7maYdIm/fRUCIFYX9DJvB0
         3o7g==
X-Forwarded-Encrypted: i=1; AL+hErGZx5dS12jOqoGSjAZsHVgUMtRYmwp49f8b9svUSFdjTQPfsKnp1tO2MyextyaydR0N2NvgbHpt+zyN@vger.kernel.org
X-Gm-Message-State: AB4q+uGoAS0VynXoq54mlsNsbsxmH6rJXnpufSu61RgVNlFJPgfKum6N
	yvXzzktWfdko+ZJ4a3LlyJPY6xtqHtCpUvumDwrlpgLu5fuUD5LnZuzK
X-Gm-Gg: AZFdTZcJhTuKjalHL7UrvfZfIsFYvdkZ2bbqm/kDKJ2mnS5563j2dc7glfQ6CK26rl0
	4i+FFutz3w015c44fL9egbT7M6Ho6igc2w2JLKTv0mrXWLTlcQBY6g1nRE+AUg/M3fg1G0HDoTh
	0GsQUwgnV24QgjQXHdCqu0E90C6ijJzhABapTCpAA0FNkPpVnWobo35ehhPWKMf9IvWwwhNFfyj
	k92IZWLDzH4CNVFutUY7MZuHF5XjgdeS9vq0bnY0gXz3Mk2Zn+3ylMGxiga7ZSiSGAkiu2e3uJ1
	fiooqj3WBSa7URUve+Mr1EVAjyFevfqaM0F3c0qPlv54JyGvPGJB7OFgMtW4NqhnN1zN21KZl8E
	DxLn5SOIWYuBY4Sw4FNipTA5pQP2yLTibhtLBBSCv8XkGI+YG7Bv+kiDMhBL1BscqKc+qXthTrO
	FxoudPCobr6i3KxJ41jfCZz/LrVeOWPbo4N4RyZohISLZTh560DMtF1yapRpoUhSlw69fNT5+9+
	K60LtZJHJyfA8GYozn0BjFdQn1aB1HbMyYqeW01QintC9y8Y9+/+05zzWwbL2qA2hW6E+Zo5Lxc
	SiHCBztknp82v/OsyntoHuAv6EMrANWuW5OJjyUke8JZQcgsg3sywry6nTj4DHZ/o3zyFp5JiRE
	=
X-Received: by 2002:a05:6000:4205:b0:49a:9499:7909 with SMTP id ffacd0b85a97d-4e9240c863fmr2760122f8f.35.1797331419370;
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/15] arm64: dts: rockchip: rk356x: Add the NPU and
Date: Tue, 15 Dec 2026 11:43:24 +0100
Message-Id: <20261215104332.1959585-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

 its IOMMU

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, and point rockchip,pmu at the PMU
syscon that controls the NPU NoC bus-idle.

Besides the SCMI compute clock, assign the CRU CLK_NPU so the NPU AXI
bus clock comes up at 200 MHz rather than the 12 MHz boot default.

The power-domain deliberately carries no pm_qos: qos_npu sits behind the
NPU NoC, which is gated until the NPU is brought up, so a genpd power-off
QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..d10934c47 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,13 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
@@ -572,6 +579,37 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
+	rknn_core_0: npu@fde40000 {
+		compatible = "rockchip,rk3568-rknn-core";
+		reg = <0x0 0xfde40000 0x0 0x1000>,
+		      <0x0 0xfde41000 0x0 0x1000>,
+		      <0x0 0xfde43000 0x0 0x1000>;
+		reg-names = "pc", "cna", "core";
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>,
+			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
+		clock-names = "aclk", "hclk", "npu", "pclk";
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
+		assigned-clock-rates = <200000000>, <600000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
+		rockchip,pmu = <&pmu>;
+		iommus = <&rknn_mmu_0>;
+		status = "disabled";
+	};
+
+	rknn_mmu_0: iommu@fde4b000 {
+		compatible = "rockchip,iommu";
+		reg = <0x0 0xfde4b000 0x0 0x40>;
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clock-names = "aclk", "iface";
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>;
+		power-domains = <&power RK3568_PD_NPU>;
+		#iommu-cells = <0>;
+		status = "disabled";
+	};
+
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

