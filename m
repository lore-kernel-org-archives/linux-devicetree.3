Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274387;
	b=ckw5E99Kckr18jsCc44QSEJ+lEED5KEG4NeJU8i5X4diF+8b3/JtPTKcoczx/6sGd7OE
	 3/d+Zl//Ln80aBGBPbgw0n5hOf/rX/H+FEYo0maHlEujow9bAee59hL9iAs8ArzqJ3tTr
	 87HU5cZJ1UEPmDJf0Pbgxh7m8BQAEHTw/iu56aX4C10eYoq58FOZ6DLUBvCcDSc6H0Pgh
	 IHZJj5wOVt+qzxsqLYqMOsScicuFBMmfNYHJh/V1WzuJJdamGfSaDIlswa89W6dcFizn7
	 t7l2XOeEfi8OQc2t818Exodsuw5wuzCLZlhuNWY9OaBarRaBobnpTFX6b2aSLCoiILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=luYQ72u8aZt714qBkT6MsRNTDwA2ypw/YKLm0wPlyqE=;
	b=L4ELK8fXRi4b5jO8qzduBoVeyD/0yd1LtT+OE16A1BW/6t8DWXBcEAjE2Jd7CyR+OuSk
	 cW+lmysKo9kx37rtJB7vUzBNqWICYxifEa9AaTOwGUn/uHrH/j4DZq8O5CxqtDyDPiO+2
	 Ns85GsIXZ39wM4J3RTLaKcDmZYH/uskejQLPBejhrCYWR4iiNBl7nz/RJJmipT2XqKyON
	 NSJ/WhY8+WXtB+nduVY/T1lEd1F1ahuLPmz9nsFrftZqijd/ZBp64Oe0JO9OrXKedcfUt
	 XrlA4YRXcQmHQvZRr36sPbzJWEQbEDRUwXveRDU/FPa0mYdd7GZCwhwRNhUKN7iqQ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9iMUa4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE83A606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9iMUa4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634081F000DA;
	Sat, 26 Dec 2026 08:39:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274386;
	bh=luYQ72u8aZt714qBkT6MsRNTDwA2ypw/YKLm0wPlyqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b9iMUa4sgHYMVW73LJCjjN/CdB0jU1XPDIeY1rNExpdowtI4OAGLvBnG7SINI5jzu
	 phwozq5PpHJbOEUbJxk0cdWdACB2c9IsdzI9/fmpa6m5wqNnjMJ7Ua1BRwig9Kje5u
	 TIfUEC/JUTsMRvIBT4nRYGOwxw1VlRTh9z3XRIYiuw+XlBVozFvloWUz7YaKXkmElZ
	 FzgnkUXaAVqZ/WSM8/DtRM/NpE9ipvnrTS73mwS2C6vavj3GurSfIhAs3KCvG3z54t
	 Gh1/A0UMM0UdX1s1DW8xwEPHuC7hGPW4ZC9wRyNfzyC9eiSoL2JXnmT+IhSkQ0cswc
	 Tby70W2Li41mA==
Message-ID: <sashiko-outbox-288763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/9] pmdomain: samsung: convert to using regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>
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
Date: Sat, 26 Dec 2026 08:39:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pmdomain: samsung: missing HAS_IOMEM dependency breaks
  devm_ioremap() link
--

commit 93b6953a0a4080abc0481687cd1b3f2d7bd94b40
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

pmdomain: samsung: convert to using regmap

This commit converts the Exynos PM domains driver from direct MMIO
accesses via of_iomap() to a devm_regmap_init_mmio() wrapper backed by
devm_ioremap().

> diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/=
Kconfig
> index 0debfe36b00aa..f7f21953ccae7 100644
> --- a/drivers/pmdomain/samsung/Kconfig
> +++ b/drivers/pmdomain/samsung/Kconfig
> @@ -4,5 +4,6 @@ if SOC_SAMSUNG
>  config EXYNOS_PM_DOMAINS
>  	bool "Exynos PM domains" if COMPILE_TEST
>  	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
> +	select REGMAP_MMIO
> =20
>  endif

[Severity: Low]
Should EXYNOS_PM_DOMAINS also depend on HAS_IOMEM now that
exynos_pd_init_regmap() calls devm_ioremap()?

devm_ioremap() has no !CONFIG_HAS_IOMEM stub and is only built in
lib/devres.c when CONFIG_HAS_IOMEM is enabled.  On architectures with
NO_IOMEM=3Dy such as ARCH=3Dum, enabling EXYNOS_PM_DOMAINS under COMPILE_TE=
ST
fails to link with an undefined reference to devm_ioremap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-gs101-pd-v=
9-0-82aed26e3e52@linaro.org?part=3D2
