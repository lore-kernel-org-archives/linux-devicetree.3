Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223523;
	b=CtqQN3BXvBIp0io6bHKx4L0zaoIp19mjSoiUbgLuUzsY5JNOXev9v5YK3c4k9M6ULMcb
	 noZcoHm/BQw93R7LfhPw4+Ymdw+mJ3JQpWrrdL1EmNP+uWjwuZ1EC2y5WyDP7lHY8Rfno
	 qqc9vLGCrh9zmpRnf5U2/hBQEcqF5ZPIxAeBXMAK+Uzfs2cC5eJIMqMdZMXu5b6wzEk53
	 RMmMO7kZrE6RZ9jRvS6+SDy5OpnW157b0+R9zcv7MxaVSW4VyzmLeh9eFLBsp/MrZj5u+
	 vO7QZsFvEPAIbnbV+CGOygHcprnmKByDcC4eChWj+XJQgpx6PtyIkc4s+lc6HDXspjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C3IumkL4bJr6f9wwwXxEDvkflt4nS9iD3umrGS6QUcI=;
	b=Q9/aJy5V/Dmg0fgS7sE8nDEpNqIYlpY0KrkWivJCRnyOc2ncDh79lTLgeSKhO41BT5Z1
	 NOcZz+qZcpFez9uHP6HuoK0sDM2qXSld/vlQCDH2XZJW/3AifDjZIKgYuW7NjAEZ7wR4X
	 o9I/8Aa3QuxiMHgnom8YJipJDxBPVL0EoSQlxbv3Ju1vL9oienSTIeAkVlTyb0TpuSUi+
	 N+zkPvngOlxf8GpqDnS1UevZTLYdV5ibndHzrkcpLW0qHE4+d/NaiM5vkyg0n3dVVV/oD
	 E94nXxBop0a3vjL78Dj4oTSCC1mjo2SrQeAwvS+0DNWgu2czlXuOBn2B9SzQvs+MqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy0hLkhv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9652D606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy0hLkhv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDCD31F00925;
	Wed,  2 Dec 2026 14:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223523;
	bh=C3IumkL4bJr6f9wwwXxEDvkflt4nS9iD3umrGS6QUcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zy0hLkhvDLJ05uGpDuE8DS2dNinZ6wY0fx2YwRiJ95tDx8FQDic7v77+tBkVwVvEg
	 jIfP6GdJDgDlpelfgbCJxVSThRf6V24H+G2haIsBFSGvvmrxqWi48Zbj+c9rnMoOvN
	 XyYziL1D/98j4AhyuDSmLf+jLQq5w5kfL3Relk4M3YpFZ4AkZdAooWYK2Vjk6j3VJK
	 gv3oyTDxykaAyot+SQCBdpAdM2FKd77t173+WDBPBYhxdQPsMjtGCzyQfXKagiQc2P
	 y+kg3TUBKrEvIQqjH7KHaH7IjL2xQOCVripVuFoFIZhlfYoVzaIpZZp85KudwD4l3v
	 hIDTdG8r15ypw==
Message-ID: <sashiko-outbox-246026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 2/2] net: stmmac: Add glue layer for
 Synaptics SL2610 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201143753.13916-3-jszhang@kernel.org>
References: <20261201143753.13916-1-jszhang@kernel.org>
 <20261201143753.13916-3-jszhang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:58:42 +0000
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

commit 14cec5d5e8a51b1c42650d9c05ead55e12105f72
Author: Jisheng Zhang <jszhang@kernel.org>

net: stmmac: Add glue layer for Synaptics SL2610 SoC

This commit adds a platform glue driver for the Synopsys DesignWare GMAC
controllers on the Synaptics SL2610 SoC, configuring the PHY interface
mode and shared MDIO master selection via a syscon regmap.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/n=
et/ethernet/stmicro/stmmac/dwmac-syna.c
> new file mode 100644
> index 0000000000000..b245c6cbed99c
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> @@ -0,0 +1,183 @@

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
Does phy_modes(phy_intf_sel) log the wrong PHY mode name here?

phy_intf_sel is a DWMAC PHY_INTF_SEL_* value rather than a
phy_interface_t (PHY_INTERFACE_MODE_*) enum, so phy_modes() prints an
empty or mismatched interface name when an unsupported mode is selected
(for instance, PHY_INTF_SEL_GMII_MII is 0, which maps to
PHY_INTERFACE_MODE_NA, and PHY_INTF_SEL_SGMII is 2, which maps to
"mii").  stmmac_prereset_configure() already logs the unsupported mode
with phy_modes(interface) when set_phy_intf_sel() returns -EINVAL, so
this dev_err() can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201143753.1391=
6-1-jszhang@kernel.org?part=3D2
