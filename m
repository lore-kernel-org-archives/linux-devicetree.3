Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545153;
	b=YyYgXFuqUTRjWaNtiezl6kOTV3mepPhTaqd5Bbe0Qwjj+HlXkbWTs1fzsNNGwJyZ7bYP
	 fGQeNGpmDCMR51tRG3d6wYBkrk48kU5ymRONUAkbsk5sP5fHZlwbyb2oA47jc5KHSW9Eo
	 O3LcrwLYTFOBQ3uE/JB83rBD9fMwSS2EaXFYI8wmqLbyMy8GwotE7u8GPCd5CtoEVAMcQ
	 aDLsa+cRcqfO6EnTS3CeFTzRkdbt0SSnT5qoL7WT1MQiLL4Myj760F3aWt1wihz2XuPmp
	 3DMghgmOhSrcypbDS2QboVHb40rtnMM7SiSq+ni56chq0jBqbQmwTzDCo7WeLrCLSiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5udmZs4MEj3a5Aedj7sDYJ/yQvyuD2HdN5TF0jwXzmU=;
	b=Y3PxUU9TD/Z1TBkZGF7nP/Dm4wubpepJ3h5dRCFZZVs6lxpL3UJBLUF64zInHVIg2k/4
	 Y0T4Jaztmnb+228yQOVq9KPcoChR0NZYT6V7DI3Q5AYSpyBI4ZFtRY9xw6E3eCDgSE3YO
	 /nYMuclouJ1efmB34u0j1gtljMsXkhBGRqblHqNvP75M3aS2+Dqb+V+4ov/qkoxO3Utda
	 +pNHW3DDKzYUnvMZM57FApWrSalFu/hrzR9UhGylRgR020jxFB5GH2vyL2LjsU4oqY+iO
	 3qttKVvt5iASotqT1gMKTKYjJKS+kX/Mz1L0PjDqkzI5wqMPjiYsJjfdijp/aPz3DMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvkHWcH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83498606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvkHWcH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1B581F000D9;
	Thu, 17 Dec 2026 22:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545153;
	bh=5udmZs4MEj3a5Aedj7sDYJ/yQvyuD2HdN5TF0jwXzmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OvkHWcH4PeH2wuQUYyMaQ1z5Q2ANKTjniAknmRiGwKZZTjWb79qZxsRTQ70K1LOag
	 Wj2+vefmHQobT5+LTAy8ifXTzIiMQTqZD8Anzd/oCre84y0DHH65q5lN98FugFUqS3
	 QFrlyWZDRZgskkbb3hiScaJtlUZ9mHYs6YRrcX5zW9N3Ud/A9/6PZSWY/PYqWX+yqO
	 gGnc0gOzZTPt738FtuKp0cWIN6hMlYkhSgx1KgtRuhGuo4vaHXVq3lKkJEboKXoIpI
	 nOBtuKdlfhcoO+oR6smB4qs6WbiB+twoeigwFKlEXqqRGfTZnlqW5EWbaWQO4duWFC
	 iYUQbVHGZ8xSQ==
Message-ID: <sashiko-outbox-276311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 4/4] net: dsa: b53: Setup BCM53134 IMP
 SerDes for 2.5G
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216220536.320251-5-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
 <20261216220536.320251-5-wafgo01@gmail.com>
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
Date: Thu, 17 Dec 2026 22:05:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: dsa: b53: ignored b53_write16() errors in
  b53_serdes_write_blk()
- [Medium] net: dsa: b53: incomplete MISC1 speed mask check in
  b53_serdes_53134_config()
- [Medium] net: dsa: b53: b53_serdes_an_restart() unguarded for BCM53134
- [Low] net: dsa: b53: missed final status check in
  b53_serdes_53134_config()
--

commit 87e578d1de617727bf6e061304d4fe94b5bf877b
Author: Wadim Mueller <wafgo01@gmail.com>

net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

This commit wires up the b53_serdes PCS for the BCM53134 IMP port over
MDIO and adds the BCM53134-specific 2.5G fiber configuration and status
reporting sequence.

> diff --git a/drivers/net/dsa/b53/b53_serdes.c b/drivers/net/dsa/b53/b53_s=
erdes.c
> index 7460122f6abca..bf0394cfaeeac 100644
> --- a/drivers/net/dsa/b53/b53_serdes.c
> +++ b/drivers/net/dsa/b53/b53_serdes.c
> @@ -22,19 +23,31 @@ static inline struct b53_pcs *pcs_to_b53_pcs(struct p=
hylink_pcs *pcs)
>  	return container_of(pcs, struct b53_pcs, pcs);
>  }
> =20
> +static u8 b53_serdes_page(struct b53_device *dev)
> +{
> +	/* The BCM53134 IMP SerDes is reached through the port 4 MII page */
> +	if (dev->chip_id =3D=3D BCM53134_DEVICE_ID)
> +		return B53_PORT_MII_PAGE(4);
> +
> +	return B53_SERDES_PAGE;
> +}
> +
>  static void b53_serdes_write_blk(struct b53_device *dev, u8 offset, u16 =
block,
>  				 u16 value)
>  {
> -	b53_write16(dev, B53_SERDES_PAGE, B53_SERDES_BLKADDR, block);
> -	b53_write16(dev, B53_SERDES_PAGE, offset, value);
> +	u8 page =3D b53_serdes_page(dev);
> +
> +	b53_write16(dev, page, B53_SERDES_BLKADDR, block);
> +	b53_write16(dev, page, offset, value);
>  }

[Severity: Medium]
Can ignoring the return values of b53_write16() here write into the wrong
SerDes block or hide configuration failures?

On MDIO-connected switches, b53_mdio_write16() can fail with a bus error
or timeout. If the B53_SERDES_BLKADDR write fails, the second
b53_write16() still runs and writes value to offset in whichever block was
previously selected. In b53_serdes_53134_config(), dropped errors across
the multi-block setup and sequencer restart can also leave the IMP SerDes
misconfigured while returning 0 or a misleading -ETIMEDOUT.

Returning errors from b53_serdes_write_blk() and b53_serdes_write() and
bailing out before the second write when selecting B53_SERDES_BLKADDR
fails would avoid both.

[ ... ]

> @@ -65,6 +80,83 @@ static u16 b53_serdes_read(struct b53_device *dev, u8 =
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
> +	int ret;
> +
> +	if (interface !=3D PHY_INTERFACE_MODE_2500BASEX)
> +		return -EINVAL;
> +
> +	/* do not restart the PLL when it already runs at 2.5G */
> +	ret =3D b53_read16(dev, B53_53134_SGMII_PAGE, B53_53134_SGMII_STATUS,
> +			 &sts);
> +	if (ret)
> +		return ret;
> +	ctrl =3D b53_serdes_read(dev, lane, B53_SERDES_DIGITAL_MISC1,
> +			       SERDES_DIGITAL_BLK);
> +	if ((sts & SGMII_STATUS_PLL_LOCK) && (ctrl & MISC1_FORCE_2P5G))
> +		return 0;

[Severity: Medium]
Can checking only ctrl & MISC1_FORCE_2P5G skip the 2.5G setup when the
SerDes is forced to another speed?

In this Broadcom SerDes block (see MDIO_SERDES_DIGITAL_MISC1_FORCE_SPEED_*
in drivers/net/ethernet/broadcom/bnx2x/bnx2x_reg.h), BIT(4) only enables
forced speed selection while bits [3:0] encode the forced speed, with 0x0
selecting 2.5G. Testing only BIT(4) also passes if a failing MDIO read
returns 0xffff with status 0 from b53_mdio_read16(), leaving the IMP port
unable to pass traffic.

Masking bits [4:0] against MISC1_FORCE_2P5G (and checking
SGMII_STATUS_SPD_2P5G in sts) would verify the SerDes is actually running
at forced 2.5G.

[ ... ]

> +	do {
> +		ret =3D b53_read16(dev, B53_53134_SGMII_PAGE,
> +				 B53_53134_SGMII_STATUS, &sts);
> +		if (ret)
> +			return ret;
> +		if (sts & SGMII_STATUS_PLL_LOCK)
> +			break;
> +		usleep_range(1000, 2000);
> +	} while (--timeout);
> +
> +	if (!timeout) {
> +		dev_err(dev->dev, "IMP SerDes PLL did not lock\n");
> +		return -ETIMEDOUT;
> +	}

[Severity: Low]
Does this loop miss a final status check after the last sleep?

On the final iteration, it sleeps for 1-2 ms, decrements timeout to 0, and
returns -ETIMEDOUT without re-reading B53_53134_SGMII_STATUS, so a PLL
that locks during the last wait still fails PCS configuration. Using
read_poll_timeout() avoids both the false timeout and the extra sleep.

[ ... ]

> @@ -156,7 +272,18 @@ void b53_serdes_link_set(struct b53_device *dev, int=
 port, unsigned int mode,
>  }
>  EXPORT_SYMBOL(b53_serdes_link_set);
> =20
> +static unsigned int b53_serdes_inband_caps(struct phylink_pcs *pcs,
> +					   phy_interface_t interface)
> +{
> +	/* the BCM53134 IMP SerDes is forced to 2.5G, no in-band AN */
> +	if (pcs_to_b53_pcs(pcs)->dev->chip_id =3D=3D BCM53134_DEVICE_ID)
> +		return LINK_INBAND_DISABLE;
> +
> +	return 0;
> +}
> +
>  static const struct phylink_pcs_ops b53_pcs_ops =3D {
> +	.pcs_inband_caps =3D b53_serdes_inband_caps,
>  	.pcs_get_state =3D b53_serdes_get_state,
>  	.pcs_config =3D b53_serdes_config,
>  	.pcs_an_restart =3D b53_serdes_an_restart,

[Severity: Medium]
Should b53_serdes_an_restart() return early on BCM53134_DEVICE_ID?

Even though b53_serdes_inband_caps() returns LINK_INBAND_DISABLE, when the
IMP port uses managed =3D "in-band-status" with 2500base-x, phylink_start()
-> phylink_major_config() still calls phylink_pcs_an_restart() because it
checks act_link_an_mode rather than pcs_neg_mode:

drivers/net/phy/phylink.c:phylink_pcs_an_restart() {
	if (pl->pcs && linkmode_test_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
					 pl->link_config.advertising) &&
	    phy_interface_mode_is_8023z(pl->link_config.interface) &&
	    phylink_autoneg_inband(pl->act_link_an_mode))
		pl->pcs->ops->pcs_an_restart(pl->pcs);
}

That causes b53_serdes_an_restart() to set BMCR_ANRESTART in
SERDES_MII_BLK MII_BMCR on the forced 2.5G SerDes, which can disturb an
already-locked link if b53_serdes_53134_config() took its early return.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216220536.3202=
51-1-wafgo01@gmail.com?part=3D4
