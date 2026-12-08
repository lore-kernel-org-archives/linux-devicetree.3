Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696315;
	b=DckQnDZ0f/9tHNI9WeII063Wew1AmhNJ5iPcS0vT+1ge2MBgLkmrQ5nI39FCIDauOvBj
	 RpiihsapCSStZDJq0TJKHgcH/Zu21XLF5g3uUKuO2MkSl/BKcToSJO++wbMo+g/UzyOW8
	 RItejmEoMHpXt7rvoCzqKB3tmJ4xi+iHZnh/Y3rU1Fod25WWTcNRIhX9NMkCr/yaxfJfp
	 3GZ315+0THs/zNpg2C/vxOYVkjLSYnDBFiICGJyLdNh4nqX+gQyaZCE9zqOsr7P4NWkPD
	 HatyFRS2mnru/GHC1/Uz8Kvn4WTgevK4YdgUBM5xE2mTneBc6JuymcMJovqEzNVSoxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yitLWTI+tzwDZ3MqkqGf3fMpS78ndxU0pmDFsXBApy4=;
	b=Ow9fxyfHSI7MjGOAz1xQtvdxL8yT7D3YN7BQ421PL7twhcaNOQFSPJ/b8FsnxYxNwTtV
	 rTmeHJnQaQwcwvGY8MJRDOlRzvjdJ6oMJ6VqzDOy9+uj1G3c7ZeCwC7lgDUWtapZJUx/7
	 hhqByDCjLlT1x2MEWmxAf6StYPW8+7AojiDxb/JVBe67oPU9WV554lAcwgCU+UrpCf71D
	 9lgsH/tG4fW6/U4rwwYyuGwC3qKd0ztN6JhSpU8icscyKFxrUP7y6Uxi+b5UZa9TOqE5E
	 xiCuCf07mVUX+B74To9SloqZaxehyz2Ply477uIY6yTlt2tYhQbKNXr7C+Z8igUPRcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzibMqyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8A5606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzibMqyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269491F0092B;
	Tue,  8 Dec 2026 02:18:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696315;
	bh=yitLWTI+tzwDZ3MqkqGf3fMpS78ndxU0pmDFsXBApy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BzibMqynajbORRcbG59SH7aK3lKmt3s6iQIkxeGHLiN0SzIAGn6paGQye40Zwex1i
	 6YNYhNn1orLkY/71VbZiVXfoN61/WYdqghS0jbRoSiKvH4e3ina2DX9tptXHdQpMKN
	 CLWTk8fYECio/nQwoc0CBoNsiphpXdyRYFYUwqpKwsoB8GT9gMNAt/2PpjYXQ8w2ss
	 6sp3Zq6go3lasomVl3mTcxOe+IjwjsIJr7Ze+7QM/KM634bEHu41/YN/Pp2kgu9gH5
	 uyS1JUPFUMbbBluJ9ZAmH1Vm9BldEAttLF0e1sKwzrbNLORXyC/mbn4xd4fWRCJys3
	 wnYtiOU/mta1w==
Message-ID: <sashiko-outbox-255600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/11] iio: frequency: admv1355: support low baseband
 common-mode voltages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-4-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-4-4d025b50725c@analog.com>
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
Date: Tue, 08 Dec 2026 02:18:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: admv1355: admv1355_set_mixer_gate() omits PMOS manual
  select bit
--

commit 8e7679ae77e0bc8da1556cb362c101686e85ce4b
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: support low baseband common-mode voltages

This commit reads the adi,baseband-vicm-microvolt property in baseband
input mode and manually programs the mixer gate bias and baseband switch
registers when the common-mode voltage is 0.5 V or less.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index 6ef86a72b427f..4e579077a4284 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> @@ -1205,6 +1248,20 @@ static const struct reg_sequence admv1355_init_seq=
[] =3D {
>  	{ ADMV1355_REG_IF_DSA, 0x00 },
>  };
> =20
> +static int admv1355_set_mixer_gate(struct admv1355_state *st,
> +				   const struct admv1355_mixer_gate *mg)
> +{
> +	const struct reg_sequence seq[] =3D {
> +		{ ADMV1355_REG_MIXER_GATE, ADMV1355_MIXER_GATE_SELECT_MSK |
> +		  FIELD_PREP(ADMV1355_MIXER_GATE_MSK, mg->gate) },
> +		{ ADMV1355_REG_BB_SW_NMOS, ADMV1355_BB_SW_SELECT_MSK |
> +		  FIELD_PREP(ADMV1355_BB_SW_MSK, mg->nmos) },
> +		{ ADMV1355_REG_BB_SW_PMOS, FIELD_PREP(ADMV1355_BB_SW_MSK, mg->pmos) },
> +	};
> +
> +	return regmap_multi_reg_write(st->regmap, seq, ARRAY_SIZE(seq));
> +}

[Severity: Medium]
Should the ADMV1355_REG_BB_SW_PMOS write also set ADMV1355_BB_SW_SELECT_MSK?

ADMV1355_BB_SW_SELECT_MSK is defined for both baseband switch registers,
and every admv1355_bb_mixer_gates[] entry populates mg->pmos. Leaving
bit 5 cleared keeps the PMOS switch under automatic control instead of
applying the manual setting at 0.5 V or less.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D4
