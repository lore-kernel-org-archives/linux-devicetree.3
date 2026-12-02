Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224197;
	b=2butOKczLUmclr5oF6Odb7HVGoK9vNNXG9jVONXY2KLBINl7I+sF0xHNNS2jCelsuDG4
	 QILFT/simamAm/n+18KQacUvOrmrT43pNRG2q3Vf/qe697af0tdt8mmWPS3v2PEiwvVNX
	 T2z5UAhefndwJEOTjHmnnZuBAtIvC2USATWTSQOC78pIXzpGaeaNMl2NR0N2Ug1DES6lP
	 xRJqBqzCy4f2osJAkpv0J/blE5tFH6hBPgv0D5jC2JdjD/CUIvWsQ65c0DqZADhla3NEp
	 jAwKAke4oxNf/aK4Hmq10kLf0JqY60AQWr6Qfl9eWxqszMaGPpa+M1/yMbFqNtuLF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224197;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Rn4BomQj/ReS3fq0p3z30mWwVHGm3Qjez62AooL1lLc=;
	b=rtacPS29s2lFMheVZxgFiXzmJM3e5aWNbbMf3CNMsfmnodyuMAf8gC25FF8Z7NjZH7VO
	 2WVZoQW9srluhuDlKoUVrWI/7KhCT0Ih2jJ5TNFnR/6OjD1EDL5N81DtRTsWM223ShIXT
	 r2zxgeoA4lKvNcJXozLe+DRK7LniYHQ+zF6Qcdey2Vi1rCMhRYjc9Lpg2Q/4jzG1Minbz
	 LSPBDjQlSWhrM1fkFPys4rOt0/SaqJEhTNdP7GwapVOYfQwLoUpDGuuVtv0hdsX9lBzth
	 ojGZ/DdCLsSinVD99Rfb9c85qlC3kBFXxpRQeZCJSNfbdvjI+OL+ke42ht4j3IbnPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="v/+pJSje";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B24606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v/+pJSje
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 75E764E4184B;
	Wed,  2 Dec 2026 15:09:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 49C0B6075F;
	Wed,  2 Dec 2026 15:09:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3FBF711EA1BF3;
	Wed, 02 Dec 2026 16:09:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224189; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Rn4BomQj/ReS3fq0p3z30mWwVHGm3Qjez62AooL1lLc=;
	b=v/+pJSjeXISj4O9CPCXx7vMUtBEacO/D8WsISuzXSVxuRxWngPRi28a25GxxVprq5UMceR
	/VI71YAbjOy0PIlnsEveH0HJWvU/y1KQX2q6g7EmaRXCU4oiZJ8myEUnsfRa1JAeg4hzpX
	U37LGkd5yOVPlaUkNbF7n3uXuoThpVshMPibwGva0L9PBjF8tF2af3qk31dYVCtai4r9ML
	ab93uRLfpY4ct0lKql9QKIgVe6ZyWNx8eVHvTn8PQX2dZO23fpz8tHMeOltLLbKmNW6oKQ
	Px/OjcXrTmk50e1Co+Cc58hLRZdqBTkB+F/S7TYXrCSFRTGRyKfaAkjfek/Dwg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:08:51 +0100
Subject: [PATCH v2 06/22] phy: torrent: fix `RX_DIAG_NQST_CTRL` register
 address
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
Message-Id: <20261202-phy-cadence-torrent-ng-v2-6-0b493387347b@bootlin.com>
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
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 Dmitry Guzman <Dmitry.Guzman@mobileye.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

From: Dmitry Guzman <Dmitry.Guzman@mobileye.com>

The address of register `RX_DIAG_NQST_CTRL` is defined as 0x01E5.
According to the datasheet, the correct address is 0x01E6.

Fix the register address value by replacing `0x01E5` with `0x01E6`.

Fixes: 6bcf3cb30037 ("phy: cadence-torrent: Add support for PHY multilink configuration")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Guzman <Dmitry.Guzman@mobileye.com>
[Benjamin: Commit message reformulated]
Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 42d60102c0f8..9b3ae73c4d78 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -217,7 +217,7 @@
 #define RX_DIAG_DFE_AMP_TUNE_2		0x01E2U
 #define RX_DIAG_DFE_AMP_TUNE_3		0x01E3U
 #define RX_DIAG_REE_DAC_CTRL		0x01E4U
-#define RX_DIAG_NQST_CTRL		0x01E5U
+#define RX_DIAG_NQST_CTRL		0x01E6U
 #define RX_DIAG_SIGDET_TUNE		0x01E8U
 #define RX_DIAG_PI_RATE			0x01F4U
 #define RX_DIAG_PI_CAP			0x01F5U

-- 
2.56.1

