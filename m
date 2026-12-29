Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535036;
	b=1aqODhLY84iMWbbTZEUyPWusJpo1eFSUr/lI1OrW1R8b3vf9Y9ZhIr6QWpkCuUqlWekD
	 muckui8fGSMCsRQ7GJIKsFcKZWbhaEW43HmZP348J3vtiVD4o48ShpwSo3VR7LFDOxl+e
	 MEkEcyMJqvz5VwIIt9vyxUmZnQ8gCgeKrZbK+QtQni3y0FP1JytU7lxd1ptTRyBbQyb37
	 lG7V2O2gj9oO+9bZs0XWPEJk5nUFHk+AEof8EjXjhqVDrqI+TCH4hHHuv2Xg8eSM/tNP6
	 +hJzYB6bpovxlyEk2qoQA1kKHoMQ3hu3PoNA4tMgSYF7YcC3syE8USm+/XRINvlUxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LNMo6VEewKLYj73bwMl0Y2or5Sx0h2xhOqirew4CZyA=;
	b=Y+ZlPwOCXmd2zlF+jDbUSXiHbPi6ShaWsNXDzBE/IN025+Fes+40iGvLr57waLN7UNpD
	 jRN0z4Wl3vvDC/Jtu0XMXB8VBSgNlilLh9klGwf2bX2ZD9Ua5u2qC3ap7GbJXS7mXOUAM
	 9L7oo5lGYmwAsWAKrpzhA5c+JPukuyNCmJmUkXyRXxo1pscvrFmb3O7Ky+5JHzEgw1GXs
	 +HrprEcokqVBgDpfa5TvwUiZ+pwYzTt1HD6EUf7+eAs09at7pVo1YRU0h8GUWNpnZu2au
	 21ZIysnnEXlzm/hFQ/uD2DziWszmgbObh9cEe2szwh21pnRWLsP5Xg+wVkIIW0Pqzwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeflZzgT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60D7606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeflZzgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E198B1F000DA;
	Tue, 29 Dec 2026 09:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798535036;
	bh=LNMo6VEewKLYj73bwMl0Y2or5Sx0h2xhOqirew4CZyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LeflZzgT4FUmAR+jKszvyBVmIazS3/i7RlcX7L9exmwpWIrM7NKyhUXO8mG9zIg9W
	 MKKCVqXpGFOWM7UCtejhqNkf3VxwluIqshviOXWXS7LvUa3R4qnIOshEbDPwLBT5ia
	 VEUvMvN9gYukSRyeq49ofW2JVsKxHXXZjXi4hcXfqB5s1SSTf4rmdhA/Nq3k0bzIib
	 5A/29dFoB3MAjVpT9CHatJWx7x9oRGLfYXbRula+Mx8Vc7aQWeNNzZiDdqD4tc52qM
	 G/CEHo+piX7Xp2ySYbrFrHlOH3Jzo9hJO7vM6BQ6ajiOrW0m/pKCrHxMZpC5Vt88oH
	 QHsclKxlp/AeQ==
Message-ID: <sashiko-outbox-291306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261229-cvbs-community-v3-5-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-5-04e920cf14ea@amlogic.com>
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
Date: Tue, 29 Dec 2026 09:03:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/meson: UAF of CVBS DAC PHY and meson_drm in
  meson_encoder_cvbs_detach()
--

commit e179dab1da350fd43fe1bc9348edd5d49030765d
Author: Cheng Li <cheng.li@amlogic.com>

arm64: dts: amlogic: g12a: add CVBS DAC PHY support

This commit adds the cvbs_dac PHY node to the G12A HHI syscon and
references it from the VPU node via phys and phy-names.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm=
64/boot/dts/amlogic/meson-g12-common.dtsi
> index 434df25f6247e..84f2500a49158 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi

[ ... ]

> @@ -2176,6 +2184,8 @@ vpu: vpu@ff900000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <0>;
>  			amlogic,canvas =3D <&canvas>;
> +			phys =3D <&cvbs_dac>;
> +			phy-names =3D "cvbs-dac";
> =20
>  			/* CVBS VDAC output port */
>  			cvbs_vdac_port: port@0 {

[Severity: High]
Can wiring cvbs_dac to vpu trigger a use-after-free of struct phy in
meson_encoder_cvbs_detach() when cvbs_dac is unbound while /dev/dri/card0
is open?

In commit "drm/meson: cvbs: switch to PHY consumer API",
meson_encoder_cvbs_get_phy() obtains the DT PHY with
devm_phy_optional_get(priv->dev, "cvbs-dac"), tying phy_put() to vpu's
devres group rather than the DRM device lifetime.

With fw_devlink making cvbs_dac a supplier of vpu, unbinding cvbs_dac
first unbinds vpu via take_down_aggregate_device() -> meson_drv_unbind().
With /dev/dri/card0 open, drm_dev_put() defers drm_mode_config_cleanup(),
and meson_encoder_cvbs_remove() does not detach the bridge.

take_down_aggregate_device() then runs devres_release_group(), releasing
the PHY reference via devm_phy_release() and freeing priv (struct
meson_drm).  cvbs_dac then finishes unbinding and frees struct phy via
phy_destroy().

When userspace later closes /dev/dri/card0, final drm_dev_put() runs
drm_mode_config_cleanup() -> drm_encoder_cleanup() -> drm_bridge_detach()
-> meson_encoder_cvbs_detach(), calling phy_exit() on the freed struct
phy and dereferencing freed priv->dev if phy_exit() fails.

Managing the PHY reference and private data used during teardown with
drmm instead of devm would keep them alive until final DRM cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-cvbs-commu=
nity-v3-0-04e920cf14ea@amlogic.com?part=3D5
