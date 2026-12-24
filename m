Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104370;
	b=M1xotewO8DCwqYOroF5MNUr123v5SLj8cN5SXMcc8ysjpRX0C7z4rjKY+x0yTCVIK86i
	 clTSqersA94yCdzGQsOJcwZoLFckjcGDBVVGIDqZDo59vzTTbd3ZDt1djO078msR9L8A1
	 mMIYm+jtCsEbuiOJA37Xp1BSC/oWsVsxtpvfJEFeCSLScRD9k5ydwmGAFDGDDf9dxq6pD
	 Ibu2QElW/Cin0xM2uJ0gTdfJZCaiM8qIK3ogkksuZVqHofJfC9g2dq5oqk+Txqv5+OD4V
	 Ypagd5WdjttdnN1fKbqZ4JCBOO8p8fqiTJLYLyWMAmdnku4GdbPzQHC/YONxRGDbGdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
	b=CRB0YUnXukgz6K8fBeunglTdtK77zZjcpqpA1V4FRj1zVtxaZCKVBeZGqddk7cQtVasA
	 u5IdnkMuxHUlyN9jABgQlTRxRSDgpjMSHcbhsQb1+ABpAFKe9/7SRQHhB+XtXv3kMVcfX
	 B7kn2eMWfH7D/FZ9qjUBRI7M8b+H4S2BQYQ7KwqjCC9l3DU1wT6kakyt0VnRPIkWvZZT/
	 VR+fSDzrZmCNhrhsSNwD4uM65rUVctA6fT7nhBdfB2B7r78BFjCKJAYPqPOQbU/wcucmO
	 rqzuVlOAMVH352p9bhV2AmhvWLgyCp4mLHtmWUbXLlQCDhd+0KmaLdl1fOXZZmFvTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxFP1MHy;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1346606A334
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1346606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxFP1MHy
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbaf7b53d5so215984a91.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 01:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104369; x=1798709169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
        b=VxFP1MHyPCNZgAFPGnOG7GeWKXhmZEjaYo5uQPt8SYidd/WQsIjHN9jx2lfoJwgSLS
         NggeiguTlK/DIKaG7ruHuxXXfPfJyfc0loAIg+h36f+x5QNWNIBIw02AMUr2qXVRZZ6f
         WOlF3qgOLdZclF1Xl7GJOndI787YkyACKmSfztLlWBcrWMqNMSjWgC1Dd3pLQcZ8THVq
         H4f4HSw52y+gltkdcyvgOY/62VLp6ne2Tsqs9dgpi8e5IZ6ayN9uvdOAgiDE4pq+3cGe
         R3tcq+HWbK/pDuBwzLl9kJ295gH7+yBQd8/wf1jnUgG8RyMK3e0//Im58yw94DtSCiy8
         wcQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104369; x=1798709169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
        b=ACQObk1pzNJ+ylr4RmsfMJ1R1hECegRYSSpFU0We94EuFrmyOqZWiw2AQWa5Lr3h4X
         sAWAl6ODoNO8ARDzwVVGZJxf6hHrs6n/pYLCbjohEW3Yg61/qZtkF5mSDsvykZnIukiG
         G1+0dbW+ZdXn+4kEQ3kt22vjcT9rZ88SVOXY1P9FR7chqM/voAWNbs5gWgXNy7UeBWhS
         xthjv1KkFGVwbguvOfnTDIYLdq0XVJwm+LWSz+NNCuFYCkdpe6fq/kaShw/QFK4mdU96
         UMeUlowx1aoFwdWOrJO5vzNHmMvLimO7p+o16PrqE1qAufT+o4owdGPjeJDI7VinwcZl
         ru8g==
X-Forwarded-Encrypted: i=1; AL+hErGdmNVoCVsK7fNTLW+o0t61LDc7DdiDUHYB+V6KIlOOam7LUvh7cU9fAuiOVBj0dY3tiHLBAtndgc2S@vger.kernel.org
X-Gm-Message-State: AB4q+uF6tmPqdX6VDHkPqHeUysQvBm5WccKGxBiFrQ3a/cRPJ59VU56u
	wa5uHmjPyUe5KAbPTHQqCNBI83my0JoTtwuuNIFQ2R499Vn77IRVl/W6
X-Gm-Gg: AZFdTZf39DeqC6ObSFMN+dU7BsZWiCKpMAyksXlSSoxeCBasJxo5FNsY7nV/t778o7V
	8OhMrhcJWJMSsPyBX9QfTV3/sOwCmG1ZWSAM7BJ6qxcRkzgK1DVfTxgxLIREcxiVgvAb2ObxNCJ
	o8WHKrCH/s/mi1Qt2J3mJRHiNo+T63MVypJ6anB/Yx6zenFN4vS8LSn+ygkpJl/GKtlMZ1Zsm2T
	0gvqlsN6sBTaIeoufCyWThWEUtbTGxQ0KzAlwBtaeTtPGCBaTt/p5KfWd+3sOXJnFzDYd+uAWj0
	ErRX/ylz0+55lKMeZQ00FwUhWJRQMaD5QOmaAxw5aJFuIa/kLwPde5wdc6ZWmqq+rXQTbEv349F
	iphLtQZ/5ar2dYYWmPGCOkaPDbbwwSksyEPVFy/WC01zFQ8rP8mlQSCqtMQ0zYEGAwQFUdBhLTH
	ZlJemAvE8I1CSLbijhxsnVXtW36wxeDZqT3VdrriE28+j99XmQIoPDrvuGbyAncrYcxsd5DspfG
	K4wYpJVrXlMvzYc6ukN/G0OnKKxGUGNm+gmJrsQWW8e30dGhp583fHWAdAtBQKP06P1+4wr9nL9
	2+o899q5XZoWAAOWM9kpLLmcoOnEo1iZNN7cxlkLSBFIOJgGaQtHP4l6OL143prxEzvS1LWrBe0
	w1ZjS0E1ojLvbv2dfD0qYeDFGsG8H5ZzvJbh7SnBLd24=
X-Received: by 2002:a17:90b:2681:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3bbbae4e2a8mr10697212a91.0.1798104369067;
        Thu, 24 Dec 2026 01:26:09 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:08 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:11 +0800
Subject: [PATCH v10 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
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
Message-Id: <20261224-dcphy-rx-v1-v10-6-cbec238464e8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2183;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=nylw2o100QWEl3dFGkLeL5/w5SM/KPB2vLv+Pk1W6Mg=;
 b=fx0ivt/2ISVToXmcntAvbylEAOgTPRyQcdpohxRY3HTjlJVlIsC2+2t7Ms6dLmGfeUWzYv/4I
 S57QauS/AGdDw3PYDXaPABgsMso0kA6IYtAvif6FOTD8z5xhqtXv+62
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

Since the reset controls obtained in the DC-PHY driver are exclusively
used by the DC-PHY, use exclusive reset control request API calls.

No functional change intended.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index d6acc3e2d448..4685a9dead6d 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1596,22 +1596,22 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	if (IS_ERR(samsung->pclk))
 		return dev_err_probe(dev, PTR_ERR(samsung->pclk), "Failed to get pclk\n");
 
-	samsung->m_phy_rst = devm_reset_control_get(dev, "m_phy");
+	samsung->m_phy_rst = devm_reset_control_get_exclusive(dev, "m_phy");
 	if (IS_ERR(samsung->m_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->m_phy_rst),
 				     "Failed to get system m_phy_rst control\n");
 
-	samsung->s_phy_rst = devm_reset_control_get(dev, "s_phy");
+	samsung->s_phy_rst = devm_reset_control_get_exclusive(dev, "s_phy");
 	if (IS_ERR(samsung->s_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->s_phy_rst),
 				     "Failed to get system s_phy_rst control\n");
 
-	samsung->apb_rst = devm_reset_control_get(dev, "apb");
+	samsung->apb_rst = devm_reset_control_get_exclusive(dev, "apb");
 	if (IS_ERR(samsung->apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->apb_rst),
 				     "Failed to get system apb_rst control\n");
 
-	samsung->grf_apb_rst = devm_reset_control_get(dev, "grf");
+	samsung->grf_apb_rst = devm_reset_control_get_exclusive(dev, "grf");
 	if (IS_ERR(samsung->grf_apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");

-- 
2.56.1

