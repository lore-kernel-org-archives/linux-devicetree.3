Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105304;
	b=eGUin8JbmKCsD6qrFkdKZYGdLvOqMDsUMRANjyhsvS/dnOZe8FcLC8E62QBpV7fCOMzP
	 40AdozaVP5uhbsuD6VSUFnvgyPFyc9mYAC2N9VX/V3sDftqbutdqA3OkjOdgdImDEIm1g
	 SzOM/caC/s/VQURHdVVq+a1g+0GYBuvJvFod2akAgFTAhb0CnzK7NeV9pYT2UMOOLl0RA
	 16yAVmz/Ybh2P+yt2xKeO1sbFvm0CSRosT5//SNyDpVBA5opdLCCsOZE7Cdvc5q54NCvs
	 MRswzKW59pgVDTDtwv5fxU5rVvAqxxZ/Hzd9j6tG2PwkNLsdSKj1lPKktzf8J9FXVIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105304;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H3uuRN10phaCmhZSH/Rdr4eFWy1sqxqVSD3XfsUmoWo=;
	b=u/9ECzh4aXidlJmkIS4r37vafsfwrHdJgSkN8Q/Ct1hx0W+hyexLegvPEmZpyYTgjUKW
	 +fJcJUfjxIePjKgoVjHKaUYlUXpzv9WLIHf9CKs2YipSmLG0BQkTb9/WiDc/ZzKNSmTYI
	 jlHLKsqtBg7TgRCzZTTtPvk/55K9ufzw2suAl/6l0to561VQRDlVHgXnmkTHrZgnJMJjo
	 G02EnoCuMYzG3/SksJhIe/sgvsT76bpLQnXZc5+PURsme6k63OYFNulGwKrUyNGlbJPVR
	 bvABQKWqlRg4KnytDswgegd0va7KK/wHVjma7yvF86ds6cxO0T+U0m9FxCxrmjlhyEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4Q30arw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB217606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4Q30arw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0041F000D9;
	Thu, 24 Dec 2026 09:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105303;
	bh=H3uuRN10phaCmhZSH/Rdr4eFWy1sqxqVSD3XfsUmoWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f4Q30arwNiQL/KgoE0YREa2dho1lnz4JXRK3mtkGwzuuwFkWERda7U5rcxGQsmTaJ
	 AosPlBZ25cwyCncKFZALbgy3iT51AG+vfWtwJzN0Fe9i3zPw4YOYcIyMXbgCqhX99f
	 ikQ2Pqj595xB8SN2W3qja5CuApLh6VBYzpFlt/Adly4YJZ1a6OnX7vAEXKkjrcVXPE
	 d10/zL30c8+QRbdw9rSDaPTU7mq22KyILwd4NwULnr2eRLLR0AyCmflsdkpO6zSY3r
	 O+tua+rTnWjKTvh/XQRTvG6Nodef0bzDtRmIGJq31JzmTuWDNKXD/4DuKuXxsyT3TC
	 bks1wRY1jLtYg==
Message-ID: <sashiko-outbox-287149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/10] phy: rockchip-samsung-dcphy: Add MIPI D-PHY
 receiver support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-dcphy-rx-v1-v10-9-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
 <20261224-dcphy-rx-v1-v10-9-cbec238464e8@gmail.com>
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
Date: Thu, 24 Dec 2026 09:41:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: rockchip-samsung-dcphy: samsung_mipi_dcphy_init() pins
  runtime PM on RX
--

commit 60163703957312851e61d7f49a20b92e74bb899e
Author: Jason Yang <jason98166@gmail.com>

phy: rockchip-samsung-dcphy: Add MIPI D-PHY receiver support

This commit adds MIPI D-PHY receiver support to the Rockchip Samsung MIPI
DC-PHY driver so a MIPI CSI-2 camera can share the PHY block with a MIPI
DSI output on RK3588.

> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/=
phy/rockchip/phy-rockchip-samsung-dcphy.c
> index 01b2c81a78a44..a5ed041bf3f11 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c

[ ... ]

> @@ -1543,6 +1919,15 @@ static const struct phy_ops samsung_mipi_dcphy_tx_=
ops =3D {
>  	.owner	   =3D THIS_MODULE,
>  };
> =20
> +static const struct phy_ops samsung_mipi_dcphy_rx_ops =3D {
> +	.configure =3D samsung_mipi_dcphy_rx_configure,
> +	.power_on =3D samsung_mipi_dcphy_rx_power_on,
> +	.power_off =3D samsung_mipi_dcphy_rx_power_off,
> +	.init =3D samsung_mipi_dcphy_init,
> +	.exit =3D samsung_mipi_dcphy_exit,
> +	.owner =3D THIS_MODULE,
> +};

[Severity: Medium]
Does wiring samsung_mipi_dcphy_init() and samsung_mipi_dcphy_exit() into
samsung_mipi_dcphy_rx_ops prevent samsung->dev from runtime-suspending while
a CSI-2 receiver is bound?

dw_mipi_csi2rx_probe() calls phy_init() at probe and only calls phy_exit() =
on
remove, using phy_power_on() and phy_power_off() for streaming.  Since
samsung_mipi_dcphy_init() holds a pm_runtime_resume_and_get(samsung->dev)
reference, pclk, ref_clk, and the BIAS block stay powered even when idle.

devm_pm_runtime_enable() runs before devm_phy_create(), so the PHY core
already manages runtime PM on samsung->dev across phy_power_on() and
phy_power_off().  Since samsung_mipi_dcphy_rx_configure() does no register
I/O, omitting .init and .exit here would let the PHY suspend when idle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-dcphy-rx-v=
1-v10-0-cbec238464e8@gmail.com?part=3D9
