Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483658;
	b=uJEjbxzV+W7rV1shc9SsqHjt325LGAuluXnVdcn5XS0sKcJ4LyvDAAo+iq/a+0juUQTQ
	 rNtNrnYajQZQiivJHLatLyMmfoSMR8Ox/LpX9+H9vozNcxYQL+LUIzuovbM47WUufXBmd
	 iYMZqxtMSD84sPkwjqL99rz/MMTSgg8Cpjw0DSe3FpADaKdp2kbCHuxBWw7Hw/tB2kCs3
	 etbjUjVC40bRegmqK6huiB9EftjHzzSX/isQ3mqLSoiy5onFm56HhN6ZJJ0vN2M0vuN5r
	 PKzVRgvweI8WOGezlks6ItjnWqzr/fU9fKYjCBFTaIEfSrhqAy0193zkme6UU0x/ufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483658;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aVSNQdrxtS2jW2YhhjJvzRWn0V/xxMe0oPkZY/MK7jY=;
	b=tEhUaQbpoNuJqRwRff/0U0mNY17r9vsRgFd5ERB+ezvMiYCh93O3Q83nZhAMvdtri/bt
	 /uUTEbzWBB7XAmuXXNWas1lNcMAYAvd65CucN99KELoJQ6yAObg/YEbFAZKWm8nEN3St/
	 OCezsWVTXdNRLbTtucnGjlavTWvxbLVgy/w4/GcpEeMaQHTQGAQYbXaI855gCthUQ8fFr
	 FhsVGYEPDaO0y3JZeOIPlWzWZ8jCd/On0v3ARCW4W5hZs8JxC+VqSQK4ZSNkMYVV9GQbw
	 Z19EqL+DzAlcOdXT4Swdr76Q4+kfL5Hy5aPuFGqFHa9fPehSNnjjM+C+CcH7CPJZ3Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mieulab.com;
	spf=pass smtp.mailfrom=mieulab.com;
	dkim=pass header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=5qcIckXR;
	arc=none smtp.remote-ip=95.215.58.155
Received: from mta1.migadu.com (out-155.mta1.migadu.com [95.215.58.155])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB09A606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB09A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mieulab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mieulab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=5qcIckXR
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=N0DGySnYNDnEOmBEo76/eV5OdgTSo3ycUz4bLXVSMz0=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483655; v=1; x=1797088455;
 b=5qcIckXRLbdyIct2R3N5Bucm8MomZhE3v2sF0GRfvtEhqLaM42NSGuFcAW6IB9ZDMnxh6V7j
 pu5UGRk9YvXh0sj90BQEpZ+CoALdIX8Qw2eEuv1GO2SWE68EkuRCFyIdsQn7YiYc5FwbJ6lsKNa
 T/nXKv2XZPGU5vCT/Jl8+Y7rZMaN8CaEjabWDKdYMR21+JnH7SG+zGZJMz8oQajWcvMW2cNV4wZ
 ycvcDxWT7O4BSfz9Hp/x5rCx69e2tCaZtlJWJn2WBHc6hNjgp63qnueABY10ITUZUGXcV306Vdg
 3JUKvK290gYouBjG13htqMVbnEfpKgEdfXBECR6glPGHg==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d8a004c7f01438f5;
	Sat, 05 Dec 2026 15:14:15 +0000
X-Mizu-Trace-ID: d8a004c7f01438f5
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: [RFC PATCH v2 3/3] drm/meson: support direct HDMI register access on GXLX2
Date: Sun,  6 Dec 2026 00:13:17 +0900
Message-ID: <20261205151317.4017910-4-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205151317.4017910-1-zinan@mieulab.com>
References: <20261205151317.4017910-1-zinan@mieulab.com>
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

The indirect GX accessors return an invalid DesignWare controller ID on
GXLX2 and prevent HDMI component binding. Select the direct G12A TOP and
controller accessors for GXLX2 and skip the indirect APB3 control writes
on controllers with that register layout. Select the GXLX2 legacy PHY
data for device trees that omit the PHY phandle.

Assisted-by: Codex:gpt-5.6-sol
Assisted-by: Codex:gpt-6
Signed-off-by: Zinan Zhou <zinan@mieulab.com>
---
 drivers/gpu/drm/meson/meson_drv.c     |    1 +
 drivers/gpu/drm/meson/meson_dw_hdmi.c |   19 ++++++++++++++++---
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 5343323f404a19e063f96b25f01980483b235482..06693856d45401b2ed234564db6e9833865805d4 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -477,6 +477,7 @@ static void meson_drv_shutdown(struct platform_device *pdev)
 static const struct of_device_id components_dev_match[] = {
 	{ .compatible = "amlogic,meson-gxbb-dw-hdmi" },
 	{ .compatible = "amlogic,meson-gxl-dw-hdmi" },
+	{ .compatible = "amlogic,meson-gxlx2-dw-hdmi" },
 	{ .compatible = "amlogic,meson-gxm-dw-hdmi" },
 	{ .compatible = "amlogic,meson-g12a-dw-hdmi" },
 	{}
diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meson/meson_dw_hdmi.c
index b54c85c21882e22698033b24a40c47f2718e17b5..0f43c1e2813d77dae5bc3c0a4d3c3328fc98bb95 100644
--- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
+++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
@@ -126,6 +126,7 @@ struct meson_dw_hdmi_data {
 				    unsigned int addr);
 	void		(*dwc_write)(struct meson_dw_hdmi *dw_hdmi,
 				     unsigned int addr, unsigned int data);
+	bool uses_direct_regs;
 	enum meson_hdmi_phy_soc phy_soc;	/* legacy PHY only */
 };
 
@@ -507,12 +508,21 @@ static const struct meson_dw_hdmi_data meson_dw_hdmi_g12a_data = {
 	.top_write = dw_hdmi_g12a_top_write,
 	.dwc_read = dw_hdmi_g12a_dwc_read,
 	.dwc_write = dw_hdmi_g12a_dwc_write,
+	.uses_direct_regs = true,
 	.phy_soc = MESON_HDMI_PHY_G12A,
 };
 
+static const struct meson_dw_hdmi_data meson_dw_hdmi_gxlx2_data = {
+	.top_read = dw_hdmi_g12a_top_read,
+	.top_write = dw_hdmi_g12a_top_write,
+	.dwc_read = dw_hdmi_g12a_dwc_read,
+	.dwc_write = dw_hdmi_g12a_dwc_write,
+	.uses_direct_regs = true,
+	.phy_soc = MESON_HDMI_PHY_GXLX2,
+};
+
 static int meson_dw_hdmi_init(struct meson_dw_hdmi *meson_dw_hdmi)
 {
-	struct meson_drm *priv = meson_dw_hdmi->priv;
 	int ret;
 
 	/* Reset HDMITX APB & TX & PHY */
@@ -520,8 +530,8 @@ static int meson_dw_hdmi_init(struct meson_dw_hdmi *meson_dw_hdmi)
 	reset_control_reset(meson_dw_hdmi->hdmitx_ctrl);
 	reset_control_reset(meson_dw_hdmi->hdmitx_phy);
 
-	/* Enable APB3 fail on error */
-	if (!meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
+	/* The APB3 control registers exist only on the indirect interface. */
+	if (!meson_dw_hdmi->data->uses_direct_regs) {
 		writel_bits_relaxed(BIT(15), BIT(15),
 				    meson_dw_hdmi->hdmitx + HDMITX_TOP_CTRL_REG);
 		writel_bits_relaxed(BIT(15), BIT(15),
@@ -699,6 +709,7 @@ static int meson_dw_hdmi_bind(struct device *dev, struct device *master,
 	dw_plat_data->output_port = 1;
 
 	if (dw_hdmi_is_compatible(meson_dw_hdmi, "amlogic,meson-gxl-dw-hdmi") ||
+	    dw_hdmi_is_compatible(meson_dw_hdmi, "amlogic,meson-gxlx2-dw-hdmi") ||
 	    dw_hdmi_is_compatible(meson_dw_hdmi, "amlogic,meson-gxm-dw-hdmi") ||
 	    dw_hdmi_is_compatible(meson_dw_hdmi, "amlogic,meson-g12a-dw-hdmi"))
 		dw_plat_data->use_drm_infoframe = true;
@@ -823,6 +834,8 @@ static const struct of_device_id meson_dw_hdmi_of_table[] = {
 	  .data = &meson_dw_hdmi_gxbb_data },
 	{ .compatible = "amlogic,meson-gxl-dw-hdmi",
 	  .data = &meson_dw_hdmi_gxl_data },
+	{ .compatible = "amlogic,meson-gxlx2-dw-hdmi",
+	  .data = &meson_dw_hdmi_gxlx2_data },
 	{ .compatible = "amlogic,meson-gxm-dw-hdmi",
 	  .data = &meson_dw_hdmi_gxl_data },
 	{ .compatible = "amlogic,meson-g12a-dw-hdmi",

