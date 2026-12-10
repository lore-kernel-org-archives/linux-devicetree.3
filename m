Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930756;
	b=Xa5mG/TXMDAbUURwHBcy1Y3947w8YLPkOGeSmROQmd9cCVu5udusk3bk8H1mSNAhvmiW
	 RvT/LaDIM75eWC5Zd/NwUTjD10ibk5KLx43ditKyeEKP3m/Gc0yY6dwLW3i3u82xiMxnG
	 wRwGolZcWof+xBhgkwlIHUHt/XjRO6zRDXnV8/rqyCJBPn57YDWhw6MOyMtu/ReYsyZl9
	 VV8L7o7ELBxLcMrhvlcjJqul2j5sIv6kSwgY+0Do2iDsGOn/TVqaOF8S9Haj4s54NSO/N
	 zY6N09qbmQuqXQwLLZyqFfw8la504D48mIeqdAkLaaiJ4Wql2jWTok6VVvufrZ7vDJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AIyRQTXsqbZvXmd/HV0Z/Q6HGZzOQtPPYLYXGXWcT1w=;
	b=YMjG5qNZHQC/ezTD4mjJleT4UEKAhaAvaqbkjnXk5Z9iWG827PKOfsL6WU7O7amvmjqS
	 Dgo93h20UJ/stzazON9aXCtIMr7pCmDjMh2sR8Q6HHDPdvc+DsqolhI1cGmzHj8+Ccdcy
	 7GmASr/cTQWnWOzEb475MVQm4qed/aWwPnGIn7IvGHr/2dpDzSBUNKA1IdBmaN4KyileI
	 FSyoTh8r6Kf/oElEXFHcYdJnYFP/dBrQ/qRcO4l116obLDlWObu57bpH92ArWRC1U+jCE
	 h2pYu3hd1FGnar91odlXoDYCPMdxIz8qXaGfvsOPnorVLcXG4ZSQ581Q2i7X5NzLnWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaZ3ZiaW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D142606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaZ3ZiaW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 984511F0092B;
	Thu, 10 Dec 2026 19:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930756;
	bh=AIyRQTXsqbZvXmd/HV0Z/Q6HGZzOQtPPYLYXGXWcT1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BaZ3ZiaWYthZP5RopCRcYxRA/vBrMikX/WNDxbR0BrgtHgv+7zQRyBkfGg4bYPJGc
	 jC5EpcCmmfWSih0B2u696YbPMeYLzQd7CT0XuSXZl5WMbj/cyPCAorlhnlG5rFAsTF
	 ADsdD4vMuWRbZo6PgPOnmFL7Siq944Dt1QZ6cwuFtfhmURxeBgtqjvfnOF2g8/vnhY
	 Ndvze46Vg/XTKSetGrXKoXe/HTXhnSMsVJfbKE2lslLcZ/Plfdq7/8y/8FCvwlt9zi
	 4yeK7E3rCj/romSOJkQJmy30Ms4DnndFB3RRCoqV5p915auknscagyQLAcvbBgpbIR
	 l9OP7wVc5IA0A==
Message-ID: <sashiko-outbox-261917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 20/21] phy: cadence-torrent: support 8 lanes on the
 sd0801 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-20-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-20-2ccdd4be45dd@bootlin.com>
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
Date: Thu, 10 Dec 2026 19:25:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: cadence-torrent: 8-lane MAX_NUM_LANES breaks 4-lane DPTX
  helpers
- [Medium] phy: cadence-torrent: u32 addition overflow in
  tp_set_used_lanes() bypasses bounds
--

commit fa935a159a360657fb617a95d0fc7fb7d2e4d0ef
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: support 8 lanes on the sd0801 PHY

This commit raises MAX_NUM_LANES from 4 to 8 in the Cadence Torrent PHY
driver to enlarge the links and per-lane register base arrays for 8-lane
sd0801 support.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index eecdc4b49c473..fb5bacdda3afa 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> @@ -22,7 +22,7 @@
>  #include <linux/reset.h>
>
>  #define DEFAULT_NUM_LANES	4
> -#define MAX_NUM_LANES		4
> +#define MAX_NUM_LANES		8
>  #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
>
>  #define POLL_TIMEOUT_US		5000

[Severity: Medium]
Does raising MAX_NUM_LANES to 8 break the DisplayPort helpers when a
PHY_TYPE_DP link uses lanes 4..7?

tp_set_used_lanes() is the only upper-bound check on mlane + num_lanes,
and tp_add_phy_from_of_subnode() only checks that num_lanes is 1, 2, or
4 for PHY_TYPE_DP.

If a DisplayPort subnode uses lanes 4..7 on an 8-lane compatible,
tp_dptx_set_power_state() ignores them (reset_msk =3D 0x0F) and shifts
the 32-bit PMA_XCVR_POWER_STATE_REQ_LN_MASK by >=3D 32 bits, causing
shift-out-of-bounds undefined behavior.

In tp_dp_set_lanes(), lane reset masks spill into TX electrical-idle
bits 4..7 of PHY_RESET, pma_tx_elec_idle_mask clobbers common PHY reset
bit 8 (0x0100), and clearing PHY_PMA_XCVR_POWER_STATE_REQ hits the same
>=3D 32-bit shift.

tp_dp_find_used_lanes() also miscomputes link->num_lanes from those
overlapping PHY_RESET bits, and tp_dptx_set_pll_en() writes bits 4..7
of PHY_PMA_XCVR_PLLCLK_EN.  Should tp_add_phy_from_of_subnode() reject
mlane + num_lanes > 4 for PHY_TYPE_DP, or update the DPTX helpers?

[Severity: Medium]
Can 32-bit unsigned overflow in tp_set_used_lanes() bypass the lane
bounds check and cause out-of-bounds accesses in reg_base[]?

tp_add_phy_from_of_subnode() reads unconstrained u32 values for mlane
and num_lanes from DT and passes them to tp_set_used_lanes():

drivers/phy/cadence/phy-cadence-torrent.c:tp_set_used_lanes() {
	...
	if (((mlane + num_lanes) > MAX_NUM_LANES) || num_lanes =3D=3D 0)
		goto invalid_lanes;

	mask_lanes =3D GENMASK_U8(mlane + num_lanes - 1, mlane);
	...
}

With malformed DT values such as mlane =3D 2 and num_lanes =3D 0xFFFFFFFF,
mlane + num_lanes wraps to 1 (<=3D MAX_NUM_LANES) and GENMASK_U8(0, 2)
evaluates to 0, passing both the available-lanes and used-lanes checks.

tp_add_phy_from_of_subnode() then truncates num_lanes into the u8 field
link->num_lanes (255), so tp_configure_links() -> tp_write_lanes_reg()
indexes reg_base[mlane + i] past MAX_NUM_LANES and writes to invalid
iomem pointers during probe.

Checking mlane >=3D MAX_NUM_LANES || num_lanes =3D=3D 0 ||
num_lanes > MAX_NUM_LANES - mlane prevents the 32-bit wrap-around.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D20
