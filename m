Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781486;
	b=mR6sB1Vf7Qy0mROGioA3sWS/Yu4TmuHV+SvB6PEJbZY/Gpa0KUjo/ySYRvNlX0UdNsd9
	 /dIxipjdGp5akshnxQA/DCnZZYymQGZGSQhC+G/sp2GxdkxtKG+GeYQOKkhKbh1RBV9PL
	 W1YX6+aMeL6qPgAv7Ez+auJr//I5+ZHY/QBQQ4+sBbqi3syzExXaq3beDfz2fwZE6Klgp
	 DelNGdMz2aJnm8GEwGwRVJyxox6tw9poMUhnSd5tsYwJmDLjR15xSaMbZH+bzb5LrtmL5
	 m0OaOV6LVZstrahu9qf9w45bGJIzOoEVR+M0ePDQcOBLKeuI8v2CWE4/fgfkPCtqGSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Tx6n4YPXXhWCx4iAc6fGG8wxecau3WkKfQSsW1wezI=;
	b=xvcsfOvYFpW3v9Pwd3XTO8XvNmvZGEacQcB5V++TpcbW4j5s9drUfjM6EvsxwB95s/ru
	 xxx1aGvL8WMigyv/ewgnUj++0MArLf2KEng0zJD4qE3uXck0Ln1NzyU4LFC1oremLTWxo
	 146ko60UTJuUCcsw8Dj33bZIrBOkZTH6BrVnXNZEbAc95fCrSTe/kj2RU/fAtW8ndogWj
	 B+l2r6w9+MbDkPvxutJ3LqOx9HjESXK5nEo91loRrmSiOUmpA3n9+Mnr50/32QBJFfVHp
	 Hkj7timLySe2RFs0E+wxSJjPFRSyIMkgqMmV3h+i6i165tXRUFTnGl4dMH40b5/Qj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZOH5SoT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E4F606A33E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZOH5SoT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC99F1F00A15;
	Wed,  9 Dec 2026 01:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781485;
	bh=9Tx6n4YPXXhWCx4iAc6fGG8wxecau3WkKfQSsW1wezI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZOH5SoTbxWOaTVyftHDdiY7A83XbAHb/W7IKSftz78Ul+/LFd04z5Mos1/JsjhTo
	 fego4i5CUQqmIvHJZc9wNvqF27dOmowiBuXkzWZtyQ4gYsGqqYbS2HBcp3oEpMzxNx
	 Bhk3deSwxlOGYIr93Qs3HocbbUexAeGa4Y/s8RklclTWadSd3dnPjVEaodjJyre6ub
	 SCe6Un2OtJY2cdiJXvGwV168ANlWVOqgP/EXzCVp+bYiBVEAOaSTmgHyVmQltgQ9/y
	 pzMzwRsDWWScZPNSykdVMww5NV5tbeoKtDofXzg108WbMk5Y/7INJxr+lLQl7kzm3x
	 YJqUMvIDMsA0A==
Message-ID: <sashiko-outbox-257825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND net-next v7 5/7] net: ftgmac100: Require phy-mode
 for AST2700
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Chou" <jacky_chou@aspeedtech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-support_ast2700-v7-5-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
 <20261208-support_ast2700-v7-5-02c08cf464e5@aspeedtech.com>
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
Date: Wed, 09 Dec 2026 01:58:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: ftgmac100: unreachable AST2700 phy-mode check in
  ftgmac100_mii_probe()
--

commit 2d6c68c2a353d65fb46e139f444c524a4fa93c50
Author: Jacky Chou <jacky_chou@aspeedtech.com>

net: ftgmac100: Require phy-mode for AST2700

This commit adds a check in ftgmac100_mii_probe() to fail probe with -EINVAL
when of_get_phy_mode() fails on AST2700 instead of defaulting to RGMII.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ether=
net/faraday/ftgmac100.c
> index 9b7becb017262..5a578a62df673 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1526,8 +1526,13 @@ static int ftgmac100_mii_probe(struct net_device *=
netdev)
> =20
>  	/* Default to RGMII. It's a gigabit part after all */
>  	err =3D of_get_phy_mode(np, &phy_intf);
> -	if (err)
> +	if (err) {
> +		if (priv->mac_id =3D=3D FTGMAC100_AST2700) {
> +			dev_err(priv->dev, "phy-mode is required for this SoC\n");
> +			return -EINVAL;
> +		}
>  		phy_intf =3D PHY_INTERFACE_MODE_RGMII;
> +	}

[Severity: Medium]
Can this FTGMAC100_AST2700 check ever be reached?

In ftgmac100_probe(), ftgmac100_setup_mdio() only runs for Faraday,
AST2400, and AST2500, so priv->mii_bus is always NULL on AST2700.
ftgmac100_mii_probe() returns -ENODEV on !priv->mii_bus before calling
of_get_phy_mode(), making this branch unreachable dead code.

For AST2700 nodes using fixed-link or phy-handle, ftgmac100_probe_dt()
calls of_phy_get_and_connect(), which already checks of_get_phy_mode() and
fails when phy-mode is missing instead of defaulting to RGMII.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-support_as=
t2700-v7-0-02c08cf464e5@aspeedtech.com?part=3D5
