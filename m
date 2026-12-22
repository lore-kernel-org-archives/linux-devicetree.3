Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947088;
	b=0prSpVQnc5IJ6NMMcbOcdRFivph6WfQG9JLo3o3Fz5BSd2R6XRjKooOxecsouLD81u7K
	 pmMV0tWdfaxDzQhhWq+pU4RDNPdvpoPNJscXjtHL+wiFhaSnw1ueJGUujPo3AS+RxzYhn
	 JpGPFBok6jclUPuwYLmpIo4tl1bSl9hkKm/weYCTipgw+3qFs9R4tM9uCbnxfGBS4Ta8n
	 yumarkFxj84OSttXs73uYyRzEMEbdKUTxI0NSjF7CxOlALwqQkEo2yK/M+iniUFzo5rfu
	 ggBnTxHe+7VZasi/+Vf2c5lbRQwo1g2EgwGHB7ar1eG8GTSCV/AkXSFhycemGTRpSuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hZT98k1q5WjvEKxFogVWUqoWmF2wNPm5DtB0WheQBtY=;
	b=sT4CtbTwGhO1+KKdg8hnpRe07yhzVY7hO5lWh1Ky9QDVZOglJqf30u9LNjrmOZk+3L0K
	 e04EmX/JJoaVJiXCgp+k7sMimVuJZfXvhKvHe5tNY/+pPCtb5EREq8b50nrk2U4J+bbmV
	 1IHHWDIbkxxBYYO0gN8OEhwtI664ApsVVelseaKHpfI9OGq5UPjfCe5rr4ClztXyBFYv3
	 5Ex84nMFZ3aE1ecPPvwXuYXhPN3iCm/rQk3x05CPdbwU/6IlICLZexKfY5EuJN5/p1T40
	 AsaSX+TSqgpEG2FQqlrUobsg9sh6B0dZIjz4OVnjh0XqEM2G2t8rDAfS+W6BJQ3f1BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U63QFjJ5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C55760A262F
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C55760A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U63QFjJ5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so638968f8f.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947086; x=1798551886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hZT98k1q5WjvEKxFogVWUqoWmF2wNPm5DtB0WheQBtY=;
        b=U63QFjJ57QyGh5PgfWMl9FNKaFBwDNkL4GM43nxr+BXOwiE1ElvYZ2uMS7P5uoHAl2
         61q3FCl1eKLAagR+Qyeb96IzLhZmjC80YI5v/ry3/7ey96YtkxKwV3RD5w/KEyc9LB7F
         n+qYT4hfbBhe9FOjpbUtdYb8kxDALAWcqpCevmxoBN5V30m7+sckxrmTes70YH8Ty0JH
         rlt0zvRvSB0nIRqBa0WNCvg/jxonGux6lX3oBKfAGo0aoDbHy2PnJPzn8fJfUVufJFMa
         tgGCWztXDsxtlyQh0Sf1fsTQM8lgPTxXOLAtZTPgLzZTliFmuollJ6sxpSTFx5Xg02El
         WZjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947086; x=1798551886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hZT98k1q5WjvEKxFogVWUqoWmF2wNPm5DtB0WheQBtY=;
        b=G8qzbq+ajgFFc0kvbo3AmF3aXvNDe/1t57jTkPYwAuWSmAmaGuOaP3hfpp3D+ySvbE
         TZdlodKpwnc6ilmKSfF7sk00kJG+LfI765IIVrlynP0XsjXCZhHfq9b2JjiWOdqePxHf
         FoDjM0dhYtQOmBxRrWs3pdWZjcMHwFdIc3AU2K+JuvtC2msr5lYHsAlBpzRgdVxCWtCC
         oXdYUFHP6u4r6mzyGDoy/yVKsxBugPiDDJ0Ljd31O5Xgr9wCzGQGb5x/ukhD/BcgpQkh
         4c2SW/cXRxfzJV5qTsyUFErR55iNbDz0jrLM1YRaXcnasuzYBLAbUqFENkuzzjVUcrow
         d7wg==
X-Forwarded-Encrypted: i=1; AL+hErHK/vuwtEVoBOuxIyyU3aHLXjPL054N3JDROrLsibVKyICPlsgdpaNBv+YTWhhdMXHv8nF7WClkA5GW@vger.kernel.org
X-Gm-Message-State: AB4q+uG2nQqXslpd/pcKzT4GcPBPPB7TQV5YCseDANe9A+udFY0Zzy4X
	u+RHrJ3Ywg5rl8B2uWQ2BzsVcGNBPrMTzOn2pnK4C38pID3PTgRtWJA1
X-Gm-Gg: AZFdTZdIevBDjOvgWCXgbOQLFE0QJLeaqNwUaWLs1608zQqxoNILAMqzTdD6WAAy3z9
	AZR1XuV1TRZ98AUdI7WW5D4LUI+bfha6YqjUYkDkdjVl3epfDmRkvNT2vYy5H1bjcsgQEcxN6sK
	ARW5eJiGnP0qak20HLqDttI5vYbU1QkZCeGufR/bMvcXNhPPCbrVMad/N3Dv17cJzUMsXk3h7IK
	qQpRvlkNRj9p8LYJ7D9Z8ielJQZnlpBdzRc7UwolvPE5T3BilGasoPwsPKV8xHjiMzVTUP39/rb
	sg3/nb+HJjxgQFcfdjEFqi0JrFPEsnLy24OQJt7sTcD3rEnA5ymJOSQLNXBJ83JrYG9NLpRV+og
	EV9mZFCnGUG+p+grfMIj/O+FXiA3Rk6cc3FywA+m11HCSvvw7KkDcdr+fGPFSRuy+snxr9lHkTU
	CubTh57BC9iq4uxctyk0OwA5VQCVp4qTDaAMCdYPJwm/IhEvh9F4f0++85WjBu3dJaCEu1KwJ1O
	3tRClZl7CzioJQqrgjZE2jb60RFkgL+i6WaDbJzDhg3y4pQmP77xvUxrc0mCtyu8J2lKnz0LVv1
	gsHok4szkQVu0fC3AHfBHqSsyL1UjtGYYHBbjaOX/7uyccWaI6grItzEaaZD3xULbB4vEjiaDzm
	JsQJmfH95+aeJgkg+2Htt
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr2784325f8f.39.1797947085867;
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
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
Subject: [PATCH v13 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Tue, 22 Dec 2026 14:44:40 +0100
Message-Id: <20261222134443.120120-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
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
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 45 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi |  9 ++++
 2 files changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..185595250 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,51 @@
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
+		/*
+		 * Only the CRU clock is assigned here: the PVTPLL compute
+		 * clock is SCMI/TF-A managed and must only be programmed while
+		 * PD_NPU is powered on, but of_clk_set_defaults() runs before
+		 * the PM domain is attached at probe.  The rocket driver sets
+		 * it in its runtime resume callback instead.
+		 */
+		assigned-clocks = <&cru CLK_NPU>;
+		assigned-clock-rates = <200000000>;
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

