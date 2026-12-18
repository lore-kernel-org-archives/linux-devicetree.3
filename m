Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574871;
	b=XboBwG6P0h5eJt6WxyUs39ihcWJ6v47Fv9+jSNDx/WAHlKD40IMvRQQgf8LXObzxqKiS
	 BhlXp+Qn1rLl7LucCa7Ug/x9bwGGmmdxt7ortx+0KANgKp4huYLApgJI18rlv1Iqh2qhf
	 ek8snVJlowbTc0CoQ02Jvfn4LeLLx68VjctKlYF5sc83lGxc7I+ph/o2fRlmDNM6ciu+S
	 iX/gdhcDbzdehMGTz9J+Tp1T5SexOstv+43qTLYR5VLSioCH6R6ARyMFgkvTVwmFNpfQm
	 YU6vcXuxduLOVr6EV3LyRYyINjHdz7vLVkA8Njqf1sWrxJGcxuC6rnvmUcYSVJ40c8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c3Rpb5QlYiaaUZlmocdqXUpgwknZ/VkYCBvZppVG98A=;
	b=ELSO8NlhbYl9qQfcg5UCJuvyx15uvVlhRh2rzo1f62HuM0E7BTMduQj0OBtmnyKRhj6S
	 C8VcTCIw003q31pFPxtylnh13bAuHLUSVbhjONTg6Vm/l5Z/Tw4w5YtZr5vaTKeZgATO9
	 pgjS1lntnYnCIDjiHLpEhstzQItkCU1NyDykp9HHyaPMnCEzR1TmcbcgLW65puhjvLxeu
	 xAeCreQk1GjTvAgwVhuufs+RbceDfFNCTquOQV0/OahVs34qrDTvxFZTUKOKZj82J8KR5
	 DtXsRjsLtlsZnXPyXreAXqlhFEhaeW+0hSOkOHmEZKpjRxMEDzrkBkkmjXtgBbCHdKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWtX1HrP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60C1606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWtX1HrP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06CBD1F000D9;
	Fri, 18 Dec 2026 06:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574871;
	bh=c3Rpb5QlYiaaUZlmocdqXUpgwknZ/VkYCBvZppVG98A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JWtX1HrPDZaIC9QXVER8E5yZ2HC+o4dqHl0iz2g84NoyXBmGx6Y4lLVdMniMGSBMa
	 he630q6x8MQKKDZB2Bs6PWbrEBtyg5dX6mi65TYyRY5QjGZ0/QLKiME/dUgJjkT3j9
	 g5CMOn5cJsZQt2lc5x9r68kjyQEOylWmZbte1rhqRgX+iWPGlE0Ps5WlaUkYb2xNcB
	 +u5e9V8B+x+Qg65D6AZDakY0+E5q1QPC4stEpKjhML16rtctDcI0WHRpo10UsrutrE
	 uJy7iM81RnSF+c8vd34BUF/mhpK7w2oyiRwS6Y9C3HVzLI+9iMqW6MiQqHttuTNoxj
	 uKqwTVfHeyxEw==
Message-ID: <sashiko-outbox-276827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/17] phy: qcom-ipq806x-usb: add MSM8974 HS PHY
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 06:21:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: qcom-ipq806x-usb: missing runtime PM pins MSM8974 VDD_CX
  OPP vote
--

commit 19788f5a454f5db5e297970bea5edb496a5a0065
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

phy: qcom-ipq806x-usb: add MSM8974 HS PHY support

This patch adds support for the MSM8974 high-speed USB PHY to the
qcom-ipq806x-usb driver with its own init sequence, preserving the
power-on reference frequency selection straps and programming the
SoC-specific tuning value. It also skips clk_set_rate() when the
platform data does not specify a reference clock rate.

> diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qu=
alcomm/phy-qcom-ipq806x-usb.c
> index 1a0531d5edb81..352b9fa29ab08 100644
> --- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
> +++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c

[ ... ]

> @@ -476,6 +521,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy=
_table[] =3D {
>  	  .data =3D &qcom_ipq806x_usb_hs_drvdata },
>  	{ .compatible =3D "qcom,ipq806x-usb-phy-ss",
>  	  .data =3D &qcom_ipq806x_usb_ss_drvdata },
> +	{ .compatible =3D "qcom,msm8974-usb-phy-hs",
> +	  .data =3D &qcom_msm8974_usb_hs_drvdata },
>  	{ /* Sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);
> @@ -494,6 +541,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform=
_device *pdev)
>  		return -ENOMEM;
> =20
>  	data =3D of_device_get_match_data(&pdev->dev);
> +	phy_dwc3->drvdata =3D data;
> =20
>  	phy_dwc3->dev =3D &pdev->dev;
> =20
> @@ -514,7 +562,8 @@ static int qcom_ipq806x_usb_phy_probe(struct platform=
_device *pdev)
>  		return PTR_ERR(phy_dwc3->ref_clk);
>  	}
> =20
> -	clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
> +	if (data->clk_rate)
> +		clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
> =20
>  	phy_dwc3->xo_clk =3D devm_clk_get_optional(phy_dwc3->dev, "xo");
>  	if (IS_ERR(phy_dwc3->xo_clk))

[Severity: Medium]
Does qcom_ipq806x_usb_phy_probe() pin the MSM8974 VDD_CX OPP vote active
because runtime PM is never enabled?

The qcom,msm8974-usb-phy-hs binding requires power-domains and
required-opps, so platform_probe() attaches the genpd and sets the
default nominal performance state on probe.  genpd only drops that vote
in genpd_runtime_suspend() or on driver unbind.

Because phy_create() only enables runtime PM on phy->dev when
pm_runtime_enabled(dev) is already true on the provider device, leaving
runtime PM disabled means the VDD_CX power domain and its nominal OPP
vote stay pinned even when the PHY is unused or exited.

Calling devm_pm_runtime_enable(phy_dwc3->dev) before devm_phy_create()
would let the PHY core manage runtime PM and drop the vote when idle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-msm8974-us=
b3-v4-0-c57330e55b5e@oss.qualcomm.com?part=3D11
