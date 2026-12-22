Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949948;
	b=0NGaY3fXJhua4mg3hcPPN9wv5Pk+AkbsuF0V8IyKmNkf06ZAiOLgnbeuerlUUko/uQUN
	 i+KmeRaGB/8fm9imZv8nqmzbs/3sDRpnKZYvmc0AVz/OvF01pDS4cR/YOqPBQVd4eWW0G
	 k5j+Uq2kfmfyxfQK62Pz/rugGHlzeoOSj/GwVFCeS77+5wXp/DRbzHQPxCbURzmNvK/gM
	 PDecGK2fDzGIJtzWbytsgmRQr22LyV/7malhMCZGtMB+oqgNQexgsElErrVjvcI3FLYtJ
	 BjlxDfIld4xdQi5J194ZhI+HKj1yN8IOM6cJSHj9hJjzF8accEWCi+k+Ag3gEEX5rXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cz6qi5TuJJsGKZwDmfizcBUpq84YnGqfq3f4jKJUNkQ=;
	b=3dDOQ/a45+rCGVqYVX7RU1nNRa47445mdoljlVWNMIZ79izNOR9jUFPhPB5VcmfI6Jy5
	 Wf4UpxNknrZkllT7ZWKsj674ouaHr+8Al3COidkbB9CTSXnSgcWpwpJuduNcKoYLbs14l
	 JTcCSpXrzf1N2tWp5LkfZbJl6SWxa3qHXeIcUFnP1Zdht0cSSfxzZHqkDLYAwY1CnwIju
	 mhvu47LehV6HTLAkdIWNz2JGNOGoITxuUb+EHNOFCav/pRq7OH7MoqdB1YBCmSIK83Wa/
	 L6F3r5eeGgvzJq2NFuZIkOgmnBpzoZ1aC7rBDxPAhNXDB8UezozhrMRBWC+85dGZdRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=HuojQvfH;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D18606A6BE
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D18606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=HuojQvfH
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so133691666b.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949946; x=1798554746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cz6qi5TuJJsGKZwDmfizcBUpq84YnGqfq3f4jKJUNkQ=;
        b=HuojQvfH+0L4SoqyV0bazvl85VxOcLUXftTDof7MGA1tz40tR6F1ac2CiYg34oDBiX
         feAatY3C+BWkXyrAJmxA7joJjxueyT1sA133DrAMbOw/Val8oD/AdPP7+e/wcefjsBzl
         AosYY4re9bY0knhT0ytEvTr0+tlrME+QsCXovU0nzIyUN+PAT1aTfMV1PqqVJoz3BsMK
         KPQ7IbDJTAP3RhAxGsa+5p34ledpi3ZGvSsm/kuc/Q6pOilOUc+H+DfdOXjKiOfFslPZ
         bWu4d+zO6d/STbKNolCoBS/94FnS5U3+J8AKS0jSLij/YkLAB55MXJ0olON2x+AmR9ik
         4D2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949946; x=1798554746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cz6qi5TuJJsGKZwDmfizcBUpq84YnGqfq3f4jKJUNkQ=;
        b=Znvp8mTJy4cdspMo7wNEMOvEqVOUlNVCOMZRI3IrBWzMAfX8z53+UfBaYEIPMAElDB
         cBgoq4xfXeaoODIzfyATZZIW7WJJl8U2ubvllsZjnfjZBGEdxTT022tDZNaz7RY7fKOW
         QUxm36N/3VYolUM4foXlxewHEwuiugU+G7hssiMEUnq9LtMbyIGD1ZwJJhqzVhHqO1Qk
         del6l91Wuxn0v61E3jT7BjK/H+cnZG2T06++LqhU0sl6AQxA19Grp80IQie7z6bXdssD
         S7lHSN2gAQT6rvda+ykNguGksFvDnAiz8ufVOT1j5DUCdEHgNI3UF53yv3chbhhZQkjC
         yN9g==
X-Forwarded-Encrypted: i=1; AL+hErFDvPKVbEhKcEVfNlNwyvUF2VD4uLT1RhG7MahBnZaeQ4BZlYUFmaPwgwnOgWFWJfsXlIXhXXxsGw7k@vger.kernel.org
X-Gm-Message-State: AB4q+uFGSYFnRopM1TFtvY/yA5Tpg+DLBXDRZVjH51Y6Z466A2WzghhZ
	iXdh161yo5/LLAUmHr5xWgW70EEDPXA/QP50wZGSPRhEOIKJKL0+TdaQ6ZuIYxkSf6M=
X-Gm-Gg: AZFdTZdzVVx52TtNlOUQidMgh2yuNisdnhcS7h29dO99ZAkv0oUZn3QZBLRRym66BjC
	sWkfZbbWudhxrGQo9EiBXWZ3J3U27NvDEYqf6Lkpw0eMuYUrVPhFZfq6kmL0ufoHlYofxJJwkx4
	ocUz1Nou9dIaSNmi5pn9Iee8T6SFsBLkSgFgvKQXop0hQPYf4cL0NWHuP/G2morZC9e6my0ngZ6
	ipZvwizV5EUa7yGEhqJLIZS/lsyq7cM21ZPUb7OjktMAuaJJ1sJM8FgMs2SEEbUKFuiCbIeivGM
	LE4OF1rMxPiJdNc/GiawQ0K8lLgLNeNHvEmzqXr1LQO+yJ9T47f+rvyt7IICgUTjAWB9lHNBUfw
	2ilEKv0Um6jwAdTbL0DuJ8Jbgw5HhgVvI77AdOPhWyEa5J+SyTq/8FAVKxEAm5Dkwi98G+yBszq
	gSgJC9hllwJ2xa2Zz5znMrsY3MPTqjhoLmndSx2/9pmbgL9EsNaGxxmRo/vnuptom+hWZvVBnYC
	HxD9lza8DVOoHsEwjFiRtDGCslyJAPnWs9Dulfjns/ZiIRfpEpkoa1NE6gz3Ry73FPr+W2x/uFh
	byxPNw6ImfHMI/3TdUi/G7rQpQDJg/cDMP0fi3uel7O/rbRPETdF3jTcMH2Auz217wt4Z48saGN
	PaTTb4Oa2Mwn9hZ/g9ByprEVv1Nkypry9cTM21axKqwLa2sDa5w==
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr162815866b.18.1797949946414;
        Tue, 22 Dec 2026 06:32:26 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:26 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:20 +0100
Subject: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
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
Message-Id: <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=9129;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=aOGZsl7mpgTx0INMVdSJ4cjNLJTskTbjImT8Ah4NJ3k=;
 b=XsaWlLEt7LRkx8gz4iNrWVyBLk8+fSZpSOdTyIAyKK2hLoPI+wHiyuWFZlXVDonMFneb9Ti1F
 8Q2tFcMvZsUCTBqjnjn9TeHINm2z6zJHc3YUdmhSEZe0ynv2M3o2ZJO
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
and the display panel. It can support lots of functionality for various
kinds of 'display enhancements' and can be controlled via a one-wire
protocol (via the 'wakeup' GPIO) and via I2C for different
functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/bridge/Kconfig             |   8 +
 drivers/gpu/drm/bridge/Makefile            |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++++++++++++
 3 files changed, 236 insertions(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index 43f4e0cc9bd2..e970614e523f 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
 	  The PS8640 is a high-performance and low-power
 	  MIPI DSI to eDP converter
 
+config DRM_PIXELWORKS_PX8618
+	tristate "Pixelworks PX8618 DSI bridge"
+	depends on I2C
+	depends on OF
+	select DRM_KMS_HELPER
+	help
+	  Pixelworks PX8618 DSI bridge chip driver.
+
 config DRM_SAMSUNG_DSIM
 	tristate "Samsung MIPI DSIM bridge driver"
 	depends on COMMON_CLK
diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
index 15cc821d85b7..597c443da235 100644
--- a/drivers/gpu/drm/bridge/Makefile
+++ b/drivers/gpu/drm/bridge/Makefile
@@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
 obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
 obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
 obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
+obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
 obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
 obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
 obj-$(CONFIG_DRM_SII902X) += sii902x.o
diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
new file mode 100644
index 000000000000..eb0ca8941a83
--- /dev/null
+++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
@@ -0,0 +1,227 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
+ */
+
+#include <linux/cleanup.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/regulator/consumer.h>
+
+#include <drm/drm_atomic_state_helper.h>
+#include <drm/drm_bridge.h>
+
+struct px8618_bridge {
+	struct drm_bridge bridge;
+	struct device *dev;
+	struct gpio_desc *reset_gpio;
+	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
+	struct gpio_desc *ready_gpio;
+	struct regulator *vdd;
+	struct clk *xin_clk;
+	bool enabled;
+};
+
+static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
+{
+	return container_of(bridge, struct px8618_bridge, bridge);
+}
+
+static int px8618_bridge_attach(struct drm_bridge *bridge,
+				struct drm_encoder *encoder,
+				enum drm_bridge_attach_flags flags)
+{
+	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
+		return -EINVAL;
+
+	struct drm_bridge *next_bridge __free(drm_bridge_put) =
+		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
+
+	return drm_bridge_attach(encoder, next_bridge, bridge,
+				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+}
+
+/*
+ * Release resources taken by px8618_bridge_atomic_pre_enable().
+ *
+ * Invoked by px8618_bridge_atomic_post_disable() normally, or by devres after
+ * px8618_bridge_remove() in case this happens before atomic_post_disable.
+ */
+static void px8618_bridge_release_resources(void *data)
+{
+	struct px8618_bridge *px = data;
+	int ret;
+
+	px->enabled = false;
+
+	ret = gpiod_set_value_cansleep(px->reset_gpio, 1);
+	if (ret)
+		dev_err(px->dev, "Failed to assert reset GPIO: %d\n", ret);
+
+	clk_disable_unprepare(px->xin_clk);
+
+	ret = regulator_disable(px->vdd);
+	if (ret)
+		dev_err(px->dev, "Failed to disable regulator: %d\n", ret);
+}
+
+static void px8618_bridge_atomic_pre_enable(struct drm_bridge *bridge,
+					    struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int ready_asserted;
+	int ret;
+	int idx;
+
+	if (!drm_bridge_enter(bridge, &idx))
+		return;
+
+	ret = regulator_enable(px->vdd);
+	if (ret) {
+		dev_err(px->dev, "Failed to enable regulator: %d\n", ret);
+		goto err_exit;
+	}
+
+	ret = clk_prepare_enable(px->xin_clk);
+	if (ret) {
+		dev_err(px->dev, "Failed to enable xin clk: %d\n", ret);
+		goto err_disable_reg;
+	}
+
+	fsleep(3000);
+
+	ret = gpiod_direction_output(px->reset_gpio, 0);
+	if (ret) {
+		dev_err(px->dev, "Failed to de-assert reset GPIO: %d\n", ret);
+		goto err_disable_clk;
+	}
+
+	ret = readx_poll_timeout(gpiod_get_value_cansleep,
+				 px->ready_gpio, ready_asserted,
+				 ready_asserted != 0, 500, 20000);
+	if (ready_asserted < 0) {
+		dev_err(px->dev, "Failed to check for ready_gpio assertion: %d\n", ready_asserted);
+		goto err_assert_reset;
+	}
+	if (ret) {
+		dev_err(px->dev, "Waiting for ready_gpio assertion failed: %d\n", ret);
+		goto err_assert_reset;
+	}
+
+	px->enabled = true;
+
+	ret = devm_add_action_or_reset(px->dev, px8618_bridge_release_resources, px);
+	if (ret)
+		dev_err(px->dev, "Failed to register release action: %d\n", ret);
+
+	drm_bridge_exit(idx);
+	return;
+
+err_assert_reset:
+	gpiod_set_value_cansleep(px->reset_gpio, 1);
+err_disable_clk:
+	clk_disable_unprepare(px->xin_clk);
+err_disable_reg:
+	regulator_disable(px->vdd);
+err_exit:
+	drm_bridge_exit(idx);
+}
+
+static void px8618_bridge_atomic_post_disable(struct drm_bridge *bridge,
+					      struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int idx;
+
+	if (!drm_bridge_enter(bridge, &idx))
+		return;
+
+	if (px->enabled)
+		devm_release_action(px->dev, px8618_bridge_release_resources, px);
+
+	drm_bridge_exit(idx);
+}
+
+static const struct drm_bridge_funcs px8618_bridge_funcs = {
+	.attach = px8618_bridge_attach,
+	.atomic_pre_enable = px8618_bridge_atomic_pre_enable,
+	.atomic_post_disable = px8618_bridge_atomic_post_disable,
+	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
+	.atomic_create_state = drm_atomic_helper_bridge_create_state,
+};
+
+static int px8618_bridge_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct px8618_bridge *px;
+
+	px = devm_drm_bridge_alloc(dev, struct px8618_bridge, bridge, &px8618_bridge_funcs);
+	if (IS_ERR(px))
+		return PTR_ERR(px);
+
+	px->dev = dev;
+	i2c_set_clientdata(client, px);
+
+	px->xin_clk = devm_clk_get(dev, NULL);
+	if (IS_ERR(px->xin_clk))
+		return dev_err_probe(dev, PTR_ERR(px->xin_clk), "Failed to get xin clock\n");
+
+	/* Don't disturb the reset, keep the continuous splash from the bootloader intact. */
+	px->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
+	if (IS_ERR(px->reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->reset_gpio), "Failed to get reset GPIO\n");
+
+	px->wakeup_gpio = devm_gpiod_get(dev, "wakeup", GPIOD_OUT_LOW);
+	if (IS_ERR(px->wakeup_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->wakeup_gpio), "Failed to get wakeup GPIO\n");
+
+	px->ready_gpio = devm_gpiod_get(dev, "ready", GPIOD_IN);
+	if (IS_ERR(px->ready_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->ready_gpio), "Failed to get ready GPIO\n");
+
+	px->vdd = devm_regulator_get(dev, "vdd");
+	if (IS_ERR(px->vdd))
+		return dev_err_probe(dev, PTR_ERR(px->vdd), "Failed to get vdd regulator\n");
+
+	px->bridge.of_node = dev->of_node;
+	px->bridge.pre_enable_prev_first = true;
+
+	return devm_drm_bridge_add(dev, &px->bridge);
+}
+
+static void px8618_bridge_remove(struct i2c_client *client)
+{
+	struct px8618_bridge *px = i2c_get_clientdata(client);
+
+	drm_bridge_unplug(&px->bridge);
+}
+
+static const struct of_device_id px8618_bridge_of_ids[] = {
+	{ .compatible = "pixelworks,px8618" },
+	{ /* sentinel */ }
+};
+
+MODULE_DEVICE_TABLE(of, px8618_bridge_of_ids);
+
+static struct i2c_driver px8618_bridge_driver = {
+	.driver = {
+		.name = "pixelworks-px8618",
+		.of_match_table = px8618_bridge_of_ids,
+	},
+	.probe = px8618_bridge_probe,
+	.remove = px8618_bridge_remove,
+};
+module_i2c_driver(px8618_bridge_driver);
+
+MODULE_AUTHOR("Luca Weiss <luca.weiss@fairphone.com>");
+MODULE_DESCRIPTION("Pixelworks PX8618 bridge driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

