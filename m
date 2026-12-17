Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545152;
	b=X1VUUAxZadYH2TFpm/ipB59pMV7LmEIN5U33xNsf03EoWxpQK0X82bAVIbwJoH8/ZTYC
	 whrOzsxMj/sHieye1jwo7/sa6ftWMEyeFFfRPyRk1w9qQNCiGcEqc+2PIMibhxP+NruCk
	 93hg4DveNKoCT6SJ+uuOkrNHRKvLFeYnxA3K+zXYSjiXqqrFwgztMifxB9vAvdkIBzvab
	 C33Dkclw6cbR9v0+GZQrp1d2mTv1IjUfz1Y39Pbnfl9yyKVF9MXtYn+CeiB/mp58nuIW9
	 3TV1YaEq/NRjhRriyyn+CdFphM9qCyekut92TeeHkPT7dRHGhO4iO6rX0ZUJKC26jPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ytM+GfxJ1rzPoLOXCAHHsvhayZPltJAzw11nuIuVPks=;
	b=ahcf0zYjAXokvggjo885wAsg8+vNJipThpI4aFySAUyX7CrwKPiWyL1tl+QBp02UzSre
	 1rvsOCM5LDT86zT+y4XowJ3kdwH+/l1Z1aB5/BPNct80I4mawpvUARNga3dGH+QoZCpFO
	 MY/kXz+XW4GFwLz48R4vtC8zeu7utSTeCCgC1/amkvfx8H8+HUgHPAsH9q4Fl22YaM2m9
	 6NF6uRvyN7o7Z7KJwkArJl5EbcS3c7vuZ1wM4SCaHMOSDZNAp6GhCiD47+NGa5TCrgpEx
	 UyFRciHjX6tP6jtrsB5bA2It1Chk+71sgcCCIJEFaXb1g/AYYidLUhKlhuO3QeSdwKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9aZsc4v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE58A606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9aZsc4v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59C651F000DA;
	Thu, 17 Dec 2026 22:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545152;
	bh=ytM+GfxJ1rzPoLOXCAHHsvhayZPltJAzw11nuIuVPks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a9aZsc4vHpiU6iwdLIlVGD+ngZPhQ2eV+YA+ZFFaB9hQ2fR1VOCOvxD+hp5zYRZ2j
	 AniYJDdv/NjVu242TJ9OTCpIV8pPpwI6ojA+SK/iVTwTRp3Fm+5yTfQjf9xVI2vQaJ
	 xBD68U1wefkBGOw8p+hSdwWgQVSXZio7mJxf5rDsVx6rri1AIyltcAzn9WY6B/9I1Y
	 UWx2zkBSTYoAEV2iTbO+/FXSMUShl7+XYCG46JmZEfcdUvqPgzaBQ4yIuOy541gCBC
	 ialHZ8+X6mn9x8cvT36B+DAKbmpzfFC+5sWsV/J1ja6RaDo+mwNuaxBg/IqEpO9wLr
	 LRSYArNfpvhHQ==
Message-ID: <sashiko-outbox-276309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 2/4] net: dsa: b53: Get reset GPIO from
 device tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216220536.320251-3-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
 <20261216220536.320251-3-wafgo01@gmail.com>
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
Date: Thu, 17 Dec 2026 22:05:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: dsa: b53: b53_switch_get_reset_gpio() called after early
  register reads
--

commit 0c0e2a410759bd7e423d5d3c2a538fef21ef3bba
Author: Wadim Mueller <wafgo01@gmail.com>

net: dsa: b53: Get reset GPIO from device tree

This commit adds device tree lookup for the optional reset GPIO on
non-BCM47xx platforms using devm_gpiod_get_optional() and switches reset
handling to logical, sleepable GPIO calls with -EPROBE_DEFER propagation.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index ee2d27732c0c8..4ba1b0dab1d15 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> @@ -3363,9 +3362,9 @@ static int b53_switch_init(struct b53_device *dev)
>  		return -ENOMEM;
> =20
>  	dev->reset_gpio =3D b53_switch_get_reset_gpio(dev);
> -
> -	if (PTR_ERR(dev->reset_gpio) =3D=3D -EPROBE_DEFER)
> -		return -EPROBE_DEFER;
> +	if (IS_ERR(dev->reset_gpio))
> +		return dev_err_probe(dev->dev, PTR_ERR(dev->reset_gpio),
> +				     "failed to get reset GPIO\n");
> =20
>  	return 0;
>  }

[Severity: Medium]
Is calling b53_switch_get_reset_gpio() at the end of b53_switch_init() too
late when a DT switch starts held in reset?

If reset-gpios is asserted at boot or its GPIO expander has not probed yet,
earlier register reads fail before this lookup runs.  In b53_mdio_probe(),
reading the port 0 PHY ID returns -ENODEV before b53_switch_register() is
called, as the MDIO core only handles reset-gpios for PHYs.

Likewise, b53_switch_register() calls b53_switch_detect() before
b53_switch_init(), turning a failed read on a DT-probed SPI or MDIO switch
into a permanent -EINVAL instead of releasing reset or deferring probe.

Acquiring and deasserting the reset GPIO before these early register reads
would let probe defer properly and bring the switch out of reset first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216220536.3202=
51-1-wafgo01@gmail.com?part=3D2
