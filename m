Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224301;
	b=lRQY06xMr95B/I2PdBQIpmGGjOG8S22MohkJaDwc4sBDDE036P6ZSo7BMS9ngrPnGuVU
	 pdqPjKJ1XDpoKwZQPPJiNuVCYvTSA0CpIjOvEww386bqKOvOmiaSq3qCbwllOuP/+tgwS
	 4BMLPnWlvd5MjRqHXOoIJo03rIDsEY/aGQNDBZstu/VnyPbH++KnIdWG8wTYV6u53lpWO
	 OAs8bL9COYcry8RbLaBqDzllScpGjBFBA1jAMzZMM8iOQi55z+8MF9yUigwZWoUBlGgIn
	 3eM9gqV1dthXrLZU+Gi9v3AcbUkHq8AWagdLhLkjyGBya4qUaJZq3viRhx76UmORimw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224301;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=K5MXHopQ/vB2PDBtBhBBUkxQUYN9nlskTvs+R59Nlo4=;
	b=DBW1jqdey1U922F9ZQT3Rtq+4ZCZuyYcH8eyx7hJ1mzFJgTtSkvyBH0twuNLiR69yB1f
	 xeGlMwraZu0u1dPDC3D2p+cjxytwQcZgoHmtTApFpv2PxTHy87NS//kMheULLjs+KzR0Y
	 rVbvfonSyTlAH7RzmHIZhfRbeHTH5FPWAE4y2dzxpueYpBUc+Fek8pG8LI4ab35f6i6LD
	 omGh5xTwFYRZRVLntJSQ0duGgKlALDPT6GsRBiRbU2Vfs8Y5p6QOLl2wXMZ5vipn8//pH
	 4QEAKWVnoX6ln+A/HQsJ3IJf0fKrRmxLQKu9VRVci2nxa2TbWIZi4mcLIQTZYAXzGmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ixiiNXkb;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725A5606A33A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725A5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ixiiNXkb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0FEA6C003C2;
	Wed,  2 Dec 2026 15:11:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C3296075F;
	Wed,  2 Dec 2026 15:11:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 725D311EA05D1;
	Wed, 02 Dec 2026 16:11:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224297; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=K5MXHopQ/vB2PDBtBhBBUkxQUYN9nlskTvs+R59Nlo4=;
	b=ixiiNXkbSFr16HFz0uz7Tn6sBbw1VGtD1aC/7+9+q/KufoO/N8q1jO6W+kr8Q3FHGgK7Gn
	6qFBK8ye2ntHujeBu2cDLKqP1V5dN5gqChiRu8E3LBpt90I1cauoTNcvpNz+z/gb8eD5lG
	XrTH1AHXoTEbXfzteBMROaNTLPknqNluFDMlwa9xitcad1yArsIrR7MC3unuyii/Ri4JAj
	FFPsjwcZqnbAK4diLJg3bcTaNOqO7FPM7kUGVsuCDBsfBOYOJWllghB3KMzlH6hbQfiBIu
	O025IfLOTjZmEnmxgo1oXNZ78iNGtNjbhxQFF4llL4Jp39YbGxRHnmLQdUvYgA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:09:07 +0100
Subject: [PATCH v2 22/22] phy: cadence-torrent: support 8 lanes on the
 sd0801 PHY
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
Message-Id: <20261202-phy-cadence-torrent-ng-v2-22-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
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
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>, 
 Abhash Kumar Jha <a-kumar2@ti.com>, 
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

The Cadence Torrent PHY (sd0801) supports up to 8 lanes, but the driver
capped the number of lanes at 4. Raise MAX_NUM_LANES to 8, enlarging the
links array and the per-lane register base arrays (TX/RX lane CDB and PHY
PCS lane CDB) accordingly, so the full 8-lane capability can be used.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 21ad6c30a3f2..5a3e307f6c96 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -22,7 +22,7 @@
 #include <linux/reset.h>
 
 #define DEFAULT_NUM_LANES	4
-#define MAX_NUM_LANES		4
+#define MAX_NUM_LANES		8
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
 
 #define POLL_TIMEOUT_US		5000

-- 
2.56.1

