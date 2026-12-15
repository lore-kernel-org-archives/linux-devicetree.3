Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377934;
	b=RHdBKVoQ22IIwRfqFfjHCTemsovLA5sOPQ384vH9HaRSsvSWeT1NIniwfB0urNBNrTuT
	 nJ2rB36NWfolg8ZuYh9tI33jQnuVt/Yhie4oL0i9+TLfQWg0TZHFzBIn5DWRDATL0saS3
	 hnUTqTbhhl8OkztZAUwFkAQkKqbyMnubaC5/3mFnJuZ5usEjTbdrahOhNdOxjHloA8G+2
	 d7VQOpHqyg1b17eE3eqUeh3CYwMZTDm2oHz2340h2nl7AJ3V7XSoat0cgCXlZ+dbYIoTF
	 n5M5DOIHGICntpKOXZ1OGdHp5d7ao5dkq8jj/dxG5QX/Wds3DeCogxmOW1p467AvHzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dJpwUPwbZtfx1CIb1nWuHUb+M6/2RFS7Sbau89Wb7Fc=;
	b=03LNnCNjbFqxaRFEebFpnMP9hGPMIFDSLeWDuP65bDUqcDI33svQAPIcEgzUybnWjP0m
	 QuYi55DXhjwDmnvF4y5mY1Cm1ODiGAuXRU4EM0zgoweCIRIaVY4A6cQFDbG4eC1b7dsyA
	 ESTgDZ+kdcnpPzjkRfjKGdtpkcD7PytgWg/aaEom0G6YqBtb47uNA9mvn7zTjmir4Sdzd
	 TaE4Zz4X+felA5eRzaxt5vfqgUQUzLsT6ByNeql5beSXumgndx6DkOMTJ0g4fIArbjmTI
	 lWnwWgYNM1jNigMsQF4bb/gYqFnujjR0VX1eSpRs/qz0lsXb2ig/bz0evfe5nsREabg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDI3ydaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE81606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDI3ydaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124A81F01564;
	Tue, 15 Dec 2026 23:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377934;
	bh=dJpwUPwbZtfx1CIb1nWuHUb+M6/2RFS7Sbau89Wb7Fc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDI3ydaLJTNYZm+e4rdDoTbC1JMRl1ao+IFU6x3E7NaQF4hOLs9Cwf/r+iDMypKsd
	 cpkr6q7yMeFmYzXCRuXTb913rx3Fve1eAH5EF1uh+zo9y6KcYLOsL9pxNi6eqkdjbS
	 9BgaH/Wi1nXBwaXgRbL8nPo6MjOOEypT2rDrhVFn1LT7c8yI1MtdxfHNThaebxfb4C
	 wwgwEAGF8ScBVYvU3Khuq50GO0ftwDS3Vi7TFWlv/65uyUL35wZnWYDrmyqSU6NRQH
	 GWvQxk1zJ7+sRuFf70TuYLmdYLtT9K/BSUH8tiErTwHQwMPWxeuaRlkfOGqSZ356Rj
	 fhnMSlGLTV34A==
Message-ID: <sashiko-outbox-271617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 09/15] net: ethernet: oa_tc6: Support for
 vendor specific MMS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Selvamani Rajagopal" <Selvamani.Rajagopal@onsemi.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-s2500-mac-phy-support-v14-9-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
 <20261214-s2500-mac-phy-support-v14-9-75475944266b@onsemi.com>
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
Date: Tue, 15 Dec 2026 23:38:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] oa_tc6: unmasked 32-bit vendor MMS read in
  oa_tc6_mdiobus_read_c45()
--

commit 8167baf251253c1f0c5179254c265bb2ee047914
Author: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

net: ethernet: oa_tc6: Support for vendor specific MMS

This commit adds a vend1_mms field to struct oa_tc6_quirks and maps
Clause 45 MDIO_MMD_VEND1 accesses to the configured vendor-specific MMS
(10 to 15).

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethe=
rnet/oa_tc6/oa_tc6_main.c
> index 6a02e264ec838..7ff6233a4bdcf 100644
> --- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> @@ -605,7 +605,7 @@ static int oa_tc6_mdiobus_write(struct mii_bus *bus, =
int addr, int regnum,
>  				     val);
>  }
> =20
> -static int oa_tc6_get_phy_c45_mms(int devnum)
> +static int oa_tc6_get_phy_c45_mms(struct oa_tc6 *tc6, int devnum)
>  {
>  	switch (devnum) {
>  	case MDIO_MMD_PCS:
> @@ -618,6 +618,8 @@ static int oa_tc6_get_phy_c45_mms(int devnum)
>  		return OA_TC6_PHY_C45_AUTO_NEG_MMS5;
>  	case MDIO_MMD_POWER_UNIT:
>  		return OA_TC6_PHY_C45_POWER_UNIT_MMS6;
> +	case MDIO_MMD_VEND1:
> +		return tc6->quirks.vend1_mms;
>  	default:
>  		return -EOPNOTSUPP;
>  	}
> @@ -631,7 +633,7 @@ int oa_tc6_mdiobus_read_c45(struct mii_bus *bus, int =
addr, int devnum,
>  	int mms;
>  	int ret;
> =20
> -	mms =3D oa_tc6_get_phy_c45_mms(devnum);
> +	mms =3D oa_tc6_get_phy_c45_mms(tc6, devnum);
>  	if (mms < 0)
>  		return mms;

[Severity: Medium]
Should oa_tc6_mdiobus_read_c45() mask regval to 16 bits now that
MDIO_MMD_VEND1 exposes vendor-specific MMS registers?

Vendor MMS maps (10 through 15) can contain 32-bit registers, while
oa_tc6_mdiobus_read_c45() returns the u32 regval directly as a signed int:

drivers/net/ethernet/oa_tc6/oa_tc6_main.c:oa_tc6_mdiobus_read_c45() {
	...
	ret =3D oa_tc6_read_register_mms(tc6, mms, regnum, &regval);
	if (ret)
		return ret;

	return regval;
}

If bit 31 is set in a vendor register, oa_tc6_mdiobus_read_c45() returns a
negative value, causing __mdiobus_c45_read() to record an MDIO error and
phy_mii_ioctl() to propagate that arbitrary negative value out of the
SIOCGMIIREG ioctl.

Non-zero bits 30..16 also break the 16-bit Clause 45 read_c45 return
contract for phy_read_mmd() callers.  Masking the return value to 16 bits
(e.g., (u16)regval) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-s2500-mac-=
phy-support-v14-0-75475944266b@onsemi.com?part=3D9
