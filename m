Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349147;
	b=mH4xI0xt5d6Sy9Ma3+/HkChIOE8QaaoXz9k/Z5GVLSG7VEDsxs4KlV1ldBUvvcMu7ZIJ
	 hak4H+MVVppBZueSkgaETZW36UTn3+TSF9xRz5p6XE20ZavaQj2xlUEUJg3QHXE2MHLqf
	 hiUQ82Y1jHqvTEkR4+vY+MreCnP88S/XLmkibAjTOx832gKz/OGu9xhvfP/1iKJ6lapy7
	 XAQhCIyS8dOmnurur3gBvEigS1x4r6vLK7iWY9RhXHus7DqhDDDOXDipI+fNvDKR4Eq1F
	 LQ2BRRh4OK3AL1QNC9BGVimcmgGMePZkkRCv63YI/OTJztw5oegBQYNDQTob4vIKgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349147;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=Fg/l50Z9XVHYPDKKuTQbTy+dGF9NvV5Q5Ev5lOLq9EM=;
	b=yqHaOZWtd6sg5x1R20zSKMfL4C8BCLdOn0SBy3aTF/M/GPhOcy2Z3j/OR20HTaKo+/Gv
	 GAtQEH7HuxOvK9urgFe+XEi3tk5kry5JB701om6DA9Sc6FvBQ1T2PUkgiK2NXOUB+00UJ
	 InoXYZNhqZePTknjby8ZKsoddS9OfeuuhTyyTBRclUXL2zaLsJlh0lxYdxVqQmcdqtVvo
	 Fn0qaGXQQyeuOyeAY5KsZZIk4TS5YkPQrewVPPjZjgoQLDjRK2SAqleYOxud5rQfhHgB1
	 LD/nW2kjh+TPN4WKWj8u18zeto7Ixuz7o8Bb10skduwY1ar2SMV/0ttBskJvK89vEIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=APvyFDP4;
	arc=none smtp.remote-ip=185.136.64.226
Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13115606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13115606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=APvyFDP4
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261215153855c980e066d90002079d
        for <devicetree@vger.kernel.org>;
        Tue, 15 Dec 2026 16:38:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Fg/l50Z9XVHYPDKKuTQbTy+dGF9NvV5Q5Ev5lOLq9EM=;
 b=APvyFDP41Cl9OFupzfKnDejRjp8DnJ0/NyAIVU4bjdcEeD5OCzeOZTrUQwHFxUvKUgozKh
 IjZ9zjt0K2c0kpM9GqkqCElGcf7Npv0F4l4QOvQbMEC4rVOWcXAjDDC7mdYZO4U5tUrILf+0
 v5JAvhQ+RjnNkYpEqYqAI+uZcJMy0a5SN94szRDmf1E2/npjVaLKfsRJrL582+k7dYuYhA1U
 5NiUnKwKXJlTAxO3ScDZQll+rL4qMEm/Ocr0+V2fCGHhBoLQ2Bd5XAVgPFwgIrDVFuP6Jscs
 uPlAGY/H1KDHXykYIcxE5sWK2FIc+flAdwTxD2oNhOkF5WOawJJKlakA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	victor.liu@nxp.com,
	miquel.raynal@bootlin.com,
	maudspierings@gocontroll.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH 2/2] drm/panel: simple: Add optional reset GPIO
Date: Tue, 15 Dec 2026 16:38:40 +0100
Message-ID: <20261215153840.352578-3-alessandro.zini@siemens.com>
In-Reply-To: <20261215153840.352578-1-alessandro.zini@siemens.com>
References: <20261215153840.352578-1-alessandro.zini@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer

Some panels have a reset input. panel-common.yaml documents reset-gpios
and the panel-simple bindings accept it, but the driver ignores it, so
the pin stays wherever the bootloader left it. In-tree, the GOcontroll
Moduline Display with the BOE AV101HDT-A10 already describes one; the
Goworld TFM19048B and the Techshine TS-P0700031A, whose support is
under review separately, need it too.

Request the GPIO asserted and assert it again before power is removed.
Do it in the runtime PM callbacks, next to the enable GPIO, so the
reset state follows the panel power state. On power-up, keep reset
asserted for 10 ms after the supply and the enable GPIO are on, then
release it before the prepare delay: this gives the supply time to
settle and the panel a defined minimum reset pulse. No panel
description has reset timing yet; a panel_desc field can replace the
constant once a panel needs another value.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8ee..02ec1fbf40ed0 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -43,6 +43,9 @@
 #include <drm/drm_panel.h>
 #include <drm/drm_of.h>
 
+/* Reset hold time after power-up, while no panel describes its own */
+#define PANEL_SIMPLE_RESET_MS	10
+
 /**
  * struct panel_desc - Describes a simple panel.
  */
@@ -156,6 +159,7 @@ struct panel_simple {
 	struct i2c_adapter *ddc;
 
 	struct gpio_desc *enable_gpio;
+	struct gpio_desc *reset_gpio;
 
 	const struct drm_edid *drm_edid;
 
@@ -306,6 +310,7 @@ static int panel_simple_suspend(struct device *dev)
 {
 	struct panel_simple *p = dev_get_drvdata(dev);
 
+	gpiod_set_value_cansleep(p->reset_gpio, 1);
 	gpiod_set_value_cansleep(p->enable_gpio, 0);
 	regulator_disable(p->supply);
 	p->unprepared_time = ktime_get_boottime();
@@ -338,6 +343,11 @@ static int panel_simple_resume(struct device *dev)
 
 	gpiod_set_value_cansleep(p->enable_gpio, 1);
 
+	if (p->reset_gpio) {
+		msleep(PANEL_SIMPLE_RESET_MS);
+		gpiod_set_value_cansleep(p->reset_gpio, 0);
+	}
+
 	if (p->desc->delay.prepare)
 		msleep(p->desc->delay.prepare);
 
@@ -669,6 +679,12 @@ static struct panel_simple *panel_simple_probe(struct device *dev)
 		return dev_err_cast_probe(dev, panel->enable_gpio,
 					  "failed to request GPIO\n");
 
+	panel->reset_gpio = devm_gpiod_get_optional(dev, "reset",
+						    GPIOD_OUT_HIGH);
+	if (IS_ERR(panel->reset_gpio))
+		return dev_err_cast_probe(dev, panel->reset_gpio,
+					  "failed to request reset GPIO\n");
+
 	err = drm_of_get_panel_orientation(dev->of_node, &panel->orientation);
 	if (err) {
 		dev_err(dev, "%pOF: failed to get orientation %d\n", dev->of_node, err);
-- 
2.56.1

