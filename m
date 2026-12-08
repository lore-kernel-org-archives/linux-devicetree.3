Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744447;
	b=r0YjIZdR6rQ967yToZvXO49SbzTGniAqU50CxZY5cT3gg6Of6r5yc63tKxGTlQ5yAjWk
	 Z4Da+iOPv370jOq11E2uyLNmemjMviwiGhSRhX2z/0IVkC6Dl2I7++dNMRg86GoWaml9g
	 dDEjecG3dP9OluOe4GgBJ84uxsO8sDWXidqVkcs5UhW0o+cQiHEaWd1oQbLRi+5ey3SCP
	 DpTD/h2sVp8hh+pmL8F5OLxmHCPD84+DPjuM9S4blEoIZPwoSiGUM3hk/mCTyhlQAdf/B
	 LKpMjVOE5IdZNcblsIqD4mQ9B1+vvgRs4piHXxAOay3KSXInP1vScKOtshioBTs53Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m/jgoxbhPEjIeLnMsxmiu8eiJYYGs387EQWc9rwfYHM=;
	b=vFeeaJ1Gy9+SOI/WYnLHiB12satYXn2NNPMNS1a/aaC6jW+vpMpaNTdthpU25ndJsqwk
	 SED0RiiZqqoyCSQDEr1BLOTuDy7FldJ7eTtNOkGei0KyxJgXBgjE0PWZbSGD52m9HlMjZ
	 jDXjTOaX9O5rGJ+qFoBpI6s4Vh2PU87Gj9P8imzOn1ab2KPxvQcICvXQchOpwz7E1TazY
	 Xvofw4KvaK6hdINsVOb8rLzXL1BOy7Ga9VAREhIXIXWDIS26eZa6mAPY8vDUDe/PHpUlW
	 q9havdrDbj5RgLsnLOX4fazhZbCeuW3paA3iaMtDyXtoxAtEb/Av2Quq3OtZnCgaClw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFrlnac2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C345606A6B4
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFrlnac2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A4A1F00A07;
	Tue,  8 Dec 2026 15:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744446;
	bh=m/jgoxbhPEjIeLnMsxmiu8eiJYYGs387EQWc9rwfYHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BFrlnac2scBOeEdEx3YNcl2fAx+FEIyl7j4usylNQ7JOPqCyUECKCqBgnSmoT595l
	 kKW3BjDfnIyc+5dmqbxYfQdoI4tJETiMx7ZpVYpjJi0eZ8iiFF6FLBRa6r9UQNY+LL
	 f3X1qt6xVscLLtsOv737GwobQb2gKK2D9OlnOdtDVLxZPR7ZXUYGkTcxEVylSi/p7/
	 8ttMayneZeBHQtHlIBhPNhAbrQJa0O5QVFuaYfta2tfWJ6enMowokpz1jXoyhESE6P
	 iF0K/DYdM9ccCOO+44v35khwO+Xy9zPXWogNjrshwfRSpy8rr0T4gAoeiZAgCIpPkx
	 D+bw3zDmBNlNQ==
Message-ID: <sashiko-outbox-256926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kory Maincent" <kory.maincent@bootlin.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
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
Date: Tue, 08 Dec 2026 15:40:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/panel: ilitek-ili9881c: remote data-lanes overrides
  2-lane panels to 4
- [Medium] drm/panel: ilitek-ili9881c: 3-lane DT falls back to 4 lanes
  in probe
--

commit bbe12662b2a8e83d6d9ed6ebb47fce8eec47887c
Author: Kory Maincent <kory.maincent@bootlin.com>

drm/panel: ilitek-ili9881c: Add support for two-lane configuration

This commit adds two-lane DSI support to the ILI9881C panel driver by
programming page 1 register 0xB7 when configured for two lanes, and reads
the lane count from the remote endpoint's data-lanes property with the
panel descriptor as a fallback.

> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/=
drm/panel/panel-ilitek-ili9881c.c
> index 0854c4cf7ebd7..f0fa2f995bbdc 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c

[ ... ]

> @@ -3012,14 +3024,20 @@ static int ili9881c_dsi_probe(struct mipi_dsi_dev=
ice *dsi)
>  	if (ret)
>  		return ret;
> =20
> +	dsi->mode_flags =3D ctx->desc->mode_flags;
> +	dsi->format =3D MIPI_DSI_FMT_RGB888;
> +	ret =3D drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, =
4);
> +	if (ret < 0 || ret =3D=3D 3) {
> +		dev_info(&dsi->dev, "No or wrong devicetree lanes number\n");
> +		dsi->lanes =3D ctx->desc->lanes;

[Severity: Medium]
Should an explicit 3-lane remote endpoint fall back to ctx->desc->lanes?

drm_of_get_data_lanes_count_remote() only returns 3 when the remote
endpoint specifies three data-lanes.  On a 4-lane panel descriptor, falling
back sets dsi->lanes to 4 on a 3-lane host, either failing attach with
-EINVAL or driving an unwired lane instead of rejecting it or using 2 lanes.

Also, since port and data-lanes are optional in the binding, valid device
trees that omit them will log "No or wrong devicetree lanes number" on
every boot.

> +	} else {
> +		dsi->lanes =3D ret;
> +	}

[Severity: Medium]
Can this overwrite dsi->lanes to 4 on panels that only support 2 lanes?

Four descriptors in this driver declare .lanes =3D 2 (w552946aaa_desc,
rpi_5inch_desc, rpi_7inch_desc, and waveshare_7inch_a_desc).  When one is
connected to a 4-lane DSI host whose remote endpoint lists 4 data-lanes,
dsi->lanes is forced to 4 instead of staying at 2, breaking display output.

On w552946aaa this also leaves a controller mismatch: w552946aaa_init sets
page 1 register 0xb7 to 0x03 (2-lane mode), and ili9881c_set_lanes_cfg()
returns early when lanes !=3D 2, so the host drives 4 lanes while the panel
stays in 2-lane mode.

Clamping the remote lane count to ctx->desc->lanes (or only allowing a
4-lane panel to narrow to 2) would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-feature_sf=
to340xc-v4-0-f1d2d843788f@bootlin.com?part=3D2
