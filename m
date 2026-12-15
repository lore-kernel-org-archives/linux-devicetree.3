Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341909;
	b=nrMgcAi0dvSWB7eBmS/x8zaNJS4aNQ3OnKXNiBrTh0oBhDP5k5sl1JWdSNMmJxJbqJ/W
	 sdRhPwy6TU+LOdNAqyVKyjxVRlPTRsORDOyc3hVH9MzQxv04oQxQDEF5aikzpNGmzESAR
	 0olGieaXQ7nGQ+L7bywUmXISwRVzEXqxbYWm5gsMtyp72JGzunrLqQvwWqGY/J2fG4yk3
	 Eu87J9QiB8/vKIIdVBH2NQ8uQVSFTEeV3mWkwVX8MCmx3fajk6YdVRuTsw6BCVSkGndG4
	 PQP27NLay0MQJbpgOKYOV9KVzg0yTpV594aYCsHa9HAeLJBY3pDIZP1CWL3gDc3lPQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J/IbfVynMiZGMJoLh1ixJGvFCBdNPlA+P9NP7alsi+I=;
	b=xl8RBlpZOVaxm8qyUrGlTWZfKYBKXOkd+YAMxWDTxNNp3IcfBreZDAFOY4X36qU/X5DD
	 UTaXNy1/6DC/Qwzuk0wpFUFN00sCxEsvS9Vpzdjhuq6ySDXVUvYAbtu4s6sT9YnQDJgXU
	 +6ieq30CoExn5eNDjW2m0jFzUpv5ZIZS4Mvu7GVoSPtTV1KdKhMiRg+rEn74DD+5yWvq5
	 dE2ew86I+XGhBTZR8cWCwBVqZaVCIKV3snmn9mSKnjLljf3bt9eQI+TpeYS15ix506oEv
	 1/wX1h5DU462rCp0PmrDNiQVneHsyvfimwCFhf8uRLKbPIyreyKpMPWSYEFK7HX73Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJtK4cIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0E5606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJtK4cIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6481F01564;
	Tue, 15 Dec 2026 13:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341909;
	bh=J/IbfVynMiZGMJoLh1ixJGvFCBdNPlA+P9NP7alsi+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kJtK4cIBb5XJ/sLgZiH50KaOf/jJS3C8w2z3X5h/S6dBIY5Oj8k54onfbhpqsMsH5
	 QqJXq8TcQRuF/VmzMtUF7a8uPfa0bAFT2Koqew53BIbXSYCBSIPzqhlmhCzN8pASx5
	 p+lSmly0mTdq7+yJs5J7X72B6OYYwT6YQ56ssBXOZ/pl4MskTc5WO/DzWJlQa5yWrw
	 //qcdJFE5LQeXJau6VdBaeOqhiiDcxSdi5AUJU9KHAZ9vvhxkiLToK95zAMxQzhNyp
	 avScMn+Uecydj51jSu9BV7ILo+EqBJaYlZRAfhYnj71lhSFxjIVKUqbcb+31c17zA1
	 XuxHkBEOkaUIw==
Message-ID: <sashiko-outbox-270692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/23] media: mali-c720: Add format handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-5-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-5-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:38:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] media: mali-c720: duplicate v4l2_format_info() fields with
  inverted bpp units
- [Low] media: mali-c720: format match validate helpers return int
  instead of bool
- [Low] media: mali-c720: mali_c720_mbus_code_supports_fmt() embeds 0
  wildcard
--

commit ba07b079f4e92330ac034b03c6f7e7a0edcd4460
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add format handling

This commit adds media bus and V4L2 capture format definitions, buffer layo=
ut
configurations, and format lookup and matching helpers for the Mali-C720 ISP
driver.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-formats.c b/d=
rivers/media/platform/arm/mali-c720/mali-c720-formats.c
> new file mode 100644
> index 0000000000000..a4a1ae8932788
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-formats.c
> @@ -0,0 +1,452 @@

[ ... ]

> +static const struct mali_c720_v4l2_format_info mali_c720_v4l2_fmts[] =3D=
 {
> +	/* RGB formats */
> +	{
> +		.fourcc =3D V4L2_PIX_FMT_RGB24,
> +		.mbus_code =3D MEDIA_BUS_FMT_RGB161616_1X48,
> +
> +		.comp_planes =3D 1,
> +		.bpp =3D { 24, 0, 0, 0 },
> +		.hdiv =3D 1,
> +		.vdiv =3D 1,
> +
> +		.supported_mask =3D BIT(MALI_C720_CAP_DEV_FR0_RGB),
> +
> +		.buffer_cfg =3D &mali_c720_buffer_configs[MALI_C720_BUFFER_CFG_3SEMIPL=
ANE_24BIT],
> +	},
> +
> +	/* YUV formats */
> +	{
> +		.fourcc =3D V4L2_PIX_FMT_NV12,
> +		.mbus_code =3D MEDIA_BUS_FMT_YUV16_1X48,
> +
> +		.comp_planes =3D 2,
> +		.bpp =3D { 8, 16, 0, 0 },
> +		.hdiv =3D 2,
> +		.vdiv =3D 2,
> +
> +		.supported_mask =3D BIT(MALI_C720_CAP_DEV_FR0_YUV),
> +
> +		.buffer_cfg =3D &mali_c720_buffer_configs[MALI_C720_BUFFER_CFG_NV12],
> +	},
> +};

[Severity: Low]
Can struct mali_c720_v4l2_format_info drop comp_planes, bpp, hdiv, and vdiv
and reuse v4l2_format_info() instead?

v4l2_format_info() already describes V4L2_PIX_FMT_RGB24 and V4L2_PIX_FMT_NV=
12
(as used by mali-c55).  Reusing the bpp field name here for bits per pixel
instead of bytes per pixel as in struct v4l2_format_info also invites 8x
stride or buffer-size miscalculations as more formats are added.

> +
> +int mali_c720_validate_mbus_format_match(const struct mali_c720_mbus_for=
mat_info *format,
> +					 const struct mali_c720_mbus_format_match *match)
> +{
> +	return (match->type_mask & format->type) &&
> +	       (match->depth_mask & format->depth);
> +}

[Severity: Low]
Should mali_c720_validate_mbus_format_match() and
mali_c720_validate_v4l2_format_match() return bool instead of int?

Returning int 1 for valid and 0 for invalid from a validate helper conflicts
with the usual 0/-errno convention and makes it easy for future callers to
invert the check.  Changing both to bool also matches the sibling predicates
in this file.

[ ... ]

> +bool
> +mali_c720_mbus_code_supports_fmt(const struct mali_c720_v4l2_format_info=
 *fmt,
> +				 u32 code)
> +{
> +	/* Display all formats if no code is provided */
> +	if (!code)
> +		return true;
> +
> +	return fmt->mbus_code =3D=3D code;
> +}

[Severity: Low]
Does the !code wildcard belong in mali_c720_validate_v4l2_format_match()
rather than mali_c720_mbus_code_supports_fmt()?

Treating code 0 as a match is VIDIOC_ENUM_FMT enumeration semantics, but
mali_c720_mbus_code_supports_fmt() is exported as a general compatibility
predicate and used for link validation, where it would silently accept
code 0.  Moving the wildcard check to mali_c720_validate_v4l2_format_match()
keeps this helper strict.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D5
