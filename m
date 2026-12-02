Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204060;
	b=tplq9u6lZumJ/Yogd755LLVdFQ7M037Bi+mEjgL897oeU04XgqsE0BBKAExTOHpN8IfI
	 04gAX1SYpk9gTdEITH7zDj0oUR2PYTq0EEXwY3GlHqFxpamnKtLk/zGSIxCGzNLliSHZO
	 YlQkA8kOSXhm1vZTEo44j1SL+TnvVPpsPpjOOow++ps17mJOkD6QxqnIqJ7FuvqgLSSfo
	 iQkMP02qHwAljetM4dlVV49q/EvtczTdSAc3Jf8rTiS2lanZTeMUSEm2VMi4t2gfbmP+L
	 dMnkMkbDiHE+guxaFiiEJPMMnLw0120fAWTWMOckYWjMeilmeP4XzGqW7c6tEm9dKjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5xjcRCBhPRd3F1QyRYBY8mNn0nZ5Cq65/z73t/l9gnA=;
	b=A+O/Qp5hVCFMXbodywGcrAFluzG+bZWhon4dmOiyz2Wj6yb/lydzURP4CtiRZ0jkaa0Y
	 hO2mxEIE3qMFNXg52LLj4gD2o4gR6WbNSA79sOxV+MVAeN1aHceMMhTlyQtbXm3BL19R7
	 WZGO9psj89YqdBaiJdvoVEb+J4b/Xx6stKSrjftffNmTuEO+CkgBumXAwll3QuyN8dFg+
	 flkBNntZNQwY1jdbIrAHFnpYBwZZcxqXketx48zzWMc13+teNcRMSC4CTcEfiyLgvol/J
	 iLdvjRIZccgMWFVDlYsCCTWHV4jsJr8gAS1EaaXr9r3LfhHFd5cNqzc/ywnG8s32F2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WStKQdy0;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1730E606A69D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1730E606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WStKQdy0
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8225356f8f.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204058; x=1796808858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5xjcRCBhPRd3F1QyRYBY8mNn0nZ5Cq65/z73t/l9gnA=;
        b=WStKQdy0owiYlAh1y4dW0Cy5E8xoMuSMZXWuMQuqJhsl38/IqWob/BRgG0plNr09E2
         7mcOJQB03XUOLgJIOITnlD34i7YL8fAhlaRNWAixPrwEVJv9OKDAFNTjVuP/yHqUoKLv
         0cmkJ63fICyVYAe2nH0jagqOTaXBbc5ovvNGVfKwMwQI4l2eGjqm9R1+a/cIO/QMxICe
         e/pJHlg3BJ08m2iLB0LRwziJ56FAORSqirsRysUoIQZ8Zhr0LXxX9UDeShpyxfwYmiZm
         +Mo59tH+psJa1mZqxIQ94lDtuPuSOWsa/ONhm0UERWeonICi/pc/T61pzMKV9NtuhZeu
         +uKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204058; x=1796808858;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5xjcRCBhPRd3F1QyRYBY8mNn0nZ5Cq65/z73t/l9gnA=;
        b=XKl/t+Qn8HWhQqxUokE+UhEqZaxJMcrxuzq13TmR7cbeNRTovhcQRWpbMIRY1RIIYC
         2UVLnaS02idIYmr1Q5iRCz247mMcSc+P3POv5PJoEjy3oL828KzpNDyQkhBh+1JL/hGG
         sXWE747ybv5rmgcKpHVhme+AWs4+VhWY2O87AiLsM1AZn75kS8wPy6IAsIYp9R6ynx+3
         Qbu+k6X2L4YavpSSVWlrwp6OB8/S8MG0isdgsOu0uVnoDB+T//OwT/apupUjZxSKQQCb
         ievVMLfZwO8zSvs3E2bwZOQWmRl1wpyTZQLRWTxUDuJfb2tgxayRMaSBPRnMXtC7nREF
         rb4Q==
X-Forwarded-Encrypted: i=1; AL+hErGKIj/VrclTOeIVPmiEtMNkrl9rINEygGjFn+zuHwx6iOaUfmEEzIl3jJGQadceFN2umrXpaAQvtRLo@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z1MqI0hC11gXlT4E8qOH5OO6j5PyHnFUcSfzStjws9bEgozvd
	+2sEWhzpAkQUfNZU47qxeLnFz3HQ+862xM4oy92H2TpsIkNjhHGg1iaB
X-Gm-Gg: AZFdTZeOPDX73YBiul0CxRm9pT6xky3cM4HIrF9CsR8rLWUPJN9l9wv7diIoafov3jN
	xB47iTWOe653quMDdK8Z6iVh54vR0UghbT/0r69T2tqRYdq8knZeWSpnelhFhn8lw+rtd2L4iDi
	MsnwPwfIO7fj9IxPQvoy6SaQTfm5SQi6GB5mUYS+RIUkB1Ilx2p+vBX32Vb73qBIPGOKo5HfnwE
	0TGlPHee5mbpHtUJSUDJHA8EVrRT0D1SWFjLWSBx+LspEdwkjXaJFNFgLXMy4rpVrVd+lclTZhQ
	IcR+WySFrt2SknATEvyXxlTIlDvPeG9OABnWhlJlrO7DyO3Ig419uavHppvqEx6WlldebTqfBW1
	93fD+1AZB/DVzXOkz3jf91DITXkYRaI9M962KAWJonz3L3d6JXAZbiiNDA16lu21pyf4UFLWqF0
	m/32WBrUdUuGSJtP0dM9+bBccVHLiSnFybryxcX7BQ9Xkde/oYzw8P7XzB04M8nut/POG/KQ79Z
	q15Tdtu+9edAcl9knzAXoV3eZsI8ERcgG2Gx49ZcWO8I6j2Gv6LEdqzg2gsnDIDT3ovLxPKI7sD
	0oF6ep52kQEg3lEZhybsvgiZWA9eWr06Rl54Q6HDasTaGDKPjnlttKvTzWY64vLTBXbAPJbY8+2
	04Zgbd1uNzuvHGgN3zgzp8JsKnDAjz4lRthOIwYxFcc6XK+xY9DwXA6TNafgYCsFHGE3RQuL3Aj
	8=
X-Received: by 2002:a05:6000:2c13:b0:48e:bf0:352 with SMTP id ffacd0b85a97d-4abad6a42e7mr72110380f8f.5.1796204058364;
        Wed, 02 Dec 2026 01:34:18 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:18 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 11/15] net: dsa: rzn1-a5psw: Get switch configuration from OF data
Date: Wed,  2 Dec 2026 09:33:52 +0000
Message-ID: <20261202093357.15693-12-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The driver hardcodes the switch port topology and uses a fixed DSA tag
protocol. Store the number of ports, number of PCS instances, CPU port
and tag protocol in per-SoC OF match data, and use those values in the
driver.

This allows variants with different port layouts or tag protocols to
use the driver while preserving the existing RZ/N1 configuration.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Clément Léger <clement.leger@linux.dev>
---
v6:
  - Squashed patch #15 and #16 from v5 to limit the number of patches
  - Updated the commit message
  - Added reviewed-by tag
v5: https://lore.kernel.org/all/20261120002549.1908299-16-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-17-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/dsa/rzn1_a5psw.c | 36 ++++++++++++++++++++++++++----------
 drivers/net/dsa/rzn1_a5psw.h | 22 +++++++++++++++++++---
 2 files changed, 45 insertions(+), 13 deletions(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 679242c1a8be..a768b0545e02 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -99,7 +99,9 @@ static enum dsa_tag_protocol a5psw_get_tag_protocol(struct dsa_switch *ds,
 						    int port,
 						    enum dsa_tag_protocol mp)
 {
-	return DSA_TAG_PROTO_RZN1_A5PSW;
+	struct a5psw *a5psw = ds->priv;
+
+	return a5psw->of_data->tag_proto;
 }
 
 static void a5psw_port_pattern_set(struct a5psw *a5psw, int port, int pattern,
@@ -390,13 +392,14 @@ static void a5psw_port_bridge_leave(struct dsa_switch *ds, int port,
 				    struct dsa_bridge bridge)
 {
 	struct a5psw *a5psw = ds->priv;
+	unsigned int cpu_port = a5psw->of_data->cpu_port;
 
 	a5psw->bridged_ports &= ~BIT(port);
 
 	a5psw_port_set_standalone(a5psw, port, true);
 
 	/* No more ports bridged */
-	if (a5psw->bridged_ports == BIT(A5PSW_CPU_PORT))
+	if (a5psw->bridged_ports == BIT(cpu_port))
 		a5psw->br_dev = NULL;
 }
 
@@ -928,20 +931,21 @@ static void a5psw_vlan_setup(struct a5psw *a5psw, int port)
 static int a5psw_setup(struct dsa_switch *ds)
 {
 	struct a5psw *a5psw = ds->priv;
+	unsigned int cpu_port = a5psw->of_data->cpu_port;
 	int port, vlan, ret;
 	struct dsa_port *dp;
 	u32 reg;
 
-	/* Validate that there is only 1 CPU port with index A5PSW_CPU_PORT */
+	/* Validate that there is only 1 CPU port with index matching cpu_port */
 	dsa_switch_for_each_cpu_port(dp, ds) {
-		if (dp->index != A5PSW_CPU_PORT) {
+		if (dp->index != cpu_port) {
 			dev_err(a5psw->dev, "Invalid CPU port\n");
 			return -EINVAL;
 		}
 	}
 
 	/* Configure management port */
-	reg = A5PSW_CPU_PORT | A5PSW_MGMT_CFG_ENABLE;
+	reg = cpu_port | A5PSW_MGMT_CFG_ENABLE;
 	a5psw_reg_writel(a5psw, A5PSW_MGMT_CFG, reg);
 
 	/* Set pattern 0 to forward all frame to mgmt port */
@@ -1152,7 +1156,7 @@ static void a5psw_pcs_free(struct a5psw *a5psw)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(a5psw->pcs); i++) {
+	for (i = 0; i < a5psw->of_data->npcs; i++) {
 		if (a5psw->pcs[i])
 			miic_destroy(a5psw->pcs[i]);
 	}
@@ -1179,7 +1183,7 @@ static int a5psw_pcs_get(struct a5psw *a5psw)
 			goto free_pcs;
 		}
 
-		if (reg >= ARRAY_SIZE(a5psw->pcs)) {
+		if (reg >= a5psw->of_data->npcs) {
 			ret = -ENODEV;
 			goto free_pcs;
 		}
@@ -1226,11 +1230,16 @@ static int a5psw_probe(struct platform_device *pdev)
 	a5psw->dev = dev;
 	mutex_init(&a5psw->lk_lock);
 	spin_lock_init(&a5psw->reg_lock);
+
+	a5psw->of_data = of_device_get_match_data(dev);
+	if (!a5psw->of_data)
+		return -ENODEV;
+
 	a5psw->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(a5psw->base))
 		return PTR_ERR(a5psw->base);
 
-	a5psw->bridged_ports = BIT(A5PSW_CPU_PORT);
+	a5psw->bridged_ports = BIT(a5psw->of_data->cpu_port);
 
 	ret = a5psw_pcs_get(a5psw);
 	if (ret)
@@ -1275,7 +1284,7 @@ static int a5psw_probe(struct platform_device *pdev)
 
 	ds = &a5psw->ds;
 	ds->dev = dev;
-	ds->num_ports = A5PSW_PORTS_NUM;
+	ds->num_ports = a5psw->of_data->nports;
 	ds->ops = &a5psw_switch_ops;
 	ds->phylink_mac_ops = &a5psw_phylink_mac_ops;
 	ds->priv = a5psw;
@@ -1317,8 +1326,15 @@ static void a5psw_shutdown(struct platform_device *pdev)
 	platform_set_drvdata(pdev, NULL);
 }
 
+static const struct a5psw_of_data rzn1_of_data = {
+	.nports = 5,
+	.npcs = 4,
+	.cpu_port = 4,
+	.tag_proto = DSA_TAG_PROTO_RZN1_A5PSW,
+};
+
 static const struct of_device_id a5psw_of_mtable[] = {
-	{ .compatible = "renesas,rzn1-a5psw", },
+	{ .compatible = "renesas,rzn1-a5psw", .data = &rzn1_of_data },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, a5psw_of_mtable);
diff --git a/drivers/net/dsa/rzn1_a5psw.h b/drivers/net/dsa/rzn1_a5psw.h
index 9693f8503b0b..58690f5f3887 100644
--- a/drivers/net/dsa/rzn1_a5psw.h
+++ b/drivers/net/dsa/rzn1_a5psw.h
@@ -195,8 +195,8 @@
 #define A5PSW_aCarrierSenseErrors		0x924
 
 #define A5PSW_VLAN_TAG(prio, id)	(((prio) << 12) | (id))
-#define A5PSW_PORTS_NUM			5
-#define A5PSW_CPU_PORT			(A5PSW_PORTS_NUM - 1)
+/* Maximum number of PCS instances (excludes CPU port) */
+#define A5PSW_MAX_NUM_PCS			4
 #define A5PSW_MDIO_DEF_FREQ		2500000
 #define A5PSW_MDIO_TIMEOUT		100
 #define A5PSW_JUMBO_LEN			(10 * SZ_1K)
@@ -231,12 +231,27 @@ union lk_data {
 	struct fdb_entry entry;
 };
 
+/**
+ * struct a5psw_of_data - OF data structure
+ * @nports: Number of ports in the switch
+ * @npcs: Number of PCS connected to the switch
+ * @cpu_port: CPU port number
+ * @tag_proto: DSA tag protocol used by the switch
+ */
+struct a5psw_of_data {
+	unsigned int nports;
+	unsigned int npcs;
+	unsigned int cpu_port;
+	enum dsa_tag_protocol tag_proto;
+};
+
 /**
  * struct a5psw - switch struct
  * @base: Base address of the switch
  * @hclk: hclk_switch clock
  * @clk: clk_switch clock
  * @dev: Device associated to the switch
+ * @of_data: Pointer to OF data
  * @mii_bus: MDIO bus struct
  * @mdio_freq: MDIO bus frequency requested
  * @pcs: Array of PCS connected to the switch ports (not for the CPU)
@@ -252,8 +267,9 @@ struct a5psw {
 	struct clk *hclk;
 	struct clk *clk;
 	struct device *dev;
+	const struct a5psw_of_data *of_data;
 	struct mii_bus	*mii_bus;
-	struct phylink_pcs *pcs[A5PSW_PORTS_NUM - 1];
+	struct phylink_pcs *pcs[A5PSW_MAX_NUM_PCS];
 	struct dsa_switch ds;
 	struct mutex lk_lock;
 	spinlock_t reg_lock;
-- 
2.56.1

