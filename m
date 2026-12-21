Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844554;
	b=W+CBUPHQC46q2g6ZYNkIAFxKwxh0pJ0xJKPdVtDtF+u8ndWuC+7Cl63bo+KTKP+Ynl/3
	 IZYIK9uY6A3cB3ZwQf4yHNf+aiVVtuB0ifnii8mJ4sTP1APsSn9HoQRU0EpEXzNYm8ss8
	 6+GEmCk9WD06cHJl76CvBncRvrGZRWuVrv121vxTJJC7Of5locysjlqCmjhIJyTgMSqAG
	 jQlqLmYIc+Ilur4/D3E468isUnSNPL9tbd8CqjIJobTX7mucQwf8OkZihy5uTuxNnWjo1
	 ygH+VwsSkBpWo9LHiFoDbjNZjVNMVimnqw68R+XGpmVJIlXQ8KUpzVIEkVHfnq17bzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
	b=QtRw8fc3BARbXW91icb9Us+jGK6+Vk+H7OuT9AIREUAxsvJTGKiYtKZYL0DFyeFcIrsp
	 rvcVulgb5lrjCU0tNVMZL9QO7C679NohFkkA9uMhS7KrZRMh7e2GKwh2uilMlxUTXNnAY
	 TD3hBWa93b38iHm2MMcfjw0Eq68wBytPrckZyuZqSvmsuGauBELNF/h3XE3YSyCuJP50L
	 q0YXqMiBoXKHdmVZxZc6+c4wdZh7YOaSe/NMtxDmEyQyk+KtaUcoLV4q5tCEecF2xKX98
	 zF7LKfqLzgjuVAE7S4BIzEA4hurCxKsYFA+/nPTaELyg87fo8rbtkJBuV61MLcbeELQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nslSTw/w";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085F360A381D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 085F360A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nslSTw/w
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so23809165e9.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844552; x=1798449352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
        b=nslSTw/wEkSwZbcqmNw45eWnqLEOojSj6aybiFn/Gh1VUCiec2rD/vwVr5uIExXbdi
         ACsI9P16XWP4u72lgONF+xPBpbaK4ythSjSiMnq8iVhdfzG4RlLnhuGblvv9nIO/OIf4
         ioqnOVsxDRLfzuKo8eUAXjbnI0HOg6t9rbyPdoQ8ZAxO8KjIvjD8EvG/UM1zckNXacmD
         eVhBpZwtiZsKhkXgKsVkRTAg5XRaiSDwITJCOdB8EfBoO1wvNREMBK+uAd5Vy8WC9hgF
         6WeYzA7lCVBfpx7N8vmaH1aRtFHO4ewYuMFeiDFRm9DXF7m/D1zinhmrQIYnAeKyE/jG
         lLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844552; x=1798449352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
        b=w6js8Gvf4Ut90HvqCwzWuI1Q6jn9klsCUA11VeMexYDz6i024chJ6hoMAwAP/hh29T
         TQl66qkk9lktLRmme+G+r3bfQbTaG4AqAGbbYVCTcwfaHAQyRENoqmu84+urXfs+66yK
         DSzOncE8T3yEtY4WGXudVneVwOghUDqJSDnLodqmGihQ5HR8j2gTk0tARqcZXG+Zs1Wh
         L2tYXQJT4RAsa/PNtGOi6NfXdJSSilZeD/A5+wvppxeSFqgD124GFE3++zLdA9wC5jHo
         c4otXM9OnkLhne8Zc4DIPzHpus1yva4f9cqifYe2Te3HNsp8bxJrliJyZrz1iOGkByxa
         JmhA==
X-Forwarded-Encrypted: i=1; AL+hErGtD5NdSyOgPKpC6lAmfVOKVtZ7YQI5lZ9DVf6rGrKxDZWoTx+ftDiCZ5CWFfnUBYOTx/zhst0LFJLU@vger.kernel.org
X-Gm-Message-State: AB4q+uER0zhPYNa2rNlqx0JfTrgWd2300jvnzbhIjrxqiiUtnAm6UaWD
	Kk/13NL34xPrGBa7TFo3Sx1jOZX/EXktJtRZhe1cePsCWsk1MxgqgZSt
X-Gm-Gg: AZFdTZeZU4o8gDQ6MGXxX7yssMbjOdH4NhIlfEeTjtaus8fB6XdgoRuHZEj4fsTpeEi
	esRVqabcWUulNEjSeWB238uL3Ve0v0idQwgYU+HEE78zpP008Jd0MWAxcCuWG0h9kuQaM795wjp
	N6R7BXrBOL1zBhRpH2s48iup1WY12KxcMJCi7jotX4gwybeI+M1i7UnI5i7L9ecbOXq17YNPDVE
	qs/kgrFiwXWVNbT9NdPGHYIjE6ABmCqWcTeWGDwRQ5iQwfrYyVhS3srzAuAlphp1Pjg0NTioB3i
	jmbsZAfog43rGQuGin6I572aId0LVkV6qp5JOJeNNAwHl2lVXuJ3Ru9bir8SxYDz4Rv3vGA9j+J
	wvtSk65HGhlWKAvKIMDjN/dZqwrqkUlPgsakKdUxOnjMjYJhftMLw6unPkH+5s/rMxnXP05p1Tv
	fC2BD0B8Q1ghoz1vWLrmi9xxaJUejbijy7qRdveZ+bl7wec1mbXo2vAofFZbhS+xMRh6PeAqJEM
	qTzr0nXEBEty4xGsGd0KXMeHY6a2SLlKeFFoSXmLYmACzeq1SwcXPgRv67DSmFi1Z4LPfZ4JVFk
	OQ6Pq9GgxThcvAf4n3SVPxgPPbvwZnG2rL5yAYVqb5Se/JyFd4fulsL7PLWmf1TJXCvX0A+s8IM
	TxCtV8VQ0UdYwOHYmj2sJMRv1E3e4939PkcDiFx+6gw==
X-Received: by 2002:a05:600c:3b97:b0:4bd:c852:6e57 with SMTP id 5b1f17b1804b1-4bdc8526f7bmr12117955e9.6.1797844551830;
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Mon, 21 Dec 2026 10:15:46 +0100
Message-Id: <20261221091549.17221-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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

The nodes live in rk3568.dtsi rather than rk356x-base.dtsi: the other
SoCs sharing that base (RK3562/RK3566/RK3566t) have no NPU, and would
otherwise inherit the (disabled) nodes.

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
the NPU NoC, which is gated until the domain powers up.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 31 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 10 ++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..7d16dbb27 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,36 @@
 / {
 	compatible = "rockchip,rk3568";
 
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
 	cpu0_opp_table: opp-table-0 {
 		compatible = "operating-points-v2";
 		opp-shared;
diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..0cff4f920 100644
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
@@ -572,6 +581,6 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

