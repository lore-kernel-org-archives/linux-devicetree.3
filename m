Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599039;
	b=C/x8RuaDj8GY2lE6bnkSE4hA1p/ErpgwyKLm++zFYP3xmm3LTIecsc4i+eu89/0bBhT4
	 2lWaTydBlH+mpNIZFoBKrLeqDaUy6PnXCmX5RUmcO79FIvT3EpMKXQ9I9NT+6/01qJ8Y3
	 qtVqFbcovD5SRzq8n+i3S+OU9oFrC0fGLy6jBKPkc2NgSvTTr0xO+sy0+e8WsH86FGS/v
	 +lczS+Jo7tg/0odGuNu+QlHzyWmXLGn2TWH468ybieYz5XBEXeURpMAIQizkg2H1WigD/
	 LWoXnLKxdjnPbtp9Ke7gI4Sbud9X9vJT1lmMKZ6gqtIXRQ5JuDJTIFiFsDpF1IiMG9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rkChOvGMLeaqKm8IRhLpw726ABKVBOKXEFxUKbpsBWw=;
	b=fMZEezXgixE2UWLxHqJbsj7DUVUzi6GWc/AR23IaDz5u/gGMkzFEkupUZ1tZesN+Dpf6
	 NqUQNvmJBx92y6UCHKggcrlqyEPOKOMECITzkDbkFBtS6OjdYHzQqqjStNxILspdt7s/E
	 249mBsb9/5Gf97bmw7R1m0fz2putnXtUN32M2Au5fHNepV0qaZwqGV02G+fjAPZIc838x
	 QSPou+bK7o78q0KSMzo5tLj+QF4LpVMocQtViNCfvH3v/QhAf8wPcpZxBvWA6CUY+WVRC
	 L5Bs/QwU+6GZ1Y0Kn9iqJZsHevaOcR0DueMPWrJXbeL4IZD165DjV++B3DkmHWjPUow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkcnqcLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3806D606A699
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkcnqcLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A67941F000D9;
	Fri, 18 Dec 2026 13:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599038;
	bh=rkChOvGMLeaqKm8IRhLpw726ABKVBOKXEFxUKbpsBWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JkcnqcLZD4pX0LXx76pDRekDnR5p+c7FN8tvHT7snwXPvHGDVVPi+zn0KSGRzdgYb
	 xroEfQle2henAw8B7Zy01ToNjJgLkxvuz6LocHhQwp5WMRXiboizgxeDKiDyUL8LYY
	 4dKgIL1PkURtryJCtcDwBISF6gHFiFyCDMvbGaN6clcCU55esEyR5EMlcP1kEiQ7c6
	 KlshqTsAv7blklStaKl2RsL6+Z1aNyTcUBdhUf//k+IvEL1dd13TRa2JW+JWhWcb/S
	 SnBaRoZ+gw8Ck28YqImkpY48mAnJ5WlsaWaRCcpaSWNeb2qO1fOfKeFqpvXfMYPTd8
	 QrRlhWz1p/VmA==
Message-ID: <sashiko-outbox-277708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/5] i2c: dwc-adv: Allow clock rate to be specified
 in match data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aniket Limaye" <a-limaye@ti.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-tda54-upstream-i2c-v6-3-3d9453e0ba9c@ti.com>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-3-3d9453e0ba9c@ti.com>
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
Date: Fri, 18 Dec 2026 13:03:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i2c: dwc-adv: clk_set_rate() called on enabled clock in
  dwc_adv_i2c_probe()
- [Low] i2c: dwc-adv: MMIO register discovery runs before clock rate
  validation
--

commit 0f55180e930d69af621b0443345770e2d7b30110
Author: Mark Brown <broonie@kernel.org>

i2c: dwc-adv: Allow clock rate to be specified in match data

This commit makes the pclk and ref clocks optional in dwc_adv_i2c_probe()
and allows the reference clock rate to be supplied via match data,
attempting to set the clock rate if both a clock and a match-data rate are
present.

> diff --git a/drivers/i2c/busses/i2c-dwc-adv.c b/drivers/i2c/busses/i2c-dw=
c-adv.c
> index 26deb0382d691..b04a6bd75fa5b 100644
> --- a/drivers/i2c/busses/i2c-dwc-adv.c
> +++ b/drivers/i2c/busses/i2c-dwc-adv.c

[ ... ]

> @@ -1284,11 +1286,11 @@ static int dwc_adv_i2c_probe(struct platform_devi=
ce *pdev)
> =20
>  	dwc_adv_i2c_configure_controller(dev);
> =20
> -	dev->pclk =3D devm_clk_get_enabled(device, "pclk");
> +	dev->pclk =3D devm_clk_get_optional_enabled(device, "pclk");
>  	if (IS_ERR(dev->pclk))
>  		return dev_err_probe(device, PTR_ERR(dev->pclk), "failed to get pclk\n=
");
> =20
> -	dev->clk =3D devm_clk_get_enabled(device, "ref");
> +	dev->clk =3D devm_clk_get_optional_enabled(device, "ref");
>  	if (IS_ERR(dev->clk))
>  		return dev_err_probe(device, PTR_ERR(dev->clk), "failed to get ref clo=
ck\n");
> =20
> @@ -1296,10 +1298,30 @@ static int dwc_adv_i2c_probe(struct platform_devi=
ce *pdev)
>  	if (ret)
>  		return ret;
> =20
> -	if (dev->timings.sda_hold_ns)
> +	/*
> +	 * If we have a clock rate from match data and a controllable
> +	 * clock assume there's a reason for that and try to set the
> +	 * rate.
> +	 */
> +	if (dev->clk && match_data->clk_khz) {
> +		ret =3D clk_set_rate(dev->clk, match_data->clk_khz * 1000);
> +		if (ret !=3D 0)
> +			dev_warn(device, "Failed to set clock to %ukHz: %d\n",
> +				 match_data->clk_khz, ret);
> +	}

[Severity: Medium]
Should clk_set_rate() be called before preparing and enabling dev->clk?

Because devm_clk_get_optional_enabled() already prepared dev->clk, any
clock (or rate-propagating parent) with CLK_SET_RATE_GATE has its rate
protected and clk_set_rate() will fail with -EBUSY.  Changing an active
clock while the controller is out of reset also risks clock glitches.

Acquiring dev->clk with devm_clk_get_optional(), calling clk_set_rate()
first, and then preparing and enabling it would avoid both issues.

> +
> +	if (dev->clk)
> +		dev->clk_khz =3D clk_get_rate(dev->clk) / 1000;
> +	else
> +		dev->clk_khz =3D match_data->clk_khz;
> +	if (!dev->clk_khz)
> +		return dev_err_probe(device, -EINVAL, "unknown reference clock rate\n"=
);

[Severity: Low]
Can dwc_adv_i2c_discover_regs() run without clocks when dev->clk_khz is
validated this late?

Now that pclk and ref are optional, a device with missing or misnamed
clocks and no match_data->clk_khz will reach dwc_adv_i2c_discover_regs()
before this check.  Its register reads can then bus-fault on clock-gated
hardware or fail with a misleading -ENODEV instead of -EINVAL.

Moving the dev->clk_khz check ahead of dwc_adv_i2c_discover_regs() would
avoid touching registers before a valid clock rate is known.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-tda54-upst=
ream-i2c-v6-0-3d9453e0ba9c@ti.com?part=3D3
