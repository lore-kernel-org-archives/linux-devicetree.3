Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062391;
	b=ohIeWB2NpHswCWih/+QPROlkzpBbdyhtWcUAdyZ7aKETcNfStqsZqvCMP0ggSFTL8Z38
	 UxuOgktRlN2R8u6fopdPpW/WPxHryVFAlEKdRzP8IgpPjXXO2ORRe+REwNSXdlnOFItB0
	 mP8vtHhfABJmL86WEB27rJr9mTiLoEsnos42OLTryo5yyupA5QLsNClCCC2S9fQqDeOkH
	 76gT/7x7xSH0Zo/aJIFlQX6hDBHTCOb4OMyfBfr9DSohe7CuZU7br5udCMOQdvruawYiQ
	 ZtYwSzgOWXFICXh6oPcIiTsbhUEJKsyj986NED289CDYDcs2Aq83glulHp3xNkhbxjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
	b=ODhP0y0J846NGR+SEFGxlKr1T+IBDpAhlS3XnCTz4XK+YnJM8F6Lln7iIuYiUDaChQQL
	 801Eo3IAq2WxLp7dHy1ZbG7gHy9qd24M8x5BbvllG9n2VaLjPPhy+bJs+5LkyNQzobkq8
	 Jc4YNMXgSPRFY0RCEsX3Fk5xNVqfUN7cj51PekDHI/8Asgwale+PhwiIqisfZCwyUekXN
	 Vozlzmz0nZEZL/kunMI8uEiz8OM1DjqAfCUPwr/F56NKLxUd/UwHxuvwV9BmFVzpYjKZU
	 9Z6+kxNSdpvlftNu7Ot/btOQDAsA+Ln2iNviswIRX9RyKkcvl/BzC1aJqeppBJix/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toBTiB2j;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D524606A335
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D524606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toBTiB2j
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso5019878f8f.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062389; x=1796667189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=toBTiB2jsEKYNCBermLlHy/EE+fx1TKp36YpzmqrDkhOMK5kaRNdicMOOPNTXrBBWT
         j6Atlh1ASO0LNTcnd1XlmW+uYJnSYN+NwdYHT2BCkDA5ov9dWhUOQcFTTtdGWy6nQ9sq
         3YnMVvbhRJltV+M5UJXVRBVYx9AiQRhAS/IpyiUK3Tionf+Njx5IpvqH1gn78CK63myS
         O7xPQaErr07mtuAsCM1938N2kyIQwOoC1yUuOZ8BovYeIWAFHPGTacRCOjhLt3Da+nhg
         zFxmtR8JAARAtgL3p8E2HXoMUFOFl/Z4FI9J9wHJSFaTXHXDWs+cnItdBaeNJFawuaDP
         P7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062389; x=1796667189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=ON1vmwSNZhMzh+rcmqt1g4KL5xGgSSmyUg3z3YOTybOaRxy2PFZueQLuXmHxow7Xug
         2C8YIWtEFgJTK2JFjK01+M8tCBNQ00oqlQ6h69PSlBAMOdbj5ejPjYap+RBKljxmZfib
         14u0PNwL9qgkvus4NVaiBrr2TrbGyvp5bdZtyWr0M/Hrwt8B/76TRC/mkQExzgGCBDPh
         vN8NCh5Fc5DhXp4zeQ0RDdpU2U0GJhB5i6ZJp5tFitVUTMyxubLrwfWQco8mnBAwhxIk
         PM3rJyrnhXbgI+Oi8SYtjrdPfpt/EuqjmXTF9rhqsSOfaurg/UZhcgXMHD5WXhSzRBuB
         cddg==
X-Forwarded-Encrypted: i=1; AL+hErHYNpwZKtT2WVyYWNZZVokvXqyRnooVP87Fbvb8TLc/uitnv3RkmPvn2FkRtveDbsbFrr9XqZZ6B9Bs@vger.kernel.org
X-Gm-Message-State: APuU4Z+tFxB5ILFeAzhkb6zS34ZNJViN4MJz8PJgZUjiRmS3nLybror+
	XQr19ahfshJOAK1Cm+DwPL9C/LnrYd0oJ5bjd0lGIcS7e4dJqJQWb6lg
X-Gm-Gg: AZFdTZdLscwGs759ueR9CdFwaEzcLLwBN4eK70n1kR/nIIqYPClwtROmMdN1UrFnk3m
	V3HpvciRN3IblghXpxQJU+Iujz+EE5BO87+BxryFSo4pykl+9/qrV0qkfhZjQZi0qa3QS2Swrka
	g1W0eXYViVKUXTdmwu2Hz+m2o2daDJfAseGlZxiIU7why0mEkUOWbXm2Z+cxBbXbvxWVL2++h0+
	nU0LnXe9fUwg81yaoa0fOKUpUC5A64LeSvDpNR0sIaTW2rCpKTX4XEidj3kEkokNgJ7lWkk6FVI
	TvSxGVVR3v9urrQUph7L0BaZmHAYfEaB+/A66j0zDhNxzSI+c2boZg+NpqR8Bm18I45vDqM1hkN
	tQaSoQK4FGjJGcRCucRm6dyioA05AXx7arOAyJlUWr4Hpw/nvxsIN/fjIRnXXR6xw4lR5FjeV43
	6/Q0xEPbXB/VbQLyjgCrwLFn4j4ETPEsIKE1dxjjJ/JVUN0e/x1Twr+S0tP1hG0oFoIttRcSt36
	Px6HMdINX38luskZoBEiIuTT2zbdWwbXaXkvmfqpyzqRTLkZQXiORHvykG+vjX9dt2xKdxAj4k+
	iHQ4ZwtIj/T9kgLpjSDA5xt3VAMI4hugTCoqiWlJLbDUX42s69G2qmv7sCdnREsMSNzHNIF8BQW
	Pm8/px7pGaPi85nDrIT+fmJKI8ERkpBp09Q==
X-Received: by 2002:a05:600c:674b:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bb8880f267mr636638965e9.7.1796062389376;
        Mon, 30 Nov 2026 10:13:09 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:08 -0800 (PST)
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
Subject: [PATCH v17 5/8] clk: en7523: convert to full clk_hw implementation for en7581
Date: Mon, 30 Nov 2026 19:12:50 +0100
Message-ID: <20261130181255.693022-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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

