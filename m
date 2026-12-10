Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917891;
	b=pZ5ryWtoFRqf5jY+agP8TLve/MM6+QOUz+nfUlMlU9GrDaOpKyMcSdeRkR5x4ulP+S0T
	 Fyoosn03Hc6n9fETxjaB7ZqzAEj74nq9xOD1YTOWTcYSKTVkaasFTleT8914DNsbW9lCC
	 6CVxAsbkwS6VEYNFunAAGkS8cu3/lGZ/jZYcMnTVrXv7tBsDV7+qGUhHKuKWEbykqybjU
	 DBghf7rItL24OepvfplMpcrOdvzy4jK6HcXVrXKD1OGHm+cs9kjiRZrYXykTofGdvBtHj
	 IV6QCDymjXqmFo1AYTYPAIG5bC1RJuMNW1e679b6wZH5YlqmHLReIKa9KKmP4b7bcUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917891;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=dLX+9yNCwFxvLg5EgVhNLrdPUslQy08/B2FcMmb78DM=;
	b=lCdcOFO+D4OWbQqY5oRt/MyFDWnca7wXtLkmMMIy0WRF+aa4qwDlhi4Qz+iF2P3WbRTL
	 n4vrIIztjgjMAO8/w4ZO+6fX99gVKU9zWrYSfQ5rYVywDHoa0mBQQGFPMjERpl8S9W1re
	 eeoJkbq6ksNpIYqdWKfHcxC1mz2fPNBpP8GPD7T51d22aw2fTCJH9N3VoWdx+oxPYzpxG
	 Mcqt+/w7t9qJMuO/E07BNM+p87IPm1dK0/ggSmI3fDX8+/+g6b1icoEqJCYzl/g8IjzRN
	 P5UK3iF/rVW5UMUAOe9jZAlcdPg4TunqmGhbfgdEmG1wlYzuWAeg/HBkOFDIOXkzGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UTvYWL83;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052A4606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052A4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UTvYWL83
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7AA734E4194F;
	Thu, 10 Dec 2026 15:51:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3F01E60861;
	Thu, 10 Dec 2026 15:51:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E314911ED1308;
	Thu, 10 Dec 2026 16:51:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796917884; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dLX+9yNCwFxvLg5EgVhNLrdPUslQy08/B2FcMmb78DM=;
	b=UTvYWL83ut6M+0qHxIiVpuQqNqED48mXNnRJrUx7LrSAhjFs+yxaD2rWM3VhxVskX4Xiyf
	iZBG1qJu8dUPsHLcpjpooPj6/Wzd/vjHSh4wUm4+m1Dla/a3DDz/JSO9cDywXC6/KJVMtn
	sUlL5nNkGYh/kOXwvCvtMjvKSQnmCp94LGAfQ9F/qQDmyeSSDEqlsk03ks91ZSYRLcG4j/
	bBEljf7He9uoaZDYzukH8CBuNUJJYBFiOCOvC7A1GIGn7txmc1/2FHCiHqYIvvaseOSqCk
	9yWE1qBmF1Vw3QzFHCbJjuVd6nE0QSGYBD+UUdVUhMjh4ZfMwW2EvNUmPEklbg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 04/21] phy: cadence-torrent: make cdns,num-lanes optional again
Date: Thu, 10 Dec 2026 16:51:20 +0100
Message-ID: <Oqh6ETkOTXio9kf5qDUYcw@bootlin.com>
In-Reply-To: <sashiko-outbox-261493@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261493@kernel.org>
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

On Thursday, December 10, 2026 at 4:44=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: cadence-torrent: default lane count mismatch with
>   phy-j721e-wiz
> --
>=20
> commit 345dc54b5c3b846fd86a89b42471274ef5825065
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: make cdns,num-lanes optional again
>=20
> This commit restores the default of 4 lanes when a Torrent PHY child node
> omits the cdns,num-lanes property, instead of failing probe with -EINVAL.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 1e178aa2ffd76..42d60102c0f8c 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -3033,13 +3034,8 @@ static int cdns_torrent_phy_probe(struct platfor=
m_device *pdev)
> >  			goto put_child;
> >  		}
> > =20
> > -		if (of_property_read_u32(child, "cdns,num-lanes",
> > -					 &cdns_phy->phys[node].num_lanes)) {
> > -			dev_err(dev, "%s: No \"cdns,num-lanes\"-property.\n",
> > -				child->full_name);
> > -			ret =3D -EINVAL;
> > -			goto put_child;
> > -		}
> > +		cdns_phy->phys[node].num_lanes =3D DEFAULT_NUM_LANES;
> > +		of_property_read_u32(child, "cdns,num-lanes", &cdns_phy->phys[node].=
num_lanes);
> > =20
> >  		total_num_lanes +=3D cdns_phy->phys[node].num_lanes;
>=20
> [Severity: Medium]
> Does restoring the 4-lane default here leave a mismatch with
> wiz_get_lane_phy_types() in drivers/phy/ti/phy-j721e-wiz.c?
>=20
> On TI K3 platforms using ti,j721e-serdes-10g or ti,j7200-serdes-10g wrapp=
ed
> by phy-j721e-wiz, wiz_get_lane_phy_types() reads the same cdns,num-lanes
> property on the child serdes subnode but defaults num_lanes to 1:
>=20
> drivers/phy/ti/phy-j721e-wiz.c:wiz_get_lane_phy_types() {
> 	...
> 	for_each_child_of_node_scoped(serdes, subnode) {
> 		u32 reg, num_lanes =3D 1, phy_type =3D PHY_NONE;
> 		...
> 		of_property_read_u32(subnode, "cdns,num-lanes", &num_lanes);
> 		...
> 		for (i =3D reg; i < reg + num_lanes; i++) {
> 			wiz->master_lane_num[i] =3D reg;
> 			wiz->lane_phy_type[i] =3D phy_type;
> 		}
> 	}
> }
>=20
> When a device tree omits cdns,num-lanes on a 4-lane Torrent subnode,
> cdns_torrent_phy_probe() configures all 4 lanes while
> wiz->lane_phy_type[1..3] stay PHY_NONE.  As a result, wiz_mode_select()
> and wiz_phy_reset_deassert() misconfigure lanes 1..3, breaking multi-lane.

I agree that 1 lane (instead of 4 lanes) would be a better default.
However, I cannot break compatibility: before v5.9, the default value
was 4 lanes. If someone has an "old" device tree that is missing
`cdns,num-lanes`, they expect it to default to 4 lanes.

This commit just restore the behavior pre-v5.9

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



