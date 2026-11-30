Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001954;
	b=4dbzMjMYE10T+JMY8RNv9rEH6ACl6ssf8EIDfa0cFYgz96/pj1ByMn8Cano3HyU3Qopj
	 DSmXC15EUt714STumfmCFJuZfb1nK7cxp70HAuFzNNnux23XQDtf41vjfhoxtayOhqk8e
	 3gFEsxH5IwlgOwyrjEj+8qcwWqGEdVuybjFyR8RqUpqzNmQMLn7236h4WDaUq9sIAldQI
	 1vE6AETdD6CN2n4oIeTKkwc68QtsrDqm4IWZs4g9PIRWrhi0dC74/HWL3Yt/zV2q5//ez
	 rMlNZwcJk1TUpD28dnI1Rc8m4OIWh1pA+VtYYa3ppfGf3PIfw6k0A+wLF5M4xe2eNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
	b=1FEwb6J74H7ZZrgDn1i1SVC54+uMCDxpmwKdeSdcHnrtOUpIAMc7d18Pi9TJV8tRNwTN
	 xfPnPsE/wCgWalFmtNt+QqZgj8y0nl+2JpCRv7x0aLZ293DMBV18n19rtHVg9k0nmRp1s
	 kbf04S9JhUFsjJJ5/9jbrQ6lDRzeCO3AMZIor9v6StMKWg/FxPJRJy4a9DEX8dIz5oDlg
	 HLjTnPVFgZ6p04GcQl9HSC9fcjvmM05johjbtjaHfD8mTKRPxXEclNsQAa0BBmSJ9i4JY
	 eak8UjMdHIxMw/v4P7BY7a+zzk18kGYNElaR6To4Kh8IdB65Jx/DpwOjaIK0CWNJt7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEEsxL8s;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B59B606A32F
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B59B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEEsxL8s
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so89240825e9.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001952; x=1796606752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=uEEsxL8sF1XqfuZEgVojUt7btxVMj1otg8o9xTBE9zke1d22e2Pj4xz7FGaEB0VVtX
         /hbG8JJgcF0Uuj6svWr+BqMAYaLAT2eGpMVECczopTUjHzQacRYXCtP5lwq/oqGguFnv
         k+2fFMXVJFcGJai+i3SBeoFwWfySfcPdB3FXx2tEHOdj8Ln+Gk3fzLzWowwJc1rZW7IY
         +BSpWY6VtcsbajT/px+2OThhSp6KeZGbR6X3fcUNMWPSh/7si1xFG0EAZMMCIgYYkBr3
         c5gMaplQRhhLIYBKCtnVbWYVskyr667fxjezHqFGe7p4RYFiCQn5BeJHr7eihzDyAQjc
         Okow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001952; x=1796606752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=FQVswzn/itWDuwGYLWTKM/g50YuSHgZnCkdszAduGQDYGpEI0lh110pZM5bTT2Dl5+
         CNj58SqGfDfPxTmcmTqkcwHmEDFO76Q50H8yrAQuJ+McuURIlMchv0hCQdk08/CbBGzc
         5pn1zo767REzrcudQhqFA63/UtShtH3T/yl8FX9+cqKswLZIu7DwSg/zH5sDPxcVewNJ
         xsRSDmcz14bwz7tuNx3hGjevMBV5qx8Y1gjfL3XptW3ibLAcYyR4KLTFj2y/tzQUOK4E
         ie27lEHYUsdE1dWJCgwtoLGBxV7YzQBDtYvnnUziJrh9mr7TPmRvIdCVqw9afHmVXARN
         riJg==
X-Forwarded-Encrypted: i=1; AL+hErFNI3PH0XlWMZrxfNZyFK3TerVgPQZB3osx8r89NrRzMUCpbTctoP61/azHVJgIswqNlnIsdgfmCHjc@vger.kernel.org
X-Gm-Message-State: APuU4Z/UOXBZKx1Us6/+SXFwoz/eaD0Mzz7pb+W0WeITH7slOWk9tiyw
	u59yyQurzbyX8XmyLJ0YBj4ZNQp6nr3C+0sDcR/nhNKa5Qeu+1Cj0N1m
X-Gm-Gg: AZFdTZcH3f/6/QNr6tPxnvU6DbXesI49ty4SbCO0zsZza0T87eTMqzUQ7mC9pZRIqw5
	J8z+lic/330Z6kZUfZnVEvK0NIa+2FUXwHC+HCGF2C13qiwufhNeH5XACUaPvOlaPd1KgCRTcvM
	oI2/S7bFBZNQv7OEugoGuz9GjMwJVCO3oUwOLOBppJmSojZFTdBUTmU8vUfVWCbzOrqrYFwJOcQ
	vdaQpSvgCX1Z49XVrIszr90+mLoqeUfTrDVndfAqjguIPdh32GU6hxqhzppvd5ZQQULrAb/5gIo
	epI64gWscZ3Ht99sT8MiZEB9oxOal9Ed4/Ut1F+4MlbRGMZO7Jc31U02u54dDLYaaK0YXo6gKNX
	dXFtF7Hgp+8CP3C/ZOa7+NEb+6DTayPJLPC52ZMrx4yvU+kxFjswRaca2d7xoaCXYLXFoF7TeHg
	WsEVmEj4vcJtxvmtdufJrdtVgtTBTpu6A3kcTxReW9XSpozs9JoqYkGactgJI2cpVH0LmDC73wU
	4aFhLBV7o5yDc81vnwkH/GA/IKl+3uTDaJVp9cq4W66pisaisEvoutNj1dbjREMgtCrHxZBekI0
	TjBNxor9JkJl+Q8z+tq6YNXNXXPecw7YQT7HfjbXAuTRLMu8hXzL+UOyyCHwFmcu/n3Ru3uuq0E
	hQxmz93kg4SUbDP8vIA==
X-Received: by 2002:a05:600c:1d29:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bb88804d4dmr666901595e9.7.1796001951907;
        Sun, 29 Nov 2026 17:25:51 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:51 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v16 5/8] clk: en7523: convert to full clk_hw implementation for en7581
Date: Mon, 30 Nov 2026 02:25:03 +0100
Message-ID: <20261130012507.660547-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130012507.660547-1-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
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

In preparation for support of .set_rate, convert the clock register
logic from fixed clock implementation to full clk_hw implementation with
dedicated OPs for Airoha EN7581 SoC.

While at it also rework the en7581_register_clocks() and
en7523_register_pcie_clk() function to return error on clock register
fail or on allocating dynamic memory.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 105 +++++++++++++++++++++++++++------------
 1 file changed, 74 insertions(+), 31 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 6c522dca51e0..20b387bd4e64 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -126,6 +126,12 @@ struct en_clk_gate {
 	struct clk_hw hw;
 };
 
+struct en_clk {
+	struct regmap *map;
+	const struct en_clk_desc *desc;
+	struct clk_hw hw;
+};
+
 struct en_rst_data {
 	const u16 *bank_ofs;
 	const u16 *idx_map;
@@ -683,10 +689,11 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 		.ops = &soc_data->pcie_ops,
 	};
 	struct en_clk_gate *cg;
+	int ret;
 
 	cg = devm_kzalloc_obj(dev, *cg);
 	if (!cg)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 
 	cg->base = np_base;
 	cg->hw.init = &init;
@@ -694,8 +701,9 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	if (soc_data->pci_unprepare)
 		soc_data->pci_unprepare(dev, cg);
 
-	if (devm_clk_hw_register(dev, &cg->hw))
-		return NULL;
+	ret = devm_clk_hw_register(dev, &cg->hw);
+	if (ret)
+		return ERR_PTR(ret);
 
 	return &cg->hw;
 }
@@ -773,7 +781,8 @@ static void en7523_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 	}
 
 	hw = en7523_register_pcie_clk(dev, np_base);
-	clk_data->hws[EN7523_CLK_PCIE] = hw;
+	if (!IS_ERR(hw))
+		clk_data->hws[EN7523_CLK_PCIE] = hw;
 }
 
 static int en7523_clk_hw_init(struct platform_device *pdev,
@@ -796,46 +805,77 @@ static int en7523_clk_hw_init(struct platform_device *pdev,
 				     en7581_rst_ofs);
 }
 
-static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
-				   struct regmap *map, void __iomem *base)
+static unsigned long en7581_recalc_rate(struct clk_hw *hw,
+					unsigned long parent_rate)
+{
+	struct en_clk *c = container_of(hw, struct en_clk, hw);
+	const struct en_clk_desc *desc = c->desc;
+	struct device *dev = clk_hw_get_dev(hw);
+	struct regmap *map = c->map;
+	u32 val, reg, rate;
+	int err;
+
+	err = regmap_read(map, desc->base_reg, &val);
+	if (err) {
+		dev_dbg(dev, "Failed reading fixed clk rate %s: %d\n",
+			desc->name, err);
+		return 0;
+	}
+	rate = en7523_get_base_rate(desc, val);
+
+	reg = desc->div_reg ? desc->div_reg : desc->base_reg;
+	err = regmap_read(map, reg, &val);
+	if (err) {
+		dev_dbg(dev, "Failed reading fixed clk div %s: %d\n",
+			desc->name, err);
+		return 0;
+	}
+
+	return rate / en7523_get_div(desc, val);
+}
+
+static const struct clk_ops en7581_clk_ops = {
+	.recalc_rate = en7581_recalc_rate,
+};
+
+static int en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
+				  struct regmap *map, void __iomem *base)
 {
 	struct clk_hw *hw;
-	u32 rate;
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
 		const struct en_clk_desc *desc = &en7581_base_clks[i];
-		u32 val, reg = desc->div_reg ? desc->div_reg : desc->base_reg;
+		struct clk_init_data init = {
+			.ops = &en7581_clk_ops,
+		};
+		struct en_clk *en_clk;
 		int err;
 
-		err = regmap_read(map, desc->base_reg, &val);
-		if (err) {
-			dev_err(dev, "Failed reading fixed clk rate %s: %d\n",
-				desc->name, err);
-			continue;
-		}
-		rate = en7523_get_base_rate(desc, val);
+		en_clk = devm_kzalloc_obj(dev, *en_clk);
+		if (!en_clk)
+			return -ENOMEM;
 
-		err = regmap_read(map, reg, &val);
-		if (err) {
-			dev_err(dev, "Failed reading fixed clk div %s: %d\n",
-				desc->name, err);
-			continue;
-		}
-		rate /= en7523_get_div(desc, val);
+		init.name = desc->name;
+		en_clk->map = map;
+		en_clk->desc = desc;
+		en_clk->hw.init = &init;
 
-		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
-		if (IS_ERR(hw)) {
-			dev_err(dev, "Failed to register clk %s: %ld\n",
-				desc->name, PTR_ERR(hw));
-			continue;
-		}
+		err = devm_clk_hw_register(dev, &en_clk->hw);
+		if (err)
+			return dev_err_probe(dev, err, "Failed to register clk %s\n",
+					     desc->name);
 
-		clk_data->hws[desc->id] = hw;
+		clk_data->hws[desc->id] = &en_clk->hw;
 	}
 
 	hw = en7523_register_pcie_clk(dev, base);
+	if (IS_ERR(hw))
+		return PTR_ERR(hw);
+
 	clk_data->hws[EN7523_CLK_PCIE] = hw;
+
+	return 0;
 }
 
 static int en7523_reset_update(struct reset_controller_dev *rcdev,
@@ -1117,7 +1157,9 @@ static int en7581_clk_hw_init(struct platform_device *pdev,
 
 	priv->base = base;
 
-	en7581_register_clocks(&pdev->dev, clk_data, map, base);
+	ret = en7581_register_clocks(&pdev->dev, clk_data, map, base);
+	if (ret)
+		return ret;
 
 	val = readl(base + REG_NP_SCU_SSTR);
 	val &= ~(REG_PCIE_XSI0_SEL_MASK | REG_PCIE_XSI1_SEL_MASK);
@@ -1179,7 +1221,8 @@ static void en751221_register_clocks(struct device *dev,
 
 	/* PCI */
 	hw = en7523_register_pcie_clk(dev, np_base);
-	clk_data->hws[EN751221_CLK_PCIE] = hw;
+	if (!IS_ERR(hw))
+		clk_data->hws[EN751221_CLK_PCIE] = hw;
 
 	/* SPI */
 	rate = EN751221_SPI_BASE;
-- 
2.55.0

