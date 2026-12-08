Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796702137;
	b=qrt1HSu9bWZeCKQRchXXk8fsMTahLMOLKBKJvCIo8NgrwQmbm6fAYBA4YkdYxWaPhMYE
	 z5maWT3QhIOHCeIjcZ6tgzJHo8Ff8cHmuE9DrdS0iwdhxydUcIjrsTle2Xu5l9kUpU2UG
	 6KmXvTpx49oBChU1cWDM6YhyL4m2JM6J+ltGXGXuVyOcWLJtma5ZI/dbEDFHQurfvSVs4
	 jdB3hpEoDePWlkRIQtv3xdsmVrMV5NtYtL2BJg21euNy83yawEWmBH4l7bG9aRejEEpja
	 QRYyztfrzFpBlcShoqOeLuRBaeXq8llntSwr56YI/AHGACHXvkbaNaqZ6lmnw+B6ULA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702137;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GrfCTEnpbe2HVaSSVZt3Eu+vFqPjopI1oDmaquw1l1c=;
	b=b9x4A97/cM4ovNwvJv6FZ+rPFxaeNjxpDOVVPgXJqINrDzh3GB6yPQDf/uzHQLb/4FHr
	 fUI6Pz42GwTV7qLvIOIHFR1Exs4vG7cU0gpRQB9c5yOYmT2sXDSgoXdcfQ8a4PcZYkCpG
	 /jJMlJphlyERqrmoYoyrSf5iCpmEy5sF8EsujjHzO5BX4+FUJcKLtoQnWai/3gd//Z2tu
	 zI7fKf9a4HJShdEAxZmkpYT5R7aN43R01CG3auVhGP7/KXkee8YhmAGwJpoWnUkxx3qPd
	 XWd170k24emjkjDfGB2iFjhUVnhfypMYwHjB3pjE0WkYbnF6+TwU55ATwBy9gd81uKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENVemDvS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED89A606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 03:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENVemDvS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796702136;
	b=gQmMb6vsVzgkT3a5QEK24NQehPNAGsc0Ri22jEKyU2iO0B/DZ6y1wFepvKWhISWOmOOZ
	 gMnxZcm/brjwC8PLuWC3aPlFAPkCLUU7DUmV/2p7qxeURwssHpHeTKrF1RdTMYHHn8bN7
	 NvaRDw8W/TFtnrTKG+p69tAjtR5EVYeCdR5+uhdgRWechlE0FtU1FxFB0Pb4ffntKxyMK
	 3195Ifg7wNFZTJJBHC+wgNXvAeMNn/34xAmQ3JUur5NhYtojcSTaHIaFvfq2GDwF8QuVL
	 bUf0WRQZvGHJMw6mhnBH2yrjb8b3LTk1kAKfJ6dsPa2+HNhBrQgNX4VFn+xKhqAoVaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796702136;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GrfCTEnpbe2HVaSSVZt3Eu+vFqPjopI1oDmaquw1l1c=;
	b=PuNiY61wHSQQa1CggZVqDuzIi1R2mtv9Fz/I697aDr2+uHzQJ/CJse4xgXyEcq5ZGPjp
	 mfmWZAp8OHzT+wRdUUayk7YPMvFeFTxHVxN4Ghc/iVOK6OTkw3IO7cTBwcy25vi4aJ4Lq
	 u91H1GrsPPM+zeOjifDh0ff9GQIknxrp31870HUH9p1wol4z06AxJ1yDIJyyd3gr1jeV6
	 BOI1PbYLe193TvuNpCHJkxi6BrzByT407aItkwVgichbFSUurvLlevM3VxZsxcfYZQC1t
	 fvYHWx5CzE2WNrE7812LLtm6VaDPc5WA/04wqk+oE4dShYO+YB8lpWEL+h++puDRK+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 140351F00A04;
	Tue,  8 Dec 2026 03:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702136;
	bh=GrfCTEnpbe2HVaSSVZt3Eu+vFqPjopI1oDmaquw1l1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ENVemDvSrnOhOQD5bdjVZE8NLipUq4peYcf+KZnZCwxb3UyOW7Zm5fhI7ZjlmM86c
	 uLRSgBIgw4+3BBnvHr4NEeg5hQ4k6ZwPjlYJ6FveT9B96so4tdNlpui82xjXzs6VyI
	 13lQP1gfFBwoO9C11uJwEl/msJOK+9PNxKkpGGbxibSoxIJtMKUNBYOOWqMojYS7rU
	 o/afSVUHEhLCtoFL0kQ9SPY2l3ws8dmpTXEQ8SPQAuVUwysi7jQkynP/M8PcKM0g0H
	 0E/6RpBWMosP8+aHdMfKUu6I13RZdfSpunkV37htirm+ILwcQLWFarScGi9n4Jc5uw
	 FAgiEZTg84X8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 968BC51117;
	Tue,  8 Dec 2026 03:55:35 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay <devnull+thesnowfield.sakurapi.org@kernel.org>
Date: Tue, 08 Dec 2026 11:55:33 +0800
Subject: [PATCH v2 2/3] drm/rockchip: vop: Add support for RK3308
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
Message-Id: <20261208-b4-rk3308-vop-v2-2-7697e1ae05c0@sakurapi.org>
References: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
In-Reply-To: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>, 
 Yuanpai Zhang <ssp97@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796702133; l=2717;
 i=thesnowfield@sakurapi.org; s=20261208; h=from:subject:message-id;
 bh=nk/YJgDGlZkriVUXU7jSX0QmOgCrI9XWNULxHsNqAns=;
 b=zdlRtPqYAZ4c60D/sVy7Mrmls94Cv0ebjqDtBYADj51Im9KE2OLdavWKCbIlqXIiju+WJOfKi
 g2W6pxf08C9CM3H1o7jmcoPVHHKjp1Fv8oi3kLnbDm79PYc615lI4V4
X-Developer-Key: i=thesnowfield@sakurapi.org; a=ed25519;
 pk=Dqfco+7n8ei1aHjpgdKFE7199peEjAWgpdn1VbeKKCI=
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/20261208
 with auth_id=1787
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Reply-To: thesnowfield@sakurapi.org
Content-Transfer-Encoding: 7bit

From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Add VOP support for the Rockchip RK3308 SoC:
- Internal RGB LCDC output interface.
- WIN0 (primary, with scaling) and WIN1 (cursor) planes.
- Max output resolution of 1920x1080.

Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
---
 drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
index 72301e0a3..38fb863be 100644
--- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
+++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
@@ -1234,6 +1234,44 @@ static const struct vop_data rk3506_vop = {
 	.max_output = { 1280, 1280 },
 };
 
+static const struct vop_output rk3308_output = {
+	.rgb_en = VOP_REG(PX30_DSP_CTRL0, 0x1, 0),
+	.rgb_dclk_pol = VOP_REG(PX30_DSP_CTRL0, 0x1, 1),
+	.rgb_pin_pol = VOP_REG(PX30_DSP_CTRL0, 0x7, 2),
+};
+
+static const struct vop_common rk3308_common = {
+	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
+	.cfg_done = VOP_REG_SYNC(PX30_REG_CFG_DONE, 0x1, 0),
+	.dsp_blank = VOP_REG(PX30_DSP_CTRL2, 0x1, 14),
+	.dither_down_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 8),
+	.dither_down_sel = VOP_REG(PX30_DSP_CTRL2, 0x1, 7),
+	.dither_down_mode = VOP_REG(PX30_DSP_CTRL2, 0x1, 6),
+	.dither_up = VOP_REG(PX30_DSP_CTRL2, 0x1, 2),
+	.dsp_lut_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 5),
+	.gate_en = VOP_REG(PX30_SYS_CTRL2, 0x1, 0),
+	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
+};
+
+static const struct vop_win_data rk3308_vop_win_data[] = {
+	{ .base = 0x00, .phy = &px30_win0_data,
+	  .type = DRM_PLANE_TYPE_PRIMARY },
+	{ .base = 0x00, .phy = &px30_win1_data,
+	  .type = DRM_PLANE_TYPE_CURSOR },
+};
+
+static const struct vop_data rk3308_vop = {
+	.version = VOP_VERSION(2, 7),
+	.feature = VOP_FEATURE_INTERNAL_RGB,
+	.intr = &px30_intr,
+	.common = &rk3308_common,
+	.modeset = &px30_modeset,
+	.output = &rk3308_output,
+	.win = rk3308_vop_win_data,
+	.win_size = ARRAY_SIZE(rk3308_vop_win_data),
+	.max_output = { 1920, 1080 },
+};
+
 static const struct vop_common rv1126_common = {
 	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
 	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
@@ -1302,6 +1340,8 @@ static const struct of_device_id vop_driver_dt_match[] = {
 	  .data = &rk3188_vop },
 	{ .compatible = "rockchip,rk3288-vop",
 	  .data = &rk3288_vop },
+	{ .compatible = "rockchip,rk3308-vop",
+	  .data = &rk3308_vop },
 	{ .compatible = "rockchip,rk3368-vop",
 	  .data = &rk3368_vop },
 	{ .compatible = "rockchip,rk3366-vop",

-- 
2.20.1


