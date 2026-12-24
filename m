Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102437;
	b=wBWuxIafq55cbHOwYeSgMdKeGjdMUJqrCfI+TzyuP09IzQZh56dUzdIP0Y7xa3/uSbs7
	 PIHqZwqnGVBlp62xeY7P2Ly06qK4ZLpJlbzZi3Kb72bRhaKf4TEp1cS//AfheHnxpDhH2
	 CAh0ky40ois57MUX99O+M9YLdtyLXxDL/hmPLDy2XkLDdiSBzSiJ7NOoPwaHmyJhFrrfq
	 6Sxof11CKzICzGMdLMCnLwAud2onOrcQHqKWICXLg9R7QWeum2pNicyybfav8mJDScn5M
	 9UjD0E2US1wZwUqCEGzYtnWp9HzXgZ/22/MgBu7RH711xo9hlfjaDrkDse529o66/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ywDsRM3xkOvx03NAT98PEaMGNTM9G7DBWzw8gE15RNw=;
	b=FnAZTiPCCcE1tjhesfxsg6hChjaTrLLFZ/YHUGNii0ZGCgHvmsbWwaGF/RED0m+CjyOg
	 /IJthXNZlLJ+mFr1srGbTN9gCexelLKyIu8Dbh8c0uM5XL2xvvh6wnMzJq3XfWQ01WjTl
	 5xc4C0W6FSOi1PLLgpzdlKB+77Bk4/1+O+BY3FfVRcAHeSMI2sctZEmK5WAuGbvYl+uZA
	 3L6rhuaHp3RqOH+si29I9vT7pY24bMijklEhysZ+AoKGZQdclOFytOhtZVeXwU3e84msS
	 5Z2PWikUoAX3aWqKCqa90CulLSu5el7YqGv9PGHHFeEsn3OEyZfjy0krfAcT1c6bcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJ6zmM5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B435606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJ6zmM5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F891F000DD;
	Thu, 24 Dec 2026 08:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102436;
	bh=ywDsRM3xkOvx03NAT98PEaMGNTM9G7DBWzw8gE15RNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TJ6zmM5SAvZCpXosYsjHCBdrDpXJt8RtffcxLr9BJuhd+XMAuq4t2KkFO+Px5oUEN
	 uGPOi43NOuNb1ZokP200NRvyalBOmVu5tNhgyYfZtPaopsddEi5LD0LbwiFwLHl9pa
	 DHXR8sSSFiSAsvg3DYXyrf6svICZPDhhgQc1mvqLmUESJHMEcO1ND2gXG3Cf09ZPp7
	 VwfrgKUTTYPhj0nmp/mqmqdBm5g813oFAQI0ixPg9mTA6zJHMGJXpxgmbaUHp6zZXg
	 Pevwg4npBm8hzhCvdStGvahXv7HPOc8oP678zfMYF+MFyEZCLkhYSjpeWf/S3K30kG
	 trSqLmCnAzfjA==
Message-ID: <sashiko-outbox-287084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] drm/panel: himax-hx83112a: Add Retroid Pocket Duo
 Lite Top Panel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-duolite-top-panel-v1-5-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
 <20261224-duolite-top-panel-v1-5-a06d7cbf8022@gmail.com>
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
Date: Thu, 24 Dec 2026 08:53:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/panel: duplicated gamma LUT payload in
  retroidpocket_duolite_top_on()
- [Low] drm/panel: retroidpocket_duolite_panel_top_desc is not declared
  const
--

commit 89e5064f393dba0bc6cb35f44c2a8bb03eb1fe0f
Author: Aaron Kling <webgeek1234@gmail.com>

drm/panel: himax-hx83112a: Add Retroid Pocket Duo Lite Top Panel

This commit adds support for the 1080x1920 top panel used in the Retroid
Pocket Duo Lite, including its initialization sequence, display mode, power
supply sequence, and device tree match entry.

> diff --git a/drivers/gpu/drm/panel/panel-himax-hx83112a.c b/drivers/gpu/d=
rm/panel/panel-himax-hx83112a.c
> index 61f1c5908b219..d0f7a160bf484 100644
> --- a/drivers/gpu/drm/panel/panel-himax-hx83112a.c
> +++ b/drivers/gpu/drm/panel/panel-himax-hx83112a.c

[ ... ]

> +static int retroidpocket_duolite_top_on(struct mipi_dsi_device *dsi)
> +{

[ ... ]

> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETBANK, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETDGCLUT,
> +				     0xff, 0xfa, 0xf5, 0xef, 0xeb, 0xe6, 0xe1, 0xd7,
> +				     0xd2, 0xcd, 0xc7, 0xc2, 0xbe, 0xb8, 0xb3, 0xae,
> +				     0xa9, 0xa3, 0x9e, 0x95, 0x8c, 0x83, 0x7b, 0x73,
> +				     0x6b, 0x63, 0x5b, 0x54, 0x4d, 0x47, 0x40, 0x3a,
> +				     0x33, 0x2d, 0x26, 0x20, 0x1a, 0x14, 0x0e, 0x09,
> +				     0x06, 0x04, 0x02, 0x01, 0x00, 0x03, 0x56, 0xaf,
> +				     0x24, 0x3d, 0x14, 0x0e, 0x1d, 0x5a, 0xb8, 0x3a,
> +				     0x40);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETBANK, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETDGCLUT,
> +				     0xff, 0xfa, 0xf5, 0xef, 0xeb, 0xe6, 0xe1, 0xd7,
> +				     0xd2, 0xcd, 0xc7, 0xc2, 0xbe, 0xb8, 0xb3, 0xae,
> +				     0xa9, 0xa3, 0x9e, 0x95, 0x8c, 0x83, 0x7b, 0x73,
> +				     0x6b, 0x63, 0x5b, 0x54, 0x4d, 0x47, 0x40, 0x3a,
> +				     0x33, 0x2d, 0x26, 0x20, 0x1a, 0x14, 0x0e, 0x09,
> +				     0x06, 0x04, 0x02, 0x01, 0x00, 0x03, 0x56, 0xaf,
> +				     0x24, 0x3d, 0x14, 0x0e, 0x1d, 0x5a, 0xb8, 0x3a,
> +				     0x40);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETBANK, 0x03);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETDGCLUT,
> +				     0xff, 0xfa, 0xf5, 0xef, 0xeb, 0xe6, 0xe1, 0xd7,
> +				     0xd2, 0xcd, 0xc7, 0xc2, 0xbe, 0xb8, 0xb3, 0xae,
> +				     0xa9, 0xa3, 0x9e, 0x95, 0x8c, 0x83, 0x7b, 0x73,
> +				     0x6b, 0x63, 0x5b, 0x54, 0x4d, 0x47, 0x40, 0x3a,
> +				     0x33, 0x2d, 0x26, 0x20, 0x1a, 0x14, 0x0e, 0x09,
> +				     0x06, 0x04, 0x02, 0x01, 0x00, 0x03, 0x56, 0xaf,
> +				     0x24, 0x3d, 0x14, 0x0e, 0x1d, 0x5a, 0xb8, 0x3a,
> +				     0x40);

[Severity: Low]
Can this identical 57-byte HX83112A_SETDGCLUT sequence for banks 1, 2, and 3
be shared in a single static const u8 array?

Because mipi_dsi_dcs_write_seq_multi() defines a block-local static const
array at each call site, repeating it three times emits three copies in
.rodata.  Writing a shared array with mipi_dsi_dcs_write_buffer_multi() over
banks 1 through 3 avoids the duplication.

[ ... ]

> +static struct hx83112a_desc retroidpocket_duolite_panel_top_desc =3D {
> +	.mode =3D &retroidpocket_duolite_top_mode,
> +	.mode_flags =3D MIPI_DSI_MODE_VIDEO | MIPI_DSI_CLOCK_NON_CONTINUOUS,
> +	.supplies_desc =3D retroidpocket_duolite_panel_top_supply_descs,
> +	.num_supplies =3D ARRAY_SIZE(retroidpocket_duolite_panel_top_supply_des=
cs),
> +	.init_sequence =3D retroidpocket_duolite_top_on,
> +};

[Severity: Low]
Can retroidpocket_duolite_panel_top_desc be declared static const?  Leaving
it non-const places the descriptor and its init_sequence function pointer in
writable .data instead of .rodata.

Making struct hx83112a_desc instances static const and changing ctx->desc to
const struct hx83112a_desc * would keep the descriptors read-only and remove
the const-stripping cast on of_device_get_match_data() in hx83112a_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-duolite-to=
p-panel-v1-0-a06d7cbf8022@gmail.com?part=3D5
