Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914792;
	b=Zr+dDOwaVvC7xKXIccG+pULSgdKs8C4zw5LiQQGdQZU0YhgRIvvrVSMgnz2WujO5eXT1
	 hTaegaBwe0ZEeI08vxskiqgZeAcAdSg0NtibmDoWQgeUckl5YxwvSz0h8Rn2siZ8wtJbd
	 I/lkLhJkrmZZcQOFZiZgO1aBd2/CHex7KACvs6jDt7QrffQygSSnOK/9coAYLMNjsN+rF
	 fLtjXRxC6871tCKIMAKNZQiFAXTr9Q/SVDoYEOrBk+BZ6H/PwUl3jdG6RfR673xlX1IlY
	 a1k+HrC/K1XOYD39912lYYepqD+H3ihQ30qb/rfS6w3ErYQul/Yfx2GaHyLdTLnkQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914792;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=zPwKSFekyMYUHhw4cPhZ25MRfUe37iC4/d9YKrZtHKE=;
	b=SgNIgzKpNd/IBAWND1ZIImFHnDyQa4kAC2S5D5PMzgmLy++AUbuTSndkcUM0y8Dbc7ww
	 d6ru7s+YEtHXiho2fXylTvJ+t/r5KUEBy7OqMhJ1pU8ZTv1RLm6ogESpchLamSaPfxJ4Y
	 XaCa6IwWLJ0Nkwm/XZN4iC9hOYKClkjY2TWhQ78JaA/wBwT/1Pzlyjk8xzr57T0b41Kir
	 o30JbK1IK2QLRH+QlbTIChHV3dkh4zprb+fycTF7bRKP4Yv9W0zINAuqvMZGxFuftgH4d
	 H0fWE+H2R6h2H/e94HEjYBgxLYGUp/watELQeebGwTKPPeIuW9U5kRoYLaCyTBY2O2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=J7Oenyov;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9F0606A695
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9F0606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=J7Oenyov
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BA6F1C026E8;
	Thu, 10 Dec 2026 15:00:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 16C7F604ED;
	Thu, 10 Dec 2026 14:59:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3DDE611ED12C6;
	Thu, 10 Dec 2026 15:59:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914787; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zPwKSFekyMYUHhw4cPhZ25MRfUe37iC4/d9YKrZtHKE=;
	b=J7OenyovzAstLEcTziXwzm9YJ2VKcbPuPeZNn3MFnJb1PSBcoGXI1FATvc8NvkfgXlMYOq
	c0uegnRv94G2gmlx0BAxJyPpkfOrtuW8Faog1W2k9tAShXrXF1OGocnGVk7kS5E4jdhkuN
	dC91OQ6lOWNVTfBEQXGpD9DyX42rjmUmLtfTa+8ABvvlibHoSL4BOyqmv1xwee2s7cOYTQ
	peE9emc/OsYWsgMdbygbzBJX55YY49AEDbACEonzZ1pAoKHHrb8KCXuU5qad+UbqJULRCy
	dfzdYY9z1SwC+VihTW6fTV4dHCH7GyffTSFTv25o2hOJqf9STtexZqHooG69zA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:25 +0100
Subject: [PATCH v3 17/21] phy: cadence-torrent: track current DP link bit
 rate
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-17-2ccdd4be45dd@bootlin.com>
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

Track the configured DisplayPort link bit rate in the link structure
instead of only its maximum, so that the PHY can be restored at the
running rate rather than always at the maximum.

max_bit_rate is renamed to bit_rate: it is still initialized from the
cdns,max-bit-rate property at probe time, but tp_dp_configure_rate() now
records every programmed rate in link->bit_rate. tp_configure_links()
then re-initializes the PHY with that stored rate, so after a
suspend/resume cycle the link comes back at the rate it was running at
before suspend, instead of falling back to the maximum supported one.

Since bit_rate no longer caps configuration, tp_dp_verify_config() now
rejects link rates above gphy->attrs.max_link_rate (the value of the
cdns,max-bit-rate property), on top of the existing validity check.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index f9ca0d1f6699..6e36a19053df 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -347,7 +347,7 @@ struct tp_link {
 	u8 mlane;
 	u8 num_lanes;
 	u8 max_lanes;
-	u16 max_bit_rate; /* Maximum link bit rate to use (in Mbps) */
+	u16 bit_rate; /* in Mb/s */
 	enum cdns_torrent_ssc_mode ssc_mode;
 };
 
@@ -1292,6 +1292,8 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 
 	/* Reconfigure registers associated with link rate */
 	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
+
+	link->bit_rate = dp->link_rate;
 	return 0;
 }
 
@@ -1301,6 +1303,9 @@ static int tp_dp_verify_config(const struct tp_link *link,
 {
 	/* If changing link rate was required, verify it's supported. */
 	if (dp->set_rate) {
+		if (dp->link_rate > link->phy->attrs.max_link_rate)
+			return -EINVAL;
+
 		if (!tp_dp_is_valid_bit_rate(dp->link_rate))
 			return -EINVAL;
 	}
@@ -2396,7 +2401,7 @@ static int tp_configure_links(struct tp_data *tp_data)
 		struct tp_link *link = &tp_data->links[i];
 
 		if (link->phy_type == TYPE_DP)
-			tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate, false);
+			tp_dp_update_pll_freq(tp_data, link, link->bit_rate, false);
 	}
 
 	return 0;
@@ -2694,7 +2699,7 @@ static int tp_add_phy_from_of_subnode(struct tp_data *tp_data, struct device_nod
 			return -EINVAL;
 		}
 
-		link->max_bit_rate = max_bit_rate;
+		link->bit_rate = max_bit_rate;
 		gphy->attrs.bus_width = num_lanes;
 		gphy->attrs.max_link_rate = max_bit_rate;
 		gphy->attrs.mode = PHY_MODE_DP;

-- 
2.56.1

