Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342590;
	b=MOZl2C0g1pSMJrAL5yYwNPxh9uHQbrkOqC+HbYdudI+ofyh6v3A19sOf8li1j4RJtvTg
	 a9Q6rfwjB5xJBFV/0jvZ83cKoXu5A3+76wAqGhI6I3zzpMsRwV44MZGSRT0FZFcIN9Q2N
	 WwDUHy5iNmFjoKJe6utKjy2/5gBldoUbmsKuXjhp9kz+dHX9iJ9fTeMh9XvtTJKEIHae3
	 +zshWggOTaQWlY8J7QK7t1QX3TIq70Xr+7fPBttk5kMFyQFJKwbyDzys/nCagB+W2bOVw
	 8FXmRbgmoFGmxyVY/S/SBsIqAHLh0t5eN2Sj0PvPAdcz0p/WFfD4lRQCMs/OuVb0wbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HwzV6zhYi2sURiITBWwt8SfR5XVnlf45FJpYTU8GtKc=;
	b=dme2mpjSmDLHF5vN0+8mEpehVYXKBn7qRXpJ6AwoQaI5LJ7WRgBlWT5CNPrv0K6Wek+l
	 VMSYiXcpjLw0MgVUtv8Ughpv+3NPcZFZjmehwsllNUhQtfwX4mcC1zfcV1SE8BO/gx+tF
	 wKWEYqziG3QXYbE8/oyFe5H67Mpvn2GTUhlfGZLt6ak3KZ/6gingznkprEFDGQsP5D1l/
	 TsVqjUeDshFNczYbIt5/KpNUt0VSfo1ezGHGDhBhv6kwr1Htrf0oEdv20naHFAyFA3IyS
	 g2ZcEXSX6dtQkQy3gCRVsFruZvRndI2nWX9sRmGZ5JkqeQ1H21IRJgyBCfK2EpPgAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxWSzHBv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05B9606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxWSzHBv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311AE1F01564;
	Tue, 15 Dec 2026 13:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342590;
	bh=HwzV6zhYi2sURiITBWwt8SfR5XVnlf45FJpYTU8GtKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZxWSzHBvlQcFyzODXDA/KdoA1b37gOEI6MxiS158jNV/qwlxK7lrSu8TB0eRbgHiT
	 oJO2fxIXqNc7DeeUBLVCWJJdUiogRDSAdH/FFSIV74kkmPR2ii0ZwMy0A9dYQaoSb8
	 OfXLPoLpVtD5JrgOyQR/HlGdQSiV73Lb0YoJE/c2iUALk7oLRiX++f0gNBGqbOs9Ou
	 KeKxpBsSGY7MM7oVbR7QDtuwUgcfNtq59MrvnUugvwNUL6AA+lBXWUgUfnqF5aKu4B
	 bgDgudJrH2LnQixlW0yfPmdtWJGstTFv/ZwNoE4eUURj0vvZsDQOinQk+6EfzBjyRt
	 okMO12p6RIULg==
Message-ID: <sashiko-outbox-270721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 22/23] media: Documentation: Document Mali-C720
 parameter settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-22-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-22-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:49:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] media: docs: non-standard void pointer arithmetic in Mali-C720
  params example
- [Low] media: docs: missing kernel-doc for Mali-C720 param updated_mask
  enums
--

commit 019b94ae2ee1e09bc1ba0f34dd64c09a0671dcf1
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: Documentation: Document Mali-C720 parameter settings

This commit adds documentation for Mali-C720 ISP parameter configuration,
including the parameter capability control, media graph updates, and an
example of populating parameter blocks.

> diff --git a/Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.=
rst b/Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.rst
> index 1d19183cc07a8..0c2a427da23a7 100644
> --- a/Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.rst
> +++ b/Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.rst

[ ... ]

> @@ -34,6 +36,76 @@ capability control
>  For details of the statistics, see the statistics blocks defined in
>  ``mali-c720-config.h``.
> =20
> +Configuration Parameters
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

[ ... ]

> +Each block-specific structure embeds an ``updated_mask``. The correspond=
ing
> +``mali_c720_params_*_mask`` enum defines bit positions: set ``1ULL << va=
lue``
> +for each field or group of fields to update. Other fields retain their p=
revious
> +configuration.

[Severity: Low]
Are the mali_c720_params_*_mask enums missing kernel-doc comments in
include/uapi/linux/media/arm/mali-c720-config.h?

The parameter block structs cross-reference &enum mali_c720_params_*_mask,
and this page pulls the uAPI types via kernel-doc, which skips declarations
without /** comments.  Because none of the seven mask enums have kernel-doc
comments, they are omitted from the generated documentation and those
cross-references remain unresolved.

[ ... ]

> +    void *data =3D (void *)params->data;

[ ... ]

> +    data +=3D sizeof(struct mali_c720_params_awb_gains);

[Severity: Low]
Does the void pointer arithmetic on data prevent this example from compiling
in C++ or strict ISO C?

Pointer arithmetic on void * is a GNU C extension and fails to compile in
C++ (such as in libcamera) or ISO C with -pedantic-errors.  Since
struct v4l2_isp_buffer already defines data as __u8 data[], declaring
__u8 *data =3D params->data; avoids the cast and makes the example portable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D22
