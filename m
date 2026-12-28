Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435516;
	b=S4RNem1rgP4Ao8f0HttY+3GM1JOgDgczXphhz/9/IubDLVBV13xLaLn99zIzt/Ro0v2u
	 PABqH2jIQMZyWmgtmtOH4l9BF+5vuZ3QnRo9VfWrNxi644RpL+Kc+RoAe9mzXPnNeed31
	 6RVYSowleKb3GfGIYqd5HhP8vIU9o/mDboXoay9Q96Jbwn78YyiQlHPZKdOf980oD184m
	 AjZj4bb30HJw2ggBWPJxuKswxbSw54GYa95SrxeAobxN4SmapWQX//WIC5ewxC6aMqd1m
	 0Lpn2cRwlhz8sX21wVDZrboTLJmfOwXE0jDknGBqr1/7rkKvlMIAL4Gw2HbFzRkXiTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l5JtMbH5GpqzsEEsfZByKyofZ79g1NrQZ+pp/INc6E4=;
	b=c2NPhgLcYPbf4dZ+d/9NXjquXQNpSOaCREFT5kkpjJVfdpTERazbWfUR+bnLI9u03DBs
	 UfW3jemOSWKtNP4l55I8bXR6q+4mHcPdl1EkXFetEmMF7HmUhb4TAb1RcadtdO9FMHKEI
	 U6vi2BF4eF7e3RmwZncikM3NyIaZrsscH5nl7tAJQgRREGHfErkhYOPOWjfkEGT3UGa4E
	 On1e0Z8OgSfK/c/V+GjDdCRbBjsbrhHa3RyMF8HiLpGnrKBtwONh/ja7gErM+CtxNIpoC
	 wXeKgfQfEBWg5D2K4uqY1kQQakboRemW+QvIGOZKMj7vIaKm/8KAg/oCktRhgxepgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3fgHJP6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DF7606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3fgHJP6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D909E1F000D9;
	Mon, 28 Dec 2026 05:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798435516;
	bh=l5JtMbH5GpqzsEEsfZByKyofZ79g1NrQZ+pp/INc6E4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N3fgHJP6ryNJz9f3ss9z73oqYi9XFk/3FLpLlFhnaWxJh6NdDFY3IqNOCGy0tMFrB
	 sO2xmSAe1KJI3twgRvkNM1mvOypv0rQih5z8/hdjBgynwiE8uXtBdfbXznVQX543AC
	 WxDHWzMJkYnJBmYky7F5vSPcoZWUoXFODLH3RRGkUQidwwsj462hqBnKUuY69PVDj5
	 A8GF8eyM5yQZq47PY7RPkRhCN7OhfCv4cXS3xsShn0sHiKCWp1jR08RvlWFpJzyoS9
	 TuShbUDibaD6VapWSest7JEAF0SQ8b7ua9Sbb26HjoEwAhMc2sTFW0clyFC+kwQd6w
	 Y5GuZqsfqq1HQ==
Message-ID: <sashiko-outbox-289997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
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
Date: Mon, 28 Dec 2026 05:25:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] phy: amlogic: raw drvdata PHY handoff in
  phy_meson_cvbs_dac_probe() risks UAF
- [Low] phy: amlogic: PHY_MESON_CVBS_DAC selects MFD_SYSCON without
  HAS_IOMEM
- [Low] phy: amlogic: commit message and Kconfig contradict S4 ANACTRL
  MMIO layout
- [Low] phy: amlogic: phy_meson_cvbs_read_trimming() pins nvmem cell via
  devm
--

commit 21cc4a74291ef93b564db59ff0a4037b58a1b753
Author: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

phy: amlogic: Add a new driver for the CVBS DAC (CVBS PHY)

This commit adds a generic PHY driver for the CVBS DAC on Amlogic Meson8,
GXBB, GXL, G12A, and S4 SoCs, supporting both OF and legacy platform
device registration.

> diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
> index ce7ba3eb2a8e5..6a5ed269ba2dc 100644
> --- a/drivers/phy/amlogic/Kconfig
> +++ b/drivers/phy/amlogic/Kconfig
> @@ -25,6 +25,23 @@ config PHY_MESON8B_USB2
>  	  Meson8b and GXBB SoCs.
>  	  If unsure, say N.
> =20
> +config PHY_MESON_CVBS_DAC
> +	tristate "Amlogic Meson CVBS DAC PHY driver"
> +	default ARCH_MESON
> +	depends on ARCH_MESON || COMPILE_TEST
> +	depends on OF
> +	select GENERIC_PHY
> +	select MFD_SYSCON

[Severity: Low]
Should PHY_MESON_CVBS_DAC depend on HAS_IOMEM?  MFD_SYSCON depends on
HAS_IOMEM (and selects REGMAP_MMIO), so enabling this driver with
COMPILE_TEST on an architecture without HAS_IOMEM triggers a Kconfig unmet
direct dependency warning and fails to build.

> +	help
> +	  Enable this to support the CVBS DAC (PHY) found in Amlogic
> +	  Meson SoCs. The CVBS DAC converts the digital video signal
> +	  from the VPU encoder into the analog composite video signal
> +	  (CVBS) and is controlled through the HHI register area. This
> +	  driver exposes it as a generic PHY so that the DRM CVBS
> +	  encoder can manage its power state through the PHY
> +	  consumer API instead of writing the registers directly.
> +	  If unsure, say N.

[Severity: Low]
Are the Kconfig help text and commit message accurate for S4?

The help text says the DAC is controlled through HHI and the commit
message says S4 uses the G12A programming interface.  In the driver, S4
instead maps standalone ANACTRL MMIO registers via own_regmap, moves PWD
to CTRL1 bit 7 with active-high enable polarity, and uses different values.

> diff --git a/drivers/phy/amlogic/phy-meson-cvbs-dac.c b/drivers/phy/amlog=
ic/phy-meson-cvbs-dac.c
> new file mode 100644
> index 0000000000000..bf9e4e4edbfff
> --- /dev/null
> +++ b/drivers/phy/amlogic/phy-meson-cvbs-dac.c

[ ... ]

> +static int phy_meson_cvbs_read_trimming(struct device *dev,
> +					struct phy_meson_cvbs_dac_priv *priv)
> +{
> +	struct nvmem_cell *cell;
> +	u8 *trimming;
> +	size_t len;
> +
> +	cell =3D devm_nvmem_cell_get(dev, "cvbs_trimming");
> +	if (IS_ERR(cell)) {
> +		if (PTR_ERR(cell) =3D=3D -EPROBE_DEFER)
> +			return -EPROBE_DEFER;
> +
> +		dev_warn(dev,
> +			 "Failed to get the 'cvbs_trimming' nvmem-cell - falling back to a de=
fault value\n");
> +		priv->cdac_gsw_enable_val =3D 0x0;
> +		return 0;
> +	}
> +
> +	trimming =3D nvmem_cell_read(cell, &len);

[Severity: Low]
Does phy_meson_cvbs_read_trimming() need devm_nvmem_cell_get() for a
one-time probe read?

Keeping cell until device detach pins the nvmem_cell allocation,
nvmem_device reference, and NVMEM provider and layout modules for the
lifetime of the PHY device.  Calling nvmem_cell_get() and releasing it
with nvmem_cell_put() right after nvmem_cell_read() avoids that.

[ ... ]

> +	phy =3D devm_phy_create(dev, np, &phy_meson_cvbs_dac_ops);
> +	if (IS_ERR(phy))
> +		return PTR_ERR(phy);
> +
> +	phy_set_drvdata(phy, priv);
> +
> +	if (np) {
> +		phy_provider =3D devm_of_phy_provider_register(dev,
> +							     of_phy_simple_xlate);
> +		ret =3D PTR_ERR_OR_ZERO(phy_provider);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "Failed to register PHY provider\n");
> +	} else {
> +		platform_set_drvdata(pdev, phy);
> +	}

[Severity: High]
Can exposing the devm-managed phy pointer via platform_set_drvdata() cause
a use-after-free on driver unbind?

Passing phy through drvdata bypasses phy_get() locking, reference counting,
and device_link_add().  Unbinding phy-meson-cvbs-dac via sysfs runs
devres_release_all() and frees priv, priv->regs, and (when unpinned) phy,
so a subsequent phy_power_on() or phy_power_off() dereferences freed memory.

Unlocked platform_get_drvdata() also races with probe and unbind, and
non-OF consumers calling phy_get() fail with -ENODEV without a lookup
entry.  Registering the PHY with phy_create_lookup() and a devm cleanup
calling phy_remove_lookup() lets consumers use phy_get() safely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-cvbs-commu=
nity-v2-0-aae2a041b48b@amlogic.com?part=3D2
