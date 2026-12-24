Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105408;
	b=OlkSXXwVd/XuH4LVxF9wvUsytLv0ly5vPLGxBIhtXyPK+MLdIkgDzDZNgmTl2Bajkkqq
	 TbRr2Wz+IVSVsxE47ij1g3+WbzptlYLVYurH+OH33Mx513XblA1XHCE1hpqETctrNt504
	 jVKctXzyyRS7UHDgVhAIdbq2wW4g1xPBqIR60ZeneRyqE12KzI3lFYrwKiriz61lSl3vJ
	 8yGVu9c+iopXknjAwgSwnhxTSiBVzpfHcWoAkzOBcxUL7zD+9gy5g8IQ4XLWlevm/mytu
	 epAFyhkNPnemxZQXS2NuSDY9X1+qAh3eVp3aI6b+9qmCgowLysbjfB31ZTdTpdpWqRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EmXnxxRC4iPqlPOJWO+nWjkVUIa48NHaNE879/trwwM=;
	b=WSFF025U42XSLkGyJ7U+3TlJw2vSbLIiVPNpOgtZXXA3DquSAH3ufTOsA7vEnXLuG8cF
	 VmaloPEYA3OZSps/XNkXlooyAuu8Sw9gHrOSZHJ/6+B1ul88opIgY5sEjEa8BkrG6B+uO
	 GYh6M5jDv9HAC/Cb0ebJxTwo4duAdYHm/66TSOCNTk3K5eHPszIzBepHh9VSZbVoejTa5
	 og6++iXOmgnN1phyKdELcMGHwGUrLiwQ+6BegqVCatBK++4d2lwdlByUK1JOjNtyVhgGU
	 mLwmitv/HIw2s26i0kBbOZeMi9aywRDY+S40/Yqmr23tIGjZvuF9GLhpPQG4x/lcTWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUhMpgfk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99628606A322
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUhMpgfk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F721F000E8;
	Thu, 24 Dec 2026 09:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105408;
	bh=EmXnxxRC4iPqlPOJWO+nWjkVUIa48NHaNE879/trwwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XUhMpgfk9Wmo2iJSqTEZ08AVp4nOkydrE0cBRuz8HP4QGuTG93cUsfj5xViUrrvnt
	 ugvlmALaVXKqSd0+hA3VwR3c5qkkt+mgcqfyf7lHSvelFM0dEiNAbJD/phibYKds4y
	 0cfVfuoX0YUsq/5KI4YUX0AognbuAvulglnM7MPnFCj9POU93RrTs3DbYjUVscNxLL
	 Hny8Hx7En0L2pgg5NVaE1K7vYwojISXO041t1ZP3MIgpZzme4zNtUlZ6wndNuHFaWz
	 UqKuUqtucEAsFNoac0IFNiD1LhmMGK42cLRoBaLLlQeNOwHbPr8lTtPO4MgYY/Adof
	 0Ryy2j+jhC7dg==
Message-ID: <sashiko-outbox-287154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-dcphy-rx-v1-v10-8-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
 <20261224-dcphy-rx-v1-v10-8-cbec238464e8@gmail.com>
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
Date: Thu, 24 Dec 2026 09:43:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] phy: rockchip-samsung-dcphy: sticky legacy mismatch latch in
  xlate()
- [Low] phy: rockchip-samsung-dcphy: data race on
  legacy_dt_phys_mismatch
--

commit 7e3d3604fd3542b0d39c1f8740b5a0d33c3847b6
Author: Jason Yang <jason98166@gmail.com>

phy: rockchip-samsung-dcphy: Support the new phy-type and direction binding

This commit reads the phy-type property during probe, accepts
PHY_DIRECTION_TX in samsung_mipi_dcphy_xlate(), and rejects transmitter
power-on when a deprecated cell value mismatches phy-type.

> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/=
phy/rockchip/phy-rockchip-samsung-dcphy.c
> index 7517cf4d40687..01b2c81a78a44 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c

[ ... ]

> @@ -1384,6 +1385,9 @@ static int samsung_mipi_dcphy_tx_power_on(struct ph=
y *phy)
>  {
>  	struct samsung_mipi_dcphy *samsung =3D phy_get_drvdata(phy);
> =20
> +	if (samsung->legacy_dt_phys_mismatch)
> +		return -EOPNOTSUPP;
> +
>  	switch (samsung->type) {
>  	case PHY_TYPE_DPHY:
>  		return samsung_mipi_dphy_tx_power_on(samsung);

[Severity: Low]
Can samsung->legacy_dt_phys_mismatch race between
samsung_mipi_dcphy_tx_power_on() and samsung_mipi_dcphy_xlate()?

phy_power_on() holds phy->mutex while _of_phy_get_with_args() holds
phy_provider_mutex, so the read and write share no common lock:

CPU0                                CPU1
phy_power_on()                      _of_phy_get_with_args()
  mutex_lock(&phy->mutex)             /* holds phy_provider_mutex */
  samsung_mipi_dcphy_tx_power_on()    samsung_mipi_dcphy_xlate()
    read legacy_dt_phys_mismatch        legacy_dt_phys_mismatch =3D true
      <-- data race

A concurrent lookup with a mismatched deprecated cell while another
consumer is powering on the transmitter triggers a data race.  Using
READ_ONCE()/WRITE_ONCE(), or avoiding mutating shared state in
of_xlate(), would avoid this.

> @@ -1557,13 +1561,21 @@ static struct phy *samsung_mipi_dcphy_xlate(struc=
t device *dev,
>  		return ERR_PTR(-EINVAL);
>  	}
> =20
> -	if (samsung->type !=3D PHY_NONE && samsung->type !=3D args->args[0])
> -		dev_warn(dev, "phy type select %d overwriting type %d\n",
> -			 args->args[0], samsung->type);
> -
> -	samsung->type =3D args->args[0];
> -
> -	return samsung->tx.phy;
> +	switch (args->args[0]) {
> +	case PHY_DIRECTION_TX:
> +		return samsung->tx.phy;
> +	case PHY_TYPE_DPHY:
> +	case PHY_TYPE_CPHY:
> +		if (args->args[0] !=3D samsung->type) {
> +			dev_warn(dev, "unsupported phy cell %u with phy-type %u\n",
> +				 args->args[0], samsung->type);
> +			samsung->legacy_dt_phys_mismatch =3D true;
> +		}
> +		return samsung->tx.phy;
> +	default:
> +		dev_err(dev, "invalid phy cell %u\n", args->args[0]);
> +		return ERR_PTR(-EINVAL);
> +	}
>  }

[Severity: Low]
Should samsung->legacy_dt_phys_mismatch be cleared on valid lookups,
instead of staying latched permanently?

Once a mismatched deprecated cell sets legacy_dt_phys_mismatch, neither
PHY_DIRECTION_TX nor a matching legacy cell clears it.  One mismatched
lookup therefore makes samsung_mipi_dcphy_tx_power_on() return
-EOPNOTSUPP for all later valid TX consumers until the PHY is reprobed.

Also, when phy-type is omitted, samsung_mipi_dcphy_probe() defaults
samsung->type to PHY_TYPE_DPHY.  A legacy DT with PHY_TYPE_CPHY then
warns and latches a mismatch, contradicting rockchip,rk3588-mipi-dcphy.yaml,
which says deprecated PHY_TYPE_CPHY implies phy-type =3D <PHY_TYPE_CPHY>.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-dcphy-rx-v=
1-v10-0-cbec238464e8@gmail.com?part=3D8
