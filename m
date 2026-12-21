Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854240;
	b=CKeBqyJShAfMOMNbg1KYUZ1DUdyW6CnzpvgDbBmSiOp/puOa2rsy35Ca6pCOg8gorSYI
	 jdtB14kGXYvVlUZ7HPDYOUa/MXn15XUpO9lwNZO+0q3Ks89tKKa/tWYOnnkCzh13nd823
	 dx3R4KGEAu7BdIy+BV0+7AeAQvWc9jcLSkMHD5T5Pr1gyrSOVJOghHrahUyoFtFJjTTE8
	 4sDSIKqUcCPZnROZZ2XP8HpTCmI/wlWaOrpFS8fj/wRIv8TmUjC74wu6RJqUA3UGOlJeQ
	 9L7I6Vw8/a+7ruOY4Vv9v1smxUktMoxVyvVJM4WEZrooz2ou68RH30zmFzHNvUS+sYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8QTA8o/4dXPM+rhXJH2h0fJp7cpr8GX0nsyrKdI4jOc=;
	b=GtrBgKx/bhZ8hY67k8teBY03cqt+Bh1age9XChuj1wyQ/qkhllHf59xUNpXHldnuqgLf
	 GyUD9UaIiW6t1kUzWdxAeIduLnKoX3Pkcogwo3GZVU51ILD9oHHqki1BoiyprxgM+csSi
	 RkshFB9KzrhrfEMjEfJDr7Ak/ZVBFV5XBLC4ZN27tSzViKrOlI+Xjxrte+9Wl0OUGWvWP
	 dcvJyHid6zj6Rj1Q3Jq4v38WJgBVDy19OrP9esnbPGjcfYW7metzBDv/qfslf1ZATrUcc
	 m4ek6F3qmY/NlTaZf9GUiNhuaDB8LeM6EFvZXEA/zR7g6sfofGjF88w6ZKeoSaqjYBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbZNFA6i;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D9C606A6A1
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D9C606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbZNFA6i
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so24925245e9.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854238; x=1798459038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QTA8o/4dXPM+rhXJH2h0fJp7cpr8GX0nsyrKdI4jOc=;
        b=fbZNFA6iQ624Yc0ez1OL/9E6eEyHk7QfU/bNhOhHbX4SPI5z3YWOifmKQDrVtc7Jdf
         1iyp+4GFmNkuAqyrY4n138+WfrQJ/0Grm1PtwRjhbLuHR71v4nHrmec4Z9eNxnNVxB00
         A/bvNU+70XdW4baNhfpwYgNbApeNW7c6pFeLiKXyi8I3g3tMKPIAIGmCRX1sDKZ98acH
         2VfOr4DL7EEwQ7yts6y98F5C4UtE0XQjhnhGnc/ktaWwPSQEWGtciqgiOXDJFZddST9x
         Xtw94jKeCPCv85McSBTHPrjviX/iA0b6mAUS8QsWPL0eTG3LB/jJF88pmUM+Ph3lUXEJ
         GOlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854238; x=1798459038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8QTA8o/4dXPM+rhXJH2h0fJp7cpr8GX0nsyrKdI4jOc=;
        b=Q4BsQpKLQO5pXtSN9xuhY7RGor1t0JQ11IMyhnPdLUd4y6Oa5HZTyugJNuueZdWocD
         E+/in2eC5FkNB0mOUkp0l0CfPPZD43P7GmzhLqFTGWgtvmN8cXPh/VDkX4IADr/Da/2X
         vSI8HA9gfdYArmyDMfIph26Y6+62hiW9ShLBTd8doMnQDAe8FO9Q0vAepdj/3TnKFgM+
         m9v4DBMo79LxLDKfz/Qbb8a+OA6oPj+Mp8Ky5BMxIB9zAcmeBHGMirdW3/z95al8tbWX
         C/EYoR17VC4cVab2bon8/UiwIOMOLY5vh6PaX8iXjSqzTo58JaxXg6pKcWljn82XK/4h
         MgoQ==
X-Forwarded-Encrypted: i=1; AL+hErH/7WaYFP9m5i89S1OVNQ+We92rm7ROJJA4fqOym8J5QVOBIISAzXpOZ9gKFLci2Okd+h+nwO0cHU5d@vger.kernel.org
X-Gm-Message-State: AB4q+uEPOMwYn4UMQa2jKUArqIP82rWO1rmZxlEKVuzljoM4kyYeA/+A
	73YiPspvvD+/5mE9Cn8FA4G3FQETlZ5ToKKMnsNr8ZUOgwNRsYYCJ6rU
X-Gm-Gg: AZFdTZeIK4t5TGWgn6OxaMwaQ/ixB7PFU4P5Jp53cxjEzApOXq802WJQT6bFd3EzkLh
	wxsDwmy5JYJyvA5c7EXyWOPV4uUshPj3R1h4nkFYSOnyyhgoYZlL0YpEujILC46crBLCiztKBCF
	evyoFnpvJMTTKsl7EWcGPB0xAvMHpNwajp/9xlbb4RMhZ7m2P7Ub8vydmLyj2gHFFPZT0SptctO
	MzCPRO4jgkUQu8tn3/8d0UIitze3eKihcC/bJxVVqS78XVh7YrAleFjo/JoP1tDW06h6ef7quNn
	fUCr4QNsMMt9ThDC9gnEKtiJW+r5DH1NmeCCWIe9KkskjeAlvYvNid6C0iPnki7NKmMOsPfUaGY
	P919mo2TEv493hbI4k0+tSLyu6kg8ivwFeUVxzOywsBde8TrlvzLUpX3Gh6R3xuM//DxUoiMHXt
	gUTmSCQS6TFdxWoiFEETEI5KejULwmL4Q5om10QkUlSorgiVDY/7Xo0ElCDM7e52vkgc8u2s1+F
	BkQCvj4IFlLJOCiA5qSfX7VWamaG/sqNgW9fCNote83qYzT8VQu9pLMkynhRh0TbbRVzPmc0ode
	b0eS8IGCoelmYBDJNJghEQ3UFDN+lGagAmGTWmoyczk5Erwuv3jP+TrNbBdfhvmadKTnwMgxc6F
	MOpL/lU7M0wT8KIcQ6lWb
X-Received: by 2002:a05:600c:3b8c:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdb28b6323mr107972465e9.13.1797854237809;
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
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
Subject: [PATCH v11 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Mon, 21 Dec 2026 12:57:11 +0100
Message-Id: <20261221115714.99826-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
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
diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..1801202f9 100644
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

