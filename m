Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142915;
	b=aquLlTnU9HZDY5z3NuO3JJlCcJlET3lflDFbWsSYl+AWjlN6xr15FaehEpJtg8MWLYCj
	 DBZrmiGxPW1niZxSEEHF1nXB0x7xjKuDvxdxsA+qq2o7/RXD5HTrZDWFHCiu5uhucllAU
	 ilWv3258tB1aDvZUVF3BkmybOB6V2Z7Eza7g4pXx9iK/pEqiQTIT3tefKySVSBSJTo0nw
	 22t7bIXlP31ZywIz5N4eKrNE38gS6G2JJytAyrvZ+CzLy8PVQdUgvr5hzhwWB1VRCxTTk
	 5JIZOEiOUabWMzwFEJoBd8jmjLlb35Ds59uB4u1ExLi/jILZ2K1YPwMfX+NWsV2n+yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142915;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ux/J8n0WPCps6ZrXLFAA99m6P3p08DhDqUELiC2yA9E=;
	b=A08U6iLj/Ecoxp6KzfNy3MmGoVoxFirD5blIoMnDxsQndVY+6XRFYhndphksET65xZh6
	 4Aok7glfNX/LHgQfmibtkfCWjmtBa8RXqRRlXW+fPBS1RFlZVvyrIti93hmtEhADOkfn1
	 j3C7nMxt9WBhvpDxioEX9eGqgHjMTKdK/6TU1q80BwMKhInBq5pEgBjoC8+0CApA1Lc3J
	 9QJe9s+iJS/v4XvgazZKci0602lM/B3hJBJYu8845TWuQ3pR65TRbORNTjJs9cHOEODxK
	 IX4cn+4UfREK7Yq6R+/FduvQf8ypzGwxJpNSfIfscTZSrf9VIIZfURv+XB5c4UcEBnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUApr8yd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C0F606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUApr8yd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142915;
	b=jYhxdfBR4+woJQH1IR+JN6QlEvZIuOUqr77PA0Yhlm9abqM0pgHQKnqYlXTntzA4bF4Q
	 at23RtY10HeL1aLstGpbPMaDhySDiz5B3zSsmjDYHpFSGpf4poIwtRr5z2Tnme4wpjkCf
	 rMdSgWHPHeh2OW+9kOqDSlnxI5/+kWO4RAMWkb13HDqAfIK0KDrmONCothBwYFP1l+KRK
	 5OM54yRmpB/UmNCeD1e+PDleNSuyV6iURv9WdjC+dAZjEZ3zW2M5jsY9VO8HxQLoiyiPW
	 gtoZ+5YI9+wP0j8Ye54KISZ0S0X0GVic4NSBfSE46zpcAk1V4e3CmMa0I8mZIu8pglw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142915;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ux/J8n0WPCps6ZrXLFAA99m6P3p08DhDqUELiC2yA9E=;
	b=k7DeF/73g1Z20HpqGHk0C+FkAcSlaRnDGsiw/YraGpiqooefHnnXsgvds6sZ1qR+cVct
	 v42lbtL8da7Tsl2P/Qtd9aYJ/Kswyp2d+b48OCL9uCJat2Xyx6zhwInfNKSoX6gxg+uNd
	 P8J4zd/vl+AUVCApSwyMo9lpaYtMWRkgb7M6FlPZuITPBfZXt00sA4GEwiRzxi1L9KeOs
	 C/95Ty5jQnkRnU+Ceo71fgPTd2jciVfsLtxq+Iaq2/ruFVq6CrDUN/B8VydM+dR5b0EE6
	 qfGgMhggKkMZduyJSHcKLCItoeTLrnKLFuWEpz+NK+rntoR2Hgpx1LvSTnkL5GDujGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47A9E1F00898;
	Tue,  1 Dec 2026 16:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142915;
	bh=ux/J8n0WPCps6ZrXLFAA99m6P3p08DhDqUELiC2yA9E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YUApr8ydiFaXqDjXUKgVbD0+ZjYQDBq6h3KilRsA+pT5nmAuZzc88IHogyWcrVa+S
	 ffVbH9KePnRielvM8OhBIXWxC1d3xzAEHQ+PfaGCfvxz2jfsG9X9WcSxqwA3J8cTib
	 Ul19eVZ98Dzb/SdyzCGajl6+KrSFvpnJkqHE+idhl0zwHRYlSa7ZYEKi1rnEG7uE76
	 2Vfp6kjDHobTmjwiXKBHJ3E8xf1WfXXW71cBFRks+blaXcYjV+MWxeaO/cbgRgCQsq
	 5fEjEvn25a+SHb5M17MwptX7N10ea20w83qjHafERhAEARqs+OhFhMhmsMmy7ugdRl
	 n48TcA4suw1fg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2B8A4EEBB;
	Tue,  1 Dec 2026 16:35:05 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 17:34:42 +0100
Subject: [PATCH v2 2/4] drm/bridge: synopsys: dw-hdmi-qp: Attach the next
 bridge in the chain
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
Message-Id: <20261201-dw-hdmi-qp-bridge_attach-v2-2-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142904; l=3093;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=RzNpzFC3wbUjbtHoUt3kGCImkWWiBwsbRwwkKWLFfkg=;
 b=oRsuTim+OU/qClgquu164CQ4ACGPtGgIsghfs8czQHhm/YSqUN8KWsitEYVnM/JnogUydjuB5
 7LTT0LBaQkkD+u5yTLD9XF5wO7ZLYleNxRk9SeOPC4FxOE1SWx84FOA
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com
Content-Transfer-Encoding: 7bit

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Implement the drm_bridge_funcs attach function so dw-hdmi-qp will attach
to the next bridge in the chain. This will allow the properties on the
next bridge be used. In the case of hdmi-connector this will make
properties like ddc-i2c-bus and hpd-gpios can override the on-chip
functions in dw-hdmi-qp.

Select DRM_DISPLAY_CONNECTOR to ensure the functionality is present.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 drivers/gpu/drm/bridge/synopsys/Kconfig      |  1 +
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 30 ++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/Kconfig b/drivers/gpu/drm/bridge/synopsys/Kconfig
index a46df7583bcf9..16360325c50fb 100644
--- a/drivers/gpu/drm/bridge/synopsys/Kconfig
+++ b/drivers/gpu/drm/bridge/synopsys/Kconfig
@@ -55,6 +55,7 @@ config DRM_DW_HDMI_CEC
 
 config DRM_DW_HDMI_QP
 	tristate
+	select DRM_DISPLAY_CONNECTOR
 	select DRM_DISPLAY_HDMI_HELPER
 	select DRM_DISPLAY_HDMI_STATE_HELPER
 	select DRM_DISPLAY_HELPER
diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index eed249aca1e23..200229e5d9afc 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -16,6 +16,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of.h>
+#include <linux/of_graph.h>
 
 #include <drm/bridge/dw_hdmi_qp.h>
 #include <drm/display/drm_hdmi_helper.h>
@@ -39,6 +40,9 @@
 #define DDC_CI_ADDR		0x37
 #define DDC_SEGMENT_ADDR	0x30
 
+/* OF graph port carrying the output towards the HDMI connector */
+#define DW_HDMI_QP_OUTPUT_PORT	1
+
 struct dw_hdmi_qp_i2c {
 	struct i2c_adapter	adap;
 
@@ -1024,7 +1028,33 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
 		hdmi->phy.ops->disable_hpd(hdmi, hdmi->phy.data);
 }
 
+static int dw_hdmi_qp_bridge_attach(struct drm_bridge *bridge,
+				    struct drm_encoder *encoder,
+				    enum drm_bridge_attach_flags flags)
+{
+	struct dw_hdmi_qp *hdmi = bridge->driver_private;
+	struct device_node *remote __free(device_node) =
+		of_graph_get_remote_node(hdmi->dev->of_node,
+					 DW_HDMI_QP_OUTPUT_PORT, -1);
+
+	/*
+	 * The HDMI connector node is optional. When present, chain its bridge
+	 * so that properties such as ddc-i2c-bus, hpd-gpios and supplies are
+	 * honoured by the DRM bridge connector.
+	 */
+	if (!remote)
+		return 0;
+
+	struct drm_bridge *next_bridge __free(drm_bridge_put) =
+		of_drm_find_and_get_bridge(remote);
+	if (!next_bridge)
+		return -EPROBE_DEFER;
+
+	return drm_bridge_attach(encoder, next_bridge, bridge, flags);
+}
+
 static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
+	.attach = dw_hdmi_qp_bridge_attach,
 	.atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
 	.atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,

-- 
2.56.1


