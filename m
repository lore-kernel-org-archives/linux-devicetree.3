Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611723;
	b=HBccWsq2KIRgvWUwC51j81+jBxDtrufwjekpgpsF7UrYYYL8dm8MjQshP6NTbzPph47R
	 uuNVBwG3oHjDO2nc1QLQF7N4pLUWFXmZpoSCj8ufv/7OLUnxZ+9AYlutu05HgEWa8LBh3
	 mEJC5goJV4bmv565WAHwunrqT4Yv7idij1vATzeSc6Ph/20X5U0EosjovY4sZZ+3qeICA
	 dJZ+gIov5/r1JQPmlPX7NAC5W1RkiMUD+vVGFQp93bAgnx6wyBry8vs9hQJFJZh6m9Z0o
	 MGegw4IeaK/b4oHto9JyqsjUAiMh9GntVvq6rThFCtK0zP/M5IamXNBjsxCOylQ5BZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xiozGZEcxJj2v1hlQuEdYSO6blGRnADfhAPBlc7k/HI=;
	b=MiPJSZYjXPrvHeNZNg3M/TW7VgQ1Gfaxytg9jx9T5Xw91S/oV+otHHiCogKvJycGJ/mQ
	 SAzy4DlxtYr4GXYXmvFZIs1Yz1nfi3Y1LnyEV47b9Jj8gLjID7fNRPdMxLtJWd2Cuugi4
	 /VF7AbUVTCARbAgKeZ29n+hK7a021cFNbDcoJVi3ij+Q486DUOzYedaeWMc1e93mv04Sl
	 tKimFMp/u3hHb9qEbumNlTTzMeQGz25TF2wOflTG+o9MrW8Bfw6KrZt8qEP74z78ZJ3SS
	 t3q14zhmsGHLqpThlPDfMlt2CSgGti3MvBzwofNHdNTK8FLH4GumDW7A/p8PozTKsCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvmFXkAb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79EF606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvmFXkAb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12EF91F000DB;
	Fri, 18 Dec 2026 16:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611723;
	bh=xiozGZEcxJj2v1hlQuEdYSO6blGRnADfhAPBlc7k/HI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SvmFXkAbXrxJULJpM/yCEK+2BJz64WO6T3n0OvZVX2AdXbYFfwTYqEswBGPp0/aaE
	 q58pXbAtGxBRTmoJ+BV9yWh4Oe1ayQbDQHGbRc95IHIgPDa94gW7qYjYTNQ++RMX1H
	 NuhOIHIV6nzLttNGQRUxNmWlz98YwQT9LVuhDwRuYfFqrcp4kkGgSOZoM8CBSAeIk+
	 YL0UbDdKTB0OIr4nCbr2b3DkBOJS4E82kfdyc9I3Hv3NFidv8HPsWOqfCFt5DPH5FA
	 EjWwhuNBr5+jtf82EyWh3ngRr5Nwz2hluZ4MAcjreDqIkIvrHYCXI+L3YciLrC07OA
	 eKKFM+YjSgQyA==
Message-ID: <sashiko-outbox-278183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/13] drm/panel: panel-hitachi-tx10d07vm0baa:
 Convert to mipi_dbi_write_seq_multi()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218162507.144870-4-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
 <20261218162507.144870-4-clamor95@gmail.com>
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
Date: Fri, 18 Dec 2026 16:35:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel: hitachi_tx10d07vm0baa_disable() skips sleep mode on
  error
--

commit 69853fefcdde032560aeae259518ee4704bce181
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/panel: panel-hitachi-tx10d07vm0baa: Convert to mipi_dbi_write_seq_multi=
()

This commit removes the local panel_dbi_command() macro and converts
hitachi_tx10d07vm0baa_enable() and hitachi_tx10d07vm0baa_disable() to use
mipi_dbi_write_seq_multi().

> diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/driver=
s/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> index 8c17132728807..6a6c7cab5ff09 100644
> --- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> +++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c

[ ... ]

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
>  	return 0;

[Severity: Low]
Can a failure on MIPI_DCS_SET_DISPLAY_OFF cause MIPI_DCS_ENTER_SLEEP_MODE
to be skipped here?

mipi_dbi_write_buffer_multi() returns early once ctx.accum_err is non-zero,
so sharing ctx across both commands without resetting ctx.accum_err means a
transient error on the first command turns MIPI_DCS_ENTER_SLEEP_MODE into a
no-op while still sleeping 85 ms and returning 0.

Previously each panel_dbi_command() ran independently on a best-effort
basis.  Clearing ctx.accum_err =3D 0 before MIPI_DCS_ENTER_SLEEP_MODE would
preserve that behavior during panel disable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162507.1448=
70-1-clamor95@gmail.com?part=3D3
