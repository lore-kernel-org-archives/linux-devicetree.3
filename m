Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612095;
	b=qNjptaB5GWAU5q73qEAoBuwOfofcPmkTABtL9U4/7PGDCP3+ZkZKehpOaHatWiGRSxD2
	 pk+cH+WQqyPyMs03FLwYP4Ri6VxIe3VpUPaQxMANgBaRixdrquTZfeLixTYWp6JccLSsg
	 bP9uPeEroNAX+FbJDOwPNYlMvqiEhZifmUM/U2qHuINsibb1CepMNyPxNAA/8S4Auip7W
	 PYm7A2XeK6TuefQXoJH4GjUw0KFoX+7u9ILgc04GThKJ45PiCPsyrmrz/GloCPuVZbTSX
	 SUdzuvD7nQgpioZ05qmojLjptRpgUrtPBp6yOiq5h95kMHqBKuVvhFjJtHYRl3+hSJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612095;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NPZrP4QklWx6zjb4Sn9XKpms3lLwgky15DQZbVpYSa0=;
	b=yuup2wYv1Dv6/GPcieM9mqWEZYZSosKYPNKMnI4Os5UvT5Q0nHsecl80+k9Nck9IoVVy
	 nmBLeSl7MES4X59+veNJwOfxKFaPDJu4B2asC59uJLIQHF3QxXmdZ8dFl1mPgy6BIjJT3
	 pCXyAbWJQJOYUSVPHh0KOc9jyHkOXfVCMEj7ZuPN4I8qcpHSgAHIEAAYXSLFo0uiX1q0/
	 m2qVpxBvKPs71bESieFM+qXLNHGF4VkJQXp00rwowGguHqkWnDCtHkg5cw2t5a86VG9Xm
	 TpmrtDGb56ESdnM4BLrTbMDL57zfcYdVRjKkHMdZEQ3c9CKyvgNaS0lrlRkMqGvKNMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvxoJUPQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877BF606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvxoJUPQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 342BE1F000DB;
	Fri, 18 Dec 2026 16:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612095;
	bh=NPZrP4QklWx6zjb4Sn9XKpms3lLwgky15DQZbVpYSa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OvxoJUPQ+WS5Qn3htyL1YMWSq69o5e3LVBYjf92+qi86WmlUBAkU3P1YV+rE1IgrB
	 NO2Kc62Vfxmgno7mhkuoYwAhEQdEokHyIS+03e6aw7L1dieElyunlHsYM4WnxF7T4I
	 i2L6K/gzI7tJnEOoEYukPd/+kFsmxDVfCwepM1xNvuHyBPDXPIaDlBgCGci0xrNZs6
	 fOIwGmCP0eyxISUhkHId0d287Xqud6UVM6LKY76VUw6L9/UUI78tZNplB2qKtOnwNR
	 rLXp6nARua4GZnT0z9EVzx+auPR3FCnjv223qrVaWr42HyDl3l6A/+ys7wlrspyZVO
	 0MOYY2w/USpxw==
Message-ID: <sashiko-outbox-278189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/13] drm/tegra: rgb: Parameterize configuration
 based on bus flags and bus width
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218162507.144870-12-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
 <20261218162507.144870-12-clamor95@gmail.com>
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
Date: Fri, 18 Dec 2026 16:41:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/tegra: rgb: tegra_rgb_encoder_enable() ignores bridge
  timings bus flags
- [Low] drm/tegra: rgb: commit message claims 24-bit default while code
  uses 18 bits
- [Low] drm/tegra: rgb: WARN() used for invalid DT bus-width in
  tegra_dc_rgb_probe()
--

commit 442a6d12c7cf62fb62ab4bbb20318235b5143e5f
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/tegra: rgb: Parameterize configuration based on bus flags and bus width

This commit reads the RGB endpoint bus-width property during probe to
configure base_color_size and programs pixel clock sample edge and DE
polarities from bridge bus flags in tegra_rgb_encoder_enable().

> Read the RGB endpoint bus-width property during probe (defaulting to 24
> bits) to configure base_color_size for 16-, 18-, or 24-bit output,
> returning -EINVAL on unsupported widths.

[Severity: Low]
The commit message says bus-width defaults to 24 bits, while the code
defines TEGRA_DEFAULT_BUS_WIDTH as 18 (mapping to BASE_COLOR_SIZE_666).
Should the commit message be updated to say 18 bits?

> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
> index aed9705dbf53c..5b173295b7818 100644
> --- a/drivers/gpu/drm/tegra/rgb.c
> +++ b/drivers/gpu/drm/tegra/rgb.c

[ ... ]

> @@ -117,12 +124,32 @@ static void tegra_rgb_encoder_enable(struct drm_enc=
oder *encoder,
>  	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc);
>  	mode =3D &crtc_state->adjusted_mode;
> =20
> +	/*
> +	 * Read bus flags from the new bridge state during enable so hardware
> +	 * polarity registers are programmed alongside the atomic commit state.
> +	 */
> +	bridge_state =3D drm_atomic_get_new_bridge_state(state, output->bridge);
> +	if (bridge_state)
> +		bus_flags =3D bridge_state->input_bus_cfg.flags;
> +
> +	if (!bus_flags && output->bridge && output->bridge->timings)
> +		bus_flags =3D output->bridge->timings->input_bus_flags;

[Severity: Medium]
Does gating output->bridge->timings->input_bus_flags on !bus_flags
ignore bridge input timings when a downstream panel sets any bus flag?

drm_atomic_bridge_propagate_bus_flags() copies
connector->display_info.bus_flags into bridge_state->input_bus_cfg.flags
without reading bridge->timings->input_bus_flags.

For a bridge without atomic_check like lvds-codec paired with panel-lvds,
the panel always sets a data-order bit so bus_flags is non-zero and the
fallback is skipped.  A DT pclk-sample =3D <0> setting is then dropped and
DC_COM_PIN_OUTPUT_POLARITY(1) gets the posedge default instead.

[ ... ]

> @@ -247,6 +295,27 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
>  	rgb->output.of_node =3D np;
>  	rgb->dc =3D dc;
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

[Severity: Low]
Should this use dev_err(dc->dev, ...) instead of WARN(1, ...)?

bus_width comes from the Device Tree, so an unsupported value would
trigger a kernel warning stack trace, set TAINT_WARN, and panic systems
running with panic_on_warn=3D1 instead of failing probe cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162507.1448=
70-1-clamor95@gmail.com?part=3D11
