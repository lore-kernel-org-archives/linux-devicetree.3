Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031351;
	b=QED1s9oxtWIqFIvknW0NmKfChdyT5c5XcXR7In36g8BIOcL5neEdlFsOM/HNVWlyX47b
	 fKMcwu2c0jroKN3IXnseSQNChnhp1sm3Z/oBFHDkIRfqjY0bIyM7tA+GPzXmJlcoAeqHt
	 pGMXXT8M7vWDrIk+DcdFbG96dDeXeNVuxcGfl23l/CA3UZ5VazgbyqjxzgoZ41Vc9TFpH
	 yPO0VlaxxiKsCVRPHgP58fprrmSBfQxYF73ZBGMzmGFvizSjsxJn0i8RUTNt6JET4RCrL
	 tlQdk9fNPzUTfafuPKXyFL0ohGKS/T2ARAtxtvtOhdBkY8wfn60orVCqZ/kRIFyEuGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031351;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8gYx+SD5bjSQyEYnuYjmb3iXFEMbNgR6FQ/8nvzNCd4=;
	b=n0zAcSLjmF2kBV9g+3XNG8t9yd06nhgl10TOiaak5M3L2da4mSHIJVuIQ9AJtrOEpmil
	 zXCvv79kJAdTpqyNxKitiAX9kMY6hX66vioHGJ+ggvh6z2feQEoyfoNa5XjeYBjQs9MlU
	 KShtDQ7DCRBy2qK72OCsqx2XcY25OcZOnFq1OaRcQjISJsgMCAxkjw2D7ENg4Qykrv0fU
	 W2sY8PFrvsXtiuAKTQJ1IKKBNSYLUpRRNgvx9qoQR7dWnnyEML+TqluET3TiPoGQNxFvO
	 8h9I0pL3dDfHGBx/k55dCHzLJp5847pKFGKZKNPS0fK+ZnnRW6ynLUJUMhfjjSPq0XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38A5606A33B
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38A5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso690286f8f.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:09:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031349; x=1798636149;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gYx+SD5bjSQyEYnuYjmb3iXFEMbNgR6FQ/8nvzNCd4=;
        b=0AEa31hfL4Kuz7ihWQzaobyihEGomT+eyx0wpajLeXY4bgNzh/ZNgoBIUnof8ZKHVC
         x/X6NsRPuaH4zE3Zp5xuUbxp0avnfZjQPOhRMWurork0B6oWZvy2S7Ke1IPmfz5uqOex
         UXdsUjsJouZ0+IUFgUcnWyqPJKnpe5NY4UAGkh4OrRJYD74mh8Svuu7WXJ8tntOYbJ26
         hz64KSx9mSkQAzLn4k4V9sE9VsN5imZJNyOjgy7Q+EopcNj/zN64JoCHIw0+mFyFFBM4
         NeRl0RG7ejwZX5YaUOQIi9inPnyDQo0fyZTjxKDzIGG+jF/HPhAe4Z/KdY4Pmw8vhpah
         LEyQ==
X-Forwarded-Encrypted: i=1; AL+hErGOXowgX5MYGF6WesrxEetGiSKmMCjVSOw+wCoq8OQ6t1LKxjTsY/K0NO+otTlONGGEU5fEoHtroP9a@vger.kernel.org
X-Gm-Message-State: AB4q+uEVg+zn8yLMKrMilHHhRv+82gxF+7T0ASOwuIlO2/Wbh3gdomFt
	5utxjnCMcwOvHdfjpmwjIBwa+bLRKQmJ100+CTZFcBvSIaSMKlIhqSHG
X-Gm-Gg: AZFdTZezkt74KefoqIsklaoOQ4u1+mtsCIF05X65nmX/rI9Svm85qKNNaIPxdikWnWe
	s6V2aaIUMSJYH/FYcmtjsOF/IW2OjaP2HDgTREU58X16bJiOR0m73RXgdCP9qzZdNoUnCbpLClx
	zy2OpaMPZT5vhE0oSXPb152FvUIc5O+hyR0WDM5cy/kY7Y1MJV2UIVO2dX7FTGAggCm29OriRrY
	4LodAGhup1h7Fm6W0OE+X5Lkfezwip46Vk+QOBw8VqAKwcr6pZoOqz5NMuIqGKNbyOCfVboxATd
	lydEKaFsxzQT+2QhEUe7pcGaen9kH32c0DlKBPg8hSFe8qE3a3aIZS4n2pyYlrmjW/gMwf3y9uc
	zc6Zngl1X2mJ4Ci07imLKV/YwevWYVQIxvgqi3JOwyodxE64sUwmflAuHv8ji07qS8XFHFgZwoG
	0dJUCquMd4ECA/gA+aERluJd2vvcwRhhU3VSdWIvkpFgEwsIOY/NZq3BR390TCQUua165xdcFwy
	Va/PM3VeKQj7Qd7wQZU98mpx0j6np4QBEy+0kp6wMFLm6RwxnNAsfhH5OPeC/0wBC8GfebUw5jp
	15WIlbajLbI/1gCxsxbMZldnJ8iILFpTI9iUJy8q1G9cy1obiGjMl6RiX0vtOr6SyHPAS8ZNqAg
	Osbu+yeBIf83rumEoIspfa7rTU5FuMhr+9kgFvbc3Uiypsg==
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4effe8b8d6bmr10845405f8f.37.1798031349203;
        Wed, 23 Dec 2026 05:09:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm6149463f8f.43.2026.12.23.05.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:09:08 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT 4/7] drm/meson: vclk: convert to CCF
Date: Wed, 23 Dec 2026 13:09:06 +0000
Message-ID: <20261223130906.1093578-1-tanure@linux.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-aml-drm-to-ccf-v1-4-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr> <20261222-aml-drm-to-ccf-v1-4-da0a6effd5ab@aliel.fr>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ronald,

On 22/12/26 23:29, Ronald Claveau wrote:
> -	regmap_update_bits(priv->hhi, HHI_GCLK_MPEG2, BIT(25), BIT(25));
> +
> +	if (priv->venc.vsync_clk_enabled)
> +		return 0;
> +
> +	ret = clk_prepare_enable(priv->clks[MESON_CLK_VPU_INTR].clk);

I tested the series on a Khadas VIM3 (G12B) with CCF v4, Jian's
meson_refactor_n v4 and Martin's DTD patch, on a4b9f7723cd9.

The board hangs or panics at random during boot:

  BUG: scheduling while atomic: swapper/3/0/0x00000104
  Call trace:
   __schedule_bug+0x58/0x80
   __schedule+0xa8c/0xfd8
   schedule+0x3c/0xf0
   schedule_preempt_disabled+0x2c/0x50
   __mutex_lock.constprop.0+0x498/0xd90
   mutex_lock+0x50/0x70
   clk_prepare_lock+0x44/0xa8
   clk_unprepare+0x30/0x58
   meson_venc_disable_vsync+0x48/0x78
   meson_crtc_disable_vblank+0x30/0x50
   drm_vblank_disable_and_save+0xc4/0x128
   vblank_disable_fn+0x74/0xb0
   call_timer_fn+0x38/0x228
   ...
  Kernel panic - not syncing: stack-protector: Kernel stack is corrupted in: __schedule+0xf94/0xfd8

The vblank hooks run in atomic context: vblank_disable_fn() is a timer,
and enable_vblank() is called with the vblank spinlock held. But
clk_prepare() and clk_unprepare() take the prepare mutex. It only
sleeps when another driver holds that mutex, so it shows up at boot.
Out of 4 boots, one hung at 18 s and one panicked at 19 s.

Preparing the clock once at bind, and using only clk_enable() and
clk_disable() in the hooks, fixes it here (test only, not a patch):

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index da685975a333..58ee74499686 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -276,6 +276,11 @@ static int meson_drm_get_clks(struct device *dev,
 	return 0;
 }
 
+static void meson_drm_unprepare_clk(void *data)
+{
+	clk_unprepare(data);
+}
+
 static int meson_drv_bind_master(struct device *dev, bool has_components)
 {
 	struct platform_device *pdev = to_platform_device(dev);
@@ -343,6 +348,15 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	if (ret)
 		goto free_drm;
 
+	ret = clk_prepare(priv->clks[MESON_CLK_VPU_INTR].clk);
+	if (ret)
+		goto free_drm;
+
+	ret = devm_add_action_or_reset(dev, meson_drm_unprepare_clk,
+				       priv->clks[MESON_CLK_VPU_INTR].clk);
+	if (ret)
+		goto free_drm;
+
 	priv->canvas = meson_canvas_get(dev);
 	if (IS_ERR(priv->canvas)) {
 		ret = PTR_ERR(priv->canvas);
diff --git a/drivers/gpu/drm/meson/meson_venc.c b/drivers/gpu/drm/meson/meson_venc.c
index d090ad30fe0e..cdb5f8f3491f 100644
--- a/drivers/gpu/drm/meson/meson_venc.c
+++ b/drivers/gpu/drm/meson/meson_venc.c
@@ -1963,7 +1963,7 @@ int meson_venc_enable_vsync(struct meson_drm *priv)
 	if (priv->venc.vsync_clk_enabled)
 		return 0;
 
-	ret = clk_prepare_enable(priv->clks[MESON_CLK_VPU_INTR].clk);
+	ret = clk_enable(priv->clks[MESON_CLK_VPU_INTR].clk);
 	if (ret) {
 		writel_relaxed(0, priv->io_base + _REG(VENC_INTCTRL));
 		dev_err(priv->dev, "failed to enable VPU interrupt clock: %pe\n",
@@ -1979,7 +1979,7 @@ int meson_venc_enable_vsync(struct meson_drm *priv)
 void meson_venc_disable_vsync(struct meson_drm *priv)
 {
 	if (priv->venc.vsync_clk_enabled) {
-		clk_disable_unprepare(priv->clks[MESON_CLK_VPU_INTR].clk);
+		clk_disable(priv->clks[MESON_CLK_VPU_INTR].clk);
 		priv->venc.vsync_clk_enabled = false;
 	}
 	writel_relaxed(0, priv->io_base + _REG(VENC_INTCTRL));

With this change and CONFIG_DEBUG_ATOMIC_SLEEP, 7 boots with the
desktop were clean.

The rest works on G12B. At boot the driver sets the preferred EDID
mode, 1920x1080@60 (154.19 MHz). Then I went through all EDID modes
with xrandr, and the picture was good in each one. The three modes
marked with * were added by hand and checked on the clocks only. For
each mode, clk_summary, meson-clk-msr and the mode pixel clock agree:

  1920x1080@60     DMT     154.19 MHz
  1920x1080@60     VIC 16  148.5 MHz *
  1920x1080@50     VIC 31  148.5 MHz
  1600x900@60      DMT     108 MHz
  1366x768@60      DMT     85.5 MHz
  1280x720@60      VIC 4   74.25 MHz
  1280x720@59.94   VIC 4   74.176 MHz (DCO 2967.033 MHz, 1000/1001)
  1280x720@50      VIC 19  74.25 MHz
  1024x768@60      DMT     65 MHz
  800x600@60       DMT     40 MHz
  800x600@56       DMT     36 MHz *
  848x480@60       DMT     33.75 MHz *
  720x480@59.94    VIC 2   27 MHz

A boot with an old DT without the VPU clocks also works: the driver
warns once and takes the clocks from the clock controller.

One more thing, seen once before the fix and not again: after the
first mode change following the X start, hdmi_tx was left disabled
(enable count 0, hdmi_tx_pixel 0 Hz in meson-clk-msr). The next change
then warned "hdmi_tx already disabled" from meson_vclk_disable(). It may
come from the bug above. Note that meson_vclk_set() ignores the return
value of clk_prepare_enable(), so a failed enable there would look the
same.

Thanks,
Lucas
