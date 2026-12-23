Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028011;
	b=vCvg6ND4Rvxo0oSZlZXESdSIQ4/GWafLYXfIUsClkx7Hl3pcf7gvFXAjNrYxnNlZM8w8
	 9n97QFHktyCAQZ2AM6ar2Zp8H2BL0d2wHz1CyhhQvx2PHdBbxRJ51R9+raZo73DUqYQpu
	 QSv9rFLQEKcUuWarEnj6u6MfCXRt5pXc3qTNGNFov1vNbgDmcez/bEI282IdcIT2j5GDR
	 IV5KYUIQc14zxW0+2R2uTNYUuk74YN4A4Rv7SvepZ88vQCl3z6+zO/vA8tKVPaY+aM00m
	 /+cucKyfDCrwRSeaaC6phAg3RPR6yg8QnQurY7YxiL3p60mxOTG3h6Uoy8BbNMuLWdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QlJGC09nVf9UcqmWH7LJcUsMwwuhpPEBS4hm3AyeyDk=;
	b=1PinkPDofXYCJ6IOyTOjteFBYxEaHbGZbXs1JGDy5jLiIHwBpL7C7u6nxAU65q65pqg4
	 VwNwbbjATHoq4b3CbdlrtvgJZ+PGtcUT24vfLzTPU+Sl/x0V/+We4W7fVWvGpyUVJBj5X
	 ZX6jK95+NYCcusxzVsYSrZP+YgJuUGfM0lEBJc4M28UU+lJueQkL8wJd/kcF+ZHD5X3+4
	 E/dYVKLGxUdj4ieihlFkdsR9AYiHWR+IFZ1OOZkmmsUAQTUpjcWEyw2s+L5QYbf3P6PIA
	 V0/lSD6bJed3d2lm18urdNVouIRNFZ3Ip5qJ/X7iLAKqfdk+F+iweyd0bXg5XtOWddQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1leZw+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17168606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1leZw+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779A41F000D9;
	Wed, 23 Dec 2026 12:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028010;
	bh=QlJGC09nVf9UcqmWH7LJcUsMwwuhpPEBS4hm3AyeyDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l1leZw+5mqEa0xEjZoGa7cAjynxRvCBUcfMmxU2SYTYj56fDzim7HL6U3oGxsvwBQ
	 CJKPS0X0g/f4Wh1PWi3WxmVpWOH7C9nc/ndgO7EqhXpXIddNvG3QTv2U/NIoJFyimv
	 lntwno5qQukbZa2U/hrdAjLIFqPwRZOp48I0wukEjlw8AOyX0GngBXaD9szWQDzfQ3
	 /oCiIKYHOSn/yfJny6GCOw+JuzqCaLnh4V4YYaa6vNf8+SVRl6RFR1WWK2kTpJO4y2
	 faG/p77WYcQeBXKdshSLViBRTLLWWsIvA1551pjd/8sq6RfJxqelPfljhKcFLX5dUl
	 lP2Y24fBtPW/Q==
Message-ID: <sashiko-outbox-286066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 01/13] drm: renesas: rz-du: Count all registered
 encoders for the possible clones
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <9f80389217d5b644a27fe27a11190220c06e4d9d.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <9f80389217d5b644a27fe27a11190220c06e4d9d.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 12:13:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/renesas: rz-du: possible_clones masks missing
  failed-encoder cleanup
--

commit 00686d0a266ddfb2587a1829750801e93ca182a4
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Count all registered encoders for the possible clones

This commit changes rzg2l_du_modeset_init() to compute the possible_clones
mask from dev->mode_config.num_encoder rather than the encoder count
returned by rzg2l_du_encoders_init().

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/d=
rm/renesas/rz-du/rzg2l_du_kms.c
> index 07171f2f3052f..7d2a8b2cd739e 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> @@ -455,7 +455,7 @@ int rzg2l_du_modeset_init(struct rzg2l_du_device *rcd=
u)
>  		return -EINVAL;
>  	}
> =20
> -	num_encoders =3D ret;
> +	num_encoders =3D dev->mode_config.num_encoder;
> =20
>  	/*
>  	 * Set the possible CRTCs and possible clones. There's always at least

[Severity: Medium]
Does using dev->mode_config.num_encoder mask missing cleanup of failed
encoders in rzg2l_du_encoder_init()?

When drm_bridge_attach() or drm_bridge_connector_init() fails with a
non-EPROBE_DEFER error, rzg2l_du_encoders_init() skips the output while
the encoder allocated by drmm_encoder_alloc() stays on
dev->mode_config.encoder_list.

Widening possible_clones silences drm_mode_config_validate(), but leaves
that orphaned connector-less encoder exposed to userspace and advertised
as cloneable with working encoders.  If drm_bridge_connector_init() was
what failed, the attached bridge chain also stays pinned until release.

Because drmm_encoder_alloc_release() warns if drm_encoder_cleanup() has
already run, would it be better to use an unwindable registration in
rzg2l_du_encoder_init() and call drm_encoder_cleanup() on error instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798024270.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D1
