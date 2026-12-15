Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299980;
	b=dy4tuS8mfbQd+1Jjk3A9QTwmP0pjZbhm0v6UhJmpwM8CO/onxvihCbB+Mp5EGYgdrZMR
	 kG1HLqxPDuvhYinxbJQmxQDJbV03az/j+vxGgW8uUhAFMBRYdzs89pouHE5x3duquqBdD
	 xoSHDJWVJM2lO6A59IP6X5+sbBZbTka1Kel4uLGU6fTMwh3sLIsnTRN+WEiRGHfW0AMHn
	 HKzh/cmgak7UAss7Ncqnr8LtabVSvgFUAWeDKm8fWMrKs+A2873maT5t2Kqlr1BFPBrph
	 /xu5AJqJJVSiVwSF4qEtekkOsyPzy/5llfDvmhTStr50JE4RZsu3eQ7gb7UDOTRESEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JJ3cVcyOyJyXDtjt9mmQ1WadXYyGEI/cmjffCDjRGYk=;
	b=OTipWblsPn1rOe6fGRrt48v1Kxy6jfTsuhNbu1DpQwOZ/rPSMkx6cGGXo4Boz80oqTWK
	 zFDyymBcgxympq343U/chLPZ+RILGE/NSLbyl3O36zIqQzRr6SxfOPPbgg0MKAjN58iTL
	 fkV2UcSN2wRD29hZ0DZI8c3y6BpH1UDiiEZcMxZe3wuya40RISGt+jv3EDp2IxyR2p7gY
	 3EgWu5bwVYI06l5CdjMUqlro4YiOB/Z5/BmUAStVt4+193HeBDcJb93bzah53/bu1Kcto
	 IjUvLB+2d7vY+uPwfkLOv8cDoNfBVs/3gagi8GZKij97V3xldWdxNDDZhyd9PGmDCwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cC0xqVrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FD3606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cC0xqVrQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83C01F01564;
	Tue, 15 Dec 2026 01:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299979;
	bh=JJ3cVcyOyJyXDtjt9mmQ1WadXYyGEI/cmjffCDjRGYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cC0xqVrQ+i0RCrYV7pX4UYezzF2diQMA3TUmj7k8V8DUsH18so4vYfEGPKXgR3Q76
	 Cksv4hWjuvGvyYufKSsjvLlsfwPrXV+8VTr9V8wEFnW0UTVt9zv0TDqchdGT6hvjMi
	 F+LGGrmAtfpvIabJn16Rbly9xNU0CV7fsUaTxguhCNQzlFAlWfwI0pMfk2V6w88AJq
	 4R9VEYJqGKyQ57TPrK6S/Zbnsoms7Yjv5Dmd3D2+2e8DrouCDRbeWqIyWq2dwv9l93
	 dF1rTlhuBZ/l59Ga97XuUaaIJ2cvUqwmJmevmcH5EprUcSaHoWqKG04EWN19Jmuyo0
	 OxC2MNq2VU7Xg==
Message-ID: <sashiko-outbox-269807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/2] net: phy: air_en8811h: add surge
 protection 5R option for AN8811HB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiting Lee" <weiting.lee@airoha.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214015912.4000720-3-weiting.lee@airoha.com>
References: <20261214015912.4000720-1-weiting.lee@airoha.com>
 <20261214015912.4000720-3-weiting.lee@airoha.com>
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
Date: Tue, 15 Dec 2026 01:59:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: phy: missing newline in phydev_dbg() in
  an8811hb_surge_protect_cfg()
--

commit 609bff195866dc5e6cb8f7729617d2d8678465b4
Author: Weiting Lee <weiting.lee@airoha.com>

net: phy: air_en8811h: add surge protection 5R option for AN8811HB

This commit adds an optional "airoha,surge-5r" device property to
configure 5R surge protection mode on AN8811HB PHYs during MCU startup.

> diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en8811h.c
> index 01a8ce85acb97..c60fb60123801 100644
> --- a/drivers/net/phy/air_en8811h.c
> +++ b/drivers/net/phy/air_en8811h.c

[ ... ]

> @@ -343,10 +344,34 @@ static int air_write_buf(struct phy_device *phydev,=
 u32 address,
>  	return phy_restore_page(phydev, saved_page, ret);
>  }
> =20
> +static int an8811hb_surge_protect_cfg(struct phy_device *phydev)
> +{
> +	struct device *dev =3D &phydev->mdio.dev;
> +	int ret;
> +
> +	if (!device_property_read_bool(dev, "airoha,surge-5r"))
> +		return 0;
> +
> +	ret =3D air_phy_buckpbus_reg_modify(phydev, AIR_PHY_CONTROL,
> +					  AIR_PHY_CONTROL_SURGE_5R,
> +					  AIR_PHY_CONTROL_SURGE_5R);
> +	if (ret < 0)
> +		return ret;
> +
> +	phydev_dbg(phydev, "Surge protection mode: 5R");
> +	return 0;
> +}

[Severity: Low]
Is this phydev_dbg() format string missing a trailing newline?  Without
it, a subsequent pr_cont() message can be merged onto the same log line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214015912.4000=
720-1-weiting.lee@airoha.com?part=3D2
