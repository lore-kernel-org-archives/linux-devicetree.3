Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920846;
	b=lbR2aunnePDQBdF+KaPj47dj4sxNnLTfknMWym6gDJKy7Way8+PV2ogfl+nsicoidAxk
	 cZaP6Lkszg98eWzhAq4SasYaeT15uU4/RqEx9DQBYaSbuhTX3kINZLf32Z26J6ACcV10o
	 nMhPgEhMqjf3Mc1MhYKekT2hZvNMABq2TNIWFZWoPEH8p/D4cGTXAfryiXbunWbM9R2jN
	 m5g6IBLD72cEAAt0NE1jY40fWuTo9NsRlVZZ7up07Qlwn3GjKCWZwVK52gQirOHb+Bc5j
	 1iJMMgOsNR9wKRtSg6bQlsiJGacUYkkMYqPlxyheWIUGknxIpVKGoPXqWVQ8w7CfW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FosP0tkSd+J1UguibOG5V9vXDSaHtOgwbd+NQ8Lzw+Q=;
	b=m1mC9jyrSr9BDTm7n2jvQfG4xUHXueM4zLgu9vqdOPVY7S1hyrSNez/U9dvr5yWBkXNY
	 wE4p5ndTH/udcc/rlNzHornI16SM+Sfu2SrIGjSOK25fvxl0WFywbVkIMGvtwZOKJAQ2z
	 FRb2MdOQ2LO4a+8U6D6sQ2oboOY/uDZU5gL2Jw4fhCnwAZqUkCqIBwfoLEFPdGKyMEPrf
	 PYmdLWJv3HkOmi2CdpjWPOm/DYfqR4bZSaqdT7csZmVlbr6B27xQAq7R5KBUz9qPdR140
	 +ygPhZDsTx1BsfI+YtGM0e7ETTYE7/TG227zYAustOOqV7GOgmD4BJrO2boiaTLJiCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T04rOyr+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B77606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T04rOyr+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87521F00936;
	Thu, 10 Dec 2026 16:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920846;
	bh=FosP0tkSd+J1UguibOG5V9vXDSaHtOgwbd+NQ8Lzw+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T04rOyr+i/I8QRiv8a7NtKdZ9LaNH1sm2hH0LjBy/wH4Zpia2W+aga0x36+7r/Gx1
	 ABpOI51kvCwFtwUboHV49tTd4gVFib3IUd+pGrhau9rhwvrItzorrwrxVTvj3/BSHj
	 yWN86MCspLqhaqEK+oH1F6iIGIOD7KOxTR3X5Pi+gfjvpx3Kh161vFFe4j+yqtfSMC
	 yv2c0ZUaN+GV61UrcxsoQEtwOUWvhbue3y8Pefczg7fGxLSVCzrkzYZumqqJp9aoC6
	 sbxkd04m9QEBREJcq8qACy+6TcP/HUwTe9HHfKDGPnvdGX2cFs2Lu4aP2xUfMyzs5J
	 xIjNyrsHPaPkw==
Message-ID: <sashiko-outbox-261626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/21] phy: cadence-torrent: use link lane count and
 mlane for DP config
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-9-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-9-2ccdd4be45dd@bootlin.com>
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
Date: Thu, 10 Dec 2026 16:40:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: cadence-torrent: unlocked num_lanes read in
  cdns_torrent_phy_probe()
--

commit 65157df11dfad0b222469fa6a4bd77da08644b89
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: use link lane count and mlane for DP config

This commit splits the Torrent link lane count into max_lanes and a
runtime-updated num_lanes, validates DP lane configuration against
max_lanes, and shifts outgoing per-lane DP register accesses by
link->mlane.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 383d834e70ea0..50f5b8442f5f3 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -1315,58 +1318,53 @@ static void cdns_torrent_dp_set_a0_pll(struct tp_=
data *tp_data,
>  }
> =20
>  /* Configure lane count as required. */
> -static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link,
> -			   struct phy_configure_opts_dp *dp)
> +static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link=
, u32 num_lanes)

[ ... ]

> +	/* update the number of used lanes */
> +	link->num_lanes =3D num_lanes;

[Severity: Low]
Can updating link->num_lanes here race with the dev_dbg() loop at the end
of cdns_torrent_phy_probe()?

Because cdns_torrent_phy_probe() prints tp_data->links[i].num_lanes after
devm_of_phy_provider_register() has already published the PHY provider,
the unlocked read can overlap with a consumer calling phy_configure():

drivers/phy/cadence/phy-cadence-torrent.c:cdns_torrent_phy_probe() {
	...
	phy_provider =3D devm_of_phy_provider_register(dev, of_phy_simple_xlate);
	...
	for (i =3D 0; i < tp_data->nb_links; i++)
		dev_dbg(dev, "%s (%d lanes)",
			cdns_torrent_get_phy_type(tp_data->links[i].phy_type),
			tp_data->links[i].num_lanes);
}

CPU0                                 CPU1
cdns_torrent_phy_probe()
  devm_of_phy_provider_register()
                                     cdns_mhdp_probe()
                                       ...
                                         cdns_mhdp_link_training_init()
                                           phy_configure()
                                             mutex_lock(&phy->mutex)
                                             tp_dp_set_lanes()
                                               link->num_lanes =3D num_lanes
  dev_dbg(..., links[i].num_lanes)
    <-- data race

With fw_devlink=3Doff or fw_devlink=3Dpermissive, a DP consumer such as
cdns-mhdp8546 can probe and trigger link training before probe returns.
This causes a KCSAN data race when dynamic debug is enabled and can log
the reconfigured lane count instead of the probe-time count.

Printing tp_data->links[i].max_lanes or moving the dev_dbg() loop before
devm_of_phy_provider_register() would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D9
