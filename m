Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062394;
	b=g6JqwVuX1Eh7jt7OA78WLjTydQQqqayitKP1RsMKl4FoXzp/fyPsDblK/3rutcFJCtQk
	 Dp5fpjCjictzdrE211GDWlTy/0WBbXyGxmSGCdkejTbw4Ja4ajfz0FemxS9uuQd96mJLf
	 j3GZAwEbb9kepQ12ad+tEFKwB+0r4oZStrpMW7TwwznMHWWWikz9iRCv7P6ZsMhAaEahK
	 Ei9DwxuW3E7p7hxnVqvRdj5ISFTSXr/mTRbQi7Zo6JF3HbYzHajmykjEioIsl8qH4ZtRL
	 cTIGr4E2gq25OZp5JdrC5M5zxKaMbQrG85smLD9MzhvbscMn4+ztRtmixhCt3v5USOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
	b=puBrBNV71cvb5cqMlxiOAJE6bGfTyRE9IOZ2URKX0vPsjyF2lGhQJoEJzp1GviKIVE2w
	 p2qP7l43RzC5o3d1UajC5+ZpX0OQSRru5GeV4dhmNi7E1D6QRnX9FABVrysUeealp0Asb
	 fcY4ikw1A/84jek0c4T4lDkWt796wFBQXyL0Fc1z/i437dIivhkZ+3rNErb3/HM9i15pF
	 gI3YB4hA0zbd/MiKnXZqu/X99u6LNAgmU3CC98iBTX7cP/ZUtK+nT7/gjlqseZaVJl6Do
	 SRFADedYKH/orKyUHRKbLNf8morn0vQlXJxnfcLJ01zSABg38FsesRV1sUeuHv0COSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5VflYMs;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3582606A6B1
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3582606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5VflYMs
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so102398285e9.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062392; x=1796667192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=q5VflYMsw8B1P98hUydxK5z9jOHQrAbHsok04sXgRq0pR4dYkXVmIWM+hyMjQPtXnD
         aS1tdZBfYqFnzqTQX51gxzp1Bpg5GsmObHoeKgViYBQoWDkvzeT8/SpebRJmDXql8Xpu
         1kCg2otBAdPB6jprAhSdJSJKX8HRC9+xVqn6qQK/bHgDQVe721cUAyCnWeE+rTF5/c4q
         X1i/lw4OYm1HGlvVUIlDLnLAxX9fgtCHl1v10763MXAz/kDa7WVGlWUXVvDyiJAkOdQy
         meLy2K58pcPJl+2aYj05xNE43djXDVrH1sgs7pQTGQXcJiZSRVbM29JvT/by0ghyUpWl
         PT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062392; x=1796667192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=SRtN9LFwfJMWptNCdY0I/MsYQyFDWL4FWEJgPjIE5UUax4YppQufD11+K3ncfybFFw
         fL9/GZ45QPxYF1IL8ZadjK/kWECcTS6WzdM23ou4CWtvhgX4XL4BR6iXwwjqKKlurEhh
         VOzTwU6zHnyejF4g9bLQJ2rgTye7q71dCNalHdJfs/Le+qS8g0LfORDxZvQJTZBuEOF2
         ygNfeBDUqlThq946kNzRbmAnLQLqang7udk7tC1VCEqm6KfDQVVLZ4o361tZ64Ig6Z7e
         ABaAi2f0pqr49wxlOsVmv31yvWUBEXGKpIqmc4SJws0434EhikttoEacCdx8MTLGlSyJ
         WJLw==
X-Forwarded-Encrypted: i=1; AL+hErGyayAml1CFio74C9hOfNW+v8pIJOQfnhCaWUTZ/kb+3sbwh9m+Dv7K5ygvw4EoLYwDN7J4TWUG3hDm@vger.kernel.org
X-Gm-Message-State: APuU4Z9+jDHhpL8qCELwGPrVhQGtTNcmnTza8SaN2ziRvO92qAfYw+2o
	Rc4kQ+R29wOVV5HXBOWnip21ya8G5rKeta/MVEaznKZEcJLjdPegYDIm
X-Gm-Gg: AZFdTZeuqk/erpNK+/rFm7yWysEvR7PTtT28emjm5o2LMRK7we5Tn9zI/VyvzWVb+WQ
	VY4mUk0TDZ+/8x4CElMmxskRgErQQ9Ihsb02tR6zH87JCRuk2pZ1I3BBeOkCx4UixOY23nz+FyK
	I3kX7KwibpJwjJx10aoLp4Xxg85IgjUK/+DOct2jNvd4WgIw2WDNCoXr20uj9MrR5jc26zTy4yn
	Ziu4pUEqvPf93WJQh1lZVMFm9mM1mnKTtiUmH3YTE6gwK5TmpwK6F6SoyY9LJeEKBlpJZMjWG7H
	wmhZKVehBRC8J0ub7Hrm1R6k70sbd/f6X6qDdu8j2c/v0C+kDRoUPu2XR4Rw4lBO1OV70Axiru2
	1shSkUC7T/CD1UJut1SiAuAdQ5K4Qk0+QAswD/1mQzzOtQkvN7hkWDyBhqKmCd3OumtxHiVA/cA
	+lNOXi4YRRUguZdB/mBnBlQKJYxzPSfOBxJAwVr0NAnxboE01q4e97db2y2oWIJGC6A1SgfN+zk
	0Q7aE086Z8EavTN/NFBkzi5Ud1SP1nJuNDLIsQz3PBc/8QiQNBZ6Y6Rt2R3YXXkMJMq6lQqSwmR
	lJvOXrUeJ6EpR3aG8yv4vtAKzWArY+dmO762npxMIgIPct98X+Pavc5pqYwl6iohz0+tYNKtCqZ
	7A3GqqyOOyze/PDgew5PKxPFCEi+jtFxVxg==
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr694674695e9.35.1796062392180;
        Mon, 30 Nov 2026 10:13:12 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:11 -0800 (PST)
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
Subject: [PATCH v17 7/8] clk: en7523: generalize register clocks function
Date: Mon, 30 Nov 2026 19:12:52 +0100
Message-ID: <20261130181255.693022-8-ansuelsmth@gmail.com>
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

Airoha AN7583 SoC will use the same logic used by Airoha EN7581 SoC to
register clocks. Generalize it to register clocks defined in soc_data.

Add the clocks definition in EN7581 SoC to support this new implementation.

Add the .num_base_clocks value to declare the number of base clocks.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 59eb41f9fa80..e91fb9c066c3 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -151,6 +151,8 @@ struct en_clk_priv {
 
 struct en_clk_soc_data {
 	u32 num_clocks;
+	u32 num_base_clocks;
+	const struct en_clk_desc *base_clks;
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
@@ -1117,11 +1119,14 @@ static const struct clk_ops en7581_clk_ops = {
 static int en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
 				  struct regmap *map, void __iomem *base)
 {
+	const struct en_clk_soc_data *soc_data;
 	struct clk_hw *hw;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
-		const struct en_clk_desc *desc = &en7581_base_clks[i];
+	soc_data = device_get_match_data(dev);
+
+	for (i = 0; i < soc_data->num_base_clocks; i++) {
+		const struct en_clk_desc *desc = &soc_data->base_clks[i];
 		struct clk_init_data init = {
 			.ops = &en7581_clk_ops,
 		};
@@ -1602,6 +1607,8 @@ static const struct en_clk_soc_data en7523_data = {
 static const struct en_clk_soc_data en7581_data = {
 	/* We increment num_clocks by 1 to account for additional PCIe clock */
 	.num_clocks = ARRAY_SIZE(en7581_base_clks) + 1,
+	.base_clks = en7581_base_clks,
+	.num_base_clocks = ARRAY_SIZE(en7581_base_clks),
 	.pcie_ops = {
 		.is_enabled = en7581_pci_is_enabled,
 		.enable = en7581_pci_enable,
-- 
2.55.0

