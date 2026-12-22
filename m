Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958040;
	b=3/53SzwZ8beCSwDvGoftaCJIryhVTtk971twA7z24GqdaX3MjpbLYGyx9Kdhx9TC2Llw
	 qdsG299shLpWn5LtI+pCYvW8QqGVzP3MkhfOe+qoefQbH1LmDja/iiKCK6IFDmjdtUCJu
	 zBMgw5IB0Yc2qNSet/IrhJ78ygf+EmGSbWvLyJdJUNu6XqMqP9MWFhE7bXPK8lUU5oP7X
	 wEOYWVv1fN1U85Ow1Wf2VYFfei3brwQHoojRBa0ey/WgaP5N+cQCi1g15UgXp7LQ/j+xc
	 zG2/GFmXiQoH1O++pSOiIVP9uRq/SMZ0chr/0oby6xvZqO51pkaTXr+JyJM60Qolvdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958040;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=RmWfSN1VrnYf+SG685kZO1dYx3HKylNvQyvy2kXCXxM=;
	b=QCEAVW6zX6e+Mj200DihKsK3OVUZNmVerzFY3Alokk+s1LdGAhDkL3wQKunjN+Lifxby
	 +Aw6wAUEpWGGOqcM0JaV0QMwo9gZbIy0lUYrLfAQSDuLTfTC18VIwVAw1pgrfXLYLxKT7
	 ZA2eQoMWJxVFuUPlCWqn/j5c1d76UiCnd0/4A6zyHmldf+SlNubCoRQCc6DotZOH1Fqnd
	 A0j+8BfyMAFKUWkHeMWos474u8Bk+QXmxXWZFbo7zinYolDyRkcyPj8QPQNgH4fXVrtA9
	 nJbxt0v/le+Mxnqj8i9V2hrq2rxu9ZGSJWHlpHpQ2VoBKwQzZ+HuEBihSgq65XYtTBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=j7L9tBxe;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A12606A684
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A12606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=j7L9tBxe
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2A9261A1BA4;
	Tue, 22 Dec 2026 16:47:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E8CCD602E5;
	Tue, 22 Dec 2026 16:47:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6EEAA103C1A0C;
	Tue, 22 Dec 2026 17:47:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797958034; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=RmWfSN1VrnYf+SG685kZO1dYx3HKylNvQyvy2kXCXxM=;
	b=j7L9tBxeknuzacCimYRcSMRuVXQD9MjJYbNG5a8d82Y3k7ODGe7XpwUvVlMrbHMyxs5oJA
	KoETVERDLGZPLssqz0oMbhEpsNzKQBWyzZD21wcrXdB2Q7fPUqHGlZJr7nIMhWNj2m0htg
	fWnspqvu5BF187LegfhIHxbYcMtaV9YnTCij8LSiRD2NTK0pnRjI7UyQfgtmYxFCZhPxd9
	Ene0T53L3m+Jr1RwxUIZ+Al+ImyjUKSQpYotus5cCicKKhPhgowaAGiueNo88vJQeMi4iU
	7xgzgc8YF5Nd3FSCB6PrxLN0RPzyZzCL15MsDv5L4UAKiccMfkeV6OY3127oKQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:55 +0100
Subject: [PATCH v4 22/22] phy: cadence-torrent: allow forcing a PHY
 re-configuration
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
Message-Id: <20261222-phy-cadence-torrent-ng-v4-22-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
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

In case the Torrent PHY was configured by the bootloader, the driver
currently detects it as "already configured" and skips configuring it
at probe, relying on the bootloader's programming. While this is
usually desired, it can be useful to be able to reconfigure the PHY
completely.

Add a module parameter that, when set, ignores the "already configured"
state at probe and always re-configures the PHY from scratch. To do so,
the APB reset is pulsed so the PHY registers revert to their default
values before the whole PHY is reconfigured, which is convenient for
debugging and for platforms where the bootloader configuration cannot
be trusted.

The APB reset line is optional in the device tree, so when it is not
available the pulse is a no-op. There is no register to trigger a reset
that would restore the default values, so the driver then relies on the
bootloader having left the registers in a compatible state.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 70bc6952e7ac..3585650b9ded 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -21,6 +21,11 @@
 #include <linux/platform_device.h>
 #include <linux/reset.h>
 
+static bool tp_force_reconfigure;
+module_param_named(force_reconfigure, tp_force_reconfigure, bool, 0444);
+MODULE_PARM_DESC(force_reconfigure,
+		 "Always re-configure the Torrent PHY at probe, even if already configured.");
+
 #define DEFAULT_NUM_LANES	4
 #define MAX_NUM_LANES		4
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
@@ -5116,7 +5121,7 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	struct phy_provider *phy_provider;
 	const struct tp_init_data *init_data;
 	struct device_node *child = NULL;
-	bool already_configured;
+	bool already_configured = false;
 	int ret;
 
 	/* Get init data for this PHY */
@@ -5178,6 +5183,13 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup;
 
+	/*
+	 * Pulse the APB reset so the PHY is reconfigured from a clean state.
+	 * Ignore the returned error: the APB is deasserted right after.
+	 */
+	if (tp_force_reconfigure)
+		reset_control_assert(tp_data->apb_rst);
+
 	/* Enable APB */
 	ret = reset_control_deassert(tp_data->apb_rst);
 	if (ret)
@@ -5193,7 +5205,13 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup;
 
-	already_configured = tp_is_already_configured(tp_data);
+	/*
+	 * When forced, ignore a configuration left by the bootloader and always
+	 * re-configure the PHY from scratch.
+	 */
+	if (!tp_force_reconfigure)
+		already_configured = tp_is_already_configured(tp_data);
+
 	if (!already_configured) {
 		bool ref_clk_changed = false;
 

-- 
2.56.1

