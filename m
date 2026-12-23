Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028039;
	b=K49iu0nf1/UCmJjJtBqwNhfI+jlHDci8FKlBbK5fyNE396HqFpPSesLn6EOtphyUX/mZ
	 Ql93Y3+Ie6Uskpf+jVyLyRhBuTuIQ+HaLHz72ZELXTbkZ6FoUpe4HMSOu5PJYK1Zs+YnJ
	 t50ItEkCmVymTZew+WbcK1z/ZIMmc49+ymkMODAartjYEYtLK+E3OGcB4udiL8JWfirW6
	 IxiFdjEe71hT3MHei2BbmZFmb0vhR2OXwW4Pa9wjuhMMgFXAZ8J8gjn633F/Dym8O0k3o
	 LVvkTw0rnmUCC9aEsZBZwjVnRRGYSTyGqcKJt1hem77GtFjJR41YqlgXgXSI9oP6MKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b3pwmIyiNhKM96b7OhuMGZOx7AtlZy4jlqsLQ7SD/Zs=;
	b=B8SbUdsiALRi4NLyHBzT/LDOnXcA/tKU0KU9EnUF9nXezLGRf/or9a/1h5gQZ87twh2n
	 Bjtryyz7m3o/oo5WBHrK9oZQpt1ZkPXQlc0C08xuyUQ4+6+3uoLnYmwHF5kxpzO5t/1PJ
	 usBu95QUYQuSz+/hgYXpjLyzKtHvPvgIg2A8A8h4NhmIWvMEsMUaQRg3qTE4vwJDcUzbN
	 Z9t/U+eh6S1pIgITa/EwnLhPuZZ7GpWro1070smduJHAMXLERJ5YVamA3ascWRJL4ReRn
	 Pc5HfGWLensJvIHDjmMAHfF5RRi/xrYBOAeNAtwwiEuNyRVXi8frf21Ah9GavD8VJIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5vumGUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB342606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5vumGUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89C1E1F000D9;
	Wed, 23 Dec 2026 12:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028038;
	bh=b3pwmIyiNhKM96b7OhuMGZOx7AtlZy4jlqsLQ7SD/Zs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c5vumGUxF3YyN2A9mmOhRQIY14n49F0bBCcz8bDX5NU7TrPUIGSZhIVVnb+URKLV5
	 N2/5iZqdXzHBAfQSv8K1F/hpe3JfWmPMcDAFNHlITptGhxvxoQ4OAYjEwYqgHq8aWQ
	 JxJPhiIOrw85NgSsWx43VPrb/ovPJPA9cl+dHApXSUw4RFNfQCcDY62uF6sRQqlqVi
	 tBS7KvubXtMkv/rnIV5wvpt+3VleFiF14yMyeeSwgYrdcMem9fn8MmVrCimDPIzq5W
	 P4kIaS5246Tes35kjtYtebLTmFflmFmpemH5PFgceF7p7mg8Lrq7w2CppWiHi86RhM
	 Regb2S0GxwKgg==
Message-ID: <sashiko-outbox-286068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 07/13] drm: renesas: rz-du: Make the CRTC index
 relative to the DRM device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <d0f321752f97437d9ed06c1cee93b0afc2d80f27.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <d0f321752f97437d9ed06c1cee93b0afc2d80f27.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 12:13:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm: renesas: rz-du: possible_clones includes cross-DU encoders
--

commit a8bac43a653e5818c09845450083f41671cf9e7c
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Make the CRTC index relative to the DRM device

This commit adds an index field to struct rzg2l_du_device and uses it to
offset CRTC bitmasks in rzg2l_du_vsps_init() and
rzg2l_du_modeset_init_finish() for multi-DU DRM devices.

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/d=
rm/renesas/rz-du/rzg2l_du_kms.c
> index 67690a5926d81..ab99c17edf58c 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c

[ ... ]

> @@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *d=
ev)
>  		const struct rzg2l_du_output_routing *route =3D
>  			&rcdu->info->routes[renc->output];
> =20
> -		encoder->possible_crtcs =3D route->possible_outputs;
> +		encoder->possible_crtcs =3D route->possible_outputs << rcdu->index;
>  		encoder->possible_clones =3D (1 << num_encoders) - 1;
>  	}

[Severity: Low]
Should encoder->possible_clones also be restricted to encoders that share a
CRTC?

Once multiple DU instances share one DRM device (such as RZ/G3E later in
this series, where LVDS0 uses CRTC 0 and DPAD0 uses CRTC 1), setting
possible_clones to (1 << num_encoders) - 1 advertises encoders with
disjoint possible_crtcs masks as possible clones via drm_mode_getencoder().
Atomic modeset still rejects invalid cross-CRTC bindings with -EINVAL, but
the reported bitmask violates the struct drm_encoder.possible_clones
contract and makes the adjacent comment inaccurate.

Computing possible_clones in a second pass, setting bits only for encoders
whose possible_crtcs intersects the encoder's own, would keep the mask
accurate for multi-DU devices while leaving single-DU behavior unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798024270.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D7
