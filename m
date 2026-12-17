Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521665;
	b=Cl1ytSpaqSzZUiQmrOJ5EZQ/FlQfVxLT2YSiGmxN/t3VoEkaBTQP7n8Edx2NwoD165Yd
	 Od6s+xbUeZeXUEzPzW5xmOwRpc4ij5zrN5H9a3LzdRNxf7mJbz/Fdd3uS1I6+ULj7EJMh
	 A2gQsZq8CvUJlxmMmYEEBMcNoxbfXfgykYBkOUSxSPIfZ/ySUp9KVYfPJnaaKI0qjbL1i
	 udKkDklO+PipZmNbC2Ydlfh1J8BooyUmkHTK6Arl9WNuYwBM0BPT0bbzPDWPHD6ynPgW2
	 nWhVB42F/OLjPgx4QS7VMViElwhHAZZgNLxa6bQbSBGZgYWOELY8HqDpK2oFVx2frQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521665;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=oae24OxENOVcH+AbGTrRQN5bcap5L5tXEuoSx0Cx9ec=;
	b=FQWg4WLg8fE/8ZffqLrHRCxVhbnEsx2QnwMtBpH2Yk3Ib+/dDB0IOZWkGx9NzlGvAZe3
	 V3UHWi/0zNVnW4nX1fSUuIaVm0+b2yCIK1Nn+EWWgdHZK6lh7Z5xS43bLtZGfewxCMRCD
	 WnU6wXgHntc4quraYZmYiPqjsNamVgfx5l6rbPF6WHihQ4F0FDEA4SjUR/ivhSwmNBd8U
	 6Gc/tgmnmaID1V/uofQ/NYwPu7uKLlFAnSHVsxDwwVdr9Nw3Gn2uwJR5NGAcmnzAUyoy4
	 LoEWCytxyFPdqbJ34bUgamjVZSa1GA4QQfb0PTLnLARDNAduY3B2oQZ2CV4YSIXPnOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=e1whTug5;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748C2606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=e1whTug5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 902C9C072A5;
	Thu, 17 Dec 2026 15:34:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F27F7604ED;
	Thu, 17 Dec 2026 15:34:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8668F103C1F89;
	Thu, 17 Dec 2026 16:34:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797521662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=oae24OxENOVcH+AbGTrRQN5bcap5L5tXEuoSx0Cx9ec=;
	b=e1whTug5EDjMlo70cl/AibLMsVda5miQREZLTPCqsGUbbA4GKGBP+YCECr5HtQjlbeTKI1
	llrWZL+b2t5VNAJRRkVFNXC8FS9PreQWk9h4tANy1gw6dB3Re5bxi2OCRDyKdFTlucMI+q
	2WgnM4Q/CpL812/g3o8tRHrr5YHbmlrA+F2FezEecEsA00qIgGlHbeSLUO8QVTRM/yTm3g
	gM4J1wSzn1ULhoKthBMwopMAYNbhQj+ZFg+V4zMlGv+a7xWPOJH3RK/laUY88zNNX/Ltdc
	RfLvNqxsbrnbAAN2p/BSfERLtbztKLfPKmPoJAXnjzKA/Xrg7wXLOnSJYNfHcA==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject: Re: [PATCH v3 3/4] clk: metanoia: add MT2824 PLL driver
Date: Thu, 17 Dec 2026 16:34:20 +0100
Message-ID: <mcDu1_2JTYmZBd1_gvQkeA@bootlin.com>
In-Reply-To: <sashiko-outbox-272814@kernel.org>
References:
 <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
 <20261216-mt2824-clk-v3-3-676473df6f0c@bootlin.com>
 <sashiko-outbox-272814@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Wednesday, 16 December 2026 at 11:58:01 CET, sashiko-bot@kernel.org wrot=
e:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: metanoia: module unload unregisters critical PLL clocks
> --
>=20
> commit 1147cd456b7cd4fc4f2d57398da8b69efa83ed5c
> Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
>=20
> clk: metanoia: add MT2824 PLL driver
>=20
> This commit adds the read-only PLL clock provider driver for the Metanoia
> MT2824 SoC, exposing pclk, pclk-div2, pclk-div4, and pll-out3 from the
> register configuration programmed by boot firmware.
>=20
> > diff --git a/drivers/clk/metanoia/clk-mt2824-pll.c b/drivers/clk/metano=
ia/clk-mt2824-pll.c
> > new file mode 100644
> > index 0000000000000..7b845d559e76c
> > --- /dev/null
> > +++ b/drivers/clk/metanoia/clk-mt2824-pll.c
>=20
> [ ... ]
>=20
> > +	pclk_hw =3D mt2824_pll_register(dev, "pclk", base, 2, CLK_IS_CRITICAL=
);
> > +	if (IS_ERR(pclk_hw))
> > +		return PTR_ERR(pclk_hw);
> > +	data->hws[MT2824_PLL_PCLK] =3D pclk_hw;
> > +
> > +	out3_hw =3D mt2824_pll_register(dev, "pll-out3", base, 3, 0);
> > +	if (IS_ERR(out3_hw))
> > +		return PTR_ERR(out3_hw);
> > +	data->hws[MT2824_PLL_OUT3] =3D out3_hw;
> > +
> > +	div2_hw =3D devm_clk_hw_register_fixed_factor_parent_hw(dev, "pclk-di=
v2",
> > +							      pclk_hw,
> > +							      CLK_IS_CRITICAL,
> > +							      1, 2);
> > +	if (IS_ERR(div2_hw))
> > +		return PTR_ERR(div2_hw);
> > +	data->hws[MT2824_PLL_PCLK_DIV2] =3D div2_hw;
> > +
> > +	div4_hw =3D devm_clk_hw_register_fixed_factor_parent_hw(dev, "pclk-di=
v4",
> > +							      pclk_hw,
> > +							      CLK_IS_CRITICAL,
> > +							      1, 4);
>=20
> [ ... ]
>=20
> > +static struct platform_driver mt2824_pll_driver =3D {
> > +	.probe =3D mt2824_pll_probe,
> > +	.driver =3D {
> > +		.name =3D "clk-mt2824-pll",
> > +		.of_match_table =3D mt2824_pll_of_match,
> > +		.suppress_bind_attrs =3D true,
> > +	},
> > +};
> > +module_platform_driver(mt2824_pll_driver);
>=20
> [Severity: Medium]
> Can unloading the clk-mt2824-pll module unregister the CLK_IS_CRITICAL
> clocks?
>=20
> CLK_MT2824_PLL is tristate and module_platform_driver() emits a module_ex=
it
> callback that calls platform_driver_unregister().  Although
> suppress_bind_attrs blocks sysfs unbind, rmmod still detaches the device =
and
> runs devres teardown.
>=20
> Unregistering pclk-div4, pclk-div2, and pclk while they remain prepared
> triggers clk_unregister() warnings, leaks prepare_count and enable_count =
on
> the parent reference clock, and orphans any downstream child clocks.  Usi=
ng
> builtin_platform_driver() (or omitting module_exit) would prevent rmmod f=
rom
> unloading the PLL provider.
>=20
True, but in normal operation the module will be pinned by consumers
that obtains clocks directly from it.

There is value in keeping this driver as a module: it allows creating
a minimal generic kernel with support for all the SoCs as modules,
including their clock drivers.

This is the same pattern used by other tristate clock drivers with
CLK_IS_CRITICAL clocks, such as the Sophgo SG2044 PLL, Allwinner D1,
SpacemiT K1/K3 and StarFive JH7110 STG drivers, so I will keep it as-is
for v4.

Best regards,
=2D-=20
Beno=C3=AEt



