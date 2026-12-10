Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914774;
	b=v+aF9ypnUaZ/xfdY4SJoMYqw6fFW9pVsrxNgLAKH2eq1MPEdplceJuixJJbnwqAFADj9
	 m+X24qzImdqPkLwLxalEeYOC5nI7Y67VpnK3iL5Ongc1mDqINGtASx/i5842AMOUTVauV
	 eY48GeKzGLIG4SN5Ys+atpG9ox4Jw3a4sKgK0Y48z57L5Wyk4UM2YkFkrCsr3vMhoSn3j
	 fcJOQtfe+W3K75Aqi6indOlJ7vu0ppyP5XK5BpKgF20ULuLLFMOsNnQfrAe0HsYixw6EN
	 D/aa/PEnDnmcDW9h3Ai/IOnLrY6VJYjGlzDqfdl2fXGw0orOqnidAO5Jn/vs3DW5SHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914774;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=RsWsHzJ+zhhDj/dVglmqlrwZAsLWc7t6I5YQWK/Mt6M=;
	b=SPqjfEL4XHE0OmgfaxIUI2O2MJLzoUX++6XDVOZUzkdMBLddQlOalRxeD2LQXDfPnDTO
	 w0IwQ4ptrMvn0yEyVTgz4fkp4FSikwGNARjLK4ml/PhVKGcVpMqaAosN9U8jupC8e38ny
	 VVPdyyyjPXZWxYSVLhmCuX8zfOLIictonKBxlG7UK7fXHRgctTrmvGbZODOzDzQK7ba/E
	 pFqSID8DHuat2APeFpvzm+xtGJOJ+HmAqWCh7RdwBjT3ZHPmuFx34cDwQA3/jZC0pxit2
	 4cgtZrAE+T+kmp4ayKEZcQebJKztORv+EyxPQujH/t9G+OcfJNwqJY7ald5EDBq02kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SKNi9ewj;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413A0606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SKNi9ewj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C4CD84E41949;
	Thu, 10 Dec 2026 14:59:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 91518604ED;
	Thu, 10 Dec 2026 14:59:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C523211ED12BB;
	Thu, 10 Dec 2026 15:59:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914765; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=RsWsHzJ+zhhDj/dVglmqlrwZAsLWc7t6I5YQWK/Mt6M=;
	b=SKNi9ewjXz4wqGlDBxQtUWPIWdQoQVoi8pW/WT6+nrkytcnGJheBl3ne91/NGCdXD5GO7v
	QBESNkYAtz+MUX4KrKHL/8fWhuMpjdALI9jpTtNCk0mbQ+pF2OJFmA4yHn1bJ9MADScLAR
	c8U3bG/z7FBdhXZm9Y7RcMIY2+QDP1ulSg8qaa1DPkS3WKmrw3NQsEalRNf2yyNIx6+V44
	lT4nz/1jTNFWsLzOQLPRP5DuW6RrwoG3I3MHH1tGrxjNPN0XAOa0qHPaQBIxWCT40xoHLk
	1RTqPCnQGtGiS8GOyhp5z2ggvL7zxOZUu6eMMMqhZa6pHH6ePcGGMe7DaGyGzQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:22 +0100
Subject: [PATCH v3 14/21] phy: cadence-torrent: factor out DP PLL frequency
 update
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-14-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

The initial DP PHY configuration and link rate changes both select VCO
settings based on the reference clock and program the associated lane
rate registers. Factor this sequence into tp_dp_update_pll_freq() and
call it from both paths.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 40 +++++++++++++++----------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 92f8c7ab55f1..2c8971388688 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -1181,6 +1181,23 @@ static void cdns_torrent_dp_pma_cmn_rate(struct tp_data *tp_data,
 			     XCVR_DIAG_HSCLK_DIV, hsclk_div_val);
 }
 
+static void tp_dp_update_pll_freq(struct tp_data *tp_data, struct tp_link *link,
+				  u32 bit_rate, bool ssc)
+{
+	/* DP Rate Change - VCO Output settings. */
+	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
+		/* PMA common configuration 19.2MHz */
+		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, bit_rate, ssc);
+	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
+		/* PMA common configuration 25MHz */
+		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, bit_rate, ssc);
+	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
+		/* PMA common configuration 100MHz */
+		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, bit_rate, ssc);
+
+	cdns_torrent_dp_pma_cmn_rate(tp_data, link, bit_rate, link->max_lanes);
+}
+
 /*
  * Perform register operations related to setting link rate, once powerstate is
  * set and PLL disable request was processed.
@@ -1221,18 +1238,8 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 	}
 	ndelay(200);
 
-	/* DP Rate Change - VCO Output settings. */
-	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
-		/* PMA common configuration 19.2MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, dp->link_rate, dp->ssc);
-	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
-		/* PMA common configuration 25MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, dp->link_rate, dp->ssc);
-	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
-		/* PMA common configuration 100MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, dp->link_rate, dp->ssc);
-
-	cdns_torrent_dp_pma_cmn_rate(tp_data, link, dp->link_rate, link->max_lanes);
+	/* Reconfigure registers associated with link rate */
+	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
 
 	/* Enable the associated PLL (cmn_pll0_en or cmn_pll1_en) */
 	tp_reg_set_bits(reg_base, PHY_PMA_PLL_RAW_CTRL, pll_mask);
@@ -1590,14 +1597,7 @@ static void cdns_torrent_dp_common_init(struct tp_data *tp_data,
 	 * PHY PMA registers configuration functions
 	 * Initialize PHY with max supported link rate, without SSC.
 	 */
-	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
-		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, link->max_bit_rate, false);
-	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
-		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, link->max_bit_rate, false);
-	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
-		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, link->max_bit_rate, false);
-
-	cdns_torrent_dp_pma_cmn_rate(tp_data, link, link->max_bit_rate, link->max_lanes);
+	tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate, false);
 
 	/* take out of reset */
 	tp_dptx_deassert_phy_reset(tp_data);

-- 
2.56.1

