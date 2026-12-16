Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386090;
	b=Yj0ZeFBFFYTt9gA6+zeCH1vaxtN0A7Pgl8mTc6wTxK9LRY9XJl/jwevTvoWwlopMinVv
	 hlMGXgSz4WIYLLt4zI6VrnkRgbqJWG7lnjI+5sUB3RI8MnztfQcMyzpE4lMt5lXjGY4vi
	 MkIf3D6j0AHk5zvP1djD7zHBP1/BaabC+qfcxsV/coHpd64AqiSfzMqt0FeIjPOcuoZbq
	 NQbt2YP4KTuSt7T/xbRwdJcDqvtAd+AUmcn84QXhAYad6dnr4QaT/kMUKxfcKInDIpRPl
	 8HfCVeOfg3bYfQniTYg/00J5ep2fxDiprPXQVvqo+oITAi+tHFGhgvy5/qBVveRNJOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=909aSrEMVw3oCbwRHkaIKoDcTQ/tEvebpSW6TnNN6W8=;
	b=PIRvC00damC4dD86cahsNTGXNZEoK319YrD4VscfqG32ye3piUSXSxgypgOF/Of/CHEj
	 kGmRVk0AUdUKDUSlU8MK1qTII8cuCgkLv5eWhIEb7/Oy8HTajXT8o2hy8E0FAnLuqjKMB
	 VzTOK37nrIzmT5MUTlGihpn4yMGUXDvhf5R6SkZi5POzvVr82cQnxXTGo+Hjkp5tVAki7
	 9VigSDi2i0uRagcCsOCkiWdgCsgW+NjwrzjYUTrQB0PIc0BWSNaOUxNP3ZylCizw3/gMe
	 AOxiVUqw7tJQgkvUEyjdRKFvEtsVBpFFBlfmx04ZapxxpmDWdbGE/36zq6fL14aL0Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRKNpHYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DA0606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRKNpHYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73CFF1F00936;
	Wed, 16 Dec 2026 01:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386089;
	bh=909aSrEMVw3oCbwRHkaIKoDcTQ/tEvebpSW6TnNN6W8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VRKNpHYFhHfXtIL3Zqx0DAlxR2sxhzEBpDaNHT9wKiEBwxDF3hgVF4Htfc3inp60a
	 t668vunStgYsvmgvbJfqii0HsTNohfcuH/Rk7RvL6c+936NyP6lgXw7ZXpKI2CZcDM
	 JTU4vtRnDRsRI9sdwR61lvwgsGSsbEgT6T8/04qFqNhF1KGSC4bZiMesWiXpQHCc0G
	 cbJUFOeuuDMdku/iCsToQlspr4KCBlO1pCm8JOPObB0S9yWM4nq3FzrtYO2U8Vrtf6
	 yPl4O8ZP2fycIQX/TpI6ZRNIVUovq89M2ZBGw9LYiKF8lpVT1nYW2rolsCe2cZLLrh
	 yJ4ALlxczWEgA==
Message-ID: <sashiko-outbox-271826@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iio: adc: ad4000: Add support for ADAQ7980/88
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Santos" <jonathan.santos@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <f24125e5c89a59da42ae00d24007ba77abe0700a.1797213543.git.Jonathan.Santos@analog.com>
References: <cover.1797213543.git.Jonathan.Santos@analog.com>
 <f24125e5c89a59da42ae00d24007ba77abe0700a.1797213543.git.Jonathan.Santos@analog.com>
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
Date: Wed, 16 Dec 2026 01:54:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] iio: adc: ad4000: ADAQ7980/88 t_conv_ns below max conversion
  time
--

commit df04b5bb7b6649d8d4f6cccb063e20ea81ae7506
Author: Jonathan Santos <Jonathan.Santos@analog.com>

iio: adc: ad4000: Add support for ADAQ7980/88

This commit adds chip info, timing specifications, and SPI/OF device ID
entries for the ADAQ7980 and ADAQ7988 16-bit SAR ADCs.

> diff --git a/drivers/iio/adc/ad4000.c b/drivers/iio/adc/ad4000.c
> index a33896b2cf974..28297360958c1 100644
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
> +
>  /* AD7946, AD7686, AD7688, AD7988-5, AD7693 */
>  static const struct ad4000_time_spec ad7686_t_spec =3D {
>  	.t_conv_ns =3D 1600,

[Severity: High]
Are t_conv_ns values of 550 ns for adaq7980_t_spec and 1000 ns for
adaq7988_t_spec too short?

In ad4000_prepare_3wire_mode_message() and
ad4000_prepare_4wire_mode_message(), t_conv_ns is the minimum SPI wait
after raising CNV before clocking out data.  Without a busy signal, it
must be at least the maximum conversion time (710 ns and 1200 ns).

Waiting only 550 ns or 1000 ns lets the SPI controller clock out data
while conversion is still running, returning corrupted samples.  Should
these parts reuse ad7980_t_spec (800 ns) and ad7686_t_spec (1600 ns), or
values >=3D 710 ns and >=3D 1200 ns, with the commit message updated to mat=
ch?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797213543.gi=
t.Jonathan.Santos@analog.com?part=3D2
