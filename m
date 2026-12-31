Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699520;
	b=OcZbgI/ktfVK61I2Yp3GywA/ssO9eAzlLaBhPp3bsJMaPC0SK5kZsJ8fktsJe85Xfi3S
	 3RKcptbgz1ws4dP4lRY0dQz8XLEAOvPiCYrqI6aCP8Tut2n08Iq35Ync5YxJQtR5q9MJ9
	 cQk1wbto9XXWimLcj9oQz2b34qQ91gzneTr2br8tSP0IpTHL531mJO8RLxuZG6FMa01Nc
	 srgPVfpeTRO8nBhYSIwJO4L+RVukbhm7UxxvzICpEltmqpJCMDF9/9kIN+VPqQjGvtgPc
	 r5SAz3uiXosR2XKYfMH7/7N3Ckg6vn51nta1rkJXNtjA11ZTmVIyPFl1Vm/YFpTRK6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699520;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=HCf47t2JeqmkwrWwKuIH41HLAKobzDp5BLZnSrAphL0=;
	b=vfZkipRb9Blcj4z5NGPDyzQpxm0H+LI5dbcJdFbOkJgoH6k1Xl4oHW83ei4xMbQLegC7
	 N98m+dTK+qPhnyQ7Tifl0aZE41sHBduo/DL7mwuLmye4M9eCZG8DKGBoiYu/ee2xOfpmq
	 SNuxA9idk3ymoeZHJSKoMZ0w9k1wZGkWSf4veHqE5l9FxU8IeJee8XDTGqlrFxbZcbL/n
	 iOPtIeWH5Zfy403blOHW5nLkhaAW3fHTvKvP+b5ZAOh90eCgixtowkNy+hKA/ykOMxhAM
	 f2nJFoWVvUWQzmRDww2HyMxL6CDMiJX6sQMCQtwW7voBSReREBjbaaNQmO/uzgqLL4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE96B606A687
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE96B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip4t1798699503t045198c1
X-QQ-Originating-IP: PBVS57U8pewdt73/2ckCVgxycuF8reBmNQyXcE6WGGQ=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 31 Dec 2026 14:45:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4524809507546982640
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 14:44:31 +0800
Subject: [PATCH v2 2/5] drm/bridge: simple-bridge: keep CH7218A powered for
 HPD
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
Message-Id: <20261231-b4-ps786-dts-v2-2-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
In-Reply-To: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9336; i=sophon@radxa.com;
 h=from:subject:message-id; bh=Rgc2YCSRH0znM4MfZOJtaukElZI0F/09Y+BJ6xvPvnI=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmPx9ryNpGbhLbeWnf1oSLER1bFhhMiTz9TsUytlH0Q
 +3vS47+HaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACbi9J3hn9o+Y02FVb8kDySf
 y1bX5FmafSFUU0WygdHiQrb38XORbowMHVd0RG0igjzFUkVl1sxSttwhF7exW+T0/mBr/en82xU
 5AA==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Mog2V5cRffRiYz0IjIdjp7Vkp+8aZp+jvVDnOO7bk6EEjPxZoL0A0GIF
	B1JC5nec/6DOfVRIE8IJ12Dhl8+QqjhxiW+BhoNNKhBPTx76MZdp73Egf1djU8Kn5pfSs3G
	7pJXSDifdrVXhFWBXN6NXGS2BmfrAS9ublcalJ/WF3q7zC2zYSbgs7tRb+10M2x6W70dmR+
	v/z1xrqe1FRq9CfJym4iIygg0wpZgqes0qnMRQPfUScXe+ydBgINUDFCMAKLQrE+GQijjaH
	BRAbYzg9o843gLjZ1OyIDvhG9J+ExZfv/VY2JtGXkA0mSAVHn7GF9oQa0xbZr9XvXoqmsaq
	nMwIMbb6PQDCJrPdIuG2PAxyILUyIjKeYJ3c8uJcxvnK+VHEdQjToq9kHkzJZjgvt/6YETO
	DEVPZMfd8pzi6ZwcVKkpno5X+DoA3sW8iivbtFGiY1SnPF+TybQYFncLx0oGOwbUVHD5DWV
	Q6dIZZ3u6R6+QnTNO/5kFH3fueOGclDYmj0XKNQejucvP6n8aXEjyMXF4JO93oKVvNfmCyt
	flsl1b3KJXA8d6y5gZjdvakX3m5zPh75PblkelLts8HdRi02QA5AfuGCJYuvC87aVaAUtiE
	uRsh5fDBNiNnlEyvFn+JWSy1LpCtuaBCoEcSEMQnhv57K2Fs0Bh7J2XNK4uXXjWJJz+L4nk
	1zN2i7/rQC+xfS9uyxl11gsJCu65OQDchGKOPyOB3lzUxi6SppR8DZ71S2kGEgF33A5nn19
	2OnjVwoid7xn63UN997qSaDSkshKmZ8QX6HSb5B/P8w+Y12z6zG/l3MlmgPcHFfgwnPvUKA
	tHS1X0ACWdn1MvUIdMSES5pgixBCCff47MhLDX03vN4FDZ7o5YyqmjOngJuEEUnTc+PyENr
	pJgKq3y6JJlhn6eOhGWoqg8q1SttgJJ+edXxiY+l0h4eq4FsJpN1sdjhSioKWBkFHF5yMRd
	a0B3tLZ8f1SALOoXbWWksnK4ZovL8iIrCZkDhRNZE2V3TSuIsqMI5je5PMAWJwcp0HZUaGl
	6eFv0SW3Sky928MrTqNzfXgXxL5xz+TU+LoIRGCO8xWsBsKCrfnS1D5W883x0kF6lVaav8d
	w==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

The CH7218A needs power to signal HPD and respond to DisplayPort AUX
transactions. On the Radxa DragonStation 6, the display remains
disconnected when the bridge supply is first enabled at modeset time.
The source needs to detect the sink before it can select a mode.

Power the CH7218A before registering the bridge and keep it powered
while the output is blanked. Use the regular system sleep callbacks
so that GPIO expanders and regulator suppliers on an I2C bus are
still accessible when the bridge powers down and back up.

Link the display controller to the bridge so it suspends first and
resumes after the bridge. If power-up fails on resume, retry it on
the next atomic enable without taking a second regulator reference.

Fixes: f146c6086b79 ("drm/bridge: simple: add Chrontel CH7218A")
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/gpu/drm/bridge/simple-bridge.c | 152 +++++++++++++++++++++++++++++++--
 1 file changed, 147 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/bridge/simple-bridge.c b/drivers/gpu/drm/bridge/simple-bridge.c
index a1a1d8c4c035..107a98803a06 100644
--- a/drivers/gpu/drm/bridge/simple-bridge.c
+++ b/drivers/gpu/drm/bridge/simple-bridge.c
@@ -11,11 +11,13 @@
 #include <linux/of.h>
 #include <linux/of_graph.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/regulator/consumer.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_device.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
@@ -23,6 +25,7 @@
 struct simple_bridge_info {
 	const struct drm_bridge_timings *timings;
 	unsigned int connector_type;
+	bool needs_power_for_hpd;
 };
 
 struct simple_bridge {
@@ -31,8 +34,12 @@ struct simple_bridge {
 
 	const struct simple_bridge_info *info;
 
+	struct device		*dev;
+	struct device_link	*link;
 	struct regulator	*vdd;
 	struct gpio_desc	*enable;
+	bool			hpd_vdd_enabled;
+	bool			hpd_powered;
 };
 
 static inline struct simple_bridge *
@@ -101,6 +108,16 @@ static const struct drm_connector_funcs simple_bridge_con_funcs = {
 	.atomic_destroy_state	= drm_atomic_helper_connector_destroy_state,
 };
 
+static void simple_bridge_detach(struct drm_bridge *bridge)
+{
+	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
+
+	if (sbridge->link) {
+		device_link_del(sbridge->link);
+		sbridge->link = NULL;
+	}
+}
+
 static int simple_bridge_attach(struct drm_bridge *bridge,
 				struct drm_encoder *encoder,
 				enum drm_bridge_attach_flags flags)
@@ -108,10 +125,18 @@ static int simple_bridge_attach(struct drm_bridge *bridge,
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 	int ret;
 
+	/* Restore HPD before the display controller resumes sink detection. */
+	if (sbridge->info->needs_power_for_hpd) {
+		sbridge->link = device_link_add(bridge->dev->dev, sbridge->dev,
+						DL_FLAG_STATELESS);
+		if (!sbridge->link)
+			return -EINVAL;
+	}
+
 	ret = drm_bridge_attach(encoder, sbridge->bridge.next_bridge, bridge,
 				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret < 0)
-		return ret;
+		goto err_detach;
 
 	if (flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)
 		return 0;
@@ -124,12 +149,63 @@ static int simple_bridge_attach(struct drm_bridge *bridge,
 					  sbridge->bridge.next_bridge->ddc);
 	if (ret) {
 		DRM_ERROR("Failed to initialize connector\n");
-		return ret;
+		goto err_detach;
 	}
 
 	drm_connector_attach_encoder(&sbridge->connector, encoder);
 
 	return 0;
+
+err_detach:
+	simple_bridge_detach(bridge);
+	return ret;
+}
+
+static int simple_bridge_disable_vdd(struct simple_bridge *sbridge)
+{
+	int ret;
+
+	if (!sbridge->hpd_vdd_enabled)
+		return 0;
+
+	ret = regulator_disable(sbridge->vdd);
+	if (!ret)
+		sbridge->hpd_vdd_enabled = false;
+
+	return ret;
+}
+
+static int simple_bridge_power_on_for_hpd(struct simple_bridge *sbridge)
+{
+	int ret;
+
+	if (sbridge->hpd_powered)
+		return 0;
+
+	if (sbridge->vdd && !sbridge->hpd_vdd_enabled) {
+		ret = regulator_enable(sbridge->vdd);
+		if (ret)
+			return ret;
+
+		sbridge->hpd_vdd_enabled = true;
+	}
+
+	ret = gpiod_set_value_cansleep(sbridge->enable, 1);
+	if (ret) {
+		simple_bridge_disable_vdd(sbridge);
+		return ret;
+	}
+
+	sbridge->hpd_powered = true;
+	return 0;
+}
+
+static void simple_bridge_power_off(void *data)
+{
+	struct simple_bridge *sbridge = data;
+
+	gpiod_set_value_cansleep(sbridge->enable, 0);
+	simple_bridge_disable_vdd(sbridge);
 }
 
 static void simple_bridge_enable(struct drm_bridge *bridge,
@@ -138,6 +214,14 @@ static void simple_bridge_enable(struct drm_bridge *bridge,
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 	int ret;
 
+	if (sbridge->info->needs_power_for_hpd) {
+		/* Retry if the supply or the enable GPIO failed on resume. */
+		ret = simple_bridge_power_on_for_hpd(sbridge);
+		if (ret)
+			drm_err(bridge->dev, "Failed to power on bridge: %d\n", ret);
+		return;
+	}
+
 	if (sbridge->vdd) {
 		ret = regulator_enable(sbridge->vdd);
 		if (ret)
@@ -152,6 +236,9 @@ static void simple_bridge_disable(struct drm_bridge *bridge,
 {
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 
+	if (sbridge->info->needs_power_for_hpd)
+		return;
+
 	gpiod_set_value_cansleep(sbridge->enable, 0);
 
 	if (sbridge->vdd)
@@ -163,6 +250,7 @@ static const struct drm_bridge_funcs simple_bridge_bridge_funcs = {
 	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.attach		= simple_bridge_attach,
+	.detach		= simple_bridge_detach,
 	.atomic_enable = simple_bridge_enable,
 	.atomic_disable = simple_bridge_disable,
 };
@@ -171,12 +259,14 @@ static int simple_bridge_probe(struct platform_device *pdev)
 {
 	struct simple_bridge *sbridge;
 	struct device_node *remote;
+	int ret;
 
 	sbridge = devm_drm_bridge_alloc(&pdev->dev, struct simple_bridge,
 					bridge, &simple_bridge_bridge_funcs);
 	if (IS_ERR(sbridge))
 		return PTR_ERR(sbridge);
 
+	sbridge->dev = &pdev->dev;
 	sbridge->info = of_device_get_match_data(&pdev->dev);
 
 	/* Get the next bridge in the pipeline. */
@@ -195,9 +285,11 @@ static int simple_bridge_probe(struct platform_device *pdev)
 	/* Get the regulator and GPIO resources. */
 	sbridge->vdd = devm_regulator_get_optional(&pdev->dev, "vdd");
 	if (IS_ERR(sbridge->vdd)) {
-		int ret = PTR_ERR(sbridge->vdd);
-		if (ret == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
+		ret = PTR_ERR(sbridge->vdd);
+		if (ret == -EPROBE_DEFER ||
+		    (ret != -ENODEV && sbridge->info->needs_power_for_hpd))
+			return dev_err_probe(&pdev->dev, ret,
+					     "Unable to retrieve vdd regulator\n");
 		sbridge->vdd = NULL;
 		dev_dbg(&pdev->dev, "No vdd regulator found: %d\n", ret);
 	}
@@ -208,6 +300,21 @@ static int simple_bridge_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(sbridge->enable),
 				     "Unable to retrieve enable GPIO\n");
 
+	platform_set_drvdata(pdev, sbridge);
+
+	/* HPD must work before the first modeset and while the output is off. */
+	if (sbridge->info->needs_power_for_hpd) {
+		ret = devm_add_action_or_reset(&pdev->dev, simple_bridge_power_off,
+					       sbridge);
+		if (ret)
+			return ret;
+
+		ret = simple_bridge_power_on_for_hpd(sbridge);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "Failed to power on bridge\n");
+	}
+
 	/* Register the bridge. */
 	sbridge->bridge.of_node = pdev->dev.of_node;
 	sbridge->bridge.timings = sbridge->info->timings;
@@ -279,6 +386,7 @@ static const struct of_device_id simple_bridge_match[] = {
 		.compatible = "chrontel,ch7218a",
 		.data = &(const struct simple_bridge_info) {
 			.connector_type = DRM_MODE_CONNECTOR_HDMIA,
+			.needs_power_for_hpd = true,
 		},
 	}, {
 		.compatible = "mstar,tsumu88adt3-lf-1",
@@ -322,11 +430,45 @@ static const struct of_device_id simple_bridge_match[] = {
 };
 MODULE_DEVICE_TABLE(of, simple_bridge_match);
 
+static int simple_bridge_suspend(struct device *dev)
+{
+	struct simple_bridge *sbridge = dev_get_drvdata(dev);
+	int ret;
+
+	if (!sbridge->info->needs_power_for_hpd)
+		return 0;
+
+	ret = gpiod_set_value_cansleep(sbridge->enable, 0);
+	if (ret)
+		return ret;
+
+	sbridge->hpd_powered = false;
+	ret = simple_bridge_disable_vdd(sbridge);
+	if (ret)
+		simple_bridge_power_on_for_hpd(sbridge);
+
+	return ret;
+}
+
+static int simple_bridge_resume(struct device *dev)
+{
+	struct simple_bridge *sbridge = dev_get_drvdata(dev);
+
+	if (!sbridge->info->needs_power_for_hpd)
+		return 0;
+
+	return simple_bridge_power_on_for_hpd(sbridge);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(simple_bridge_pm_ops, simple_bridge_suspend,
+			       simple_bridge_resume);
+
 static struct platform_driver simple_bridge_driver = {
 	.probe	= simple_bridge_probe,
 	.driver		= {
 		.name		= "simple-bridge",
 		.of_match_table	= simple_bridge_match,
+		.pm		= pm_sleep_ptr(&simple_bridge_pm_ops),
 	},
 };
 module_platform_driver(simple_bridge_driver);

-- 
2.56.1

