Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.236.127.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889565;
	b=TEdGzj9GQ2eqDrliREGVLKUCx59ZJuv9RbufSsVxrR9dCRUfmYwM4F+QhgQ05B2Dq253
	 q9Kl73ZCOGRnKb5NzdYHlo3HDkeIKNW6Us9hFMLRcCGmuLpys9DLbOWwPSmy8s3qtbCSG
	 3Q5YncnahveWgzglNa5Cb6+zl0vWZQxYxcQI9b1gQOKmTfJZpEGO1iB8tB51w8ZpeFX7p
	 BkSjPtTQK+JX+FcT1/u7ImEiSk/I2OyiIn2Z9DI47WQ/mdtsx91n2LyAJ4iaR5MKn6Sza
	 C0iQx0bSnAdP/BvgTXD8a+TrV8b5vn1bCWUPwdmvezkE0UfvhXo40DTKSg5g2f0WM8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889565;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=ZRpn4sWC61RP655+e0xXBtkE0LaSc6mBVYe6+yWMShM=;
	b=WZmbgGJmKwChHscqgs3lr5qP7V4BwjYekTLdfHBhey9JpgS4iHvdbRl7ahW6Qt6HvpqA
	 sD9Hh1+VKPa8EG8ihwM3VXYMlQTnKa+AmoDuJ8Q8kwQD6saOWOiQpBr0djMWJpPXnOFTo
	 C2yRa14eKEMdImCqbstHotLARgaCWbGWKjqUmMZ5HUrSxD5ltH208By+y+EQVs/K1I/Or
	 1+aiBINUaoKlXWZo5W1wgiFVPLwCXxWigzNC5nQWSSF/N3RmRmXq/joUZ9Zz0QhlyW6PE
	 FcEnVEKbbb2Fg2PG3xZeOEH04fK9HnXe8gmOxJzLK18+aokg3O1ohUZpJ1fIJpCxHbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=BwZdBOEv;
	arc=none smtp.remote-ip=115.236.127.168
Received: from mail-m127168.xmail.ntesmail.com (mail-m127168.xmail.ntesmail.com [115.236.127.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D10C606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D10C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=BwZdBOEv
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d14f8e;
	Thu, 10 Dec 2026 15:59:14 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Niklas Cassel <cassel@kernel.org>,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-phy@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH 2/3] phy: rockchip: snps-pcie3: support per-port internal refclk
Date: Thu, 10 Dec 2026 15:58:20 +0800
Message-Id: <20261210075821.3039234-3-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa25ef6af4b03a4kunm0cf6f6ae15342d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHx1OVh9NGR1PTklCGB9DGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=BwZdBOEvTg22E85vSu3rlndJVC5hZcShAnSXv5OriHKASjEeDqLVaQKRuIUZH9FM4hPh4vjTL/J+pQOC78a+nHi9iKF0p8jxvjHdrYe56ufPi+VgImc99Q7jFXiwepC/LL0QkCVTUUs1CbjN0HQA4Zb46GPh8cH2iAAJsZo8gPk=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=ZRpn4sWC61RP655+e0xXBtkE0LaSc6mBVYe6+yWMShM=;
	h=date:mime-version:subject:message-id:from;

On RK3588 the reference clock of a PCIe3 PHY port can come from the
external ref_pad_clk or from ref_alt_clk (the SoC PLL).  Add
rockchip,port{0,1}-use-internal-refclk to select the internal ref_alt_clk
per port and clear ref_use_pad (bit2) in PCIE30PHY_GRF_PHY{0,1}_CON6
when requested.

The request is only honoured for a port whose lanes are not in RX
common-refclk mode, since an internal reference clock implies a
separate-reference-clock (SRNS) architecture.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 .../phy/rockchip/phy-rockchip-snps-pcie3.c    | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
index 5d51dcbe1193..3c5c890b49ff 100644
--- a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
+++ b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
@@ -59,6 +59,9 @@
 #define RK3588_RX_CMN_REFCLK_MODE_DIS		(BIT(7) << 16)
 #define RK3588_PCIE1LN_SEL_EN			(GENMASK(1, 0) << 16)
 #define RK3588_PCIE30_PHY_MODE_EN		(GENMASK(2, 0) << 16)
+#define RK3588_PCIE3PHY_GRF_PHY0_CON6		0x118
+#define RK3588_PCIE3PHY_GRF_PHY1_CON6		0x218
+#define RK3588_PHY_CON6_REF_USE_PAD_DIS		(BIT(2) << 16)
 
 struct rockchip_p3phy_ops;
 
@@ -79,6 +82,8 @@ struct rockchip_p3phy_priv {
 	int num_lanes;
 	u32 lanes[4];
 	u32 rx_cmn_refclk_mode[4];
+	bool port0_use_internal_refclk;
+	bool port1_use_internal_refclk;
 	const struct firmware *fw;
 };
 
@@ -207,6 +212,14 @@ static int rockchip_p3phy_rk3588_init(struct rockchip_p3phy_priv *priv)
 	u8 mode = RK3588_LANE_AGGREGATION; /* default */
 	int ret;
 
+	if (priv->port0_use_internal_refclk)
+		regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_CON6,
+			     RK3588_PHY_CON6_REF_USE_PAD_DIS);
+
+	if (priv->port1_use_internal_refclk)
+		regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY1_CON6,
+			     RK3588_PHY_CON6_REF_USE_PAD_DIS);
+
 	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_LN0_CON1,
 		     priv->rx_cmn_refclk_mode[0] ? RK3588_RX_CMN_REFCLK_MODE_EN :
 		     RK3588_RX_CMN_REFCLK_MODE_DIS);
@@ -401,6 +414,30 @@ static int rockchip_p3phy_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	/*
+	 * A port has a single reference-clock source selection, so the two
+	 * lanes of a port must agree on the RX common-refclk mode.  Reject a
+	 * mixed configuration instead of guessing which lane wins.
+	 */
+	if (priv->rx_cmn_refclk_mode[0] != priv->rx_cmn_refclk_mode[1] ||
+	    priv->rx_cmn_refclk_mode[2] != priv->rx_cmn_refclk_mode[3]) {
+		dev_err(dev, "rockchip,rx-common-refclk-mode must match for the two lanes of a port\n");
+		return -EINVAL;
+	}
+
+	/*
+	 * An internal reference clock only makes sense together with a
+	 * separate-reference-clock (SRNS) architecture, i.e. when both lanes
+	 * of the port are out of RX common-refclk mode.
+	 */
+	if (!priv->rx_cmn_refclk_mode[0] && !priv->rx_cmn_refclk_mode[1] &&
+	    of_property_read_bool(np, "rockchip,port0-use-internal-refclk"))
+		priv->port0_use_internal_refclk = true;
+
+	if (!priv->rx_cmn_refclk_mode[2] && !priv->rx_cmn_refclk_mode[3] &&
+	    of_property_read_bool(np, "rockchip,port1-use-internal-refclk"))
+		priv->port1_use_internal_refclk = true;
+
 	priv->phy = devm_phy_create(dev, NULL, &rockchip_p3phy_ops);
 	if (IS_ERR(priv->phy)) {
 		dev_err(dev, "failed to create combphy\n");
-- 
2.25.1

