Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104363;
	b=mhNe9C8EkyV4TvcrobrcRoJeaxLrqN3LM+5atJhl6raEmItwj3amJk8RLkGHEBAtdt/b
	 7LE2rrIzgM9pBPQvKRSzvlYFeIkxr7/5X6oC1yFuh0MCMLpuH8+Bh04WGZEfpaOb79p+U
	 5f4BQI3GxS1Z8FUwoS2ZDyva3m27jg4lnzZrS+4sd3vRHGdZ1O1xGNmVo9UZohSzcHPAs
	 SiZWt2WeX+CVj58GgwmK5okUaU6FAdwwglcDanlmaVOAuSI2vGj8PgEnxrv+cLBfhmy6V
	 wbewF3MjJU9lYWqQ50S8tLdJ8NdLLJsig7aZqW7Xh44wV4yeLjKLYmrPex6ovkgLKvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xhanf0+17TqCDL3aHU3UDMgkW2j/tmSxPUbxJZjlhY0=;
	b=PnlqyssR48GpVQaq3i+WiGi3sLJyxaCGdkIdz0xAGRaJpAk4QrYbPNERU7eIU5YpUidX
	 zCOsAI4MbdHjy95ZfFie36dmVJxCx8GgiX8Qno6Y79CiKvEGUyngLA7Qe3P3ZHEo+ub9X
	 hced7stOaHnf5tPN9MbPqR+zsdXj9oTa4oK5AMldqlaNijMn4NJlXciB6UQ3piDbDYOcG
	 QT7G9xrPph4t/Zzu4ZJ9lIYs3Gf2PxxceBqEHiay/iJ3fekABMFavdZ5ZuNUa09cnaDnt
	 NVBn62+ZQk2hOSH6//SNHRc+2JxLOZyeYJwsZpl9RweGyW29fiTQcKc/8cYAyL4uU9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="okqTQS/W";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168F2606A321
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168F2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okqTQS/W
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb70efaa29so313292a91.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 01:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104362; x=1798709162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhanf0+17TqCDL3aHU3UDMgkW2j/tmSxPUbxJZjlhY0=;
        b=okqTQS/WGx9BGrdqj1341wf8EQVVAj/eKrhlanW59jjowbWeUO/kjJidGb6iCPM5P2
         M8/iUVt/owiN+QqVdYd2RcuI4kONiUOSy5bag8MSef8rtE9c8kJ/GNzT2jeyBO2qv+pi
         r8+5hXZVqvl+adofOU0zltFkbjuhyIXbS2w4j/exJ32/pYlBs7xdQpgfTmLnYNJW3JO3
         aFGGqS1h9+tkpyBW0iyHwY4vNcmzfxW85unrXRh/V3Q2LcV3XlFgXsUiysjKC6NcbQvB
         f6AdRYgmLjPXD4ZjoaMkGB5/Am+4noQ20lCxWpKfuAqj3aN0p1fuRZLOKRWOEEzWbfft
         +9+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104362; x=1798709162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhanf0+17TqCDL3aHU3UDMgkW2j/tmSxPUbxJZjlhY0=;
        b=dhEzBdlGv0rC9q8HOWOjhyxJZQpCQskGoLv+J9Kt4P2Nh7rfhaZL5COih0b5kntWAe
         ysQPqAsgwd5J66vec/eP14Vw2Op0bwJy3KA1/KI+nXnjifItpQ6HaTAgAqCaoMZJJq4B
         eMYNhUeQm4Sy8e472QqB7OaKTurk5QAm+G6p81y7rvg6gw/JAiVgz6da6nP4tvMWVX07
         aLYuyNF2yPru2Mh+xxS4XQSc3wsJO3OMXqFVwzvlkk3wDsVEAPB3uBmNap/HccRSNc7R
         3MfgneLyn5lyKQC9Ev0ErWp/FGFm9GU5JllIrpTPmrNhzOPSCGkamDYQQrAAJxWln3tq
         00tQ==
X-Forwarded-Encrypted: i=1; AL+hErEdXafKLQ+KCVk4CJ4hCNAy+GmAIaXDWjN9iDpOYM5qgXnIpp5SDJn5iMRowB6uUQZVdgpv0TrAwf4c@vger.kernel.org
X-Gm-Message-State: AB4q+uE5wCLlzv22gj9G0w1t0uTiPSjitoBngHzvX2ogj4PmYI+J9VVq
	cWDmzvc5z5+his0Ho4l+c0fxh5Raga20oAuP6QI3MjGkHhpHumuAe80z
X-Gm-Gg: AZFdTZenoQpqYrJ0ms18sf6Kmw42ulislv+bLVSHIognKdfplS+Y78Un4KbQuUUAviV
	koxdkgnw2vABjGCFV8dK0CbGwHdPFGLhSXmyWWA9L2Vy4vDfIcS2ZsCJDK1S1fFq9Y0C//q3VXt
	464t3tzPZ/93gRdB3Po+mdXxoL3tbMUhHNnoYqjRV6EvzsDPrVUGY/gyEITRM0VjBnysHElA4De
	Pnqt/sF0UiJ/6cW1Yo2szgDTH8lGh59r12/50tZUC8+dxCwW0JMv3eeQuRy8OPel5+a1JC8uR7v
	ZXlXJ3sDMBwrsi20Hw7ubMKzyzozTDz8bI1FTRGCVUA9kYiEk9agGd2ah6nGssvkvLM/kUYH7nm
	rYrpShhihNwvp9A0s8tQIsVG/+dZS/LZ3asHaJBNhdh/a5XZMXHYEJ8R/eUylIXCqkYXmpsSwmS
	cL6McVwo4EMGAIPys0v1JsF/o/WNI2tcX6o3eHOterwFSkcv5hBkl+Wm+9zpKAfUiGfY5d7gwmk
	xOFpbiELb9cex7Ch4VF72n/4g5L6rXLuOmz2aEpvxrGYgqhWT8gAJAEVQeB4bIGcIoNawiLqzx+
	fRqA8tsUEIxynuHB+c+YMNHdcX/dn/i18Ylvf0wAtDTeUoC9st072QnmLYFopXgWlwp/MDaa9N3
	yIZSnUURGm5dp3fUJ9FhcTtLZDruQbKeGMBRlGXSevw==
X-Received: by 2002:a17:90b:2745:b0:3bb:f37d:efec with SMTP id 98e67ed59e1d1-3bbf37df3f3mr5392278a91.0.1798104361976;
        Thu, 24 Dec 2026 01:26:01 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:01 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:09 +0800
Subject: [PATCH v10 04/10] phy: rockchip-samsung-dcphy: Always write the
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
Message-Id: <20261224-dcphy-rx-v1-v10-4-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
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
 Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2946;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=rcNPNIK3lwPqMgAsso2GLtMzRe7L2hBY6m09ZEBThrw=;
 b=AFrl5wMHkiSREpOoSvQrdXU9RsaK1Ait2xCgBHIYT6WXmubPwDvDvMSOWKyxcfodQCBG8MRT0
 dvK9cMo/kaqCm4QmRsEAoObxcDpHeRXMIJryVAAr5+U3+tAn7QYzZi5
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
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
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
2.56.1

