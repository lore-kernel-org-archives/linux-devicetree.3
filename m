Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354356;
	b=v39CWWJ/7GCdJxVmYLEDOTHWuRjS4ec3Bp2/U3+JvHuiXwRv+1gBrDC+vuMhMyv/IVrZ
	 7UfPVpzwxBKmoDxfrmsLU98oZyg87+Ho0004ZnaU1iMTAr6xGdUAqbRw0acx0HBBIqH1o
	 5I7gPasCRYHxs+2OKEHCSFNB4zqGB73LCBurPt+hh7JQ/FhPYBUwfzz2tz2Vau3k4h75z
	 J8cudV8lmI4GKbz2xJtxRShgHFj7smX73TppX6iQvqP9V6STxB2G+EEIqB7pwyw5+Y1/N
	 G08SEGSO+/0CPzU/Av0AuQoJBbZrz74oVosHmKIADD29HDW+kg3hgpTBkSz/xvVApaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
	b=npYVbI8VNXIlMcxbCvEIzCmvgLiC1v6e2TZ9SMzT40FktIeeo9uZbLSDuVhGiLF+IzK3
	 /LwCgvIOvIYnTGMJIj3kT9/vNd3ZkzJVB+Xm8vrSnjphri3MczYea+4b+0R+kI/N0EzUO
	 G4bjG6LXFPKYTvvYUx8qaPX75LRZz3oNj0i7HXyhkBzFphjgNSnYDp02gqvTuhaiXFmbj
	 AWSzwKesJYDTPjy4/8+NmLEeJ4Zz9AkBJhm6LpCXPTGpNrt/5ywQCOlGeAN/ZQfeGjs0u
	 yZkkX23+hSfA5vau/GfYVyZhe6Nk7spjC/L/uHoFUWlpJmBIHWu4Id/z3FGV+9qpXBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hc9QLpjw;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86827606A333
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 03:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86827606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hc9QLpjw
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1280d1c5eso13930a12.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 19:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354355; x=1796959155; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
        b=Hc9QLpjwnpBnymXG0KOTseHSuyyqc4K267fdMwOw4VVbybbq1rsWLNCfk6EHnju8Jg
         vUDqgGiSAjpNtuf5SdRUYQJWYcQsETIhizjJj2+afFfjkXI4poNPV8esArZ71YKmKfmR
         dfscNzrOhwIUjoUjQR7mC0lIIwCPI19o9h69rRbaItFq9WEAR4A4JaPNtCgBYpWVwFX4
         2qR9rlNkY21//J7n1A3gjK/Rhm8kgiGBdPDvQJdVZvwjIPiIkAv1DgUoSq3Nh5HP0vto
         GxE8vEXukxt1sUUkslY2iw3Dt7YSbNuAH7HfaBafgv1hNNwljT+1ny1jUcNeivj7wQhz
         /yPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354355; x=1796959155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
        b=WFkf9fAsqnzx1V9TOwPViudEtuhZdxcCOiNJaUCWUiIMjPoQrIS+y27xTrnqP5NRqZ
         zOIm9S3y7ZeYpoZfAP7BhcaHjOmz8oWbejw2jU7kHJMWvyODabmNg5t5PjOn4YVwISeK
         P5rriz8beJUDNUc6ZsMbpyQOZDzo7akDbKKHUFCGs0bu/2vi2NjOZGP2pGy/6eiJs9MS
         BQGz0J1VrYBjQLgzJmVCmAVkW4z0yruumTXt/zU5mwXuwmnKJYluBKYjxZtkuL948rdk
         j/D/QbQjptrLiSQPftL3R1sIvcvBzKq7BUyMh/fCjUX1zfxOxZWXtxOuDp0z+5Vp+nZR
         vlbA==
X-Forwarded-Encrypted: i=1; AL+hErGLD1/45scc6HYGNn2jvXR/7q5UQhwKjWAdmDp9FxoJdQCiDquRu9V9swoBDyyXIiE5eAwKIf4xGgfj@vger.kernel.org
X-Gm-Message-State: APuU4Z8sZ+7XJAgIWj4FNvzA9rsOP65h0Amibtg3RcKOXguFAPShNUrN
	zH34iz7FmZOecJBkvQ/Uphj9niWBAv9DZ4XaD+OKlVUAV55VeB0kx/0m
X-Gm-Gg: AZFdTZd+1f2M2XBlPJcheeQAvJeKeR/2HvBKrwUPiGo4o2H+T5FPALrfREWLNvQzRrp
	cmDd7uzeNaglZxhEmfqk1UiA7aZULaCgcsuu9RwRCNB/M4dYFai8O9J5L6rIMxypmGqjjOM5h2s
	BlcCtRadKHYuzIS/cNFzobWYN5erD3TGiDlXKBgYU8xnTqq217aAe9Vh0ZQm3uvoiEBm4Z3FJXs
	c36PWkb27XMiTSLOARzavxvkCdJ+h6cTEjZtLZekUheFQhwSGLMR0muatoVzdsuMq8mZ1q85cQw
	toqRXP8FJny2D1c+tkjyx2lpaBr1KVaputZAq4bqMMX2w23vxtO7fb1/Kove+daH45Av7LP61MX
	17IxS7KjQJXC8N4P106qxMOfIWjUgjZnajUXWc2dyei/wsk0l+tuFDHOwEsh8hwadFe2CzJ1DaJ
	5YFZAsvBLJQTBh6pCxBZgedgNl+Rziumqqf1SQpMUszcENkq0fwLk4troohSE3DijVkn+CGD8jm
	HYKwBn1QBqumO1J94wvEMDPzqKEn5L69Bcw9turgUw2knugN2/Zkps6ba+HzIAYoawsIyUfF4qI
	psALYQ3Iqj6bcZDkyLbAuYlieNpKTG/WzW7TAN8s/FcSFSe87mbfgM5xse236UJIuSvHl0XjLnf
	R1fP7ghrvD/z1DMdY0TTz
X-Received: by 2002:a17:903:240c:b0:2ef:de59:1af9 with SMTP id d9443c01a7336-2f1ba0c8808mr10026995ad.2.1796354354165;
        Thu, 03 Dec 2026 19:19:14 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:13 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:53 +0800
Subject: [PATCH v9 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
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
Message-Id: <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=1650;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=W4uqFjWfli07BWEGnXyu4qteuMVlaJHZHz3TMUadK50=;
 b=qQISLB6G0QS/VgtCLn5NewIZN9qxhG2F3JI/o2yhUvD3zqol5cIicOJh5WMePLZ94lF0Jpe/1
 cS6fcvDTN4UDum0qnfQuClktEYdoN83XQnHG12Fwv2szSt68ZtbbtEU
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

samsung_mipi_dphy_power_on() returns on a PLL lock timeout with PLL_EN
set and m_phy_rst still asserted, and the PHY core does not call
power_off after a failed power_on.

Today the APB reset at the start of the next power_on cleans this up.

A later change moves that reset to runtime resume, so the leftover
PLL_EN would stay set, and regmap_update_bits() would not even write
it again.

Unwind the power-on before returning the error.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-174059@kernel.org/
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7382043e1f31..ce1bc62497c5 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1343,8 +1343,11 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
 	ret = samsung_mipi_dcphy_pll_enable(samsung);
-	if (ret < 0)
+	if (ret < 0) {
+		samsung_mipi_dcphy_pll_disable(samsung);
+		reset_control_deassert(samsung->m_phy_rst);
 		return ret;
+	}
 
 	samsung_mipi_dphy_lane_enable(samsung);
 

-- 
2.43.0

