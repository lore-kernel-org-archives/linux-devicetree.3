Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354359;
	b=D7oLdDnFvW/GBnhC8nO4yc54YR5mauwUnvHNvlGyWwRRUty9B5o/onjJyMm0FIuDwIfY
	 E3BuxbN1R38lC5YQcBiInzyhhay+XMae17WR4cSLLfO1ggFEOn2kZ3MVVt7xVJRf5FWS/
	 kRvFoVrVMOt1HJoL0fNStOXYWaM0rYliybep0afywXYOAPXf6lbmQw23OtZGqj5sP5182
	 S6XfVeNkJtvcfTBf5oIr12aG4eHfmYj1V0/MTU7i1waqRq15lWKzMvPSL/S0COEyVn/JL
	 XbBYtWVytOGlt/briq26pljT7lFmiAd1uTLmNP2t/Tt1N0X+CnhCYAfNmYa6aFBvuwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
	b=XITeFstgS36RlJnloXRFuCX4m4nFW8PzL4TFTm8naAbWw1dhP9jkgBBOvGXV1Z2u2Zdt
	 59D++u+foyZt5k1H4ZpU0k/kuq4ktEB5IEajukc8g3D1Ba29RB3CKSyuNUSItXxJAS3D6
	 k6M4LenMh2WI4W75SfUgM7RKg1OLPnNzMWqjhtxRRunXl6oFhLF5mToK7V72Pb4fJJCZx
	 LdTKjFfi8XRaw4vp7SR9XJQu13fv5bt6Vrh1bG39axk+JO/qMVXI7Awt4L9ynv6tfrEcX
	 /vEIbi+NLu3fslVN2EDDjejbvgO4KQlGakVZtZT7n+zzxknSGjJj25a9TW2/DmP3Hcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0rx7Ovn;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B3E606A333
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 03:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B3E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0rx7Ovn
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b51284667cso77645a91.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 19:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354359; x=1796959159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
        b=M0rx7OvnimBnKKiNSgo+rrwPO5f060Uc6v7NUwovy90xpF6Ofynlbg7qZs6kXMNTIF
         uTN2xySeFsGx1D4kj9lEX1XpOf7lzY1ftHZN5FNDm7AZLIu12dVeYUlOAskiFH8CYEGw
         oHyfIc2ZkAo7paTgY1Nkr0w0qrLinWcpyW/4VaoVDVffwitDJGGIi1Uxk1d7fcnt7U6N
         wZwv1zkhN7v1aSQqu7Jy8KyPhOmUGNmWr7js5RzypV6kAcgBM5IruqBslY8Flk5ZNt07
         5KdxMrKfNSJqOSggZclG67mbfsG7KR7o3au0jqC+4PNUR/dm61I+bvMiZalslTGIP1zB
         gTvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354359; x=1796959159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
        b=b+MrfQs9umPNCJ4aL3csl8g9+Kfg/KB6VVbQ1HxunFYxZXUbqZ+alM7E+pKxcHufdG
         2xyKavKQIgKZ/6kD0hPTlkVdvQKSk5SBA5R82UQY6OvzhQBXzN6g0oKUG559wP9qPJS5
         +ieLVaoeePpj9zNgbTc7Cwtdg0G4C7SMqibxKoA69ri7U8LrZfrAYEopFwMTxXUZLoo1
         IQfyzBPxaqUz4qOExcZtpwGyZZDZs0OglGGGzV23ys2+XWHTgib5mm87Ld0t4YmWy4EC
         j56+pnb5KnXa1N5BPBE8ScQf6dsZB15YvXAp8OWlUjHAthLpj4qOdfQieyiNaP+tUNY+
         4MEg==
X-Forwarded-Encrypted: i=1; AL+hErHBiqvqMROxfBi6clQ+jezgbRJTn8Tq4j9C1oJGM0+VO7uWdIHliTrUxg+WwZfP0Mb/9QVgq1R2C1ty@vger.kernel.org
X-Gm-Message-State: APuU4Z9mkovXzcIVatioX9B5ZvoRnf375ZAkh11kV/tB7YG/SCbj+2Ep
	lrvFDHzDk0igKQSrIDbkqeiepf9S+QMjQXpbjyCVrGCDej76KzaryfAr
X-Gm-Gg: AZFdTZd7GrpLzgeTBVPdCm5+6QMboG8Fb0pGyzwcn0C+imIBTYLpqTKH6ZPacH1h2Sw
	Gwx1pYLd5ziap2tjWTJ26CvV2TBPx/t6HuHwmmfMMl/XZ/niKdkw7PPSM3B2Jd3W2kIx5tFGQom
	5z0c9aVcmDsG+Hc/FYUGmxgAKBwKvDxbWQD0cA0/L2p7rH3gzzo/ze1w98VVK6+hV8Hy+31YYz2
	k94V39mvz29ZinMwbr8ff5haJB/RdUP4b6XIt4UswBfI50QIuYm/HAZZa8msK7dkb2DyXfT5Yoe
	CtzHa8bvB+K+tjfZ8muTzn55gBpATtktZpAfb6qtVyXnoqVnlAguKw1SwZvQuwIyI/sUDd2/ydC
	sIQsLlmgtPLSojKZ7qma6h3Xwe0hVkbrDDj+AipbD3WDSMY7gIw+pcxJFGnTP+GsGuF4572Px/a
	1c3a1ilXfQCQ1DynoMZD3hjOuZz9aHvePSwKhiqOWFxs531GftRy5EJq933l3LAKtJeZrKgWxEd
	b4G28RAgDTKtKR4o6hFfabonwQnAo4KNc/GpD+wCVbydrHTmvYDWc8nsOYV3fG/Q0j2xw8QqYr8
	OZ+XEHq9YPkkYYGd5rlsmruWrcvNgNMbURnSGH1A04Ty6LH6AZrtAjebR8j20WWSY5zOgekmV8b
	tIvjNwBQ4Yx4+IYM9OVyv
X-Received: by 2002:a17:903:1a2b:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f1b9e67e77mr11159945ad.1.1796354358230;
        Thu, 03 Dec 2026 19:19:18 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:17 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:54 +0800
Subject: [PATCH v9 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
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
Message-Id: <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2791;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=jOoW884/QWxzl0iQgg361AUaX2tfS/RGrsDEUvgeOSs=;
 b=9gkqoJ3a2U9D5AyxaUaXM+/NhFZ+liJBVBNSJWmza7EYzY1pJMRmX84EPiS7jvfX88wsa4mOE
 c/Y4Y/uaQa9BAWFPN19JfIThii37BF3YyYOpiH5X5JWK6U/DJOiLy3y
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The lane timing init functions write DPHY_MC_ANA_CON1, the four data
lane ANA_CON1 registers and DPHY_MC_DESKEW_CON0 only above a data
rate threshold, and the registers have to be zero below it [1].

Today the APB reset at the start of every power_on provides the zero.

A later change moves that reset to runtime resume, so a power_on at a
lower rate after a higher one would keep the old values.

Write the registers on every power_on, with zero below the threshold.

[1] RK3588 TRM: sections 22.4.2 (reset values) and 22.4.3
    (DPHY_MC_ANA_CON1, DPHY_MC_DESKEW_CON0)

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 24 +++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index ce1bc62497c5..7a009d87a665 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1228,7 +1228,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	regmap_write(samsung->regmap, DPHY_MC_ANA_CON0, val);
 
 	if (lane_hs_rate >= 4500)
-		regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, 0x0001);
+		val = 0x0001;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, val);
 
 	val = 0;
 	/*
@@ -1259,7 +1262,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	 * under 1.5Gbps or equal to 1.5Gbps.
 	 */
 	if (lane_hs_rate > 1500)
-		regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, 0x9cb1);
+		val = 0x9cb1;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, val);
 }
 
 static void
@@ -1284,12 +1290,14 @@ samsung_mipi_dphy_data_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON0, val);
 	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON0, val);
 
-	if (lane_hs_rate >= 4500) {
-		regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, 0x0001);
-	}
+	if (lane_hs_rate >= 4500)
+		val = 0x0001;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, val);
+	regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, val);
+	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, val);
+	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, val);
 
 	val = 0;
 	/*

-- 
2.43.0

