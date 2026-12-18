Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610126;
	b=tYFSmCTav1p5nKHicj9BSTTaF15IahUi1PN98z6mq0aBYZsxLRJyzOjEXCd8if2mTPNQ
	 q7zn1U0yARw+FXGpyG5qTRj4fxNn/egGbJQuG9uedmpD+6DhiWYlKcVkUiBAr7FfgtIy4
	 bMm076AIkG5RkO88/rMm8V8KoAEpqk+zEmuEGpwL/6i/kGrWC32q4dJBSZMz+HEP70rE6
	 vMuQ0aL79uxC/9ge3HaxH6nU8pxl+A9JYKPBxqZfUywGkCyY/Fl6840XNtXMW2D+YcLvV
	 K2i0GqvIfb4WOmuH0+7rVBWxYSB6obqPwiIIDHL1IjIM5sl3AH3edRb4imGNT2vunUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XMgpevZ73PEZDsWK7Upb0QTb3YkzZ32vAFifqln/U8I=;
	b=RdMiY2BBT+o4In6ijWWG6+AmdDkVTaktkQhgTVxSn4Z2zHGMxBV+DkGl6TZA2Enr0XB5
	 98lj5nOaCCOCxax23jXUgANWgPXf+4jrysLWRwWwzB8033ki0CDihQkFDzAorKvY80F3u
	 U0X0Mvr4Yo7PMBcNweozyFqIAFOHHpFulNburYXI4vILVxC1MR9GHdDf2M8gaCT6vWxcm
	 ji+Rb7UhsbYiXCjBt4cAaf/ZEaYn0bgjIu+XbPdUzd8WfYxlLEmlrZExUxNm/tXvAqKak
	 IW/NbuS+HjHuv7C0jF9NXX0P33VV+WpO1QW6DnLAmOZB3jUNdVF/gSBf45uDQps8Unw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OogyZSUR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D81606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OogyZSUR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9672C1F000E4;
	Fri, 18 Dec 2026 16:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610125;
	bh=XMgpevZ73PEZDsWK7Upb0QTb3YkzZ32vAFifqln/U8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OogyZSURu5JKAH4ehz/vxQHJCQWt9KvziQgtS6q9Ze8E1lEhkmErpeMZ8DcwwC++J
	 yz2C+n4FGWC0cm6xIVTs4cCGQxxnATsYEPhoOxy/mmTJJQh/7Qn2vsiPZDCpPjQciE
	 TeA5PgLnzru9RTgNa5R/rhg+glJlR2DSR+T3gf0MFBG0Kv/+VXZknP7GGRowk8B6ia
	 kOCrJx/tEL3qDD1KxqJCNzFRSmOCfG/XN+H7dd3tdjvlBStT/s4prdZNGcryUcefGn
	 oBJlcTga6UuXSGI3vxWuv2NrHM2BZjpShv0VbKA62jRRPMVO20tjaM1Jacvd33RxEs
	 jfwZVibWaD5tQ==
Message-ID: <sashiko-outbox-278142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/21] iio: adc: ad4170-4: Fix output data rate on
 AD4190-4 and AD4195-4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Janani Sunil" <janani.sunil@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-ad419x-release-v3-7-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
 <20261218-ad419x-release-v3-7-8c0cc98464b5@analog.com>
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
Date: Fri, 18 Dec 2026 16:08:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: ad4170-4: regmap_write() to CLOCK_CTRL clears
  CLOCKDIV default
--

commit f02f973afb3130eeb8cd797d368b0c0073fb93e0
Author: Janani Sunil <janani.sunil@analog.com>

iio: adc: ad4170-4: Fix output data rate on AD4190-4 and AD4195-4

This commit adds a per-device clock_div field to struct ad4170_chip_info
to divide st->mclk_hz on AD4190-4 and AD4195-4, and initializes each
channel's filter_fs to its reset default instead of forcing a fixed
default sampling rate during probe.

> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index f36d4bc2af292..d4a7654bb28bc 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c

[ ... ]

> @@ -2471,7 +2476,7 @@ static int ad4170_clock_select(struct iio_dev *indi=
o_dev)
> =20
>  	if (!ext_clk) {
>  		/* Use internal clock reference */
> -		st->mclk_hz =3D AD4170_INT_CLOCK_16MHZ;
> +		st->mclk_hz =3D AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
>  		st->clock_ctrl |=3D FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
>  					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
> =20
> @@ -2498,6 +2503,8 @@ static int ad4170_clock_select(struct iio_dev *indi=
o_dev)
>  				     st->mclk_hz);
>  	}
> =20
> +	st->mclk_hz /=3D st->chip->clock_div;
> +
>  	return 0;
>  }

[Severity: Medium]
Does writing st->clock_ctrl to AD4170_CLOCK_CTRL_REG clear the CLOCKDIV
reset default that this clock division relies on?

st->clock_ctrl starts at 0, and ad4170_clock_select() only sets
AD4170_CLOCK_CTRL_CLOCKSEL_MSK (bits 1..0). Immediately after
ad4170_clock_select() returns, ad4170_parse_firmware() writes all 16 bits
of AD4170_CLOCK_CTRL_REG with regmap_write(), zeroing bits 15..2:

drivers/iio/adc/ad4170-4.c:ad4170_parse_firmware() {
    ...
	ret =3D ad4170_clock_select(indio_dev);
	if (ret)
		return dev_err_probe(dev, ret, "Failed to setup device clock\n");

	ret =3D regmap_write(st->regmap, AD4170_CLOCK_CTRL_REG, st->clock_ctrl);
    ...
}

ad4170_sel_clk() does the same full 16-bit regmap_write() on clock
prepare and unprepare. On AD4190-4 and AD4195-4, zeroing CLOCKDIV leaves
the hardware ADC clock out of sync with the divided st->mclk_hz, causing
wrong reported output data rates and conversion timeouts.

Using regmap_update_bits() with AD4170_CLOCK_CTRL_CLOCKSEL_MSK at both
call sites (or initializing st->clock_ctrl with the hardware CLOCKDIV
bits) would preserve the divider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-ad419x-rel=
ease-v3-0-8c0cc98464b5@analog.com?part=3D7
