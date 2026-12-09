Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826663;
	b=hshS5zU68SGw/z6xZi17DiGBMmsAAAYb4pdphcVNnD2cXCyFjMGEis3Vkmg7YOvvfFg6
	 0v4wHLpx/6ccpKEUWz3Oo+OaHvT7I2eFUrz/IMyPVJGhtFBMOwqNZtXO3Ibcgtij/Aw0S
	 JDN4X8VHbJpPDH59i3amDmGtu0WorloyzH7OUmbnQIdhbFlRB0OkZRO3wxD3iZBuY/5/z
	 PP6juAywNeOSZvGadti0HzOZWPk2SjYjtgoK++MWpj9yCbgLhwe2g3m9FtwxmwZ8EW3Da
	 1/kkmuFjHqCVq8GRer+uLGBJlIOF1SIWu/RBM0sYGBHZeugYjdDa7c8yO6lZH0tPERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tqKtMtYIYIiaULSBugQIxMFYlj5KxK+MLGiYw+JzLVw=;
	b=dZYecnZMAGmqturEBO/zo4sV7peeaNrheBGEhtk6t7vUvS6a76OFd1oY++Rx7zcH/MtQ
	 yDmnV8IMZcLLFFNAdYW7W3zeZkEr734L2HxFIv5LM+u/uac0cStyM8yMoM2Qc2Ukjjgfe
	 JFbsUNFutl8dvM18hDrQZl3eqSZBLcJvJ8rQDa+CxzAw73oyHkym4ZgErAxPpYXvGo+/Y
	 /wNm8ehm5Xp+LcU2XJGGzh3C3Z9fekbhmB6WTsbui8RoqwPglnmjlQKj3uzeiILc3icfX
	 aEAQPMfSrjogClAT8jwrWyKoyyZYlNSFheaFVBxZ2w8F//gEZb2++oe5V1J0wQicM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCK+HXFt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA95606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCK+HXFt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B301F00A06;
	Wed,  9 Dec 2026 14:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826663;
	bh=tqKtMtYIYIiaULSBugQIxMFYlj5KxK+MLGiYw+JzLVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MCK+HXFtZJwYwK5Adz4w2/m0QiWjcBBfqdSo4omhPOH/IzSL76k80odzMbIYcQiFd
	 1pBgH1TTQf314Ptbe2LSQewD++vsqz5pl1xWHVKmQEjNBptecWGhvYavXrngd4x/dn
	 4smIn2T2cIikD7c9KLWbVa+uWWrQWz9bExdKupPwnyr5d2gANl5RRzIE3X2/LZy476
	 L+fXPUvuzGTJDcX1e8Z5VNLj8ZM5Ny9ycosGhanrHUFV1SaECAF+YOws7wBQxmVx3/
	 eAdBnp4PKXq2uf0lZzpUja876P3Qq2y+hPTlknek8bMz0zvtCPn5o0/jvVdwPXqxp8
	 IWss5/mnzYceA==
Message-ID: <sashiko-outbox-258917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] arm64: dts: rockchip: rk3328: Add Meibeike
 BeikeYun P1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209142015.722249-4-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
 <20261209142015.722249-4-jerrysteve1101@gmail.com>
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
Date: Wed, 09 Dec 2026 14:31:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: redundant snps,aal and snps,pbl on
  rk3328 gmac2io
--

commit 21749d0fd4dddec2fd55ca6b449f5279e2265543
Author: Jun Yan <jerrysteve1101@gmail.com>

arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

This commit adds the devicetree for the Meibeike BeikeYun P1 RK3328-based
set-top box and adds it to the Rockchip devicetree Makefile.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts b/arch/a=
rm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
> new file mode 100644
> index 0000000000000..e047be8ee8afa
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

[ ... ]

> +&gmac2io {
> +	assigned-clocks =3D <&cru SCLK_MAC2IO>, <&cru SCLK_MAC2IO_EXT>;
> +	assigned-clock-parents =3D <&gmac_clkin>, <&gmac_clkin>;
> +	clock_in_out =3D "input";
> +	phy-handle =3D <&rtl8211f>;
> +	phy-supply =3D <&vccio_3v3>;
> +	/* TX and RX delays are applied by the MAC, see tx_delay/rx_delay. */
> +	phy-mode =3D "rgmii";
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&rgmiim1_pins>;
> +	snps,aal;
> +	snps,pbl =3D <0x4>;

[Severity: Medium]
Should snps,aal and snps,pbl be dropped from &gmac2io?

arch/arm64/boot/dts/rockchip/rk3328.dtsi already sets snps,txpbl =3D <0x4> =
on
gmac2io, which takes precedence over snps,pbl for TX in
dwmac1000_dma_init_channel().  Setting snps,pbl =3D <0x4> here leaves TX PBL
unchanged and only halves RX PBL from the default of 8 (DEFAULT_DMA_PBL) to
4, while snps,aal enables DMA_BUS_MODE_AAL with a known Ethernet DMA
performance penalty on RK3328.

Commit 3ca11da6e8a7 ("arm64: dts: rockchip: Delete redundant RK3328 GMAC
stability fixes") removed these redundant properties from existing RK3328
board devicetrees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142015.7222=
49-1-jerrysteve1101@gmail.com?part=3D3
