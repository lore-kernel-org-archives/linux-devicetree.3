Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028247;
	b=WOBNq39i5Ok3TmV1IbWbIN3zUEuGtIKx5aOOR83aYgCXflwEJD7snDnA4LmmX0D3+saG
	 YIF9Cezi7aZE98o3qQtTKfJXYInxquw5EyxuY0SdULjiKkJibpWYtj11gblm/3xusDpQP
	 mJgVEyex3sBAL7uUsBLYQfvX5xW0/bGwPXLeVn+QCcIhzTWJ+3b0iBLs32LpRsrxbWz5q
	 SaO1kMfqN2hSlxI35T4Y1ffbKOXtN4AREy9CyfOyT+dZWpnQ2EQgb/sVLPCe+HKIHZ/ww
	 7l/yo0CwfFTqJLGcLUxOmXvoKuKQZvfYVTdDI3lDSUYP0kuVcNl/8sI1dOWVxGZI0Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jvyjGMQiUiMfxn90q29gwCaKqFt8GC2IZ1jomIK1OrQ=;
	b=4HbMGNMZnIlYdNpGHMddQ9TM81syc6VHddyF0vYl/R5dQzyAsuAHInW8jy5TBQqznlBw
	 OQYBKDyTr8FiA9b18SXbfjbe5jA4A5KN4YsDcQ0z3R3VDsvl15uE3LYGhgiCnxrAhVP6W
	 ta5hXT7LiHmwNykiU9N81EIZghqNuTIhwelLaZVVHJ05Rx6DzYdCQujbjbV50fMJmo/c2
	 yVLqnvOoTmoYuOZzGHo0BYp0JKwjS2kFgvYHgg4K0lxH4+B9aFycMgX8WJZ90BIhqFM93
	 exsBr2k/YAB2h70Bpm/ruyvH3TIlN87FerWu3QNDmVSlqVmzed0AIJdk9p+BtJF7lPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+M8RoP6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A432606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+M8RoP6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5111F000DB;
	Wed, 23 Dec 2026 12:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028246;
	bh=jvyjGMQiUiMfxn90q29gwCaKqFt8GC2IZ1jomIK1OrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G+M8RoP6JFnPT45r3gksdR+4lCdfzNI2FUC3MU4tDKnHL6aBLpDfVFultxoDMkgq3
	 cD1okjIf2gAkBZUEM4kEzHj8DBcL++DDRdXzhzoV/NRwt/LmtUebqs2RnWCPWkEfta
	 oWKtRleAtR0XO6QL0umr9BJTAkVNKLH5xNWocd7+Mvm0PGJ7lrxzVEZdZGKNbfcGnK
	 zWWhD7Ie1Rsuncrv/P5y2Cbg//xjOgDjXIjyMIrd1XEAC3ZVZRz92JkfntcAmU8bMW
	 laXm4Mc/EtCTc4iH8/oC3RXv1ep5o4aD6EEjC+gQ7k0QOJ6KwTuzVzInLInJJshJ/h
	 2bdyh2ru22MQg==
Message-ID: <sashiko-outbox-286071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 12/13] drm: renesas: rz-du: Add RZ/G3E (R9A09G047)
 DU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <1e50569492fea8ad46b81952219329549e2355c8.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <1e50569492fea8ad46b81952219329549e2355c8.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 12:17:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/renesas/rz-du: overly permissive possible_clones on
  RZ/G3E encoders
- [Medium] drm/renesas/rz-du: UAF race between component DU1 unbind and
  DU0 shutdown
--

commit 476e01995dc227bcab8928910e6dd9e8a4af9254
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU support

This commit adds RZ/G3E (R9A09G047) Display Unit device info using
RZG2L_DU_FEATURE_COMPONENT to expose both DU instances through one DRM
device, adds the LVDS1 output, and requests the 4/7 LVDS duty cycle for
LVDS1 in rzg2l_du_encoder_atomic_mode_set().

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/d=
rm/renesas/rz-du/rzg2l_du_drv.c
> index 68f30aaf2f35a..6b3fb2833d031 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> @@ -79,6 +79,31 @@ static const struct rzg2l_du_device_info rzg2l_du_r9a0=
8g046_info =3D {
>  	.mode_clock_max =3D 87000,
>  };
> =20
> +static const struct rzg2l_du_device_info rzg2l_du_r9a09g047_info =3D {
> +	.channels_mask =3D BIT(0),
> +	.routes =3D {
> +		[RZG2L_DU_OUTPUT_DSI0] =3D {
> +			.possible_outputs =3D BIT(0),
> +			.port =3D 0,
> +		},
> +		[RZG2L_DU_OUTPUT_DPAD0] =3D {
> +			.possible_outputs =3D BIT(0),
> +			.port =3D 1,
> +		},
> +		[RZG2L_DU_OUTPUT_LVDS0] =3D {
> +			.possible_outputs =3D BIT(0),
> +			.port =3D 2,
> +		},
> +		[RZG2L_DU_OUTPUT_LVDS1] =3D {
> +			.possible_outputs =3D BIT(0),
> +			.port =3D 3,
> +		},
> +	},
> +	.features =3D RZG2L_DU_FEATURE_COMPONENT,
> +	.mode_clock_min =3D 5400,
> +	.mode_clock_max =3D 87000,
> +};

[Severity: Medium]
Can enabling RZG2L_DU_FEATURE_COMPONENT cause a use-after-free of ddev and
DU1's devres resources if DU1 is unbound via sysfs while DU0 is shutting
down?

device_shutdown() holds device_lock(parent) and device_lock(DU0), while
sysfs unbind of platform device DU1 holds only device_lock(DU1) and
component_mutex.  rzg2l_du_shutdown() reads platform_get_drvdata(pdev)
without taking a reference on ddev or synchronizing with rzg2l_du_drm_fini(=
):

CPU0                                CPU1
device_shutdown()
  device_lock(parent)
  device_lock(DU0)
  rzg2l_du_shutdown(DU0)
    ddev =3D platform_get_drvdata()
                                    device_lock(DU1)
                                    rzg2l_du_remove(DU1)
                                      component_del(DU1, ...)
                                        take_down_aggregate_device()
                                          rzg2l_du_drm_fini(DU0, true)
                                            component_unbind_all(...)
                                              devres_release_group(DU1, ...)
                                            dev_set_drvdata(DU0, NULL)
                                          devres_release_group(DU0, adev)
                                            drm_dev_put(ddev)
    drm_atomic_helper_shutdown(ddev)  <-- use-after-free

When no DRM file descriptor is open, devres_release_group(DU0, adev) runs
devm_drm_dev_init_release() and frees ddev, while component_unbind_all()
unmaps DU1's MMIO and releases its clocks and reset control before CPU0
runs drm_atomic_helper_shutdown(ddev).

[ ... ]

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/g=
pu/drm/renesas/rz-du/rzg2l_du_encoder.c
> index e147db784785a..320b1634e15c7 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> @@ -81,7 +81,8 @@ static void rzg2l_du_encoder_atomic_mode_set(struct drm=
_encoder *encoder,
>  	 * - LVDS path has DUTY H/L=3D4/3, 4/7 duty cycle.
>  	 * - DSI/RGB path has symmetric 50% duty cycle.
>  	 */
> -	if (renc->output =3D=3D RZG2L_DU_OUTPUT_LVDS0)
> +	if (renc->output =3D=3D RZG2L_DU_OUTPUT_LVDS0 ||
> +	    renc->output =3D=3D RZG2L_DU_OUTPUT_LVDS1)
>  		clk_set_duty_cycle(clk_parent, 4, 7);
>  	else
>  		clk_set_duty_cycle(clk_parent, 1, 2);

[Severity: Medium]
Does rzg2l_du_modeset_init_finish() leave encoder->possible_clones too
permissive for RZ/G3E?

drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c:rzg2l_du_modeset_init_finish()=
 {
	...
	list_for_each_entry(encoder, &dev->mode_config.encoder_list, head) {
		...
		encoder->possible_crtcs |=3D route->possible_outputs << rcdu->index;
		encoder->possible_clones =3D (1 << num_encoders) - 1;
	}

Because all bits are set in possible_clones, drm_atomic_check_valid_clones()
accepts a cloned atomic modeset combining LVDS0 or LVDS1 with DSI0 or DPAD0
on one CRTC.  Each RZ/G3E DU has a single video clock parent mux whose
parent rzv2h_cpg_plldsi_smux_set_duty_cycle() switches based on the duty
cycle, so the second encoder's atomic_mode_set() overwrites the clock mux
parent needed by the first.

In addition, on RZ/G3E DU0 drives DSI0, LVDS0, and LVDS1 while DU1 drives
DSI0, DPAD0, and LVDS1, so LVDS0 and DPAD0 have disjoint possible_crtcs yet
are advertised to userspace as mutually cloneable.

Should rzg2l_du_modeset_init_finish() restrict possible_clones to encoders
that share a CRTC and a compatible clock mux configuration?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798024270.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D12
