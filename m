Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.251.158.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976218;
	b=AOUCUBHZ+f6iQIrknPM/qjSBsBq24zdiP44sHpiqQtUmuY7MofZPwo5OL2dAE+4fTQDa
	 92lrCfSLX5UYLVlwDcd0QZf+N4pz7lTf9csbHZimb0u58JOpP7TNc/5u8MKv2Fsiq3Gtt
	 5XYxqoDqxcJo+4zCQa3FN3ZbuSJ7ef57h76a5F6lAiVexfcG+PJGjzMF+rDWlIqqnc64v
	 Yui073sYCZz6VVmMjLDknKmJWZ8mtBY0t20Tmp6hB6PuG96h8nuD8cB6TkJ0tYkybM6HM
	 9e0LBJDsXmGhOP2Hx6BPh952iKgKmyXybT4e5TVtfJzodP+KraibzBGkQbd45Ob3oYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976218;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=FOwRENEql6g7fktQ7h8RppCCuZShGnlVK7LwYeOy6yw=;
	b=FShVR+JHGUWL8poRRtiHU9M5YtkgOI/pJ1eLglk8c28tP4qhC0qhof22uNLKrg7GSv4d
	 A79wJH4a/ea1uQ11mY4XF6KIyP7aX3EUNyY7oPl7NvFGYDdfWpIe2PFOnYtasspajdXRI
	 fKaKTjJvKeDifwbB8lNFIpbgjjO+XXWVLeJmYfz8+NKKzC2AljWrw9wpDe7XL6e8A7CeL
	 YkQ8upaBFlwDhvfBJx0KKExV1DIx/KUsM4w5W7cS8pFHXU+3umvRgHeIBVZH3pgd6PM9L
	 LLmRytnlNJTb1J3XHov7txVOkkZEiy1j0fKLDYBwHouAyVWP6q9gu3c6ua4UkHOJGpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=PDj6eBvH;
	arc=none smtp.remote-ip=47.251.158.131
Received: from mail-m158131.netease.com (mail-m158131.netease.com [47.251.158.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFCF606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EFCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=PDj6eBvH
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7092d7252;
	Fri, 11 Dec 2026 16:03:26 +0800 (GMT+08:00)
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
Subject: [PATCH v2 2/3] phy: rockchip: snps-pcie3: support per-port internal refclk
Date: Fri, 11 Dec 2026 16:03:10 +0800
Message-Id: <20261211080311.4020096-3-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa26420e32f03a4kunm1bf4ae87219d82
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSh9LVk4dSh9PTUJOH0gZGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=PDj6eBvHl3FMmawOVRMkbrsVCQnjLoN9I+mFkv2q0QL4qBpqXtWF0rYVoBNHcXG8STrc5/rVFBwFZ6ztE8pLNOeXyZgq3wTeK9dbkcqkccrbvCKT8IuQ0zVItwDP8DTi0YYi7yEAXZDEJOiq8/68LRgdaQaxoDt56EUHr0uavhI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=FOwRENEql6g7fktQ7h8RppCCuZShGnlVK7LwYeOy6yw=;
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

Changes in v2:
- program ref_use_pad for both ports unconditionally
- reject internal refclk only when the port lanes are not both SRNS, on RK3588

 .../phy/rockchip/phy-rockchip-snps-pcie3.c    | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
index 5d51dcbe1193..5d9bf5c60d03 100644
--- a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
+++ b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
@@ -59,6 +59,10 @@
 #define RK3588_RX_CMN_REFCLK_MODE_DIS		(BIT(7) << 16)
 #define RK3588_PCIE1LN_SEL_EN			(GENMASK(1, 0) << 16)
 #define RK3588_PCIE30_PHY_MODE_EN		(GENMASK(2, 0) << 16)
+#define RK3588_PCIE3PHY_GRF_PHY0_CON6		0x118
+#define RK3588_PCIE3PHY_GRF_PHY1_CON6		0x218
+#define RK3588_PHY_CON6_REF_USE_PAD_EN		((BIT(2) << 16) | BIT(2))
+#define RK3588_PHY_CON6_REF_USE_PAD_DIS		(BIT(2) << 16)
 
 struct rockchip_p3phy_ops;
 
@@ -79,6 +83,8 @@ struct rockchip_p3phy_priv {
 	int num_lanes;
 	u32 lanes[4];
 	u32 rx_cmn_refclk_mode[4];
+	bool port0_use_internal_refclk;
+	bool port1_use_internal_refclk;
 	const struct firmware *fw;
 };
 
@@ -207,6 +213,20 @@ static int rockchip_p3phy_rk3588_init(struct rockchip_p3phy_priv *priv)
 	u8 mode = RK3588_LANE_AGGREGATION; /* default */
 	int ret;
 
+	/*
+	 * The GRF is not cleared by the PHY reset, so program the reference
+	 * source explicitly for both ports instead of trusting the reset value.
+	 */
+	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_CON6,
+		     priv->port0_use_internal_refclk ?
+		     RK3588_PHY_CON6_REF_USE_PAD_DIS :
+		     RK3588_PHY_CON6_REF_USE_PAD_EN);
+
+	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY1_CON6,
+		     priv->port1_use_internal_refclk ?
+		     RK3588_PHY_CON6_REF_USE_PAD_DIS :
+		     RK3588_PHY_CON6_REF_USE_PAD_EN);
+
 	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_LN0_CON1,
 		     priv->rx_cmn_refclk_mode[0] ? RK3588_RX_CMN_REFCLK_MODE_EN :
 		     RK3588_RX_CMN_REFCLK_MODE_DIS);
@@ -401,6 +421,34 @@ static int rockchip_p3phy_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	if (priv->ops == &rk3588_ops) {
+		bool p0_int_refclk = of_property_read_bool(np,
+							   "rockchip,port0-use-internal-refclk");
+		bool p1_int_refclk = of_property_read_bool(np,
+							   "rockchip,port1-use-internal-refclk");
+
+		/*
+		 * An internal reference clock implies a separate-reference-clock
+		 * (SRNS) architecture, so both lanes of the port must be out of
+		 * RX common-refclk mode.  Reject a request that does not match,
+		 * otherwise the port would mix ref_alt_clk with a lane that is
+		 * supposed to receive the clock from its link partner.
+		 */
+		if (p0_int_refclk && (priv->rx_cmn_refclk_mode[0] ||
+				      priv->rx_cmn_refclk_mode[1])) {
+			dev_err(dev, "port0 internal refclk requires both lanes out of RX common-refclk mode\n");
+			return -EINVAL;
+		}
+		if (p1_int_refclk && (priv->rx_cmn_refclk_mode[2] ||
+				      priv->rx_cmn_refclk_mode[3])) {
+			dev_err(dev, "port1 internal refclk requires both lanes out of RX common-refclk mode\n");
+			return -EINVAL;
+		}
+
+		priv->port0_use_internal_refclk = p0_int_refclk;
+		priv->port1_use_internal_refclk = p1_int_refclk;
+	}
+
 	priv->phy = devm_phy_create(dev, NULL, &rockchip_p3phy_ops);
 	if (IS_ERR(priv->phy)) {
 		dev_err(dev, "failed to create combphy\n");
-- 
2.25.1

