Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615770;
	b=k4XUY3yLJsbeL53ilvz5iD7BoKEZ1EnkJ/sULvdgsNBBdD6sFTvliJ74U2E0CLAl0zud
	 gkL1k5M15o5fYfgyyS768t03IW2mBv6S5KGs5lxCuRm7wthh2prtl9AiHicWJ/BvJNqDF
	 MnXLlEV77FlVSgCiGy5daIjXFQZBtbHgbzRj4M+s8JCrWIHfjEpcaSPN6CABJcdlO7Eg1
	 P3icEH4chitCHcBDcBNYpCwPRgdscaQNzat674AATdUDoATFdoICL3coiSvbaQomCVyIe
	 gL2Gz0viLbMrrwr+JxYBEJ+3fEGNaq8iziNxiUqtc7e8ruNuZ0uUZsjJFwkRYCHTcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PW3YAyk7ZVBHa4FIs2anRBB7fzpk/RnEfXvjkZYi3sA=;
	b=2ASMFQfLnHPu0hliVOg7vV1G+xU9yXct04TsdWiGSAxE+uUZ3k2k0KXH7FA+MIq8pqD9
	 X2JCMHe6H11Yr2NsCOtQHwqdZxCqDKJNhfeM0m06oJbgJLYvRQmRrsxJhSig0T3YopfjC
	 Br2EpA0nzWqgnjEM9KNrzkSvzGuHHp7QFNW5ObxmtWm9mG1u1rAfZ+sWoK7Tj1017jVvz
	 umHFt7UuzXxccL1mzORPvZJoYlaEj/O7+WxU62FS59JXVToALt79+uGCEbsNtak63hUbH
	 LKNO59R4LUxhVckQ4QYz747juL0Bp0gOa88ukTCtCOMqel+iVebL51xwVqeBPeECn/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbTw5rpO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B484606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbTw5rpO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222521F000D9;
	Fri, 18 Dec 2026 17:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615770;
	bh=PW3YAyk7ZVBHa4FIs2anRBB7fzpk/RnEfXvjkZYi3sA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WbTw5rpOF5ag5VP/8yaFCVz95NsGHQDvnOuhtjeFTVJYu/eiORYhjHA8pPRAjOhP2
	 eLVX9JCTzSy+e7p8yNsLdl4W2POuiszl9a1oJBEBCurvkY6mjIDMcZA0qEIEC5GX/j
	 zHcyOewwjzq4bANCyCsgYF6x+qbxAqwRPmuq+P3ycczUCSGDTI80KxN8bbfeFXZD/F
	 bdxJnl7L0xBtk3XVZsqRZDlrtxRYPckujrx1K0MdZcahz3HpIHbZRMPwMRCGivw6A+
	 UdWoCH/I7mxVEin3wXdIip6V0X2PllxSJZFPOGLxe2CSeXemJwCwVKMszjC0hAhtc5
	 5HYIDHGgZHQhg==
Message-ID: <sashiko-outbox-278319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 21/21] iio: adc: ad4170-4: Add support for AD4171-8,
 AD4190-8 and AD4195-8
Reply-To: sashiko-reviews@lists.linux.dev
To: "Janani Sunil" <janani.sunil@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-ad419x-release-v3-21-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
 <20261218-ad419x-release-v3-21-8c0cc98464b5@analog.com>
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
Date: Fri, 18 Dec 2026 17:42:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: ad4170-4: regmap_write() to CLOCK_CTRL zeroes upper
  CLOCKDIV bits
--

commit 4acc207f3405b51787022c51662936f1922dfe8a
Author: Janani Sunil <janani.sunil@analog.com>

iio: adc: ad4170-4: Add support for AD4171-8, AD4190-8 and AD4195-8

This commit adds chip info entries, SPI and Devicetree IDs, and Kconfig
entries for the AD4171-8, AD4190-8, and AD4195-8 ADCs.

> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index 3c3674260d19b..96e4aff8d9b57 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c

[ ... ]

> @@ -398,6 +409,26 @@ static const struct ad4170_chip_info ad4195_chip_inf=
o =3D {
>  	.num_current_src =3D 2,
>  };
> =20
> +static const struct ad4170_chip_info ad4190_8_chip_info =3D {
> +	.name =3D "ad4190-8",
> +	.sinc5_filt_fs_tbl =3D ad4190_sinc5_filt_fs_tbl,
> +	.sinc5_filt_fs_tbl_size =3D ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
> +	.num_analog_pins =3D 16,
> +	.clock_div =3D 2,
> +	.num_current_src =3D 2,
> +	.has_aincom =3D true,
> +};
> +
> +static const struct ad4170_chip_info ad4195_8_chip_info =3D {
> +	.name =3D "ad4195-8",
> +	.sinc5_filt_fs_tbl =3D ad4190_sinc5_filt_fs_tbl,
> +	.sinc5_filt_fs_tbl_size =3D ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
> +	.num_analog_pins =3D 16,
> +	.clock_div =3D 2,
> +	.num_current_src =3D 2,
> +	.has_aincom =3D true,
> +};

[Severity: Medium]
Does regmap_write() to AD4170_CLOCK_CTRL_REG clear the hardware CLOCKDIV bi=
ts
on AD4190-8 and AD4195-8?

Both ad4190_8_chip_info and ad4195_8_chip_info set clock_div =3D 2, relying=
 on
CLOCKDIV keeping its divide-by-2 reset default.  AD4170_CLOCK_CTRL_REG is
16 bits wide, while st->clock_ctrl starts zeroed and only populates
AD4170_CLOCK_CTRL_CLOCKSEL_MSK (bits 1:0).

During probe, ad4170_parse_firmware() (and ad4170_sel_clk() on clock
prepare/unprepare) calls regmap_write() with st->clock_ctrl, zeroing bits
15:2.  If CLOCKDIV is writable with a non-zero reset encoding for
divide-by-2, this produces wrong sampling frequencies and settling timeouts.

Using regmap_update_bits() with AD4170_CLOCK_CTRL_CLOCKSEL_MSK would preser=
ve
the upper bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-ad419x-rel=
ease-v3-0-8c0cc98464b5@analog.com?part=3D21
