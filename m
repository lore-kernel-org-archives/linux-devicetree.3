Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436630;
	b=mk9du0ppiIdsKNdJUBJAMMPrYAFjt40qTRRoENj5hynNCxFtLh3HDisbtXf809Pakj/C
	 v3Tnn1KVb67uaiOvqfPQVCZLo6LyxMAXkH4uQRxfWxwtKIcyWzj8B2IFdfqU1ZbqfxByL
	 miLo9BYHVgLPYqRhIcB0RPalnVO5Ap9X/8lrGkcM1JQbUKA9ozCxSGXKOXI9IZ91YTg2j
	 q2BTuvjUPXaguF6KfslyWAM9+xl9KIhWWArR7k2+SW+lfpLUILlc4t6XgehVUa+VUnjV1
	 nW5LqzHIcT69XUacH3Cq4T1O+KYNMw4LkwzVkHu1EROEyNtbCk+OEx6TT862e2qGQDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jR7stfbLhNX3xL6oIiXivAxhGXPEhCMZ7LW7J4IFjS4=;
	b=WZVeyFmOywh7PKwIWxcXpF4w0uxcrpe9juGUE1XRZobfL8N+48P7PXDWtgueYBF9YSUm
	 IiPP4vvlwGmLL+/+Y3Rk8vbb5OzO8mTvC9147VW/DIDj2F7gSe2hbLWtWleauHGI0hogh
	 EH5smWV8lIs2LECS6fGvvIPwhKxDYoCc3nWjPXXqbUTa7ZfjH/+IYw133OyQAIP6o47/q
	 aiL+7ayMtGXy0HO6OgFHvrAiLUZNklNVWLuHSL/xF2UFmpnYA6hVSPtsUiQYEUljwMdZH
	 iwqs+RDYtHPNfIqYfaIrZTCU1N4sQct3e4Txfc94W1o1RHGvLi12u0fmYyY9G6FVDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOLY1cMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4099E606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOLY1cMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86D81F01565;
	Wed, 16 Dec 2026 15:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436630;
	bh=jR7stfbLhNX3xL6oIiXivAxhGXPEhCMZ7LW7J4IFjS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UOLY1cMVjLY3oQ8QdwtoaKyUBCRPS7CDSEYl1hchsaLYvSOa8572X8n0o5YqLfIeY
	 uvpQ8scnR/ybY/T7tjuTZjEQvo3bQy/2CKzDIMIL2Fb5lfnDPVL7HJcAG3ASCK2fLD
	 9VbKUfETokyciieeqacj6oQtxSSwrqtxOyLJhqv7qv/LfnzMe2WeSkIGZPo3P+M8C1
	 4Qg4Leq+c/4BvPvptG0gHHxfo+Ee2ijapaAkiJDP+Lzg3vJAELWGsa/jfqzbtLPafO
	 sD5VeQIaTq/Hacf9YcIMUyNOOsnv//qx7dfbBk42DJz2lkRF5YtqmH1KAvwzQXIRom
	 kCJDi+3GY78Wg==
Message-ID: <sashiko-outbox-273380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/13] drm/panel: panel-lg-lh400wv3: Convert to
 mipi_dbi_write_seq_multi()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-6-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-6-clamor95@gmail.com>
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
Date: Wed, 16 Dec 2026 15:57:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel: lg_lh400wv3_disable() error return leaves
  panel->enabled stuck
--

commit 4dcdd49261875058de00fc486b293e03f9102d93
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()

This commit removes the local panel_dbi_command() macro from
panel-lg-lh400wv3 and converts lg_lh400wv3_enable() and
lg_lh400wv3_disable() to use mipi_dbi_write_seq_multi() and return
ctx.accum_err.

> diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/=
panel/panel-lg-lh400wv3.c
> index 6fe9654a7c3e8..f2dad3a6a2b7e 100644
> --- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> +++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c

[ ... ]

>  static int lg_lh400wv3_disable(struct drm_panel *panel)
>  {
>  	struct lg_lh400wv3 *priv =3D to_lg_lh400wv3(panel);
> +	struct mipi_dbi_multi_context ctx =3D { .dbidev =3D priv->dbidev };
> =20
> -	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_OFF);
> -	panel_dbi_command(priv, MIPI_DCS_ENTER_SLEEP_MODE);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_OFF);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_ENTER_SLEEP_MODE);
>  	msleep(150);
> =20
> -	panel_dbi_command(priv, 0xc1, 0x01);
> +	mipi_dbi_write_seq_multi(&ctx, 0xc1, 0x01);
>  	usleep_range(10000, 11000);
> =20
> -	return 0;
> +	return ctx.accum_err;
>  }

[Severity: Medium]
Can returning ctx.accum_err from lg_lh400wv3_disable() leave
panel->enabled stuck as true?

When a DBI transfer fails here, drm_panel_disable() returns early on the
negative error before clearing panel->enabled, while atomic teardown
still calls drm_panel_unprepare() to power the panel off.

On the next enable, drm_panel_enable() sees panel->enabled still true
and skips lg_lh400wv3_enable() and backlight_enable(), leaving the
display dark.  Since mipi_dbi_write_buffer_multi() already logs transfer
errors, should lg_lh400wv3_disable() continue to return 0?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D5
