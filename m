Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354363;
	b=uhjlhKvEBenan+aQEzahoLDnc2rH5cdlerXePr4WI7NOnS9b+RX32ysT5a7re5hwvh2N
	 gImbpLi1so9YZTa5/4sKpOkMhtINJ4kH0+NFqiNpKMk554dywvdTSferp9TkO2+mmx+t1
	 9WSqk76n0QHbLtc6hYqKu7wH3q1IUrclTb7oLkHufGSvxIxFxOS8erYMf5owUlNb9Cp/6
	 ilstWsWNkOa90hhRvq5C2XZjviGwpCxOQuHUsP0LBGPWs04O4REnc7uTY1WJKs/15xIKV
	 kP25cz+x5lUPFNdA5uxgUOhWxZXT8qFCJLVt7ZOsbGDofU1b3umH9uOCBK7ry1LXKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Px927uPzL0G0bD9p/DBHwmNAaSmtnfAuqfR/vrK6L/E=;
	b=LxUHKxmZVuNTp8kAiy+PqfAbHNwwr8EVb+al5Fhf7uouOuSBSxjpFU74V32Eklbd98Zj
	 Lo7MPOe3tP8hxA3g/HoBM3Y3GoYitnOSOhBzKXRfkpISVY2Dw6OY82ujTdkkt977c8KaS
	 knEu/N+3WMfNIfYp1pwItNLJ1D0AXSwwWGYAVU3gduBaxTLnBubQUrynQRkbllXYh1dKO
	 +XRhT2EDLAdXCkfKeH+y/zhhQse+XUjhl4sJ73cKfnIRNYjxm6LsnF2iLmMkkNFQjR6b/
	 NK7/18KvbcoSCiSOmzkzh1OMtIKgP+Rn0QciWT4OJyJhQBps/dkBYspB+ZirQt3S1HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6HIQyfv;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADE5606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 03:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6HIQyfv
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b51284667cso77664a91.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 19:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354363; x=1796959163; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px927uPzL0G0bD9p/DBHwmNAaSmtnfAuqfR/vrK6L/E=;
        b=V6HIQyfvv00VHeOJmDUuOZ/eXR7TSGenx/Zssf0y6gOiPYZoVLR3F6YWPrtQTAtEmp
         Vdo4tNz2Os2QANfHyHHaGq8sP1YUh6DdRE46LIARLPHF5ZffEog++mtry/Qx0TD8RbxO
         WTrK1n9yV6eavmhriYTyR4TR04gGYt6h1JBP0/UOmq2TSd4zsh58Ocj8SBggl3MhMvXu
         +6oEajhheg1qjCe4SAUAqlz9BTtq6is+kKN2y8SIQYDxq3b57rel0ktXKpSABK5pgf3q
         /L+YOS/D8y3c5TM37Vzvhi+X2tD4d7oNuv+0l747C2ASFS31LOGKNpzMMPzKVMGGJRvq
         5Hag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354363; x=1796959163;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Px927uPzL0G0bD9p/DBHwmNAaSmtnfAuqfR/vrK6L/E=;
        b=fPuzIAcMbTIuUf70J2teknc0jzUazE8BbEO/NqZV0IfCTABck+zGvYq8C+GuFoJXdS
         eU9uMhylwO2OQ8suk4wlxvaQk6FBvzZYoWxy2A2puI1kpd6wH55E4VE+OZHN0vXvOKIV
         A3d9aNUAdlRmPCCKJrngBxFNV1wObLl5qq7m7RGS4fVvOzB/McnTykiu7k9+Ps6dUUgo
         ZUJ3Dux4F27BtEAHiHA4bzw+1/KXI2t00j1Z5V/2GmL3fmjoDnRRidkD/pMP7/yEPpdk
         kvH+IeYn5LVNs4p0TNWx5viMUI89hsL+liEKH8IB5YpYNEjlPZJ7vfJkEZ3uxfLewtb0
         7+Fw==
X-Forwarded-Encrypted: i=1; AL+hErFwnx6xvgLOV//BTHZP3pM0gNkUdTVcaXNZ2rOYQjafoob8rj0/YXqrfYZkvQtco8xz28sB8IRycjnx@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rji6LubdiJktLnQvzZ2nHhB43i0dGKkGOpuNGzOD3/RbM8OvA
	qShYpmc4wdyIyg3p/2PVlAtkOS2v1PZ9X0zBQa7/MYjzZZ9JqjVdCwPD
X-Gm-Gg: AZFdTZfkYEGlGAaIkt4lD8f7Jdz8waoktmZWsd69Mmfe9oDF7hHD7f3FJxAdebj8bqR
	QXKvM3hEpkpS+0wB8rFZGj0z0TNFnS1sfYB+Uo/q0ruYZFs0dPIswPUWxPCf1dGKo1dLZ2cbdqJ
	kt4UG1D3OSA/5BcwYHsLyHHY6eLB7sxMT8inkg1rlP49T6lcM9RRYgA4ucqnEoujb5eHPaxztgK
	hfBZFtIHnhehpqIPW1ODj8aRpO6F3wEkP+2sb+SByNeDuKuM/dhSeeUW+zwW1IvaH2fqOiaxV0I
	y5E1viASwwvKp4tixffTWCd9hhDQO6KgUkGC/pZx1fKiBPvHyvNK21MBUvUUUmOLebefOns3cJv
	TM8egZ/E53Vh6BXO8yGtIjiVVO77qn2MYyXRbdT6xb3Y22JOuWDJedhEEGBWo/d1MBsLGMOVTdU
	i7wb5MvOPEC/oFsjL9Un0mqF5R/yJCJrepWoMKnEE7KdpOczZknRPK+iO84JhU31v5+Tc0/BZ/2
	6kLA67OCjDUHBZ564EbCjtNCI1UILKgvTfFjjHj77gR0s56Jy4ErAJxEWrmMPeGrvJJ2aOIVM/o
	cl9L+a+8YUDt36Bg0q2mETu54g7fQC5JgpR8gLV4WSzJcRchr1vSTi82AtUwVKh4C/jZv5nImHu
	1T8d2st11I5XLczzbmTrA
X-Received: by 2002:a17:902:d510:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f1b9bec47amr10032105ad.0.1796354362296;
        Thu, 03 Dec 2026 19:19:22 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:21 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:55 +0800
Subject: [PATCH v9 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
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
Message-Id: <20261204-dcphy-rx-v1-v9-5-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2576;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=jtUxPRys/dBRdscqaMmdtwL+bhADXEXJWj8FzO882mw=;
 b=L4AYoSXmhGE5f5uhzoMlEU3FMra14I5JF4eoH4KTc2yLsTz1YXxPtEFzgEawh3QwxfGQh9jaf
 fa6qbdMOCKwChD9pW6yezknfuMLIoqSvPI1aiB0Dehc7659NYNVsQU9
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The APB reset and the BIAS references have to be treated as block-level
[1]: both the transmitter and the receiver need them, and they only have
to be programmed once. They are programmed from the transmitter's
power-on path today.

A later change registers one struct phy for each of them, and a second
consumer coming up would then reset the block underneath a PHY that is
already running.

Program them from runtime resume instead, where whichever of the two
comes up first brings the block up and a second one no longer resets it.

This puts the BIAS writes ahead of the per-PHY reset assert, where the
TRM's worked example has them after [1]. That is safe: neither M_RESETN
nor S_RESETN covers the BIAS registers, and the values written are those
registers' reset defaults.

[1] RK3588 TRM: sections 22.4.1 (address map), 22.4.2 (reset values),
    22.6.1.2 (reset) and 22.6.4.1 (D-PHY transmitter start-up)

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7a009d87a665..d6acc3e2d448 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1346,7 +1346,6 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 
 	reset_control_assert(samsung->m_phy_rst);
 
-	samsung_mipi_dcphy_bias_block_enable(samsung);
 	samsung_mipi_dcphy_pll_configure(samsung);
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
@@ -1373,10 +1372,6 @@ static int samsung_mipi_dcphy_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
-	reset_control_assert(samsung->apb_rst);
-	udelay(1);
-	reset_control_deassert(samsung->apb_rst);
-
 	switch (samsung->type) {
 	case PHY_TYPE_DPHY:
 		return samsung_mipi_dphy_power_on(samsung);
@@ -1667,6 +1662,12 @@ static __maybe_unused int samsung_mipi_dcphy_runtime_resume(struct device *dev)
 		return ret;
 	}
 
+	reset_control_assert(samsung->apb_rst);
+	udelay(1);
+	reset_control_deassert(samsung->apb_rst);
+
+	samsung_mipi_dcphy_bias_block_enable(samsung);
+
 	return 0;
 }
 

-- 
2.43.0

