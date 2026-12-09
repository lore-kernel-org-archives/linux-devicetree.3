Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781485;
	b=jCTNpqfolIJFrvHtrUovOVpVSonWuc2/LB9P8TsHwwfABujiHvVIobletU44CJ6SOsZZ
	 7aO6wDsgpEdH2/UFbFDsoMzHfNF7vTHbCXZ3rakpp+rFnT2DvPJEEv20YGP6X1aH8dqEy
	 M6YRhB+021zPGi5yzy+YonYpSMjKEIAAuhGqQW/o58v5kVN7jPH3ZGrSVZKROfjLi7dAj
	 IC2O4XPVMP5vsyH/UXUmIRTUzmP1UnV7OT0hNhnnTUpvnJzVu99ja36IJAr0ELo3VpG8N
	 OF0kHQjmOzmzsTIC7IDfHxZ5J8tHBKC272ar5JMkyOTIDh8i5GSCmYONVUiZcci748w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781485;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pxOt4FA5EAZtW0+6/Kiul9mdeilLVI7jeBvvMz773dA=;
	b=0wO9qg+6EHZoaswTmC0RPWPw1U0WvjfC8l3yGGEHDlhGYxoQfD8HfhxIi7dFOcQfEUL7
	 uHsB37rabTtnJ4w85wiPRDVu6bwkvmUI/g2VJwfkQmuMdPy6C16wJDCl1A3XbpGj7gCf6
	 wfx638kocPRIPiQ3HN2DPNJZspTwq18k+iCLAOJgvnA6M87lsUR8uzMSxqGU4erdX1YE8
	 GzbAcOqeYllbA5kZwyg384/G4TKD8ToZ1DxI9KEwqqxrvz+0r5SnMDs9sFOFeiorK0Btl
	 Qp4eA898bzaidWVSdenHx5EQ6fRfS68lEmtAcIY+K+pxlNPn1NgbzbPmSb/0lJt9U8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1JzxaJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECD9606A336
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1JzxaJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228171F0092B;
	Wed,  9 Dec 2026 01:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781485;
	bh=pxOt4FA5EAZtW0+6/Kiul9mdeilLVI7jeBvvMz773dA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S1JzxaJC0s0GoyDB19aw7MN2W0LrMXa2qZrKk+7uxWeqz9PmDaIyyljy6V1cYwPr2
	 Qm3HYuVpVxcYcqxTTQV5ULVOig9HIW3UL43j63llwaoEfmC7KXkwLLjsWFh+YHSybO
	 ciHaokt0I18v5qXolAL+XlsXbznQ+M9aHwXnSQKGbZTGzWHcMt9XaKA3ERxnKQ3vDZ
	 cFvoGUWyZwf9U581+egl048esFHRz77Tcw9z3L7OM81hOte9ucis9Jr997eTn6Nwzl
	 RLrH+ThxNNQpUFn933+gRw/8GaSVMu4qld3N8fEa8/0LxkPYZevm+hWAyoWaUaG+vC
	 7PM9eQyPDs4RQ==
Message-ID: <sashiko-outbox-257824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND net-next v7 4/7] net: ftgmac100: Enable AST2700
 RMII support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Chou" <jacky_chou@aspeedtech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-support_ast2700-v7-4-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
 <20261208-support_ast2700-v7-4-02c08cf464e5@aspeedtech.com>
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
Date: Wed, 09 Dec 2026 01:58:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: ftgmac100: unchecked phydev dereference in
  ftgmac100_start_hw()
--

commit a544714702e87f520d1893ff93382a429724677d
Author: Jacky Chou <jacky_chou@aspeedtech.com>

net: ftgmac100: Enable AST2700 RMII support

This commit adds a match-data quirk flag for AST2700 to set the RMII enable
bit in MACCR when starting the hardware in RMII mode.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ether=
net/faraday/ftgmac100.c
> index 67b1fa464a421..9b7becb017262 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -355,6 +359,12 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
>  static void ftgmac100_start_hw(struct ftgmac100 *priv)
>  {
>  	u32 maccr =3D ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
> +	/*
> +	 * Only reached once the device is open, so a phy_device is already
> +	 * attached: a discrete PHY via "phy-handle", a "fixed-link" node, or
> +	 * NC-SI's internal fixed 100M PHY.
> +	 */
> +	struct phy_device *phydev =3D priv->netdev->phydev;
> =20
>  	/* Keep the original GMAC and FAST bits */
>  	maccr &=3D (FTGMAC100_MACCR_FAST_MODE | FTGMAC100_MACCR_GIGA_MODE);
> @@ -383,6 +393,11 @@ static void ftgmac100_start_hw(struct ftgmac100 *pri=
v)
>  	if (priv->netdev->features & NETIF_F_HW_VLAN_CTAG_RX)
>  		maccr |=3D FTGMAC100_MACCR_RM_VLAN;
> =20
> +	if ((priv->quirks & FTGMAC100_QUIRK_RMII_ENABLE) &&
> +	    phydev->interface =3D=3D PHY_INTERFACE_MODE_RMII) {
> +		maccr |=3D FTGMAC100_MACCR_RMII_ENABLE;
> +	}
> +
>  	/* Hit the HW */
>  	iowrite32(maccr, priv->base + FTGMAC100_OFFSET_MACCR);
>  }

[Severity: Medium]
As reported by Andrew Lunn on v2 [1], can phydev be NULL here and cause a
NULL pointer dereference when checking phydev->interface?

In ftgmac100_probe_dt(), a devicetree node with an "mdio" child and no
"use-ncsi", "fixed-link", or "phy-handle" skips ftgmac100_mii_probe() and
still registers the netdev with netdev->phydev left NULL.  Guarding the
check with phydev and updating the comment and commit message avoids this.

[1] https://lore.kernel.org/r/268b6bc5-40a5-47b4-99a2-68d9f56b359a@lunn.ch

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-support_as=
t2700-v7-0-02c08cf464e5@aspeedtech.com?part=3D4
