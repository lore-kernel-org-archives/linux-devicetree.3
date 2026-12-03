Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312265;
	b=VYIFkKo4RU+ptYJlZO/1QXGJMvXNTLhqy8++CuW4yLA+ZJ0IEUzb2qThiWshEdjS3j8T
	 scltfWKCMXHE7zUfh7owU+ZjpVbJWQ6aNYoBPSx8cssWMVveLp9pZpJtDIgu65JmLdLBj
	 5dauOynwLvlVokBv5SsQMcr4b14XvFdxBnwWAdcBIOEuWAzUa0r2lNgIZkxlocxEnnL6B
	 lmeG0RCd7L6CLb+F68AacHfTx3n/J9PBpHlJJybyWV/4hJYe4oLMs/2gQJTsnCEWUhrEQ
	 p0AXDU5hLAzmD0VUM3a9tCG9iTjeMfYOp9KzwtshZwZnoHF1QDCtgjxBaFOw8wWOznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8BJVJjaesIkb38MLxyvGdAgonzSsnVAtfn8hyYicyvk=;
	b=n3kAOZ7SsWV0OGIdFUSFGURw5U0LgARd1fgX+qE1IjlSSMgtyuBY+pX3/PoBEAtPaQvT
	 U4nsKvslPtmCfGBlDIK0kmrydmWoPmM0XnV3zoV0MOAvSEJpS2at7otL7TjKpbbVh0GWf
	 Fc1X66Yee1Cqp4T4bXIipxmDEWDXWkfqMV2CnpDUEzmSXgGII4F6FTIRcXS73aHGj1Uv6
	 iiN0OlVeNNpS1NDGCci5f3cBVywrTJuH87ZTftOWGfCZp+PLGAIGPSWjCh1wv3SAXV0Zz
	 fdPeNLGNItFEhLJb/xQwRHMxSCIMX2hTYKVJloxJWM6nO83xgm1RPom4OhtHFhNmvHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9lBj7kX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F64606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9lBj7kX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E740D1F00929;
	Thu,  3 Dec 2026 15:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312264;
	bh=8BJVJjaesIkb38MLxyvGdAgonzSsnVAtfn8hyYicyvk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y9lBj7kX/uDvd2QTbQ1sT+bsKw457U1L4LN5ck5wP8hsuFBQY7trIJY3lxxtCH70O
	 NB/NARxA4cm+xAACNiwFheWiHCcool3M3MNrWCH0VrM4qqItSRNan/fICfKqUEwaS+
	 R/Zj+UXcn3NaHf6boD4MrW8A92opcBdC06ZyFXWoeIJy6a/5FcJ6RJ4R6KRWY+kZEZ
	 6znzurNQyg9ilquYs7ntG38jGONGxLXMe19fYtHGJqo7KPC+TRev816cuOeZAiSYDF
	 lQ44Qp66IpKDMTk6ASG6bjZyD1xOgGh5ux0eZjW69mSmnrJbuvqIJsnEUHKbPYFxPn
	 yGL5sTE3IfISA==
Message-ID: <sashiko-outbox-248128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 2/2] net: stmmac: Add glue layer for
 Synaptics SL2610 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202151531.28480-3-jszhang@kernel.org>
References: <20261202151531.28480-1-jszhang@kernel.org>
 <20261202151531.28480-3-jszhang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:37:43 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: stmmac: wrong enum passed to phy_modes() in
  syna_dwmac_set_phy_intf_sel()
--

commit 63887fb668b097abce99c504daf5e0a59b68bd54
Author: Jisheng Zhang <jszhang@kernel.org>

net: stmmac: Add glue layer for Synaptics SL2610 SoC

This commit adds a platform glue driver for the DesignWare Ethernet MAC
controllers in the Synaptics SL2610 SoC.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/n=
et/ethernet/stmicro/stmmac/dwmac-syna.c
> new file mode 100644
> index 0000000000000..899b12842bffe
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
[ ... ]
> +static int syna_dwmac_set_phy_intf_sel(void *bsp_priv, u8 phy_intf_sel)
> +{
> +	struct syna_dwmac *dwmac =3D bsp_priv;
> +	u32 phyif;
> +
> +	switch (phy_intf_sel) {
> +	case PHY_INTF_SEL_RMII:
> +		phyif =3D CTL_PHY_INTF_RMII;
> +		break;
> +	case PHY_INTF_SEL_RGMII:
> +		phyif =3D CTL_PHY_INTF_RGMII;
> +		break;
> +	default:
> +		dev_err(dwmac->dev, "unsupported phy interface %s\n",
> +			phy_modes(phy_intf_sel));
> +		return -EINVAL;
> +	}

[Severity: Low]
Does phy_modes(phy_intf_sel) log the wrong PHY interface name here?

phy_intf_sel is a DWMAC PHY_INTF_SEL_* constant rather than a
phy_interface_t enum value expected by phy_modes(), so an unsupported
interface logs an empty or mismatched mode string (for example,
PHY_INTF_SEL_SGMII logs "mii").  Since the caller
stmmac_prereset_configure() already logs an error with
phy_modes(interface) when set_phy_intf_sel() returns -EINVAL, this
dev_err() could be dropped or passed dwmac->plat->phy_interface.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202151531.2848=
0-1-jszhang@kernel.org?part=3D2
