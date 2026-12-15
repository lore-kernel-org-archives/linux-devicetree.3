Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377935;
	b=Gvd/c0kmBpaMuPdFJdA74zSn03EhbBTjdvN0HnArdBo5/VhRakGJba4nF+GUrE/LjDzs
	 3CIxU8mnh41pOY8SKBz9bk6uI7PVK5Bis0NqWfX3Ot8b1L65sO6CMGo5FE6HoGRM25bfA
	 7eDFtRGAiHpCpQSckVLhqySkMK22rKJjHXIzKCwHyEsUUgL3+Ruz7vsCjpX833WUrGb4W
	 0Imipe6G1++FvF5K0oVxvibTZtq5kMkzSrpCx5/SdV5NhivhqF4zosqPGtLU6h6WM7qrP
	 CCiyq3sqJe5YonA/4Heniv4BcKTidmFmZHIiBnM0CPe/HhdTblHJgUXVxvALvAugMAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CXHf9j2lbGch1L/Ds4+CzpOQ5HrpSO+QwHX2sBW0lx0=;
	b=k2FtzGkwPD0ul7S/gvwK1jDHfKXd8kY9/u6hMV+8pMBD7NamINtOgLVEcCR2voeJkLcr
	 gT7MvwXomgOBbv5VkYrtXkOPZ8/06zxz944KDKVPYJd6ExXVLkhZdJ3x/46fXSWUt5ZMm
	 ohnp/vG8PYNVqCw8QJ2zsLbJOG1tpzQvjYvfTk7cX9KMqBizkoBqHg+0/Kfx2K+0zvUjw
	 V1kEWe4HQq/zf0VxUzYwvKiJ5Yy80ayfoxzvt0BsFbS5yPCOiWhp5puHWVNi0xnmA0avl
	 42Ot7VOVfzzDyuCjoRqHdI/H9CCZaGbFOpwbVVRFsFueYn71kd+CQ6Sb+G+i9PC76HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wjy1luA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E90606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wjy1luA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF3811F01567;
	Tue, 15 Dec 2026 23:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377934;
	bh=CXHf9j2lbGch1L/Ds4+CzpOQ5HrpSO+QwHX2sBW0lx0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wjy1luA6LXCVlpJGfTc3TIFz6/nbpL4CNAJv/o5VPvSkKOoAHomvLqDqvb2h5hjOT
	 iOPAWQWAH/St1t+Sb7BQH1kxvsDGXFhAMjpS/Ba+IfhfmUPWo+D+aXmJgNMZgs+IP3
	 UuBmIte4qwpHXuQftwjSSbnEvJiOjv32/3vk0URZ2G61ofCBgAfZ9uH3nHI/JeF7TB
	 cmKPYhBSxl9yKhidFa6hI57QOz9a7mDimXdxcu7kOlxcN3+fpXewfJKljH443RBZpt
	 K4AfxDc/BKRBKzj2Q+eMeaPq9/VMNpEe0caIRRh8DKDAUjvVxacyFK/khq4KaAi2da
	 XNhJ9yW8wkGFg==
Message-ID: <sashiko-outbox-271621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 13/15] net: phy: ncn26000: Support for
 onsemi's S2500 internal phy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Selvamani Rajagopal" <Selvamani.Rajagopal@onsemi.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-s2500-mac-phy-support-v14-13-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
 <20261214-s2500-mac-phy-support-v14-13-75475944266b@onsemi.com>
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
Date: Tue, 15 Dec 2026 23:38:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: phy: ncn26000: unnecessary config_init wiring and ID check
  for S2500
--

commit 3086dc86090005ea39ca01ca7f4f10a921037c18
Author: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

net: phy: ncn26000: Support for onsemi's S2500 internal phy

This commit adds support for the internal PHY of onsemi's S2500 MAC-PHY
to the ncn26000 driver, enabling SQI reporting, OATC14 cable testing,
loopback, and direct Clause 45 MMD access.

> diff --git a/drivers/net/phy/ncn26000.c b/drivers/net/phy/ncn26000.c
> index 888d74b831256..ec2ebddef5b91 100644
> --- a/drivers/net/phy/ncn26000.c
> +++ b/drivers/net/phy/ncn26000.c

[ ... ]

> @@ -40,13 +41,18 @@
> =20
>  static int ncn26000_config_init(struct phy_device *phydev)
>  {
> +	int ret =3D 0;
> +
>  	/* HW bug workaround: the default value of the PLCA TO_TIMER should be
>  	 * 32, where the current version of NCN26000 reports 24. This will be
>  	 * fixed in future PHY versions. For the time being, we force the
>  	 * correct default here.
>  	 */
> -	return phy_write_mmd(phydev, MDIO_MMD_VEND2, MDIO_OATC14_PLCA_TOTMR,
> -			     TO_TMR_DEFAULT);
> +	if (phy_id_compare_model(phydev->drv->phy_id, PHY_ID_NCN26000))
> +		ret =3D phy_write_mmd(phydev, MDIO_MMD_VEND2,
> +				    MDIO_OATC14_PLCA_TOTMR,
> +				    TO_TMR_DEFAULT);
> +	return ret;
>  }

[ ... ]

> @@ -162,6 +179,26 @@ static int ncn26000_config_intr(struct phy_device *p=
hydev)
>  }
> =20
>  static struct phy_driver ncn26000_driver[] =3D {
> +	{
> +		PHY_ID_MATCH_MODEL(PHY_ID_S2500),
> +		.name                  =3D "S2500",
> +		.features              =3D PHY_BASIC_T1S_P2MP_FEATURES,
> +		.config_init           =3D ncn26000_config_init,

[Severity: Low]
Does the S2500 driver entry need .config_init wired at all?

phy_init_hw() checks phydev->drv->config_init before calling it, so the
callback is optional.  Leaving .config_init unset on the S2500 entry
would avoid the runtime phy_id_compare_model() check and keep
ncn26000_config_init() unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-s2500-mac-=
phy-support-v14-0-75475944266b@onsemi.com?part=3D13
