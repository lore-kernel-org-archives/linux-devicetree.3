Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942838;
	b=GXDXJDSTvdjL17tDpmi0P5ps2W8e8NmXUggTbaXE2+e4wEdJMQ1kftrX8/LlwGJUxrWA
	 FvrQU6ZLuXwel87ztJrZEszwFkO0/UTs7AH/DOVJ6H4WFaNRiGKntRcX4iYUG0T8/kOBS
	 o/Lian1TPb1oxD5EaXf31PVF+QPT2cYTxpqWjlqqUiky5z2NF9wGR0gxbnMPykp5QUHut
	 xsFJanLWCTJLJLVysWAMHjr34ve9gG4UfxIOgSpzJ3b4sqS9yR+QB2b4Lh4wYSZZcl0jL
	 yLa9PRSu0FPr5HKwGKLHBW5FxRPBpcUHYazP9HIpAYEGeLCmhy7s3+qLb3oLS0JfIag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p340duWlEgTkTTKST537EoKDjHhyim70S+KZk7gYEHE=;
	b=tHYHOUPE53sYhb1xMsbqQf1f80OoMGPyUZf3G7In2/bc7x4JeEMGpWsCX5s0ByNO4zcK
	 r25E51agwjBLoepZ0pkl8gt+f+nVR1RHhdTpPi4v+oc1ENWYTobpCyP3V3hwVN5XCe1k5
	 wzHpfn2T8hB6IBrY4KUyQRQpiKKAtTuc8d3SV6zKw2iO2srTSN/bsuC6ZkvMHnmOKiWiz
	 VKnBIxNdtX58Kn5/84ks66VphaoX+rRdaHf8L1vFJymfj45R0opxfB04tZK24/81VVMHt
	 mU4q9q8V/osAoJumY3hDN1PH5DlJ/3/kmJ8Rxeexa8m+jdNNxjeucm5ktRl91r3zIiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/RNCnSl";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5813D606A683
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5813D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/RNCnSl
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso6858165e9.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942837; x=1798547637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p340duWlEgTkTTKST537EoKDjHhyim70S+KZk7gYEHE=;
        b=N/RNCnSlFJ2coTUUYEAHlwVJuVZz0ZJmzB5Kvu8IgKdQcLFQy8VamGPSX1k4vyNOi3
         8u7U5FrFo121GOtPnZ6clTagKpRuQLsWMWMoC6qMhMA+T1r30NwCf2X8IlQUEC0CvAvK
         E+VMBbnHnGSrCkaD6TqbMq/S4rEXkpqzW34Xh0HeUig+c7yE5PLPk5qk24zhNOqOQvT4
         CMxqe5vIy/GQZ5IjFdWXnQ5kRjaFikb0I48mk3+Cn8vv+MbCoXS13WU3rlqRhoHzYAml
         AETvoAvbUEEGYeXM4k2znc1COaQbd+KxbNqFVvOkq7UMCiPald52F6ubA1V3GfkESZSd
         1VPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942837; x=1798547637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p340duWlEgTkTTKST537EoKDjHhyim70S+KZk7gYEHE=;
        b=ObErKI2OerhvV7VJxk05zCWwXUZF1u/RnUp6dvAYaCcbEjl5Lo4QX3bM4mna4dX0aP
         scdDVTxHDXiN6zAP5S9JaXhDIg8RJmUuLMx9deG0rt4qb0230wx3z+t08nRO8rLYCjvV
         vtQkmempkWd15PP3936Mf2jXNu5A/M9KTLWd82smC20V8jbEWx/AN0ra8HsLTQnTfkFK
         SUGCUUy6q7JRaIuD1kqhLR9ks4qWb884IoKzRbZYrjO0E7O6MqJSp7vNPDeBSuqk1Jwy
         rIxN8jCzqw4A5qfqnZ3/rzzefj3kTGFjKvPd2jFLrW8RYTMSVNOXLHKS3r3p6mFtasR8
         qV6Q==
X-Forwarded-Encrypted: i=1; AL+hErEDLN5Vf2SEtLoXvwXDgcQs8/artFh6iNSt/SZ+ZR4KvcT8zOBzM/H4BX8POjW8V4wdiGj1XF2YUkCz@vger.kernel.org
X-Gm-Message-State: AB4q+uEzX7neqNPFfcivkXXc6BSiVB4tSbbybki1NNZiMIFFWu2NJYmE
	gNT3B3ZLytRD062sSruqixhT8MLO9Okt5nxBsRLzbOyJuBuPMzq7onKA
X-Gm-Gg: AZFdTZez9EOBw1jf26zbGqP0nFdHBtgiR02WSGETyGxH1JPREfurr9eM++TeLIItq4b
	H46oHXAAAJfkECNhV+6OPEix/eaCQQeJx+8tvIYCHRPF0C3CSwoZ/YOiz+jWRNziF7YsWc60hHj
	R+vebsZIS2zAPmxbLKr4m7XJVZuhRoXhOdr+LijfspfJa2+NFCEp2/hZlbTddqJRYkU/3dih+D6
	asvFWyuEMsnw5DsfD8MvsPLXvsLoqCYq1JdqzDMnszTLoaGsks0p/R1m3WdFZ0ukNlOKrAo3EGj
	1grWqSKfdudPjibxQ3uwStxGn/LZ+8ta4CRrZToGlg/wXRWHLLLmMFwx4xBj6QY99xcq1m5QH3r
	40lb8Sckb9bFSd/ORbYHZCUxd1bozoK131DqCJL0Ijzyouja8ZZXOObBnIAJCQYwJ7aO6/WIX2m
	umIJvtUFS3BNtO0HGMnlx2Wkb0CsVOrOuy0/FjWehDYBsWQUCpPakwrrcOIvddg5iqsW+PQaH5t
	W1rs5OVW8gf1a/tEFyOjKxK3ery/3zgTYaoxMK9xofydMfAOkqmTamINeQO6w6z5eGYv8csl8jb
	5eaK3LLE7sh1dCQxR8b6Frbujnwj8S3s3dFgS1FsCi08ArviXYfwwIgtSpDUaye5ljYbinS0tzT
	jH1eSeCdtIdKWBJzL8QEA
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr28055865e9.7.1797942836695;
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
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
Subject: [PATCH v12 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Tue, 22 Dec 2026 13:33:51 +0100
Message-Id: <20261222123354.89289-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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

The nodes live in rk3568.dtsi rather than rk356x-base.dtsi. The RK3566
has an NPU too and works with this driver (verified by Jiaxing Hu on a
TaishanPi 1M), but its MMU is a v2 revision using the generic
rockchip,rk3568-iommu compatible, while the RK3568 NPU MMU is an
earlier v1 revision with 32-bit DTE/PT fetch (the NPU-specific
compatible added later in this series); keeping the nodes here avoids
giving the other SoCs sharing rk356x-base.dtsi an NPU node wired to the
wrong MMU. (rk3562.dtsi does not include rk356x-base.dtsi.)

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
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 38 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi |  9 +++++
 2 files changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..94ee0c6f7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,44 @@
 / {
 	compatible = "rockchip,rk3568";
 
+	/*
+	 * NPU and its dedicated MMU. The RK3566 has an NPU too and works
+	 * with this driver, but its MMU is a v2 revision using the generic
+	 * rockchip,rk3568-iommu compatible; the RK3568 NPU MMU is an
+	 * earlier v1 revision with 32-bit DTE/PT fetch (see the
+	 * rockchip,rk3568-npu-iommu compatible), so these nodes stay in
+	 * rk3568.dtsi and must not move to the shared rk356x-base.dtsi.
+	 */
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
index 1a4562df2..76ffb110b 100644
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
-- 
2.39.5

