Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938590;
	b=hrudx00e/x1ndPYIteaCAo8DQyPJjhTXn/uqAtOFB5FC8utfSf/DdrbeG2DpUm+N9ZeS
	 ND8u3coEMWIFpFxUNKjvJ/7E0dzGmvqBPvbjqKbU3x+lF93uV/WnhixyrX5JshydOHLsX
	 JIhSkrkTfhY+Ka6lYjRuU/QMtEEzSH2x6PS0F3kdwMu95kZrb7lwzSJV4p3fuA2jKjIG1
	 Cxv0kwS6FXQmaif4N7No7nh2o4kpnmjBQSqG4rmcImF9E+srUf14wNeu0iG9GwDbWtVk8
	 dmWpMv4QIjnZ71I14ZNaYO2sQI2gjl6kjzAnXdXoYiblQ0yo0q+bu937NdkGwDezhXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SAMqkH9+/RK4ljgOAdp46clUIXPwqQNU9+5cayYTGYM=;
	b=IUEBJi43gruHPcEfewthiF95f6B2OfcQrtZNvs8S7FHG/8NZ86wAvx0+IWBlicraW1aE
	 +Nu1ybX73WVnFb6rwHr9DsZaFwPK0Hlc83i4dv2C81678opNqfb2UycacttfcSe5ipwYi
	 JSCCPXClHDgR4+vxy5e+lfVcGtC3SypDIdeOv6tWKNhcaYAJ9tShqABtpo56PeMCk2FTM
	 KCbhKf7JLb5OOXGXtoHveR1EiXYJjsUOnB/GGyOhAwxfXQ5yCyDp1ABtgY51Mp0g3BGry
	 DwaBv1ebck+bgUH9CdJgDwXtivAZ3PH5zjfG/tiNsjkyV+3D0X7MHjswjov1cSh1ttg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MFC6S8c/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27D1606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFC6S8c/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A8A1F00A04;
	Thu, 10 Dec 2026 21:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938590;
	bh=SAMqkH9+/RK4ljgOAdp46clUIXPwqQNU9+5cayYTGYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MFC6S8c/+Hq8cjtp/JcL/vxN9PjkENuBXWwa9iEMfmafRjjzNNxsE5o8mDItAih5i
	 TR73odad8JB9y2uebGP1EhjWrrTaBAO/2gYbT5Sx+eHDB1naysQVjHHMyRq84g/8P1
	 TQpIVTnskvOFbo9HM8a8vRC/yxNx/SNR12qVBEd1gwiN/lPhwqTSRPnk3WCZp3+iUV
	 9qCLueaoPbG6QW5LbGEndtBjLPmSNpCZbhnuHr71pukJajoKKAORQv5Epm6BpbFQir
	 PjRnTu6rr3NnfILo7CjgsNRACC7ryYI+WkF7oRD2/uGfQ/3axGm6i40pO4k1FUhqjd
	 7259Hq+x7H5MA==
Message-ID: <sashiko-outbox-262109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP
 SerDes for 2.5G
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209213540.409737-5-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
 <20261209213540.409737-5-wafgo01@gmail.com>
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
Date: Thu, 10 Dec 2026 21:36:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: dsa: b53: uninit stack vars on read error in
  b53_serdes_53134_config()
--

commit 0f3c2f9934a5484cfb435c7087fbd8f8350291e3
Author: Wadim Mueller <wafgo01@gmail.com>

net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

This commit wires up the b53_serdes PCS for the BCM53134 IMP port in the MD=
IO
driver and adds the BCM53134-specific 2.5G fiber mode configuration and PLL
lock check.

> diff --git a/drivers/net/dsa/b53/b53_serdes.c b/drivers/net/dsa/b53/b53_s=
erdes.c
> index 7460122f6abca..8fd00f90bb7c4 100644
> --- a/drivers/net/dsa/b53/b53_serdes.c
> +++ b/drivers/net/dsa/b53/b53_serdes.c

[ ... ]

> @@ -65,6 +80,64 @@ static u16 b53_serdes_read(struct b53_device *dev, u8 =
lane,
>  	return b53_serdes_read_blk(dev, offset, block);
>  }
> =20
> +/* Force the BCM53134 IMP SerDes to 2.5G fiber mode, sequence from the
> + * vendor driver.
> + */
> +static int b53_serdes_53134_config(struct b53_device *dev, u8 lane,
> +				   phy_interface_t interface)
> +{
> +	unsigned int timeout =3D 10;
> +	u16 ctrl, sts;
> +	u32 reg;
> +
> +	if (interface !=3D PHY_INTERFACE_MODE_2500BASEX)
> +		return -EINVAL;
> +
> +	b53_read32(dev, B53_53134_SGMII_PAGE, B53_53134_DETECT2P5_CTRL, &reg);
> +	reg &=3D ~DETECT2P5_CTRL_VALUE_MASK;
> +	reg |=3D FIELD_PREP(DETECT2P5_CTRL_VALUE_MASK, 1);
> +	b53_write32(dev, B53_53134_SGMII_PAGE, B53_53134_DETECT2P5_CTRL, reg);

[ ... ]

> +	do {
> +		b53_read16(dev, B53_53134_SGMII_PAGE, B53_53134_SGMII_STATUS,
> +			   &sts);
> +		if (sts & SGMII_STATUS_PLL_LOCK)
> +			break;
> +		usleep_range(1000, 2000);
> +	} while (--timeout);
> +
> +	if (!timeout) {
> +		dev_err(dev->dev, "IMP SerDes PLL did not lock\n");
> +		return -ETIMEDOUT;
> +	}
> +
> +	dev_dbg(dev->dev, "IMP SerDes status 0x%04x\n", sts);
> +
> +	return 0;
> +}

[Severity: Medium]
Can reg and sts be used uninitialized here if b53_read32() or b53_read16()
fails?

When b53_mdio_op() returns an error, b53_mdio_read32() and b53_mdio_read16()
return early without writing *val.  Because both return values are ignored,
bits 31:8 of uninitialized stack data in reg are written to
B53_53134_DETECT2P5_CTRL.

In the polling loop, testing sts & SGMII_STATUS_PLL_LOCK reads uninitialized
stack memory and can falsely return 0 (and log sts via dev_dbg()) if bit 11
happens to be set.  Checking and propagating errors from both reads avoids
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209213540.4097=
37-1-wafgo01@gmail.com?part=3D4
