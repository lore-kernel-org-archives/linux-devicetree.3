Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781484;
	b=E9TZfGBWtQidjoU9zRDy1X1wF/CPre4SDg4MIY4BgR9si+YMK2NvCTL0S0dszgSiqmCo
	 kaMb9UK+2OzqCQu7EM7bwgOd986TEGfFVZglJxsxSYHzdd05nVEi2UkL2+RM9k87eMQnX
	 ptUZNEVMXFqd48CYh55GXkfxad6+1EjHkuRA8ObxGtZqxY39MtDh8OTVZJ/wNWHHAYhzy
	 cbK1qkVuOz/ljQErDpxPCpbWBN/A/ZP5Y9wBrwrrNZozVaf/MB//yC1m1wCkZBi4nR1W7
	 0uwcDy4ULajYOESTbaZ3GkVcgg1BK+xHc9yFa9JvpoWXybEQcUqCvevbtZxPMYuSHYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GQm2v3Xtd+cNereDWbTylIOFtXDQyUrroy6hjWcNaY0=;
	b=Z0MTLw5sncigRoc/f1FgIhXVOflKdd3c19oDcbeaPLcmWPQEDkBdwLx1OqwSHPpqozXw
	 SAii/LD8Z5j+x+7dzBfwppY2SQZ41rUOPe9bL04F0im/p1b9hqcufKG698bwMFWS2vfjO
	 eeCfQo/hxwA4Yf7TTbLBNAFnCQgmNI024GXuiwT3kFqI4C8GjSee7uWPdg4N/1lFsn5l8
	 NBtrfZKLiBbSDsDfxh/Ai4Kde6UJSnWzqSohhgD7MjTepB64+DxKR/rLz3CGnb4jSPiwg
	 YAIbESvOHn2ISI67a4aJ+YuGIL76xwBHtg1p/p9g8gUq1vnGNthSLE1l1uesnGBudQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzprgRLW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B49606A320
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzprgRLW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EC531F00936;
	Wed,  9 Dec 2026 01:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781484;
	bh=GQm2v3Xtd+cNereDWbTylIOFtXDQyUrroy6hjWcNaY0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dzprgRLWt3blmvkD7VWSpomrrlDd2CTZQ6YfFqmGz26T31bYcpoU2hFNK4FC2wwSR
	 HDg8LFaKcw8gWjv0pywZkKWdTux/3vHaeXmJ4DVbq3OwMnXPmuB7dYaloMYCpMtZRN
	 CJ1ZyLKrExvIC6dRfd7xLpxRfKFPpoMOM7v/HqfET5RvKxVWdLIaYCe4NjlyqdKewB
	 Ns5EySUq7Ybj+nDx/PDGQi2tCoD8rzHMXmbXgyElz1Bh7U8yTxwT3wHLUy4sj55fUx
	 Ag26dFgRJpwZxmghz35OWaZC04q6DGRgxlGJnH0xnjWKB7GGzbVp9m09vkEnL1mhf4
	 CbFMTW6KEN03g==
Message-ID: <sashiko-outbox-257823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND net-next v7 3/7] net: ftgmac100: Add AST2700
 compatible support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Chou" <jacky_chou@aspeedtech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-support_ast2700-v7-3-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
 <20261208-support_ast2700-v7-3-02c08cf464e5@aspeedtech.com>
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
Date: Wed, 09 Dec 2026 01:58:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net: ftgmac100: missing MAC reset deassertion for AST2700 in
  ftgmac100_probe()
--

commit 4bb4f18fde0b8265658f3a58b4de90028c47499c
Author: Jacky Chou <jacky_chou@aspeedtech.com>

net: ftgmac100: Add AST2700 compatible support

This commit adds FTGMAC100_AST2700 match data and the "aspeed,ast2700-mac"
OF compatible entry so AST2700 MAC nodes can bind to the ftgmac100 driver.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ether=
net/faraday/ftgmac100.c
> index 6d2fe5c2f3903..67b1fa464a421 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -2017,7 +2018,8 @@ static int ftgmac100_probe(struct platform_device *=
pdev)
> =20
>  	if (priv->mac_id =3D=3D FTGMAC100_AST2400 ||
>  	    priv->mac_id =3D=3D FTGMAC100_AST2500 ||
> -	    priv->mac_id =3D=3D FTGMAC100_AST2600) {
> +	    priv->mac_id =3D=3D FTGMAC100_AST2600 ||
> +	    priv->mac_id =3D=3D FTGMAC100_AST2700) {
>  		priv->rxdes0_edorr_mask =3D BIT(30);
>  		priv->txdes0_edotr_mask =3D BIT(30);
>  		priv->is_aspeed =3D true;

[Severity: High]
Does ftgmac100_probe() leave the AST2700 MAC held in reset?

On earlier Aspeed SoCs, enabling the MAC clock in ftgmac100_setup_clk()
implicitly deasserts the SCU MAC reset.  On AST2700, ast2700_clk_enable()
only ungates the clock, and the MAC resets (SCU1_RESET_MAC0/1/2) are
managed separately by drivers/reset/reset-aspeed.c.

ftgmac100_probe() acquires priv->rst without ever deasserting it, and
ftgmac100_initial_mac() reads MAC MMIO registers before priv->rst is
obtained or clocks are enabled.  The only reset_control_deassert(priv->rst)
is in ftgmac100_reset_and_config_mac() and only runs in RMII mode.

If firmware has not already released the MAC reset, AST2700 RGMII
interfaces stay in reset across probe and ftgmac100_open(), causing MMIO
accesses and ftgmac100_reset_mac() to fail with -EIO.  Acquiring and
deasserting priv->rst before ftgmac100_initial_mac() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-support_as=
t2700-v7-0-02c08cf464e5@aspeedtech.com?part=3D3
