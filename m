Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437406;
	b=PwHo9Bl864vbk79vJAW+JooVEhtAADPZN3dt2yd+73Hbg6de3nEryyD2lhrf4+b503bP
	 v/zsEMr0uGCzwJgq8O/Fl/NBlXrg95iabuR85BT7cSyKom5fE//n/6+xf02C6uZC7UH+r
	 w5b1EUvkdpJgk4V5Zvf3Eqhe9q3qpgUu/n25kPEoydiPXjk4qwgUxm8FgjQ14mUrxfeYo
	 3R/GcMNKxrAyOmEGHhY+ZpDbph6rZT0q4102jlH+Ia9rRR01nAgNObu94CUdH5sjTZHfO
	 ZGjaok9m3RkAqm7gt1UpzWvec66mdrmRw65Z6PzVbhxy03mfb0fdGXoEQd9ds8pGzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z/445FpP8Th6Mirz+3o2cQre6xuBhavO3Luc8UDSX2k=;
	b=d2mLD0Qb5CClXAXGJ3czOiTRbBnecv1U26aqtZpY2QAaXeN545hzWBtlTa/75NO2Tbtc
	 6qoMMg4GbaNVdo+ijHLwL0f2cI91Nvli9fn78KBABi6P9WL8PTx0e4Tg+EhcWhoSSOnzR
	 Lt38TaV2teYhxOMFd/N0bEUPYuQTW2bKH0QBllE/vMRJkvv9viQcfz6qBQMj65JBKWBsL
	 SJBPo8e8VkCEPgGWjWJgWx8IpoXWfgqpuhnCNhLKJxoddIml0YERk5o3vo7KZtVsJOE2t
	 VoxcgNFsigHhdk/l7wk5qb37vaAf7Gcb0hs0PXAiSqHP9TPxxgt5DvyaIN3gU/4D0bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EATmDClx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45986606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EATmDClx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D03191F01566;
	Wed, 16 Dec 2026 16:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437406;
	bh=z/445FpP8Th6Mirz+3o2cQre6xuBhavO3Luc8UDSX2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EATmDClxiRxPUTgsC+DMTYV+tihnHV9vH5S9Rb/gkdXw213bbDUdk1LSU509cBC/a
	 Ejtq8OtNQpI5I0oAYC5r+SVfP9czcnzQRdwTPgQs5kgfBtnD2hFT7TNhceG69cwuVF
	 YjTzfP/cO+KjgARTTMWR6QZyi3cYQWXi91AL2rwNdF1OdD7mIAtscj0pzsup3oQCX7
	 nnbGww3Y8Rzh/evL7bm8lpuTkumMs8ZmH7dUYSG7Gw86vbpR6SiMr6JYo5Ek2rsG9N
	 TZmUzo8l3RW12lqH+pj23IlqaPIXQKNuPs21D8Qrxd1ZTFjFxuEyclBzOPoQ5rrv8K
	 4clh33f8on6Rg==
Message-ID: <sashiko-outbox-273425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/13] drm/tegra: rgb: Parameterize configuration
 based on bus flags and bus width
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-12-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-12-clamor95@gmail.com>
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
Date: Wed, 16 Dec 2026 16:10:05 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/tegra: rgb: default 24-bit bus-width breaks legacy 18-bit
  panel depth
- [Medium] drm/tegra: rgb: tegra_dc_rgb_probe() skips
  tegra_output_remove() on error
- [Medium] drm/tegra: rgb: tegra_rgb_encoder_enable() ignores bridge
  timings bus flags
- [Low] drm/tegra: rgb: unused linux/media-bus-format.h include added in
  rgb.c
- [Low] drm/tegra: rgb: comment in tegra_rgb_encoder_enable() inverts
  check order
--

commit db8c5119031d0cd095e9b9f7170120e3a02a8083
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/tegra: rgb: Parameterize configuration based on bus flags and bus width

This commit reads the RGB endpoint bus-width property during probe to
configure DC_DISP_DISP_COLOR_CONTROL, and applies pixel data sample edge
and display enable polarities from bridge state input_bus_cfg.flags in
tegra_rgb_encoder_enable().

> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
> index aed9705dbf53c..cf5f948615834 100644
> --- a/drivers/gpu/drm/tegra/rgb.c
> +++ b/drivers/gpu/drm/tegra/rgb.c
> @@ -5,7 +5,9 @@
>   */
> =20
>  #include <linux/clk.h>
> +#include <linux/media-bus-format.h>

[Severity: Low]
Is <linux/media-bus-format.h> used anywhere in rgb.c?  No MEDIA_BUS_FMT_*
definitions are referenced in this file.

[ ... ]

> @@ -117,12 +125,30 @@ static void tegra_rgb_encoder_enable(struct drm_enc=
oder *encoder,
>  	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc);
>  	mode =3D &crtc_state->adjusted_mode;
> =20
> +	/*
> +	 * Get bus flags from the bridge state. This is done here because the
> +	 * encoder's atomic check is called before bridges, so the bridge cannot
> +	 * set its bus_flags on encoder's atomic check callback.
> +	 */

[Severity: Low]
Is this comment inverted?  In drm_atomic_helper.c:mode_fixup(),
drm_atomic_bridge_chain_check() runs before the encoder's atomic_check
callback, not after it.

> +	bridge_state =3D drm_atomic_get_new_bridge_state(state, output->bridge);
> +	if (bridge_state)
> +		bus_flags =3D bridge_state->input_bus_cfg.flags;

[Severity: Medium]
Does this miss bridges that publish input bus flags through
output->bridge->timings->input_bus_flags without implementing atomic_check?

drm_atomic_bridge_propagate_bus_flags() never copies
bridge->timings->input_bus_flags into bridge_state->input_bus_cfg.flags.
For example, lvds-codec stores the DT pclk-sample polarity only in
bridge->timings->input_bus_flags, so pclk-sample =3D <0> gets ignored in
favor of the posedge default.

Checking output->bridge->timings->input_bus_flags when non-NULL and
non-zero would preserve those bridge timings.

[ ... ]

> @@ -224,8 +270,9 @@ static void tegra_dc_of_node_put(void *data)
> =20
>  int tegra_dc_rgb_probe(struct tegra_dc *dc)
>  {
> -	struct device_node *np;
> +	struct device_node *np, *ep;
>  	struct tegra_rgb *rgb;
> +	u32 bus_width =3D TEGRA_DEFAULT_BUS_WIDTH;

[Severity: Medium]
Does defaulting bus_width to 24 bits regress existing Tegra20/Tegra30
boards that use legacy nvidia,panel bindings without an OF graph bus-width?

Previously rgb.c did not write DC_DISP_DISP_COLOR_CONTROL, so after reset
BASE_COLOR_SIZE stayed at 0 (BASE_COLOR_SIZE_666, 18-bit).  Boards such as
tegra20-colibri-eval-v3.dts have no OF graph endpoint and use 6-bpc panels,
so writing BASE_COLOR_SIZE_888 switches them to 24-bit output.

Defaulting an absent bus-width to 18-bit (or leaving BASE_COLOR_SIZE
untouched when bus-width is not specified) would keep DT backwards
compatibility.

[ ... ]

> @@ -251,6 +298,27 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
>  	if (err < 0)
>  		return err;
> =20
> +	ep =3D of_graph_get_endpoint_by_regs(np, -1, -1);
> +	if (ep) {
> +		of_property_read_u32(ep, "bus-width", &bus_width);
> +		of_node_put(ep);
> +	}
> +
> +	switch (bus_width) {
> +	case 16:
> +		rgb->base_color_size =3D BASE_COLOR_SIZE_565;
> +		break;
> +	case 18:
> +		rgb->base_color_size =3D BASE_COLOR_SIZE_666;
> +		break;
> +	case 24:
> +		rgb->base_color_size =3D BASE_COLOR_SIZE_888;
> +		break;
> +	default:
> +		WARN(1, "%u bus width not supported\n", bus_width);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does returning -EINVAL here skip tegra_output_remove(&rgb->output)?

tegra_output_probe() has already succeeded above, acquiring non-devm
resources (panel reference, DDC adapter, EDID, and any threaded HPD IRQ
registered with dev_id =3D &rgb->output).

Jumping to the remove label (or validating bus_width before
tegra_output_probe()) would avoid leaking those resources and leaving a
dangling IRQ dev_id after devres frees rgb on probe failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D11
