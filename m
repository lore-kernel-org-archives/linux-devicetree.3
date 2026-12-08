Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796702137;
	b=mDM5pP2QtpNPCOsa7z/6XEq4d81qbiKl3eJFvmzxhxUsMDKB3kY77MRZsIQyysedEQwd
	 pDs0s17xge3HdBcuJVUSIyVwyExk1t8wSo4NcmcMjKh0+h3deh05QLca6GqXzS4t+69RT
	 JFq4GkzhO26XFbYdQZ+I3ImSEwylSzlt0l45iJgUUpx/shAy/YCgco8P9RYT+XmVsTFi+
	 cB5/SzzULcElF2ncZMg3kpdgZDhDdh1CVgzZDsFOZ/NLYt7iPZ7mwQY3ykizsKJzdfdTa
	 nrGo+DQvSZr/SzCurq9bfKv3mvr8czF3KIBOOSY8tksvW3duqmwp6Vgq2/i4tjNAb2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702137;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IOhs81jcSTQ2cMAzN0GrKdOkIdJvDY3YHqv12WTTOZA=;
	b=TWXkPKH6Sby170pLPBz6x4Dky2g2iou+Iw18eTfsiq4hGF6YFAQ+AUmrhuKxqFxRFU8Z
	 VsORQAeNr8SQ7BVaUws0HJST+ArcJTrr92lcL6/TZFEGWLbr0lF0o66TgY9O3f54Yuuaq
	 U93vXax/fXlvuPtVRCzuP8KSKN1ZavQ+nHWa2sV6d48FeOwUENKP0Gk4c6BRq9IdrrUpw
	 cnl0KB1rdMX9RCYSGu8+TtlBXQ25C92WqLnvbIuFyKLyPoVi+DsHeqmT5d4T1ulo3yG2/
	 f3di2buCjVZABNIcXySGPCdSxdcJaa0lEu0grvCSdNwdG5WTeX6oihpldlB0Hft2h7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUiu5M1h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F12C606A334
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 03:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUiu5M1h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796702136;
	b=cToTzIhB/7UU1vvdSILSzGwn8e00A+y67bq1B8hu6ZFtr91pfIEOfwMq1ISsa/jcvbRl
	 JFL/SfTRFD8fMha5lovt8S9Rj/YjWxyJ7FWarVxlU56XV6G9wZCJtlhmhsbwCwN2LODKt
	 j/TwJUfUKEztKeKeF80e+VpvViVOLuzitN3sEefxczNgFaX9eXJStI0UWG3MoPVzdiA/y
	 alfuDbvAhkszJt/f5q3RzY1NtO//kr9WshkBHA9SDtspUatD3G+ELVuvXdCgBSxpCIa3L
	 gVydxAO26bTGhow2Uwnf6Mg+blpsiQeCVhiHitl7CbUyJX98JwcPjeGwWZjPOTZ2YoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796702136;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IOhs81jcSTQ2cMAzN0GrKdOkIdJvDY3YHqv12WTTOZA=;
	b=JHkqiSdCoB+ZSxeMfL+CJMbElFHu4xV0+yW/abES5qSdc/MqU4xNgvnAwA1YteFiE5x2
	 BNHdUWkyFsI0jn4Iapgk6PbBm9M5Rlt797ai49cLvd7ZksfgL9NY29A+MCWjsbNepWFUV
	 k73rTxLokp4WTeY5wSvyNyHsAj56rOKhF6nVkJFMJa16jhwL+z+vippHCvC4qArrB7V3n
	 ElVSq/n4Yh6ND6dg0ELvxFM/KJdELEOsJ/V1SDBgruiJ3GrJfvFGpfUwKeHnHnD5zqX2h
	 y3THg8aH7otYKSqQaNaAAGBQE4VNGCfD9FKrlaNjbh7kGjR7FfMClnfVCnJbosKd8zg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 419B11F00A06;
	Tue,  8 Dec 2026 03:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702136;
	bh=IOhs81jcSTQ2cMAzN0GrKdOkIdJvDY3YHqv12WTTOZA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GUiu5M1howR3ljCdXMbzA9oCwqiveLyW/H40M+yegHdYo/J08u0kb2xlRJDm0DXcj
	 yIBUbE3A2UqEDkHgkXG5zpqYcnH2x7dqDtK9HKpLqfgHxp0e2XGbI6m5PdlZyojisA
	 AJRIX95BwGwR3VAeen0psqz1slmLmiG2dwwkXz3DDSkAW/Ze/zinEizKh1GYwthgJv
	 E+VcoQ9YQQDIRPUWR7mz/MQcB3Yoa9B5/+DxzPCTb1vqjTpu1NO5QMqb5CmVfftVwm
	 eGT6+fYohX47jFBcQ/QNIbSp5W9AxBAqBmLR6N8UZhXVXcL/m6rag2a/uLJjYYs9NF
	 fgBHa0Fop8UGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C3BFB5111B;
	Tue,  8 Dec 2026 03:55:35 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay <devnull+thesnowfield.sakurapi.org@kernel.org>
Date: Tue, 08 Dec 2026 11:55:34 +0800
Subject: [PATCH v2 3/3] arm64: dts: rockchip: Add VOP and LCDC pinctrl to
 RK3308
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
Message-Id: <20261208-b4-rk3308-vop-v2-3-7697e1ae05c0@sakurapi.org>
References: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
In-Reply-To: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>, 
 Yuanpai Zhang <ssp97@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796702133; l=3750;
 i=thesnowfield@sakurapi.org; s=20261208; h=from:subject:message-id;
 bh=b5/UqrYFtgePr9wiGUXLWnOhmZHajkdk3uh5Z88jp2M=;
 b=7b0nUAXrWQk8oY8iPSIcjVskVPdDYnSyPwQSt0Dn7N+oFneqxWoDy7NTN9Nul+rTLyyezRYhJ
 YDXpEiS8t+bCsqS0Ry4DsGRcludlvXJcGXToc3QYrjWY+nNkzeaUH+T
X-Developer-Key: i=thesnowfield@sakurapi.org; a=ed25519;
 pk=Dqfco+7n8ei1aHjpgdKFE7199peEjAWgpdn1VbeKKCI=
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/20261208
 with auth_id=1787
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Reply-To: thesnowfield@sakurapi.org
Content-Transfer-Encoding: 7bit

From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Add the display-subsystem, VOP controller, and LCDC RGB pinmux
configurations to the RK3308 SoC device tree.

Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
---
 arch/arm64/boot/dts/rockchip/rk3308.dtsi | 102 +++++++++++++++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3308.dtsi b/arch/arm64/boot/dts/rockchip/rk3308.dtsi
index 31c25de2d..f4607f86b 100644
--- a/arch/arm64/boot/dts/rockchip/rk3308.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3308.dtsi
@@ -142,6 +142,12 @@
 		interrupt-affinity = <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
 	};
 
+	display_subsystem: display-subsystem {
+		compatible = "rockchip,display-subsystem";
+		ports = <&vop_out>;
+		status = "disabled";
+	};
+
 	mac_clkin: external-mac-clock {
 		compatible = "fixed-clock";
 		clock-frequency = <50000000>;
@@ -607,6 +613,20 @@
 		#dma-cells = <1>;
 	};
 
+	vop: vop@ff2e0000 {
+		compatible = "rockchip,rk3308-vop";
+		reg = <0x0 0xff2e0000 0x0 0x200>;
+		interrupts = <GIC_SPI 46 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&cru ACLK_VOP>, <&cru DCLK_VOP>, <&cru HCLK_VOP>;
+		clock-names = "aclk_vop", "dclk_vop", "hclk_vop";
+		resets = <&cru SRST_VOP_A>, <&cru SRST_VOP_H>, <&cru SRST_VOP_D>;
+		reset-names = "axi", "ahb", "dclk";
+		status = "disabled";
+
+		vop_out: port {
+		};
+	};
+
 	/*
 	 * - can be clock producer or consumer
 	 * - up to 8 capture channels and 2 playback channels
@@ -1448,6 +1468,88 @@
 			};
 		};
 
+		lcdc {
+			lcdc_ctl: lcdc-ctl {
+				rockchip,pins =
+					/* dclk */
+					<1 RK_PA0 1 &pcfg_pull_none_12ma>,
+					/* hsync */
+					<1 RK_PA1 1 &pcfg_pull_none>,
+					/* vsync */
+					<1 RK_PA2 1 &pcfg_pull_none>,
+					/* den */
+					<1 RK_PA3 1 &pcfg_pull_none>,
+					/* d0 */
+					<1 RK_PA4 1 &pcfg_pull_none>,
+					/* d1 */
+					<1 RK_PA5 1 &pcfg_pull_none>,
+					/* d2 */
+					<1 RK_PA6 1 &pcfg_pull_none>,
+					/* d3 */
+					<1 RK_PA7 1 &pcfg_pull_none>,
+					/* d4 */
+					<1 RK_PB0 1 &pcfg_pull_none>,
+					/* d5 */
+					<1 RK_PB1 1 &pcfg_pull_none>,
+					/* d6 */
+					<1 RK_PB2 1 &pcfg_pull_none>,
+					/* d7 */
+					<1 RK_PB3 1 &pcfg_pull_none>,
+					/* d8 */
+					<1 RK_PB4 1 &pcfg_pull_none>,
+					/* d9 */
+					<1 RK_PB5 1 &pcfg_pull_none>,
+					/* d10 */
+					<1 RK_PB6 1 &pcfg_pull_none>,
+					/* d11 */
+					<1 RK_PB7 1 &pcfg_pull_none>,
+					/* d12 */
+					<1 RK_PC0 1 &pcfg_pull_none>,
+					/* d13 */
+					<1 RK_PC1 1 &pcfg_pull_none>,
+					/* d14 */
+					<1 RK_PC2 1 &pcfg_pull_none>,
+					/* d15 */
+					<1 RK_PC3 1 &pcfg_pull_none>,
+					/* d16 */
+					<1 RK_PC4 1 &pcfg_pull_none>,
+					/* d17 */
+					<1 RK_PC5 1 &pcfg_pull_none>;
+			};
+
+			lcdc_rgb888_m0: lcdc-rgb888-m0 {
+				rockchip,pins =
+					/* d18 */
+					<1 RK_PC6 6 &pcfg_pull_none>,
+					/* d19 */
+					<1 RK_PC7 6 &pcfg_pull_none>,
+					/* d20 */
+					<2 RK_PB1 3 &pcfg_pull_none>,
+					/* d21 */
+					<2 RK_PB2 3 &pcfg_pull_none>,
+					/* d22 */
+					<2 RK_PB7 3 &pcfg_pull_none>,
+					/* d23 */
+					<2 RK_PC0 3 &pcfg_pull_none>;
+			};
+
+			lcdc_rgb888_m1: lcdc-rgb888-m1 {
+				rockchip,pins =
+					/* d18 */
+					<3 RK_PA6 3 &pcfg_pull_none>,
+					/* d19 */
+					<3 RK_PA7 3 &pcfg_pull_none>,
+					/* d20 */
+					<3 RK_PB0 3 &pcfg_pull_none>,
+					/* d21 */
+					<3 RK_PB1 3 &pcfg_pull_none>,
+					/* d22 */
+					<3 RK_PB2 4 &pcfg_pull_none>,
+					/* d23 */
+					<3 RK_PB3 4 &pcfg_pull_none>;
+			};
+		};
+
 		pdm_m0 {
 			pdm_m0_clk: pdm-m0-clk {
 				rockchip,pins =

-- 
2.20.1


