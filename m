Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921365;
	b=Hkl6B4kNlQD1pUEwB43gLUe/1Z0SulwGPyaqNFMGowqI4YgXXZjhmdTOlw1kSkpncRyR
	 M0XHkLWdyi41bIL535rvq8g2jcg9cBIC2uJknotaXIHLK8amWFJiU2YlcTSsG/dTeT15n
	 x4h7bWDFokWlTXQkMnIMHSjJR1uYXJs1R9/TgZlh7x0sM5SteE/caScZgdmEPGNilt3Xp
	 L1CTZayE58Xsr7wnV/VDzMXeZw41Sxr+Zpc7JnCSgAcWvqkCB2y38sWnISRQlGvtMU5kA
	 MOV315u9z5I9Pnq8EHc8NKlS8POsgAaQS/GO6/h05xHRD+vDUe5TFHfo5xd5uLfO70Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921365;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=l0ij4RIXpVvqF14Ia9LAPwe/CzeqXZK/G21oT0ZibyU=;
	b=0tNc05rem01C4BFYdDlDN0Dpsd8+daxn2mAVV0WwRhM1AinpL6iwtj/q4SlccMfJ8gVx
	 aAlH/h3oNFfUwMg+bas69cj2SB/RjgNWjDyarQBfl812UIg57IjGf99TqalyanS5xMg5j
	 gsICp7B7rxu6/KGeWe2PmaStobgRiwhmUIn98Kfpslm+r6h4s4evlOmbIlSNmi2q2/idP
	 XCiaZo1wCXpKIGh/7LHZs1YGxb5AtyZC8et3+XoqfIA/RAfuHg2d2nAX6sNHBtwrFXyz4
	 jiEdplQHQy+2YbSnEwUnwKyhSqDzZnxoSbSgw7oXIFeB6SEzW2tsJGouUSpgcRWnrTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YkwpFwo8;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F41B606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F41B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YkwpFwo8
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AA7691A19FA;
	Thu, 10 Dec 2026 16:49:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7E72A60861;
	Thu, 10 Dec 2026 16:49:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B795611ED12B8;
	Thu, 10 Dec 2026 17:49:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921358; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=l0ij4RIXpVvqF14Ia9LAPwe/CzeqXZK/G21oT0ZibyU=;
	b=YkwpFwo82Od33a/TtavYqH53oHHxad0kgIO5OsbQuw+jHxWze+XvRXuRSdkEd2sMxcozq6
	CkQaRuvHQ6WgciSRfXGgcMAf9P4BTe5wvEgNBx1XD1Vc4qV/K6K5qShZqC606b+fUFOG6J
	fFGupW6AOxcpzB5S792c44rzHhNVsS88JeDLvmmwAn5z5XF8qJg2K+L1Qk/Mkz9EerFup8
	nK1BwtvIsjLbjmN1FKm0j8WEgAb5k7aV6LK+/N+Gr6WyxAdO+vCvjLpbLwyV63XZAyR66I
	CLV6nbAZPSU3Qc3/RRjgCvkvGxLEVzvQarCri1Kz7M1N6mpdnxeTDI6ftV/wuA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 09/21] phy: cadence-torrent: use link lane count and mlane for
 DP config
Date: Thu, 10 Dec 2026 17:49:14 +0100
Message-ID: <dkdgHliiQ6uHCFdD_hp-4w@bootlin.com>
In-Reply-To: <sashiko-outbox-261626@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-9-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261626@kernel.org>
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

On Thursday, December 10, 2026 at 5:40=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: cadence-torrent: unlocked num_lanes read in
>   cdns_torrent_phy_probe()
> --
>=20
> commit 65157df11dfad0b222469fa6a4bd77da08644b89
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: use link lane count and mlane for DP config
>=20
> This commit splits the Torrent link lane count into max_lanes and a
> runtime-updated num_lanes, validates DP lane configuration against
> max_lanes, and shifts outgoing per-lane DP register accesses by
> link->mlane.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 383d834e70ea0..50f5b8442f5f3 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -1315,58 +1318,53 @@ static void cdns_torrent_dp_set_a0_pll(struct t=
p_data *tp_data,
> >  }
> > =20
> >  /* Configure lane count as required. */
> > -static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *li=
nk,
> > -			   struct phy_configure_opts_dp *dp)
> > +static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *li=
nk, u32 num_lanes)
>=20
> [ ... ]
>=20
> > +	/* update the number of used lanes */
> > +	link->num_lanes =3D num_lanes;
>=20
> [Severity: Low]
> Can updating link->num_lanes here race with the dev_dbg() loop at the end
> of cdns_torrent_phy_probe()?
>=20
> Because cdns_torrent_phy_probe() prints tp_data->links[i].num_lanes after
> devm_of_phy_provider_register() has already published the PHY provider,
> the unlocked read can overlap with a consumer calling phy_configure():
>=20
> drivers/phy/cadence/phy-cadence-torrent.c:cdns_torrent_phy_probe() {
> 	...
> 	phy_provider =3D devm_of_phy_provider_register(dev, of_phy_simple_xlate);
> 	...
> 	for (i =3D 0; i < tp_data->nb_links; i++)
> 		dev_dbg(dev, "%s (%d lanes)",
> 			cdns_torrent_get_phy_type(tp_data->links[i].phy_type),
> 			tp_data->links[i].num_lanes);
> }
>=20
> CPU0                                 CPU1
> cdns_torrent_phy_probe()
>   devm_of_phy_provider_register()
>                                      cdns_mhdp_probe()
>                                        ...
>                                          cdns_mhdp_link_training_init()
>                                            phy_configure()
>                                              mutex_lock(&phy->mutex)
>                                              tp_dp_set_lanes()
>                                                link->num_lanes =3D num_la=
nes
>   dev_dbg(..., links[i].num_lanes)
>     <-- data race
>=20
> With fw_devlink=3Doff or fw_devlink=3Dpermissive, a DP consumer such as
> cdns-mhdp8546 can probe and trigger link training before probe returns.
> This causes a KCSAN data race when dynamic debug is enabled and can log
> the reconfigured lane count instead of the probe-time count.
>=20
> Printing tp_data->links[i].max_lanes or moving the dev_dbg() loop before
> devm_of_phy_provider_register() would avoid the race.

This is very theoretical, and it is only a debug message. However, since
the fix is very simple and does not impact anything, I will call
devm_of_phy_provider_register after the dev_dbg() loop.


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



