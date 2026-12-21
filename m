Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872836;
	b=0Z0h+KLHfwPOxxI4qN36T0ij9xWfWZDl5/Kxrw+oB3HCIYUyn86vjdvQjqAZsQhnqEel
	 RWs2Do1jOmpd5Tu6zTU3o59AT4x6pPdPvSwNImZ+3+f4R98nPzbC/6aIG8zbO473pHDcz
	 1cLyq9AUZgs49lt1HPvlAic7yq37IniPW8/W0OL9oS/xqwr049S9c6wIOkknxBK71EMNQ
	 uyLRnsNPpj0rdmmHOn77093OxQFOar+wn41+YjxWc9QlwKYiWcIJ/FEMKSHF0e9voHJf0
	 Z3u3SUuD1M9W0XcZHHft+PbT35rPX0tiqAQ2QeBvk8qoQjbC8AvT01/W3pK31jJyRng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872836;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=vWrclpEu6uFlHSOI8Gjgw/Cv3jarEL+2c1rfvxmt0sQ=;
	b=Cyxtyofm+NCHnamo8bkCHEoVSkF7IzeqTDwt3Uqty7UmUw7QvOFnNKikhA2lv8Q/QBjB
	 jMq166zdEYo5+9l87sZhM75rCB1skU+JkeYwblKcOm36MnPW6HduCKURHSqWIVc0ytPOK
	 00RTkrTKNQ+5Go3WH6NHPnQ+uNdxPycb73+/jy/rBBinrpErBsOvIyxKb+bAYjHhCjWy+
	 kfJmwx5fc6QGyv8aPSNlpEkXkfy6aOj6hYTfKnbIbdKsVB97J/5Dq9e3GwRT9acol/P0l
	 wS5jdNZSAE1kOdkf6MndLnYIzbNyPXUi7V1pGBPfJncDxHYDaIXAxz4/Um8me63D1yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vitawgWV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94932606A33D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94932606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vitawgWV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1CCBFC10B74
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:07:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 99FC660360;
	Mon, 21 Dec 2026 17:07:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA0CF103C1A6A;
	Mon, 21 Dec 2026 18:07:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797872829; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vWrclpEu6uFlHSOI8Gjgw/Cv3jarEL+2c1rfvxmt0sQ=;
	b=vitawgWVkypUSO6WVIf970ukjPqwunVoUsoP+UoGYpTj5lf5eX3JR2WXJNVl3CPriaz+ki
	LINXQ0a1eelzazwTOIT/fY+i0ezXvd8uR7IlJeP54lzaSQUrs78bPWIrZzEUr8PxHfvDhN
	Dk/mYmcBxM6Mt4htaALODhkdM+HzXVpPPJe/uY0gQXVCmrgc8B65lJ3+AlXwtPf8+jjqf+
	VhT32jiaxEnfpCGGl7TYpoen4ocDju8PuMNg8czjpzQ1xyr1bX62eLxVyCVumRApsy2gGx
	eWFCXL5fEuc/F/gNtdbsaOy7Rnd2qltikrtCikQCl6TVeS4+gGBUQRD6efXPdg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 20/21] phy: cadence-torrent: support 8 lanes on the sd0801 PHY
Date: Mon, 21 Dec 2026 18:07:05 +0100
Message-ID: <MzdiUXo9QHOrQIcK_qEBlg@bootlin.com>
In-Reply-To: <sashiko-outbox-261917@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-20-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261917@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Thursday, December 10, 2026 at 8:25=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] phy: cadence-torrent: 8-lane MAX_NUM_LANES breaks 4-lane DPTX
>   helpers
> - [Medium] phy: cadence-torrent: u32 addition overflow in
>   tp_set_used_lanes() bypasses bounds
> --
>=20
> commit fa935a159a360657fb617a95d0fc7fb7d2e4d0ef
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: support 8 lanes on the sd0801 PHY
>=20
> This commit raises MAX_NUM_LANES from 4 to 8 in the Cadence Torrent PHY
> driver to enlarge the links and per-lane register base arrays for 8-lane
> sd0801 support.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index eecdc4b49c473..fb5bacdda3afa 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> > @@ -22,7 +22,7 @@
> >  #include <linux/reset.h>
> >
> >  #define DEFAULT_NUM_LANES	4
> > -#define MAX_NUM_LANES		4
> > +#define MAX_NUM_LANES		8
> >  #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
> >
> >  #define POLL_TIMEOUT_US		5000
>=20
> [Severity: Medium]
> Does raising MAX_NUM_LANES to 8 break the DisplayPort helpers when a
> PHY_TYPE_DP link uses lanes 4..7?
>=20
> tp_set_used_lanes() is the only upper-bound check on mlane + num_lanes,
> and tp_add_phy_from_of_subnode() only checks that num_lanes is 1, 2, or
> 4 for PHY_TYPE_DP.
>=20
> If a DisplayPort subnode uses lanes 4..7 on an 8-lane compatible,
> tp_dptx_set_power_state() ignores them (reset_msk =3D 0x0F) and shifts
> the 32-bit PMA_XCVR_POWER_STATE_REQ_LN_MASK by >=3D 32 bits, causing
> shift-out-of-bounds undefined behavior.
>=20
> In tp_dp_set_lanes(), lane reset masks spill into TX electrical-idle
> bits 4..7 of PHY_RESET, pma_tx_elec_idle_mask clobbers common PHY reset
> bit 8 (0x0100), and clearing PHY_PMA_XCVR_POWER_STATE_REQ hits the same
> >=3D 32-bit shift.
>=20
> tp_dp_find_used_lanes() also miscomputes link->num_lanes from those
> overlapping PHY_RESET bits, and tp_dptx_set_pll_en() writes bits 4..7
> of PHY_PMA_XCVR_PLLCLK_EN.  Should tp_add_phy_from_of_subnode() reject
> mlane + num_lanes > 4 for PHY_TYPE_DP, or update the DPTX helpers?

Since there is currently no board using 8 lanes, this patch will be
dropped. This could be change latter in another series.

> [Severity: Medium]
> Can 32-bit unsigned overflow in tp_set_used_lanes() bypass the lane
> bounds check and cause out-of-bounds accesses in reg_base[]?
>=20
> tp_add_phy_from_of_subnode() reads unconstrained u32 values for mlane
> and num_lanes from DT and passes them to tp_set_used_lanes():
>=20
> drivers/phy/cadence/phy-cadence-torrent.c:tp_set_used_lanes() {
> 	...
> 	if (((mlane + num_lanes) > MAX_NUM_LANES) || num_lanes =3D=3D 0)
> 		goto invalid_lanes;
>=20
> 	mask_lanes =3D GENMASK_U8(mlane + num_lanes - 1, mlane);
> 	...
> }
>=20
> With malformed DT values such as mlane =3D 2 and num_lanes =3D 0xFFFFFFFF,
> mlane + num_lanes wraps to 1 (<=3D MAX_NUM_LANES) and GENMASK_U8(0, 2)
> evaluates to 0, passing both the available-lanes and used-lanes checks.
>=20
> tp_add_phy_from_of_subnode() then truncates num_lanes into the u8 field
> link->num_lanes (255), so tp_configure_links() -> tp_write_lanes_reg()
> indexes reg_base[mlane + i] past MAX_NUM_LANES and writes to invalid
> iomem pointers during probe.
>=20
> Checking mlane >=3D MAX_NUM_LANES || num_lanes =3D=3D 0 ||
> num_lanes > MAX_NUM_LANES - mlane prevents the 32-bit wrap-around.

The user really should not put that in the DTS, however since the fix
it quite simple, this will be fix in v4.


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



