Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914703;
	b=Qp29DRJywS1hmNIDPWewFcyMqq9g01ZJMMg+a8eUBMBAEkhUOa6trX/th3VSmGZbCyjo
	 TM6+jctJ3KRbZCGJDy1YtfqBzb5KkmKStLBBs1MeBq9hxLW5yKWxDcT4pyGVRyIfWJ0om
	 rgW9ZTcoGayWZP0PTW7ytuct71kbfpUbg29W85iluorVY+thbepwSmdICetQeciniiorB
	 pP3DiCWQB5JqlaeeiI6TEANRBF28IcsyipAWkmYUmn6fPo7XPFunG27004muKb2+YRSnL
	 7oqZ64tZepF+JalnpFGSiFU7QVJQovxAqTswE0cnZ57X5eY/4vV2ItlCOf0Wcg11uuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914703;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=eXdAML5lg/KjvxeaRMeF/IZzRu2Bz2RJZBNucojF9VU=;
	b=rVCdx9OxoPjCjXxOGloYOYLDhnoGZvXifowgJuXOl3jCy8G/KoKrsgvCdS4rPb4Zw5e+
	 wd5QcmFD5RxKEEq3WvX49EdRronocont4gUFM/hUoWwXwVeXn+B5Ed7AzC7NFauU+yGzB
	 QYz1zQm4IKzVkfTcIK/7wR/8yZGx/mBIHuMmsN0l5cpR+Hd9GGgcA3UzjT2InND3BNmG+
	 sbTFWyya4/2KO03Xeqt5qCMgzlR02fLDMvmL9IN8PEQ9SkFASLpYjBLp83c40mUedW6oC
	 rvbcxlVNiRK5liJ3FlNeAfxzW6LOsowvyHarQF08HxqN04Ggbb8m9USHeAYSA22oksA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="a/RZhKjp";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5C3606A32E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D5C3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=a/RZhKjp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 308931A1A15;
	Thu, 10 Dec 2026 14:58:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EFB8D604ED;
	Thu, 10 Dec 2026 14:58:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E5C111ED0E13;
	Thu, 10 Dec 2026 15:58:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914698; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eXdAML5lg/KjvxeaRMeF/IZzRu2Bz2RJZBNucojF9VU=;
	b=a/RZhKjpx4yTMcWM0acszRwvYuQq+TJbDPsYqR2TnNmHUzYjWYdKRgQOwkURGqSO0a7xgs
	WqLHmkazVTTLj6CqbYh4AMU8cD/LNXQ8C+rHeL/KLvLDWx23dembL+DsZ7VY3NP5Ij6g1T
	LUuNb3oUI7pLHPZSl1nLS6A+OcYJm9giJaJzC3qXl8+yUJDyqycQmbNK8tkGqeebp4JN/2
	xz3ftyMxYhnsY+Z//ygWE4gfYEJN5dU3CeLVnNsdDYPfWLIUWRMuHPkjvK0+tE37ajaAg6
	UdkSIM4bZhgtthAf22sj1SUPAlYMCHuvO1+DG2nkT62y7AnA1fQLN2cECVptFQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:12 +0100
Subject: [PATCH v3 04/21] phy: cadence-torrent: make cdns,num-lanes
 optional again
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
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
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

The driver originally defaulted to four lanes when a PHY child node did
not specify cdns,num-lanes. A later change, as specified by the "Fixes"
tag, made the property mandatory, causing probe to fail for device trees
lacking this property.

Initialize the lane count to four before reading cdns,num-lanes, so that
nodes without the property work again. Explicit lane counts continue to
be used and checked against the total lane limit.

Fixes: d09945eacad0 ("phy: cadence-torrent: Check total lane count for all subnodes is within limit")
Cc: stable@vger.kernel.org
Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 1e178aa2ffd7..42d60102c0f8 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -27,6 +27,7 @@
 #define REF_CLK_100MHZ		100000000
 #define REF_CLK_156_25MHZ	156250000
 
+#define DEFAULT_NUM_LANES	4
 #define MAX_NUM_LANES		4
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
 
@@ -3033,13 +3034,8 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 			goto put_child;
 		}
 
-		if (of_property_read_u32(child, "cdns,num-lanes",
-					 &cdns_phy->phys[node].num_lanes)) {
-			dev_err(dev, "%s: No \"cdns,num-lanes\"-property.\n",
-				child->full_name);
-			ret = -EINVAL;
-			goto put_child;
-		}
+		cdns_phy->phys[node].num_lanes = DEFAULT_NUM_LANES;
+		of_property_read_u32(child, "cdns,num-lanes", &cdns_phy->phys[node].num_lanes);
 
 		total_num_lanes += cdns_phy->phys[node].num_lanes;
 

-- 
2.56.1

