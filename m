Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117626;
	b=c1ZYjL99oH7vC8VP+SMg6c8GRLe2il+dWWDTBwPKS0gu1Y6ogNtsxXdSZ2W+kk2QYgtI
	 hsc33mAHhyFlG944/KkHMcm9ExJHe6MkAGDyW4iRgcSMt7I+ldHzK9dwKT5KOYiPNWz41
	 PGY/kLyqgLqXX3aJhIyJnNWtx0YwCZYWQVtRpKaCTojV4Jqqo6Z3YLgomqyEHcyUv/pZJ
	 UoBknp9d+RJNLeozMPDGAmDXvNmOFjDoo0LT0xexin8QJ9WWtRWzhc9DdB57lY/8n5MNZ
	 GSEEVOui/wWxsDwaYy85xVNSKa+sYstSJGmD7LXZn4CZ2Mc4AKCA/k4jGT4em9tSHUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UOjQtywWiQsijcDmg5wdsU1IgPyVQWp1k6RKBTjODL4=;
	b=UcwIjHxeGJFajieZehLy0ExlTWzes4TVGhpWKCpCPxbLEBCQFZ9moeoiXb7cVD/IGYCi
	 1q1AU5D5nc5XTpoJQHkcnP6vDCiXfKMQNGDI0UEEvRpA8eDLPkhvCF/1hyhUp44Ekf4vB
	 5BSLuRuApl1QdJ3m8qLfyKMxSoJg6ZPe/h9xKPYQ8flVMeOgHaqTUJLzuYNAcyBBwA4eQ
	 BfQ5Sk+YHDatw9KwpVTnSzPqv6yj1Ck0RlQbvHrxl8J3RsEpcEEd800l4A16eXxgi3qgu
	 wLkayxYlrVLsJ9hzvm5SKtlcPTYZgUbw3+vQXdKPwDwvrzpZaxcoFE6l4JDPNp4nGbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=0JXBCgur;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BAD606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=0JXBCgur
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1249295f8f.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117625; x=1798722425; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOjQtywWiQsijcDmg5wdsU1IgPyVQWp1k6RKBTjODL4=;
        b=0JXBCgurP/eOkOoYCLz45pJq6W+hn3E1oFe4QfByjqAaPdPagaUFD/8ZClrozWuLkw
         L4bY0opzY+vuui0T6pE1U5Bna9pDZqezJ18PuEeP2zxgZ1yxHod3eDZ4e843FM4RqwB9
         0ZMtxx46vUMD41FZ7iqcNBOvuwnH/FHhJYCh50OdUABPJ3Ne99Y8GEaUTMsnV+pWRRJA
         yZe/6tftJte+R1eRWyye8LV5i4Mkl+ADP1pO2Aar2G8klxDwG3AIrE/C/1CXiPYLlXKL
         P4W0V6VrXYHwKkpqLybh8sVDThXtz6V8KiL3ZdjVRZOn8NR2EUmoRACF3O3t/na2Nu1+
         UI5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117625; x=1798722425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOjQtywWiQsijcDmg5wdsU1IgPyVQWp1k6RKBTjODL4=;
        b=BpWi/ASQPtDyODPtLOIYoLg78cy9kmCegCvdo6UPtMMqafIv0/+8QVpaW2BzHKTIFX
         5HleaWg2Dk20ShINp8WIihH3e+3eF0gmA569mLmPTcaKnMx1CS6rhJuqRVXmE6GJsgws
         rX3pzu0H2f0PpR14b1T9wxDYO7WsoMGRf2ov3lFUx3udcQD5snU+0d8GdnzE8mm7K9kw
         PGvZE6dLvs4mDZsqdPDxBAF6QLofg0n4//qTWKno2txxIqTzUoG0jIbzmp0sebGHhi+O
         iSplJnEv9mTvqw/9nnkfS7BrYv4IQnu+YuNDYvwovwhSyYwSWg4FxseD9jYzMHFd6SZu
         E1/Q==
X-Forwarded-Encrypted: i=1; AL+hErFeLx81Kj5BXWuG2hEiIkaNraDPz53h0lhq1NqGqJvWh1V0WABc/Ja206xkpLAeQtwBnlBhyk59BL6O@vger.kernel.org
X-Gm-Message-State: AB4q+uH86Wl6PCF7GY7q82fHPXQC27hPhPamSXhKex/7TjtV5u/QiZcI
	OsGBGPhjgcrne44xXZucu5bLStt0GqjtSotn0mv1uIQ89VgcIzxKiUBxwVlr86gVyEE=
X-Gm-Gg: AZFdTZdzE+JwHTK9gaMbW568/qhVBuAfqAk48egMidlWY70+8zhR8W0BWIGGBhhTKe5
	patjiqpcRre0tuXD3JQWQvHMTktiErs0MwF8BI0HpAdNOopdAMRdT8PyTxX1/W9Cz1lWzlotDmo
	T+0prQSO+IhLMcCLrNNvcPLEvO+l+YzikyKlPp5i93lPLS7KltZaPVv+6KeNzQ3j4Ai9I/ePJlN
	26HccSvWHB8XO1Vdhd2JkTgvwiUXVQ3yKtzib1J9fQ9cAEQVv92HV8TFRkzA0jHv9mBDtGPhwNq
	A/n40ehurIrE4CUb5+dQFEDaToEQUgj82YcSCNJFNzYpwtdlTlq3mMaZHcD4xEjBXAwEgdsnUaA
	WntG6TxK8BASTm9eeDDzuwg+RYDWp5q4OjQCxSw24g0fRW304HN04ghx3d6ES/i8CwacIZJSs9x
	NtrTaS96RGBTE9ZSbBBPYgnOK+rdis+JY+5hNHsVpR07+ystF4VO9Kq4smjpRMIg1as2d/RMSXn
	6sM2jiGB43LhlD2W5EzA2gEHt9cXrBTjNYm7LTtr7axuXS9gFqXt5om2tbs3+yPvSI6+RVJoVgp
	BaGtU3OAbUPd+ijvyIHich25/sqwBhR2FAvzTKdXqOi6mHyMawJXLsNW+ta2I/svayA=
X-Received: by 2002:a05:6000:2ac8:b0:4ee:af0c:4239 with SMTP id ffacd0b85a97d-4effbcc9060mr10364049f8f.33.1798117624722;
        Thu, 24 Dec 2026 05:07:04 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:04 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:47 +0400
Subject: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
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
Message-Id: <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4807; i=alchark@flipper.net;
 h=from:subject:message-id; bh=deU7KKZPPIAOenQgq2lgkaH8pW8NxjhLA06/AgYoSvQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrw+OWHzTIPVm+97me7ld9myT9c5ue7EjbkCvNx1i
 dUfQ6xaOyayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqyM8M/+O6uQ/cVyw65VAu6sZ7osfnpup/wQPZjXFc2Xcap33js2D4zbZkZTh
 D3ryVfc8PGvv3tHinZCxWXTQpZ9XeY4tnN3f5MAMA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The PHY supplies have so far only stayed on because boards mark them as
always-on or boot-on, or because the regulator driver failed to report
them as enabled. Once a supply rail is reported correctly and nothing
holds it, the unused regulator cleanup switches it off, even while the
PHY drives a display. On RK3576 EVB1 this cuts the PHY's 0.75V rail
under an active HDMI link: the display loses its signal for good, and
the system locks up once the display gets switched off.

Get the supplies at probe, and keep them enabled while the PHY is in
use, i.e. runtime resumed along with its clocks. Besides the PHY core,
the clock framework resumes the PHY around its callbacks, so this also
covers the PLL being used as a clock regardless of the PHY ops,
including rate changes on an unprepared clock.

Additionally keep the supplies enabled while the PHY is initialized, for
consumers which depend on them even while the PHY sits idle, such as the
HDMI controller, without keeping the PHY clocks running for them.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 47 ++++++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 515646f9cb64..dbfa7e8e53c9 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -20,6 +20,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/rational.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 
 #define GRF_HDPTX_CON0			0x00
@@ -418,6 +419,7 @@ struct rk_hdptx_phy {
 	struct clk_bulk_data *clks;
 	int nr_clks;
 	struct reset_control_bulk_data rsts[RST_MAX];
+	struct regulator_bulk_data *supplies;
 
 	/* clk provider */
 	struct clk_hw hw;
@@ -430,6 +432,11 @@ struct rk_hdptx_phy {
 	unsigned int lanes;
 };
 
+static const struct regulator_bulk_data rk_hdptx_phy_supplies[] = {
+	{ .supply = "avdd-0v75" },
+	{ .supply = "vddio-1v8" },
+};
+
 static const struct lcpll_config rk_hdptx_frl_lcpll_cfg[] = {
 	/*                                |              pms             |      sdm       |      */
 	/*         rate, lcen, pien, cken, mdiv, mdafc, pdiv, rdiv, sdiv, deno, nsig, num, sdcn, */
@@ -2200,7 +2207,29 @@ static int rk_hdptx_phy_validate(struct phy *phy, enum phy_mode mode,
 	return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
 }
 
+/*
+ * Consumers may depend on the PHY supplies beyond the PHY being in use, so
+ * keep the supplies enabled while the PHY is initialized as well.
+ */
+static int rk_hdptx_phy_init(struct phy *phy)
+{
+	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
+
+	return regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				     hdptx->supplies);
+}
+
+static int rk_hdptx_phy_exit(struct phy *phy)
+{
+	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
+
+	return regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				      hdptx->supplies);
+}
+
 static const struct phy_ops rk_hdptx_phy_ops = {
+	.init      = rk_hdptx_phy_init,
+	.exit      = rk_hdptx_phy_exit,
 	.power_on  = rk_hdptx_phy_power_on,
 	.power_off = rk_hdptx_phy_power_off,
 	.set_mode = rk_hdptx_phy_set_mode,
@@ -2480,6 +2509,7 @@ static int rk_hdptx_phy_runtime_suspend(struct device *dev)
 	struct rk_hdptx_phy *hdptx = dev_get_drvdata(dev);
 
 	clk_bulk_disable_unprepare(hdptx->nr_clks, hdptx->clks);
+	regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies), hdptx->supplies);
 
 	return 0;
 }
@@ -2489,9 +2519,19 @@ static int rk_hdptx_phy_runtime_resume(struct device *dev)
 	struct rk_hdptx_phy *hdptx = dev_get_drvdata(dev);
 	int ret;
 
+	ret = regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				    hdptx->supplies);
+	if (ret) {
+		dev_err(hdptx->dev, "Failed to enable supplies: %d\n", ret);
+		return ret;
+	}
+
 	ret = clk_bulk_prepare_enable(hdptx->nr_clks, hdptx->clks);
-	if (ret)
+	if (ret) {
 		dev_err(hdptx->dev, "Failed to enable clocks: %d\n", ret);
+		regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				       hdptx->supplies);
+	}
 
 	return ret;
 }
@@ -2557,6 +2597,11 @@ static int rk_hdptx_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get resets\n");
 
+	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(rk_hdptx_phy_supplies),
+					    rk_hdptx_phy_supplies, &hdptx->supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get supplies\n");
+
 	hdptx->grf = syscon_regmap_lookup_by_phandle(dev->of_node,
 						     "rockchip,grf");
 	if (IS_ERR(hdptx->grf))

-- 
2.56.1

