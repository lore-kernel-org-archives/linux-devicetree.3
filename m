Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094928;
	b=tGas/qVYnmiu95mXINnk4YGTYBnplDMZqtxoX3FyrpXVW3iM1CY9MTnw51/vGAm+eHvn
	 TSqwuShCLnxF9aXrYHzqLQfx7hDv1cxEod7JOU2a28dwbln9QZlznjpSoQfcAvL7ck5bx
	 l+aI05I5sc1KP/yYZGtHQ6ITdoQuFMwOuyYbLGPA3mWGMKyjhfkBvizHEchzvJDVClIyJ
	 TjMdMzDj4eMXtAR0LA8QMPd+lM0/TwqBQmQXtgtqPf7pmkc6XcQ/aoeq++wOuRGZlMXyw
	 MeWyaNwTdrhTXlNzOAbcyWQNSNRQsdX2WXi6KFkbTjowOPvw2HKK0BJXaWzq+lhpwlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LGOEYN3eEkaToW4WN3EGvzylxKssTT+ed2xPh4meXh8=;
	b=vJW5UddMQZtZjHKk6ZtD32YPBFomfvOnKAP8+HxKpdgpX3IPayptLZIkvu6ywknaJKsh
	 9MxAPR2a2So6jBbNJ07nx6gb5b0iJSjrrpUVty7tfmInyha29QW5sAbda/JTlQojw2woh
	 MbQgi/CX5Mju2yrm8Dm5YGqkJRmSseWDeCpwIZHwJXgZ/ikYRfQAIe4cAu5Oa2YPQdW4a
	 gx2VcUdweKr5rH56ZJw4l325k51jkl0goixreGRs30w4JYnVxRPm4ClyBrXxt3a1mCYDf
	 xCOizJTdwz2aEoineZQEJMCvhoocKzwlSsYqeVb8jPoTYR3twdXhXaQOswAIOpfvw/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gwAMnX/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEA4606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwAMnX/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8DA1F000D9;
	Thu, 24 Dec 2026 06:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094927;
	bh=LGOEYN3eEkaToW4WN3EGvzylxKssTT+ed2xPh4meXh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gwAMnX/UVkGah6sohqIapImxBGMpwu4KzMBbIGxmmUExuo2+TfzG+mKWD/YE8X17r
	 /VZAq57G/AqqypqRl+fzqvsW9qmoMtPFxQzFLN5LRJFOairXeby/lMwZJrYG2yONTY
	 FXlIuN2i+oB9C5Dzy9K9XclBBxAocAQlq9I/HmpIIWeJSrlhjZ5LoJk+uk0ifJaojX
	 ZkQSL+ug1caR5N82JXmsx32SZvk+4iIP/uPrHedYRjRgjQt89tpYF5Jgzpa69px+qd
	 17vhrlxicuDvqGHOdmsYYJmmwzAM+nOVVC4F+JNdfBQaXDU/rkYdJPI1tDFrzaSl2q
	 686T5r/DNxKOg==
Message-ID: <sashiko-outbox-286948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/2] thermal: amlogic: Add support for A9 thermal
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261224-a9-thermal-v8-2-a29f54d8c6b9@amlogic.com>
References: <20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com>
 <20261224-a9-thermal-v8-2-a29f54d8c6b9@amlogic.com>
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
Date: Thu, 24 Dec 2026 06:48:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] thermal: amlogic: inverted reset_temp check in enable and
  disable
--

commit a659c0c7aec62ee94bf56c5606643d768dd4cfb8
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

thermal: amlogic: Add support for A9 thermal controller

This commit adds Amlogic A9 thermal controller support with its
calibration parameters and hardware over-temperature reset configuration.

> diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_=
thermal.c
> index 8971c5304e5dd..c47082506c81f 100644
> --- a/drivers/thermal/amlogic_thermal.c
> +++ b/drivers/thermal/amlogic_thermal.c

[ ... ]

> @@ -146,6 +214,8 @@ static int amlogic_thermal_enable(struct amlogic_ther=
mal *data)
>  	ret =3D clk_bulk_prepare_enable(data->num_clks, data->clks);
>  	if (ret)
>  		return ret;
> +	if (!data->data->reset_temp)
> +		amlogic_tsensor_setup_hw_reset(data);
> =20
>  	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
>  			   TSENSOR_CFG_REG1_ENABLE, TSENSOR_CFG_REG1_ENABLE);
> @@ -155,6 +225,9 @@ static int amlogic_thermal_enable(struct amlogic_ther=
mal *data)
> =20
>  static void amlogic_thermal_disable(struct amlogic_thermal *data)
>  {
> +	if (!data->data->reset_temp)
> +		regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
> +				   TSENSOR_CFG_REG2_ENABLE, 0);
>  	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
>  			   TSENSOR_CFG_REG1_ENABLE, 0);
>  	clk_bulk_disable_unprepare(data->num_clks, data->clks);

[Severity: High]
Are the reset_temp checks in amlogic_thermal_enable() and
amlogic_thermal_disable() inverted?

amlogic_thermal_probe() computes reset_temp_code when reset_temp is
non-zero, which is only true for A9 (110000).  With !data->data->reset_temp
here, A9 never sets up or disables TSENSOR_CFG_REG2.

On existing SoCs (G12A, A1, T7), reset_temp and reset_temp_code are both 0,
so amlogic_thermal_enable() arms TSENSOR_CFG_REG2 with reboot code 0 on
probe and resume, which can trigger an immediate spurious hardware reboot
at normal operating temperatures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-a9-thermal=
-v8-0-a29f54d8c6b9@amlogic.com?part=3D2
