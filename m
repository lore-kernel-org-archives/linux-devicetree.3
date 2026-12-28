Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479851;
	b=pwYMgYcs4HaqdkqwjTYodJtcnWiP/4Wtqxu5LkovdDLwlm2HzcQ+saWKMFpNcTCLAFyo
	 rkRN4WqC0uVDd0U1IZIsoY7+h96l17Z1/4wok3fT8EfGeIo9uCO97nZ5PDCceLsFzIztC
	 ni0+AtT9xbeKP3mKMblztLa7d2pnULUfeZAGcpoKdJr3WgAa/tlI/5mIKbQgCJ3COZbGT
	 CgOjP2O0IwK0KDydYSjesM+L+tq2HFccFjwouNMZOtbx1DQ0XViA35Gkn7rqVXX64dmKF
	 vKJDIZDxtBGNrVIANWgVPqLO5jQyF5/NSX+PG6yV3yMR8I4UB664oXPgZQV5qqRUDOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yvyxl5AFmsl9GAMVqnWWKKSdO3qbC5Qr4+trhYcxmkM=;
	b=Dr0Kk0f8qhZ2b5l+Osqx88KBsWVhrWlJZUJ2ag7oF67DIBzB6DDGVln7OXr0caKH8QP2
	 +VQ0zMtPZfxkhGJUnY6PLj0KqNbDD9OxNU7TlniMtMYYoIYAuhQYrinnVkHTiGtjIPs8n
	 CBE5Q2ijoSuHta4JXw05xZAoFnytRD4Fi4ROjeSiP9/7cbnAACTD9WWjopHzdOkdBglte
	 vzhCp585wpXa5fD0YLQShYZUhSRZHUcc0BpmkT9z5+fIy/LkmYORK3ctoomINR78a85ke
	 BHrDldgU8QFtiGmwi5zyGo8ZtqqYA41YoHLfi8d0jbNOxkHiC7BTJKXEa2FhnuIqBtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mntccYPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90778606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mntccYPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 541731F008B4;
	Mon, 28 Dec 2026 17:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479850;
	bh=Yvyxl5AFmsl9GAMVqnWWKKSdO3qbC5Qr4+trhYcxmkM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mntccYPjcLCbdTy//5faxOqGzpDl0677KpoUkRGW4NVDiQiUUNjd6UklUO4gL2rxv
	 ytVQwb7ft3NSOyQAs8IVdUXDahpx1Mxv3xBgvdoRYGGNUp/l0sidDEk8J3oiQuBzWz
	 iSpsSd12tZU5Kaf9pay8Yx2NML9t+4ssokFgIhCWMff+QK5EO1vBAG5xW1E35kW4WR
	 iND58sJyI1Zq4ZHgG1krNHQ5ceYH7IgVohrrk2I7Ww5M4knmeDHKwmgMZE/p3D3sua
	 ETMFTDpBfQgomxKNd5BBT+xREtlX35aqDGGgf+G7myXdb+/SDMPgIRi8QcZyEbSQFh
	 4ghdX0tr0Sstg==
Message-ID: <sashiko-outbox-290688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/11] drm/meson: dw-hdmi: Drop manual HHI clock and
 memory PD setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-7-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-7-69cab331c28c@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:44:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/meson: dropped HHI setup breaks HDMI state restore on
  system resume
- [Medium] drm/meson: dw-hdmi: meson_dw_hdmi_init() HHI removal breaks
  pre-v6.11 DTBs
- [Medium] drm/meson: Kconfig PM dependency breaks !PM bind without
  ensuring genpd
--

commit 112fc58ba8b376a6580ce37750b2fea0f8938413
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: dw-hdmi: Drop manual HHI clock and memory PD setup

This commit removes the open-coded HHI_HDMI_CLK_CNTL and HHI_MEM_PD_REG0
writes from meson_dw_hdmi_init(), takes a runtime PM reference in
meson_dw_hdmi_probe(), and makes DRM_MESON_DW_HDMI depend on PM.

> diff --git a/drivers/gpu/drm/meson/Kconfig b/drivers/gpu/drm/meson/Kconfig
> index 417f79829cf8f..6645665f60380 100644
> --- a/drivers/gpu/drm/meson/Kconfig
> +++ b/drivers/gpu/drm/meson/Kconfig
> @@ -17,6 +17,7 @@ config DRM_MESON
>  config DRM_MESON_DW_HDMI
>  	tristate "HDMI Synopsys Controller support for Amlogic Meson Display"
>  	depends on DRM_MESON
> +	depends on PM
>  	default y if DRM_MESON
>  	select DRM_DW_HDMI
>  	imply DRM_DW_HDMI_I2S_AUDIO

[Severity: Medium]
Can adding depends on PM only to DRM_MESON_DW_HDMI prevent meson-drm from
binding on !PM builds, while still allowing builds without a power domain
provider?

When CONFIG_PM=3Dn and CONFIG_DRM_MESON=3Dy, DRM_MESON_DW_HDMI is silently
disabled, but meson_drv_probe() still adds any enabled dw-hdmi DT node to
the component match list.  As a result, meson_drv_bind() never runs and no
display outputs (including CVBS or MIPI-DSI) bind.

Conversely, when CONFIG_PM=3Dy, MESON_EE_PM_DOMAINS is still an optional
tristate, so disabling it leaves pm_runtime_resume_and_get() as a no-op
without the removed HHI_MEM_PD_REG0 write.

> diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meso=
n/meson_dw_hdmi.c
> index 24889ff917c8c..d2b897504e7ff 100644
> --- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
> +++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c

[ ... ]

> @@ -601,12 +600,6 @@ static void meson_dw_hdmi_init(struct meson_dw_hdmi =
*meson_dw_hdmi)
>  {
>  	struct meson_drm *priv =3D meson_dw_hdmi->priv;
> =20
> -	/* Enable clocks */
> -	regmap_update_bits(priv->hhi, HHI_HDMI_CLK_CNTL, 0xffff, 0x100);
> -
> -	/* Bring HDMITX MEM output of power down */
> -	regmap_update_bits(priv->hhi, HHI_MEM_PD_REG0, 0xff << 8, 0);
> -
>  	/* Reset HDMITX APB & TX & PHY */
>  	reset_control_reset(meson_dw_hdmi->hdmitx_apb);
>  	reset_control_reset(meson_dw_hdmi->hdmitx_ctrl);

[Severity: High]
Does dropping these writes break HDMI restore on system resume?

meson_dw_hdmi_init() is called from meson_dw_hdmi_pm_resume() right before
dw_hdmi_resume().  DT assigned-clocks are only applied once in
platform_probe() via of_clk_set_defaults(), the isfr clock is not
re-enabled on resume, and the Meson clock drivers do not restore
HHI_HDMI_CLK_CNTL after suspend.

For HHI_MEM_PD_REG0, when U-Boot leaves the VPU on at boot,
meson_ee_pwrc_init_domain() marks the domain GENPD_FLAG_ALWAYS_ON and
meson_ee_pwrc_driver has no system PM callbacks.  genpd_sync_power_off()
skips always-on domains and leaves genpd->status as GENPD_STATE_ON, so
genpd_sync_power_on() returns early on resume without calling
meson_ee_pwrc_on() to power up HDMITX memory.

After suspend-to-RAM, meson_dw_hdmi_pm_resume() and dw_hdmi_resume() then
access HDMITX_TOP and DW-HDMI registers with the HDMI system clock
unconfigured or gated off and HDMITX memory potentially still powered
down, breaking HDMI reinitialization, HPD, and DDC recovery.

[Severity: Medium]
Does unconditionally dropping these writes regress pre-v6.11 DTBs?

power-domains and assigned-clocks are both optional in
amlogic,meson-dw-hdmi.yaml and were only added to in-tree DTBs in v6.11
(along with mapping isfr to CLKID_HDMI instead of CLKID_HDMI_PCLK on
GXBB/GXL/GXM).  Without them, meson_enable_clk(dev, "isfr") and
pm_runtime_resume_and_get() leave HHI_HDMI_CLK_CNTL unconfigured (or gated
off on GX) and HHI_MEM_PD_REG0 unchanged before dw_hdmi_probe().

Assuming U-Boot already programmed both registers does not hold for U-Boot
builds without CONFIG_VIDEO, headless boots where HDMI is hotplugged later
under Linux, or vendor bootloaders.  HDMI controller initialization, HPD,
and DDC setup will fail on those systems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D7
