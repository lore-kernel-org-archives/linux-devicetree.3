Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626213;
	b=TmDDoDbNmFV3RgWgFn7RD7ig4rWaBbqIFmv29nx4BtlxXuokyBb2amiIhHOg3iDbc7G/
	 00XtmF5RPtuRhR3YSpztpsTNezYlYNOINE5dDHy6MF4ufkl8OzGTJTvJ4Eix9TTDvIMsb
	 BtULdiaj9adta26pnYX52b/sTkUNwjESSIUXudwLotxWTcRk1D2b0gYKiu+Hozd6CdHoa
	 q8MldAma/lCajVQ3eJ3RGDRgx7HRFE/b6UuDN2qL9TBH1eiEZ6UUraVIK3tt9MtRwuVtI
	 JJRLMgsW8nJ4r6WlradB1N2rbeq/DVezHy1UF0tB7DgttK1ouUHMAkZQ4edDvp45Xig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626213;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=qugtVOGyIEGTtXdvGLkY2bXUjfm+kwpazIpZ7SgExUY=;
	b=S5rGFohuq/ajhyvtE2vbrSlIlmqFQB3znEz2cmhS5OGJ/sM/1a/f5tojoyesOdiNK1rk
	 OA3ZrVyniRhz09iuK1zAth3QSy9D15wvaIqA74i1m09CDHNJ7O2ejHwHbSkiEvF2rUyC4
	 uKg3OUdXNRlIFmScbjX6xZiGATVhaWZBIDrY7Fr4+RooQFoa0UY+Ch+Pgqd8YbDaguiYI
	 3T367Pf+iGIinHDyJtRd0bXCK8NbG0p7JyMu+yVr7Fkn1cf0umFqmKq5CweHLw2ptnofZ
	 AfFSQKfjCHbJL7mX9JqDX0kpG4n26kShwKPuYgPDvsQSNYFKckvGKEQdaT+NSL+StsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB3E606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB3E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798626193t343aff00
X-QQ-Originating-IP: i0LOM5HyPhgKT36fLGlq9plUDz6U+6sXe6SKgnzkjx0=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 18:23:11 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14061390854402557062
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 18:22:55 +0800
Subject: [PATCH 2/5] drm/bridge: simple-bridge: keep CH7218A powered for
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
Message-Id: <20261230-b4-ps786-dts-v1-2-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
In-Reply-To: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6576; i=sophon@radxa.com;
 h=from:subject:message-id; bh=Mtsf6s1a+HHZBOeijYUIrHE967PvkJ3D6srQlaOUGu8=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt9t3shoL/224cHlFZ3T/v/o3Zm2b/ynOffUzInqJF
 fPWRdc0OkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEwk+j0jw7vA46E7LlSdmHk0
 1+BXut6Suya/Kl+knl4l7md+LdS92IWRYaeBWfGCjQzf+1n5HR8rKP4U8GyJZvopx/jUwGcHl/o
 ZZgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Nf6zhP74XG+b7vQYTJEj4mWPezk7yoNy96YEqT7sDFJf3HUkgmE39qBe
	ei7ug26CQ0mUJRy1u8qBmGBiVutW8YivjY1Er1lNoygeJdVx1Eo/d9HDUIxb5UgRulzLldn
	qRk8ECAmL6f7liCm7SHg+3cpErh7mgBROUiQIQVw42H/pKdzOwSf76WpcL4qLDyRv3hdllp
	7KnoIWfBYQdXMHnsq0jC7RfxFMzpE52VAGTBl7IKZ1b/xQ96Y654xYgNcMjejGql4y7bhO7
	3vMBD7rHmRAnxPP4Xxj592wCGAaPvSa4SZ8KloqDptrPhfWL3jbNWUp7ONsiEMH9pCjXNdw
	TKUrX+ndahUl3PFksA2yRNfb56xziwtXpEDiCVnAISeHQJQlsqhCegmJDfIQ6b/uorG8FYs
	I3WXMDwIQTvxT/zofBJ9c2W+Z77k659h1PaJr+WG1C6/sPRMqlr/A7+VyPu+nc+NS8tHTlg
	z4DxoAIQ+evFhMHrQVQZxoGQ1xmkFM8+Egyxx+OQLITBiBoIPVPaA4n5rcVgmVqofXGzUpF
	QPK2Uvb+ONRYADdMu9IwXy2lD6lzGnK9ER4U9UuC+18n6vfpZW9WLch/qOouvq0nk7o7H98
	u/alDiilrd1BXAZiIeWrZ6CKCvKkFI968BYeKeUfgw0qZyRCLPBNJEK3HBWpDrQ+pj2Ony9
	/Y+IbUANTS976uCEXqoFLVadsurCFBcjssrcImqVBtg1PJV9kLNAi5G2S8CRT6idd9iCnW4
	sKn7PjHBEDU43XT7LuWBqYtN8QoeWgtiu7MbdRWzeicAx9ExYbck7Dz3hFzqxjKXoLadAe6
	z+WbTHFLSeBE1pyANgoY55qsGbDAnA9zAxZ1Kq/yB14LGmJOZZAS4SvXz8sgL/Y4A85Q7N5
	s2pJdbAGJ3+5GcujZQcj4aHuqQnKgnKJVanfkvlkiAkc+ZV7ZiTQee9AmnZKCKz5xh0QoAK
	N6MlEcKYtRjEwUck52vp/QGVJ6Jow9H7IFykwuxMFrrSUJBas9x4+xMfE/oTo/Mv+VwHsDj
	c4g5aaQ0R9OT0qHcvqsuMMkStZiFDi1RdmAeK+nw==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

The CH7218A needs power to signal HPD and respond to DisplayPort AUX
transactions. On the Radxa DragonStation 6, the display remains
disconnected when the bridge supply is first enabled at modeset time.
The source needs to detect the sink before it can select a mode.

Power the CH7218A before registering the bridge and keep it powered
when the display is blanked. Drop the supply in late suspend, after
the display controller has stopped using the bridge, and restore it
in early resume before the controller probes the sink.

Fixes: f146c6086b79 ("drm/bridge: simple: add Chrontel CH7218A")
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/gpu/drm/bridge/simple-bridge.c | 114 ++++++++++++++++++++++++++++++++-
 1 file changed, 111 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/simple-bridge.c b/drivers/gpu/drm/bridge/simple-bridge.c
index a1a1d8c4c035..fcbf48ca7cc2 100644
--- a/drivers/gpu/drm/bridge/simple-bridge.c
+++ b/drivers/gpu/drm/bridge/simple-bridge.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/of_graph.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/regulator/consumer.h>
 
 #include <drm/drm_atomic_helper.h>
@@ -23,6 +24,7 @@
 struct simple_bridge_info {
 	const struct drm_bridge_timings *timings;
 	unsigned int connector_type;
+	bool needs_power_for_hpd;
 };
 
 struct simple_bridge {
@@ -33,6 +35,7 @@ struct simple_bridge {
 
 	struct regulator	*vdd;
 	struct gpio_desc	*enable;
+	bool			hpd_vdd_enabled;
 };
 
 static inline struct simple_bridge *
@@ -138,6 +141,9 @@ static void simple_bridge_enable(struct drm_bridge *bridge,
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 	int ret;
 
+	if (sbridge->info->needs_power_for_hpd)
+		return;
+
 	if (sbridge->vdd) {
 		ret = regulator_enable(sbridge->vdd);
 		if (ret)
@@ -152,6 +158,9 @@ static void simple_bridge_disable(struct drm_bridge *bridge,
 {
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 
+	if (sbridge->info->needs_power_for_hpd)
+		return;
+
 	gpiod_set_value_cansleep(sbridge->enable, 0);
 
 	if (sbridge->vdd)
@@ -167,10 +176,52 @@ static const struct drm_bridge_funcs simple_bridge_bridge_funcs = {
 	.atomic_disable = simple_bridge_disable,
 };
 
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
+	if (sbridge->vdd && !sbridge->hpd_vdd_enabled) {
+		ret = regulator_enable(sbridge->vdd);
+		if (ret)
+			return ret;
+
+		sbridge->hpd_vdd_enabled = true;
+	}
+
+	ret = gpiod_set_value_cansleep(sbridge->enable, 1);
+	if (ret)
+		simple_bridge_disable_vdd(sbridge);
+
+	return ret;
+}
+
+static void simple_bridge_power_off(void *data)
+{
+	struct simple_bridge *sbridge = data;
+
+	gpiod_set_value_cansleep(sbridge->enable, 0);
+	simple_bridge_disable_vdd(sbridge);
+}
+
 static int simple_bridge_probe(struct platform_device *pdev)
 {
 	struct simple_bridge *sbridge;
 	struct device_node *remote;
+	int ret;
 
 	sbridge = devm_drm_bridge_alloc(&pdev->dev, struct simple_bridge,
 					bridge, &simple_bridge_bridge_funcs);
@@ -195,9 +246,11 @@ static int simple_bridge_probe(struct platform_device *pdev)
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
@@ -208,6 +261,21 @@ static int simple_bridge_probe(struct platform_device *pdev)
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
@@ -279,6 +347,7 @@ static const struct of_device_id simple_bridge_match[] = {
 		.compatible = "chrontel,ch7218a",
 		.data = &(const struct simple_bridge_info) {
 			.connector_type = DRM_MODE_CONNECTOR_HDMIA,
+			.needs_power_for_hpd = true,
 		},
 	}, {
 		.compatible = "mstar,tsumu88adt3-lf-1",
@@ -322,11 +391,50 @@ static const struct of_device_id simple_bridge_match[] = {
 };
 MODULE_DEVICE_TABLE(of, simple_bridge_match);
 
+static int simple_bridge_suspend_late(struct device *dev)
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
+	ret = simple_bridge_disable_vdd(sbridge);
+	if (ret)
+		gpiod_set_value_cansleep(sbridge->enable, 1);
+
+	return ret;
+}
+
+static int simple_bridge_resume_early(struct device *dev)
+{
+	struct simple_bridge *sbridge = dev_get_drvdata(dev);
+
+	if (!sbridge->info->needs_power_for_hpd)
+		return 0;
+
+	return simple_bridge_power_on_for_hpd(sbridge);
+}
+
+/*
+ * Keep the bridge powered until the display controller is quiesced, and
+ * restore power before it resumes HPD handling and AUX transfers.
+ */
+static const struct dev_pm_ops simple_bridge_pm_ops = {
+	LATE_SYSTEM_SLEEP_PM_OPS(simple_bridge_suspend_late,
+				 simple_bridge_resume_early)
+};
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

