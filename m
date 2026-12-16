Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436868;
	b=448XlyohgUewVNv2zI+hkYZy9xE8SuVnEcnBc/G3vBYVHh6e/nlCtyOufxJta5Z99Yig
	 0uhrYMgwbpWeK4FKITfMqnnIveJRcQ+0LWqYq99WTTZKr4lLPfIivfI6VRcYGC6LrdpkM
	 Kw9f0SFxdn9z3Tx3F/D2yJszJi+O+rehUktU5iKM6xtxsmLSKlFcnIv6q7F1V9wkQSbmo
	 HWVs35s91F6xlvatTOZfm07q35CttHMONe+o4YTra4mHO+sePrDXiTTyr1ACUFwo97Wf9
	 MDq6PcBck7ARRdL821MlCdO7yBYOw+X/ec/M8zFMwddoU4SaGuglOXbVd9+yqa+Q6xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7zYFi8s94Erehuzl43gj+dY3Fl8b3NFsUOLeuocUsTc=;
	b=eZw58BCO3EZbYbwe7aPZnZGFjEORlcFcEqDrwfFhRWUVpH2MqGIA52mLTD/IclADDrV0
	 V9hnHxyz+lzeZRbd29XKgPJ9mtsOWgNOIj806CiF1OXfr5mLWXL0eincpthB4pFv8DjFo
	 NX9bmkHaUGlL3/34J2OCqgR4fLhbIeUa+dAlq1Odu2aLLTcRnEeZsf3qwjFnTmSuYay7K
	 pEm+Azvq2QtQVOm6ePXYsS79vldkvcX3xTIji1OPSxwNurFfkj+h9eWnKYbTqShKgfWKn
	 e81eA+PooH568J3sGRA+Q08Br8SonCULt0y06tOBkQcK1oa3iwihjvBfwPsBCWwsk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izw1Dy0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2AE606A33B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izw1Dy0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C42A1F01562;
	Wed, 16 Dec 2026 16:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436867;
	bh=7zYFi8s94Erehuzl43gj+dY3Fl8b3NFsUOLeuocUsTc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=izw1Dy0heU4TIPPGZMUCXB56xCrN2r6togFzY8cRiug9JxTnPuA85nBC7+ZtpQcQ7
	 EcfCUpbx2fA3+sp/pFtLhWvcm5m1B6R/cHUASQD/sg5132GFDufbkPJjNvqYIJGx9B
	 zUHwScHiBGUdb1jSM6y0FI7Cms6xP2lcPABiVpuI9yZES8U9Y6AzHbxCLmbPh9VHtE
	 XzBR91kWvBGHppOrUqr2Fu04LDk4vvu3oOxs22Sq4BcD1+vmd8tD3mgyVGhmI1S4+G
	 UPtLk9gGljSf96oa6lOQxJzQ2zehZIwKGkU6xqObU3O7CKbgZydy07Tcg2dNI/FZ++
	 pNbziy6Vhjb3w==
Message-ID: <sashiko-outbox-273398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 03/13] drm/panel: panel-hitachi-tx10d07vm0baa:
 Convert to mipi_dbi_write_seq_multi()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-4-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-4-clamor95@gmail.com>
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
Date: Wed, 16 Dec 2026 16:01:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/panel: returning error in hitachi_tx10d07vm0baa_disable()
  wedges enable
- [Low] drm/panel: mipi_dbi_write_buffer_multi() omits command opcode in
  error logs
--

commit aa862b50aa1839166b4d9b58febadd8f0c49f793
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/panel: panel-hitachi-tx10d07vm0baa: Convert to mipi_dbi_write_seq_multi=
()

This commit replaces the driver-local panel_dbi_command() macro with
mipi_dbi_write_seq_multi() in hitachi_tx10d07vm0baa_enable() and
hitachi_tx10d07vm0baa_disable().

> diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/driver=
s/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> index 8c17132728807..37bbd93edd8d0 100644
> --- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> +++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c

[ ... ]

> @@ -73,118 +60,120 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm=
_panel *panel)
>  static int hitachi_tx10d07vm0baa_enable(struct drm_panel *panel)

[ ... ]

> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_EXIT_SLEEP_MODE);
>  	msleep(110);
> =20
> -	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_ON);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_ON);
> =20
> -	return 0;
> +	return ctx.accum_err;
>  }

[Severity: Low]
Does mipi_dbi_write_buffer_multi() drop the command opcode from error logs?

Unlike the removed panel_dbi_command() macro, mipi_dbi_write_buffer_multi()
takes cmd separately from data[] but only formats data[]:

drivers/gpu/drm/drm_mipi_dbi_bus.c:mipi_dbi_write_buffer_multi() {
	...
	if (ret < 0) {
		ctx->accum_err =3D ret;
		dev_err(dev, "sending dcs data %*ph failed: %d\n",
			(int)len, data, ctx->accum_err);
	}
}

When a transfer fails, the failing opcode is missing from the log, and
zero-parameter commands like MIPI_DCS_EXIT_SLEEP_MODE print an empty payload
("sending dcs data  failed: <err>").  Including cmd in the dev_err() format
string would preserve the diagnostic.

>  static int hitachi_tx10d07vm0baa_disable(struct drm_panel *panel)
>  {
>  	struct hitachi_tx10d07vm0baa *priv =3D to_hitachi_tx10d07vm0baa(panel);
> +	struct mipi_dbi_multi_context ctx =3D { .dbidev =3D priv->dbidev };
> =20
> -	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_OFF);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_OFF);
>  	msleep(35);
> =20
> -	panel_dbi_command(priv, MIPI_DCS_ENTER_SLEEP_MODE);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_ENTER_SLEEP_MODE);
>  	msleep(50);
> =20
> -	return 0;
> +	return ctx.accum_err;
>  }

[Severity: Medium]
Can returning ctx.accum_err here leave panel->enabled stuck at true?

If a DBI transfer fails during disable, returning a negative error causes
drm_panel_disable() to exit before clearing panel->enabled, even though
backlight_disable() already ran and drm_panel_unprepare() will still power
off the panel.  Every later drm_panel_enable() then sees panel->enabled
still set and skips re-enabling the panel and backlight.

Sharing ctx across both calls also skips MIPI_DCS_ENTER_SLEEP_MODE if
MIPI_DCS_SET_DISPLAY_OFF fails.  Clearing ctx.accum_err between the commands
and returning 0 (as done in panel-feiyang-fy07024di26a30d.c) would keep
panel->enabled consistent while letting the helper log failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D3
