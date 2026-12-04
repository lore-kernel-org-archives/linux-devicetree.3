Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354387;
	b=4l3evj+rBAHORuzDz/dvSTixb+cBEAfB0NwhrfqJA/BnagJ+vYfVOHo9JVgdwBP5WKiI
	 JU7m9LseWJCGViK28+hkbh0dKCRaXUd+GpxBWLfrqTs7OwsqGe7d/MePiTA+OaDp5GC5H
	 yTRGh14mrYWrZ8850cv20jhol77VgClbsywl03zPieq7UUtr6kLAfU95vvTw+p9BIHuGP
	 BJzk5St4vQ4ZmAqO9FiMH8xcZRSbioF+xIi4uXoUQi7Ffckp6Tr0L2qMiZ99Pz8AK2AC/
	 8/VQQAqCileu+r1LyUrlt4Yk73LTh5E8Uepm1Uv27Ig9TY4HHu+8LSsjCVzAivfASAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wQwtBGptsppIiSD2EEtPZn/sWs62aWDTih2dvDjWrWg=;
	b=MK+rwSz1USZTYL9ltgGzIbkyfYME6Rk8lIth4JApB0RAIWhMdBkD2oUm4F88WSUcrxs9
	 t4J2TzR83qEpV3evYR7y9d89O+xjDfqBd3RtYJr5g2BiBYp8wocFinin9glcUBwLpq10H
	 BJ79Kx5UujNKHM2+QvSMjFb1yl5HJb7OGT8/vrkVmgE5ItNXKoUNxY4/jhJtpt72HpjbB
	 QdH3ip75tZ1T0VCm2O+1tT98EPB1SQ+0MSNR2WfFOafjrEmBZPUla0w1gzB0LryIqpvs/
	 Fxftn693xXyyu9wiRDoqnyN0JXb9UlBqwUqTK/0VYgaXcDwk2NsZQMsdGQxjjZPRIog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P4vKtwh/";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9B8606A337
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 03:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9B8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4vKtwh/
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdb86da313cso88063a12.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 19:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354387; x=1796959187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQwtBGptsppIiSD2EEtPZn/sWs62aWDTih2dvDjWrWg=;
        b=P4vKtwh/Y/zuYqakTcXz03iyUKooCJKM8FiKZp3ETxFbzt9w6yTaiOrGO0GwXw+zE5
         V6GWkDGvuQld+FQMhvn0Q8WffUvc9VoijF4bEbCuBKwM80/Bn2IBYKbKYvHmGLHrl3jF
         4CvF7xIlCXyK2y7BrTIKl+xtiLhRhKH2UTndX48YNKyYwuz5Qhvipr9aee0+Wtddii3v
         Pg5/zTE7WJVoCngpLI4tPsprxrOx/K5kIRiCPEON0jf75Smr802+whh/u+vN2L57tmXc
         6pP/MbjnhbvdNFnfjb6EzhGzOTpAl3Zh3SI1LUOn5zDjqrcHMcaS+j1u4OaKz5cc3waL
         wc0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354387; x=1796959187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQwtBGptsppIiSD2EEtPZn/sWs62aWDTih2dvDjWrWg=;
        b=2vzzlWKCuz+1t34HuZ9CgGcVrQ2AlfaxZQHLJ34pJTKt5hj7qvZYErCvGbs6DVliCV
         ZpNpCSoBG9Wts6EadZBLjIeECMl584KUbinbvmsSSxgODDTCgxU7NUe07za/sus4hyHf
         gucTWnDICZ8doFQbrCz+8y1mcuV6JhFAcHNVbZXfEIZFfJaedlq/fHcodEUxX5I5/vu+
         +miUWvYp9ymYpZIrRyWE9p88sg4YucofC5xy3H82vi+LWgvQ/alvm8egSV+Jkfz3Iuv+
         dtqamMl8gwzva/+FI8R0IX7ENxbpIcfxncRqAUdNZzUg8MUEVpLu9Z7i8akDwEmSWTob
         Lkgw==
X-Forwarded-Encrypted: i=1; AL+hErEhucEktadLw+BFphGUQtMHbqfejZriJy/T4qWj8S4uzTjz9NSdmagvL+ew9KheFlEjxv1C7zQzmj0Q@vger.kernel.org
X-Gm-Message-State: APuU4Z98dz0KmBINzSBhyQiJwzH0EbKDad6DkdepmWD7551wswDzA/M8
	ghl1DSlen3hB/cHniXTqM0EJtPQlAJbegQfZCLKXu1BniXBzq9B5tGy7
X-Gm-Gg: AZFdTZewxUFbcLmlZLyXzgYnqlP6uLerjNyqOLf7VUU7EtovcCJhQ+M7VM/aLSBMepA
	JOfQsGCITEef+gwfi7zk08rA6cfYArYeYRx7A/N5vTs6pYF2+b4GjkafEeYjiJ/IpUOas8bqTaf
	LB0alK9GuCWpsvNU3MTgOoFUnWTGdLKsrVBp6ETLG7VRxMqHkb4ChtIxv9aiVCWvgfCCFzuoWXd
	XEx6M2L69vtQNoiI6h01KwjlH6leuL1FXQbRbwKur8PIVHtzvpMOvw0ak7sZtlf0WYQDD5/Ok65
	vz15/k74QKMzzFJvvQEVzRU5r8EZ6XBeR6cJf55SKGnpnISoq8VC9L0cuYCQ7O+UaHmgZB4CvF0
	xF2MI0VuwVISiwYZC0VAW1WwFIQ7jnMf8bImoyoul2l+iI4hpNapPmSKddukma9E2URSXkxaZtv
	JGnaPoJ+yrneaUbJU3vdR2EqDORxzp8+pi6g8/z2I7KN5r7jgMPhqfTt+lunV+yzvce0x6nQGNk
	BSMF+FFeNlNQOUVskScwXmU5Vr6Z4tQfJSNADSOrj4eGVXTj1CQ9LawCb05ph4e7PZeCz3vQoZj
	kbPTkVvIhicVsOJeo8wWjBoMGEWcBFmCFoFC/lTi6/NrR2xsmnVkAJRdtctcagZhiVWh8k6yzSX
	ErPnMPR3F4Gig78/s0oNkbGeFZbFi1ZHNUxti5NbwbA==
X-Received: by 2002:a17:902:d2c7:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f1ba126e89mr9668855ad.3.1796354382715;
        Thu, 03 Dec 2026 19:19:42 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:42 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:19:00 +0800
Subject: [PATCH v9 10/10] arm64: dts: rockchip: add the dcphy mipi csi-2
 receiver nodes to rk3588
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
Message-Id: <20261204-dcphy-rx-v1-v9-10-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=3591;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=wHYitdr9DGtZWdI+e6LvB71Er0urXzEmjuek2OzfqCA=;
 b=H1Nc9BWVqc3nupsSqdNku5AbJHfUNU0VOmTnPP+xTURMt9ZPhsrjjexXnbNoGjiD9C4OQoMO/
 ejBZ2O1+uw1BM/3mNDWjTlZqyb6MtrOS75wh9po6HLJWyFPVnYLAMwb
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The MIPI0 and MIPI1 receiver units are connected to MIPI DCPHY0 and
MIPI DCPHY1, whose receiver side is now supported. Add the two nodes and
wire them to the VICAP ports.

The csi nodes select the PHY receiver with the new PHY_DIRECTION_RX from
the dt-bindings header. The phy nodes need no phy-type: the DSI host and
the CSI-2 host both run the block in D-PHY mode, the default.

PHY_DIRECTION_RX is an ABI change: an older kernel takes any cell value
as the mode of the block. The csi nodes are disabled, so an older kernel
is not affected until a board enables csi0 or csi1.

Before v7.0, there is no CSI-2 host driver, so enabling csi0 or csi1
changes nothing. Since v7.0, a CSI-2 host driver probes the enabled csi
nodes. An older PHY driver then gives the CSI-2 host the PHY transmitter
that drives the display. The camera gets no frames, and the display can
stop working as well.

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd3793fd..c7174c2f15c3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -1516,10 +1516,18 @@ vicap_dvp: port@0 {
 
 			vicap_mipi0: port@1 {
 				reg = <0x1>;
+
+				vicap_mipi0_input: endpoint {
+					remote-endpoint = <&csi0_output>;
+				};
 			};
 
 			vicap_mipi1: port@2 {
 				reg = <0x2>;
+
+				vicap_mipi1_input: endpoint {
+					remote-endpoint = <&csi1_output>;
+				};
 			};
 
 			vicap_mipi2: port@3 {
@@ -1568,6 +1576,66 @@ vicap_mmu: iommu@fdce0800 {
 		status = "disabled";
 	};
 
+	csi0: csi@fdd10000 {
+		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
+		reg = <0x0 0xfdd10000 0x0 0x10000>;
+		interrupts = <GIC_SPI 143 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH 0>;
+		interrupt-names = "err1", "err2";
+		clocks = <&cru PCLK_CSI_HOST_0>;
+		phys = <&mipidcphy0 PHY_DIRECTION_RX>;
+		power-domains = <&power RK3588_PD_VI>;
+		resets = <&cru SRST_P_CSI_HOST_0>;
+		status = "disabled";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			csi0_in: port@0 {
+				reg = <0>;
+			};
+
+			csi0_out: port@1 {
+				reg = <1>;
+
+				csi0_output: endpoint {
+					remote-endpoint = <&vicap_mipi0_input>;
+				};
+			};
+		};
+	};
+
+	csi1: csi@fdd20000 {
+		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
+		reg = <0x0 0xfdd20000 0x0 0x10000>;
+		interrupts = <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH 0>;
+		interrupt-names = "err1", "err2";
+		clocks = <&cru PCLK_CSI_HOST_1>;
+		phys = <&mipidcphy1 PHY_DIRECTION_RX>;
+		power-domains = <&power RK3588_PD_VI>;
+		resets = <&cru SRST_P_CSI_HOST_1>;
+		status = "disabled";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			csi1_in: port@0 {
+				reg = <0>;
+			};
+
+			csi1_out: port@1 {
+				reg = <1>;
+
+				csi1_output: endpoint {
+					remote-endpoint = <&vicap_mipi1_input>;
+				};
+			};
+		};
+	};
+
 	csi2: csi@fdd30000 {
 		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
 		reg = <0x0 0xfdd30000 0x0 0x10000>;

-- 
2.43.0

