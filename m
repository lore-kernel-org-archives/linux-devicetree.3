Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768074;
	b=SdhotqaRgtQPTg75tcI7kqIwg+z6vDn1PmVA0npxNL2rmbRSL5QT8pkD2/nfRMjykr0B
	 eAQOr6hZZF5xTGI7zBCepUUrgookPvtbdYYDJVs4w/1gVKqDf2gPXGn/Pou2eg0juAuyb
	 X/UQX/gYHs925VRaYW7ghAV88mh/xXUGdkC3dI5fwsoyYG7l/pb1hF+mARi+bhMfMGZYJ
	 KrlvtgmTnOBxd7scIzqi7ElfsV9rdS9mNtzWaURVzBnX4bKpSaU9nbkoOP74dRFRrFUFK
	 Z8Rgxu9VpyxI9Zrf+AMvBybmikSxaiZeydnbce3orvK0dO2R+Jta1P7I4qa1/IIWa6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0/1FzA2z5M0k3jbAgNUQHB/mjblq83JgoxXNPMQLexk=;
	b=0gbot1HxUIs+yYdhIwwrKQu+wIkc/yrqD7v5mN2cYojgpifn4u+hHwjxIpEiBX401ReG
	 jtHaxLd6h3jv12uBazbd2c0sORw4yIYZszDZ3edehFm2J4x66QprAPs0XhcKnwDkQvzEf
	 dVZe1023xgUmxGh9yHIxCYH+Z0nqHqXGV7RCvKHmQIQS6sfFMQay6YIbEKENZn7iuoj00
	 7DEeT5teIFaFGy+uNNHbkcVT9DfJ977objtcfcytMGZheZZ4FcdWYB17dtZKPFGVJLk6H
	 +nSCfIXcxtEhIX90g2eXtYPLH2WYcnxW8lQXjgzUdaM09/ca0dDmb1EsVS4zs10pDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPzgtS0n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6E7606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 22:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPzgtS0n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815111F00936;
	Tue,  8 Dec 2026 22:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768074;
	bh=0/1FzA2z5M0k3jbAgNUQHB/mjblq83JgoxXNPMQLexk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lPzgtS0nkDGEyUKp/D4J2RqELueqUrzIuxrPir3NctzDnw+a11+fX3QZkMvO86/wr
	 /LMEwJk+UX03Zs575b9X1R2tgeqcCoixJ43EHKhFG3c73wjrzbOqeT5eplpy2hHLog
	 6JfKKuFTPCyCQjEjBNOWbprs/WrMVaSebtxivIC4T+zYGcBS1V/4s58Iy86nBqmGW7
	 auL5J0s3CkBUHCRvtdMpiVSLR0xDf/gQ7dokhEuUbO1II9VamDdPt/z5iLEHjAc7eI
	 gpZaoyq9fy0R6YIUa3A3AiG0boPt2kGBvY9kQ9JAodeWPBxavpZdYIkq1nW9mOH35F
	 BOnwPoFPYIvuw==
Message-ID: <sashiko-outbox-257612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes
 for 2.5G
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207221352.64396-5-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-5-wafgo01@gmail.com>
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
Date: Tue, 08 Dec 2026 22:14:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] b53: magic values and duplicated SerDes defs in
  b53_adjust_53134_serdes()
--

commit 27ebcea8954d52e9b1fc69a243aee990bc55e233
Author: Wadim Mueller <wafgo01@gmail.com>

net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

This commit adds SerDes initialization for the BCM53134 IMP port, enabling
it in fiber mode forced to 2.5G from b53_phylink_mac_config().

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index 2a18a63931031..3b2ea282d00e1 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1519,6 +1519,30 @@ static void b53_adjust_63xx_rgmii(struct dsa_switc=
h *ds, int port,
>  		phy_modes(interface));
>  }
> =20
> +static void b53_53134_serdes_write(struct b53_device *dev, u16 reg, u16 =
val)
> +{
> +	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
> +		    reg & 0xfff0);
> +	b53_write16(dev, B53_53134_SERDES_PAGE, 0x20 + (reg & 0xf) * 2, val);
> +}
> +
> +/* Force the IMP SerDes to 2.5G, sequence from the vendor driver */
> +static void b53_adjust_53134_serdes(struct b53_device *dev)
> +{
> +	b53_write8(dev, B53_53134_SGMII_CTRL_PAGE, B53_53134_SGMII_CTRL,
> +		   B53_53134_SGMII_IMP_EN);
> +
> +	b53_53134_serdes_write(dev, 0x8000, 0x0c2f);	/* stop PLL sequencer */
> +	b53_53134_serdes_write(dev, 0x8300, 0x010d);	/* fiber mode */
> +	b53_53134_serdes_write(dev, 0x8308, 0xc010);	/* force 2.5G */
> +	b53_53134_serdes_write(dev, 0x834a, 0x0001);	/* os2 mode */
> +	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
> +		    0x8000);
> +	b53_write16(dev, B53_53134_SERDES_PAGE, MII_BMCR * 2,
> +		    BMCR_FULLDPLX | BMCR_SPEED1000);
> +	b53_53134_serdes_write(dev, 0x8000, 0x2c2f);	/* start PLL sequencer */
> +}
> +

[Severity: Low]
Could this reuse the existing SerDes definitions in b53_serdes.h and replace
the magic register addresses and values (0x8000, 0x8300, 0x8308, 0x834a)
with named macros?

b53_serdes.h already defines B53_SERDES_BLKADDR (duplicated by
B53_53134_SERDES_BLKADDR in b53_regs.h), B53_SERDES_MII_REG() (duplicated by
0x20 + (reg & 0xf) * 2), and SERDES_DIGITAL_BLK (0x8300, where 0x010d is
FIBER_MODE_1000X | SIGNAL_DETECT_EN | INVERT_SIGNAL_DETECT | COMMA_DET_EN).

Unlike b53_adjust_531x5_rgmii() and b53_serdes_config(),
b53_adjust_53134_serdes() also overwrites B53_53134_SGMII_CTRL and the
SerDes control registers instead of doing read-modify-write updates, which
makes the sequence harder to audit and extend to other modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207221352.6439=
6-1-wafgo01@gmail.com?part=3D4
