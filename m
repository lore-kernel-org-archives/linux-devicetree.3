Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990219;
	b=C/U54FNZkTMnApTV/2LfaYz4+7V+Ph5MP2s8HuWqnoix/78tU4ykESYGRq152PXPws0Z
	 BOeTUve7mxctu2evnb7Xal7j/Q3yPUsRDN5gsI/3+9+AIB8en0eUUSgvXjlVoHA/rAwOJ
	 D5WcIB0o2iNlcr2glhd0Kpz11RHKe6H36ZdisP6taCMA1OIjjPhgZcNnqw7+5DqOU2dkz
	 +cehg3i0UICO6XScow8rjrKo1HpH9bqSqPOpF9EYPItNRAnvPFU5bna3+gJzXhg4c0EJN
	 dyvIdOH8CC7iVzu4vtehjjUlAYQQxYZlFU5glaGcNUfwhEGl0MGI/idlTOCecuAqjFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5fFU3k9UzkWxxtG8+ViJLiNPk1np/jMKJrsAn/IPSTU=;
	b=GsPMlhwx4j1oIt+B62374IkI8qsu9TB9nZAbqcFoXD0PKya3sdyXXNyyr6NxrX3KVv9l
	 E5/RLYtgL319eTlIYeKZsECo6bA/azo3EihMM89itQyC43MTLIWL0sexkPIfB/CbsB4lG
	 eQa9eNCqJA5skK/vFQTwIovxhQ4GjE6cyGMnEt8Iinu/K7rOdOuJp72FOwVLeliyu9/rL
	 i0D1UeEZXdg2xujvx40AjN83nTowHxic2aAiR7ffDFW0EFVacW80gUw4kytwro5ToKq4x
	 IWnin2vJMU10a8BEiJj/XYQCfWDzfC4UFxfuMPab/N8CE0nSxqWyhBvY3SSpATqFOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f92EgMKv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5072D606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f92EgMKv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCBAE1F000D9;
	Wed, 23 Dec 2026 01:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990218;
	bh=5fFU3k9UzkWxxtG8+ViJLiNPk1np/jMKJrsAn/IPSTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f92EgMKvu8uK8GiGy1jvOEuYBZyq0ACWyc3DW+ulebR5kCDlDr6dZVa27dMtT7G6i
	 uaIhMx0TgP+hNQ9wLsW7YtnRlJT87ySt1MmUs79A/taev5D9Eo72ZgLRkLBqftyBQd
	 KKN8Z9WPVr7m7hyGKj5htwRkFuVBV/wEtLz/K3d3DD+gsFNhlDp4AkCiyFlSH6+vi8
	 bFVMA3clOQgX1M7fOwhyEIf82OeNdlehNp2Rh4QJfxtMyGrrs6rR0pi4VhVcE7osZd
	 Hp1G+tBciFCyiFm3xx8ywu/vEnMxEWCra7SvyXIU3fBOMh6MWgvsaNB31ICiI7ENoB
	 M9M9JjhywmdFw==
Message-ID: <sashiko-outbox-285237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] iio: adc: ad4000: Add support for ADAQ7980/88
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Santos" <jonathan.santos@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <8d38f8369edca6daff2768dbd627d3377b8b6ee0.1797985718.git.Jonathan.Santos@analog.com>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
 <8d38f8369edca6daff2768dbd627d3377b8b6ee0.1797985718.git.Jonathan.Santos@analog.com>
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
Date: Wed, 23 Dec 2026 01:43:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iio: adc: ad4000: ADAQ7980/88 t_conv_ns below max conversion
  time
- [Low] iio: adc: ad4000: ADAQ7980/88 max_rate_hz uses MEGA/KILO instead
  of HZ macros
--

commit 859ff929a4a8ac8b29a014cecea009ce8dbdf20a
Author: Jonathan Santos <Jonathan.Santos@analog.com>

iio: adc: ad4000: Add support for ADAQ7980/88

This commit adds ADAQ7980 and ADAQ7988 chip info, timing specifications,
and SPI/OF match table entries to the ad4000 driver.

> diff --git a/drivers/iio/adc/ad4000.c b/drivers/iio/adc/ad4000.c
> index d9e759d33fbf8..b17ae92fde60a 100644
> --- a/drivers/iio/adc/ad4000.c
> +++ b/drivers/iio/adc/ad4000.c
> @@ -157,12 +157,24 @@ static const struct ad4000_time_spec ad7983_t_spec =
=3D {
>  	.t_quiet2_ns =3D 0,
>  };
> =20
> +/* ADAQ7980 */
> +static const struct ad4000_time_spec adaq7980_t_spec =3D {
> +	.t_conv_ns =3D 550,
> +	.t_quiet2_ns =3D 0,
> +};
> +
>  /* AD7980, AD7982 */
>  static const struct ad4000_time_spec ad7980_t_spec =3D {
>  	.t_conv_ns =3D 800,
>  	.t_quiet2_ns =3D 0,
>  };
> =20
> +/* ADAQ7988 */
> +static const struct ad4000_time_spec adaq7988_t_spec =3D {
> +	.t_conv_ns =3D 1000,
> +	.t_quiet2_ns =3D 0,
> +};

[Severity: High]
Are adaq7980_t_spec.t_conv_ns (550 ns) and adaq7988_t_spec.t_conv_ns
(1000 ns) set too low for these parts?

ad4000_prepare_3wire_mode_message() and ad4000_prepare_4wire_mode_message()
use t_conv_ns as the minimum host SPI delay after raising CNV before
clocking out data, without polling a busy pin.

Because the ADAQ7980 and ADAQ7988 integrate the AD7980 (710 ns max) and
AD7988-5 (1200 ns max) PulSAR cores, waiting less than the maximum
conversion time lets the readout start before conversion finishes and
returns corrupted samples.

These entries should use values at least as large as the worst-case
conversion time (for example reusing ad7980_t_spec and ad7686_t_spec), and
the commit message rationale should be updated accordingly.

[ ... ]

> @@ -486,6 +498,22 @@ static const struct ad4000_chip_info ad7988_5_chip_i=
nfo =3D {
>  	.max_rate_hz =3D 500 * HZ_PER_KHZ,
>  };
> =20
> +static const struct ad4000_chip_info adaq7980_chip_info =3D {
> +	.dev_name =3D "adaq7980",
> +	.chan_spec =3D AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
> +	.offload_chan_spec =3D AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
> +	.time_spec =3D &adaq7980_t_spec,
> +	.max_rate_hz =3D 1 * MEGA,
> +};
> +
> +static const struct ad4000_chip_info adaq7988_chip_info =3D {
> +	.dev_name =3D "adaq7988",
> +	.chan_spec =3D AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
> +	.offload_chan_spec =3D AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
> +	.time_spec =3D &adaq7988_t_spec,
> +	.max_rate_hz =3D 500 * KILO,
> +};

[Severity: Low]
As reported by Andy Shevchenko on v1 [1], should max_rate_hz here use
1 * HZ_PER_MHZ and 500 * HZ_PER_KHZ instead of MEGA and KILO?  Commit
"iio: adc: ad4000: Use HZ_PER_KHZ and HZ_PER_MHZ for sample rates" just
converted all other chip_info entries in this file to the HZ-based macros.

[1] https://lore.kernel.org/r/ayJ9kUKKEKffzO4R@ashevche-desk.local

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797985718.gi=
t.Jonathan.Santos@analog.com?part=3D3
