Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408708;
	b=f/xOHmjQNJagnzET2fkS4OugK26PpeAZetuLc8lu76PR3GZEifp7n9YLTOMXIbJis2i2
	 UcuzMyeCZhw+X+ulMl7n+cTNp/4b9SsIz2RaKofJdgDbBC9pTJNu4sODQAZoJx4ZyIsxD
	 e5B7T9u5VJQz+fgQJ4dKi5I/ks/girnd3yP/CMdn2aG86m5REY29Z5pgdM0BZepnwYwkP
	 n6VTizU2h7G9oTlAKQKaivONofVcAz16JTDK7tKDFmlenVyJvE2rWT1o85sSL9L/dqEgu
	 7TA1FiJeW9yuc0AilhZ6JRpinIGTzFCu4fbpaa5JX0Xw+PaX+BsEt+Ad37veKY8Xfzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
	b=q3LB5wMuNcy4HVYNwxz/+Fug78o6JNY40WKYONUKx3uOIwfbKF4flqi50aZY+M06x1Hf
	 HJXDTFQPwIWrK2JeXeqH9lahqxFCFg5r2K2p65ApGPoNLByScTw3eSGKRrw0KCe/9MP48
	 yzUShIi29jQQWus5Y7PRqBvc30JDZry21FPS4MMI349zSqVeuHL7Llw9YN49v4IYNUoEB
	 pMv/eO8K9RmeO/QAmSG5o4fKyndbkW/R8jY6KpofAqEWBBPd/sbsWZoe3L4DY7iYvmi4C
	 ibxnC4pzAmhx0acwk/WwApixO2WfW6PQ/Vr8A3SfPksVHZPQhX7ec8Gl9sDS3qV0ZXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFrb67nz;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56345606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56345606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFrb67nz
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1283257f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408707; x=1798013507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
        b=JFrb67nz9hLip2Cx7FhW1Yv1+cf1Ta8jv3AWxGNndK7hvyZI5s0G8ISi+m8YkEfqCX
         7OdOniYDYMM0j1oOLg/JZsN1shLz2GIr3V0GvSzP3h5giyMxVgYsfCIjrXmp/e/3W0oe
         mW5SbUezzfQNfJcb7xyy2jRSa2nAS96jtXYVNKHM8Fely9Wmt/PfoltM/heMjjJL9esj
         MRFs1qx/RvTFC4hH9EbGLr6nRH1PNaEuJurPWgaS2Whwer2DtFHrVufhIvXl3da19WCX
         23RIWuWblspGxRf0eK9nn+S+b9fUwDbaqPoPdFfHs4eZA2vxBdUszRNnh+0k+MN8akpj
         ip3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408707; x=1798013507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
        b=t6uX8I3brMY3U3nFZYoqRPcGrrMAD3VohKUvbftun2j0UB2PElruntUV61iLZxvMi+
         pvO9+PNIf8v60j3rb7hhKLjCaIjz5yO0GIrt6J0Sy+nuvUBMsvIqN/k5zDHmTH257InT
         DVgzSRFDIyhHo/ODwmfNsibES7TGDQRBn6/326DTC3kf8pSeabzE3UbPL5sIahEtvJXv
         kevSYZhMPFAprXEQcDlEgjRvS9/zXW6vhkus89+t78G0WWAohpVbfCnIQdj3xWMDqwLl
         luPdnhn9LWoGdxofilBwE+r3IYEh2FnwPsLVqt07oImgkuv4uk7x5gdFwAgQuG16RAK3
         ZKrQ==
X-Forwarded-Encrypted: i=1; AL+hErHetoLkQKrwHOa7Xu25/OQi5cTn1GX8NxjtU+p6/vi6UxJQO77zHiJT9f3nCiUge0KNbpX0KR5mP64v@vger.kernel.org
X-Gm-Message-State: AB4q+uGOz3JasMT9CjUc897SpkemfnFwb6EmUwvrNRX4VEt1rgkf8aPV
	kGnnOTybjNvTYk+8t+FaQRJd3bXetwGEY/JV/2C9ef2lSniarC6nkhUr
X-Gm-Gg: AZFdTZfUp/Vex1yA22gtIaWG3RvY184oCx7aeFb7gojQ1YjE5zLC6gMsOia4mgDGW0w
	VG5wli3Vz+GVSBx/sRUxz/r5VsrpyzYldnOn7tahngxASjS46MuHu6F2+PBH+05IUv56GX2eFeU
	vzVeZ/LkwcysDhZL59uRwYPkvCOIeFjCb1z9SWLLQfD49be5+ycTZK3grMlHygT5FNBDzy87JK7
	8IGGCIaz0R2ytjPPFECksMIW3dkTNhQwK4uSvz4T71tqEVZwUEIxDBKEXE1gXptRtMpQb5t6z1h
	/Wa2nvClrPKqEKVaddpjFNNQmr1SOus1DgPffLrQ6o6cndzEm/XoS/iNn5efnr9HpPTXLCl1lPJ
	lWoo6A1LpvigJqnizfoeBc1jKI88etJxwVn2QeN+LuZhPzz6XNi5pyXiRYRaeWvLtawhqMnBBSp
	KxSgVH4LpxkcaEytOjXyfy8oYr0QR9ZdINX9tGm/BXP/6o6TBMbX8kVmLMm2iFo9qkgAYgigAAH
	KjeLazQRrf5GQaFKX9ywqiPZbOspkJ/fMHLPfqPIPRZi1cR1aW/dOWnulhm/zVRlMLVjUWmpkhz
	dTYJKnqBfIn/sUKPHbqUkRcIG6RH5JzQ4H5TImzgObiateeZL86JPHwfQFXV0TTGrm7SF+l+h55
	/hsyqdpomQa8297mfqjeE
X-Received: by 2002:a5d:5d0a:0:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4ea5cea918fmr3326621f8f.56.1797408706835;
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 16 Dec 2026 09:11:32 +0100
Message-Id: <20261216081143.2332759-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, in its own VD_NPU group.

pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
(SRST_P_NPU_NIU) that needs this gateable non-critical clock.

Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..c366f9cd1 100644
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
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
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

