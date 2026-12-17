Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466661;
	b=UBOBb1V3dbkdUrkG4wTtHYtkkxDvCrqhLJAUPWk3rDkFsFvVPLrqco8tZhriui0Q1Mib
	 Gye+fk82J+Xs4WN8AQMUSMtXXJvgRfaxa/RzZ9mq30TKr5oSLjou8chup9UeJ/xl0j0qa
	 Tpen2oIM8F2s5urMRY2vzXX5obJckeMtqZTt4Mv8hTkOzy/okuAjZ/qZds4v+Lojo0c6F
	 hjVSsWRcqc+m6dWhgho6ZOi1L/b7OEe4ijEOu/NTP8e53zbvsFwAEwD/OWc6nieR+9DKn
	 fh/SE3Tdf0JISgV5vz0f/Pr53TTsmvSkMFm2A5I887jlLyKRL9/+Z9me7N8itUWsJ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
	b=3YVdISQT9/Uo7JNj8PZ4x6102kTaUnijaLyged9NzIB3nK9F98kZevpQRHtQ7V28uEJR
	 fxkWAypyJ9pItPK2rNhL2i96z5nToMO9BWceDA8/xWUZeaz5QbUuKI8xcMgH7OoyxOx9P
	 R8H1DvffI9rDCgLV3cLVfTgGkw04WDsZDvKeB4l+6NnchE44H3NL2bZnk+vxmgBNpivxJ
	 pe7nqYI25TxGpVO4VksY2LiAgm8ysXL31drYdiMTOEE89Wu8KczwV1HSg+0O0HECQ0PXp
	 moNrAy1hVCV17bGbnQcsa09whbv46BFNAriINth5o6j/o4uY5GU4ESLPKETeb6Ye4SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2yJ1s6j;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13586606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13586606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2yJ1s6j
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso96802f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466659; x=1798071459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
        b=M2yJ1s6jipjmf7aOUhLGxUp1Jn76/FtqJzRPm25tslaGFUoYr/aR6kTCaGreaaDLSt
         iFVuIQnAcDh7a4eNajXnltmz0ns/8tun8AAW9LBq3REXTUGLrjKH9cOFvSqz3T/+P0Lq
         YkAoeZ45+xhMAr77PQyKdb5nNp/k0F493g2ZE7V4ULId3mz4zCO24UNTjip5dcOVClm+
         xtB208nREAVZ20/5Z7Qs//De5JDnhYrFRtEBrxYrr4pc55cxgIxLGaTZrxbzeQts4qx2
         uoYQc5oS974nZsO7oT7WwYhOYQqQQ0a4X2DqHd6gsqPiK+iyYLQRwNEh8IK+ezvU3/lG
         32zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466659; x=1798071459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
        b=KCam93TuJPBW1kvxoEgCmE1QdVOwxjEVwb1H+mkZ4X6XLW6Q2L3lEfCAh878+VWt0q
         JelEy9Mw6LXzYs3slyHywRGB7e21vw3oc9WWfxJAeSHraFHwswgg3PLUPqTO3HOUJDIj
         i/5IWnpmxRc1qMnIRnyecA28SBv6rbn4zN2sPrCzjbT2n53zFV4qNBj6f4I3+u3AaVL/
         9Szj5AGVGKCsBI/rQ0YxqzTL8eVzBO0B8HYGtFvp51T8nw/ozvT0rrFx4uCHVh6GvIVZ
         QOA5Fg0bAnjfR5IT1NDwnwvXpr6i/DsdLV+ifT4OP0uceBSYZGG1PP8OUOkszkE391t/
         tp9A==
X-Forwarded-Encrypted: i=1; AL+hErEm96mTWnssNmFV1iiOKWUyoIs0X0eC5WQ+7+ttPzLg7GCYRNM3r5ysVJewlMTCs0Ti6wwr9KOQh3wt@vger.kernel.org
X-Gm-Message-State: AB4q+uH1VK5+fTllqviMkwFaovVIAx0/yd8gLFUMiM28GUBWEcexOZLu
	hxL6iseZoFew/yy3Ezwd1Ua2U89BBgmjZ+1tiLTp6sdl6RGIjOXJud20
X-Gm-Gg: AZFdTZcnJ8X0kioI4WJA6DbZBh9lf5+U9coE/dw+bTj0LoEEp+33MsA0FPqBFboe96+
	hIClbfLg6CVBbZIvzbD7w8IfiEUuvzAQFrQS9Alvib2y0oGMuNDpRbRu7E4uB6ZWZrETFVaTPR8
	F/UjfeHSydjMxAR5jxq7ezGR+EGVmslaWIpPjKBRPIcHfvkt+/KawQZGsQ1UJyN9k7Swc1vqPp8
	KvEcacQhgF7Sp748BLz9yZ8WczlFsywra8/fnLXA1+aBwmbUzRMR387fkL/inVndlwneTIfjvAI
	mt8vt6weLQNLx7pSniPkMDAcnoG9WzKh5a0DM2ptDiPU4RJK4ikpW0IgbgcQa8QjZBtbbBiGe2k
	chbjW8zL1ZsFClJ+cOAYw+93bsu7mVzKoemiPDQX3L1RBCMIBGSI52yFgoohnD8a9r5SowvpxxH
	W261qj/0MOShbB/3NZSR0NBXIDvkdahI2Ex5gHsfZg6tgWhmYXhvlFzGG4jderGSlIRsVB0Lh6v
	vm2zLzaA3da2h6VMoXPwZL1+nyWhKczvIUe6Hbf+3Uw3AQK48Jazh7udWs/0mKq/NJGKU9+fw+h
	S2zC2iAy2cU6oV/NLrw0/Sb94H99O+VnRGjf7ozC2XkW3ax7TN6k38unVOmkoTQpp+tt21k13Cg
	vtLKr+VWb7GIi86xXZnq26svqDQ==
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr119966f8f.9.1797466659342;
        Wed, 16 Dec 2026 16:17:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:38 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Thu, 17 Dec 2026 01:17:24 +0100
Message-Id: <20261217001735.3242899-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, in its own VD_NPU group.

pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
(SRST_P_NPU_NIU) that needs this gateable non-critical clock.

Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).  CLK_NPU
is listed BEFORE SCMI_CLK_NPU on purpose: __set_clk_rates() applies
assigned-clock-rates in order, and CLK_NPU is a writable mux, so
writing it after the SCMI clock could reparent it away from its
PVTPLL parent and clobber the firmware's clock configuration.

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..99d297167 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,15 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			/* These power domains are grouped by VD_NPU */
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>,
+					 <&cru PCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
@@ -572,6 +581,36 @@ power-domain@RK3568_PD_RKVENC {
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
+		assigned-clocks = <&cru CLK_NPU>, <&scmi_clk SCMI_CLK_NPU>;
+		assigned-clock-rates = <200000000>, <200000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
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

