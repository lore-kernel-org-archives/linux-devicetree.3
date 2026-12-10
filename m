Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923888;
	b=oDZgnoFTtQ7xYMCDguDThrPYfeaou7KSEduFMzJ9fRCk71/h9kH032T+j9sIz8RKtuzL
	 xUgZ9w34TMtyDN1clgNUACu0499Vg5APr7DTfq2k0f+ZsojTUErVUWIeS+GAVhAu2QD1i
	 k4Ar5NSZau+3BrcocRy8zk2w2f8hk9zl4o8NPFWenj8K+iyUl882THA56trDFf/+0Oah2
	 ZnYeP9YCYJOJKWSyQw2E5TdUMHyI9n4InWY6fMYKw+WOh93pdhyzCNOxn3TAkmSXjAUkV
	 G6OuauxS6fotPv9TiQ4EsteiH9gQpiTOWEvTa8/KansQxE8XXEnrF7TNsz3DsPjTsdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923888;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=mnS1dIhhsZtEQYKW+q8QSu4MWe528s4E/lNKKscM91w=;
	b=X6UWOFrTt9MxcK5JH+5tawtrRbyDeJjRjsuVqjSIjMBBWal15NzpAIf3MsVYObTjpCoj
	 T9IROgHbJLkVimwTGvw3VEEUabH5i7ZA9jGUs4osDQbHnFjjAKUPqi+vo+6M0ofyemyUT
	 PZsGwCN1DyX2HP8YHnzaiMtggfI6AzmwlDgeAmB+JKBOww6Y5GdXit9Wgfupp7Ym0dj4B
	 0KicA1ffJ6oP651XinHOhFbMtWhLlhONofoi33A17e0YHr7tr+YGHnrLlUY5bqPG/fkls
	 fpMExw+Wv5Ykr4iBS7Cxiev2lJHSAJOJZfZMGErki+q8GSQ6uuQBCKiVA22C7B7Csmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FoeWpbKQ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCB1606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDCB1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FoeWpbKQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 83A59C026DF;
	Thu, 10 Dec 2026 17:31:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DA5AC60861;
	Thu, 10 Dec 2026 17:31:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A70311ED1318;
	Thu, 10 Dec 2026 18:31:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796923881; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mnS1dIhhsZtEQYKW+q8QSu4MWe528s4E/lNKKscM91w=;
	b=FoeWpbKQSSq+6uXDw+SGQT5UHuXpKQz7rC1SbCcI5ulTvlxHD4roolBQaNqCywFasPbPO+
	ZdzaQ2hCgbWYgBCGf0w2w2J+DZU5XEH1uGaY3B5zwxXoYHTBT4rQgLY5ybEkmnQ7bMqwNx
	lT1gOsYX/2P6CWBP9Lc9RJd//njHyYee+RZilnbh9WNNzuIkQJC+CHVILdaIYcNhPvTzIY
	2I+f4bo8DJyZrIW2PBrWcYXvH1C20Y2UnJYLA8/WHUrshG9D+uibBW11rm4YQzUbJUGEcb
	fJGdWR2uRhBCrYvRPj0spoHybzfFYiO8P8ApjPLjIIwgovDXZ9WFqS4U9n88zQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 11/21] phy: cadence-torrent: rework subnode parsing and lane
 validation
Date: Thu, 10 Dec 2026 18:31:18 +0100
Message-ID: <ih2vbs7IRUaBaE2l87SMVw@bootlin.com>
In-Reply-To: <sashiko-outbox-261713@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-11-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261713@kernel.org>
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

On Thursday, December 10, 2026 at 6:11=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: cadence-torrent: integer overflow in tp_set_used_lanes()
>   lane check
> --
>=20
> commit a24a9b1238e2c1abd7cd1bbefe12fac6023593e8
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: rework subnode parsing and lane validation
>=20
> This commit extracts per-subnode PHY setup into tp_add_phy_from_of_subnod=
e(),
> replaces the total lane count check with available and used lane bitmasks,
> moves max_bit_rate into struct tp_link, and maps the DPTX register resour=
ce
> once when a DP link is present.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index a9cc6fef87c7d..05ebed86c5dbd 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -2544,6 +2540,173 @@ static int cdns_torrent_clk(struct tp_data *tp_=
data)
> >  	return ret;
> >  }
> > =20
> > +static int tp_set_used_lanes(struct tp_data *tp_data, u32 mlane, u32 n=
um_lanes)
> > +{
> > +	u8 mask_available_lanes;
> > +	u8 mask_lanes;
> > +
> > +	if (((mlane + num_lanes) > MAX_NUM_LANES) || num_lanes =3D=3D 0)
> > +		goto invalid_lanes;
> > +
> > +	mask_lanes =3D GENMASK_U8(mlane + num_lanes - 1, mlane);
> > +	mask_available_lanes =3D tp_data->init_data->mask_available_lanes;
> > +
> > +	if ((mask_lanes & mask_available_lanes) !=3D mask_lanes)
> > +		goto invalid_lanes;
> > +
> > +	if (mask_lanes & tp_data->mask_used_lanes)
> > +		goto invalid_lanes;
> > +
> > +	tp_data->mask_used_lanes |=3D mask_lanes;
> > +	return 0;
>=20
> [Severity: Medium]
> Can mlane + num_lanes overflow u32 and bypass the lane validation here?
>=20
> tp_add_phy_from_of_subnode() passes the u32 devicetree properties reg and
> cdns,num-lanes directly to tp_set_used_lanes().  With mlane =3D 2 and
> num_lanes =3D 0xffffffff, mlane + num_lanes wraps to 1, GENMASK_U8(0, 2)
> evaluates to 0, and both bitmask checks pass.
>=20
> The truncated u8 values on struct tp_link (mlane =3D 2, num_lanes =3D 255)
> then cause out-of-bounds indexing into the 4-element lane register arrays
> such as tp_data->reg_tx_lane_cdb[] in tp_phy_init().
>=20
> Checking mlane >=3D MAX_NUM_LANES || num_lanes =3D=3D 0 ||
> num_lanes > MAX_NUM_LANES - mlane avoids the wrap-around.

The user really should not put that in the DTS, however since the fix
it quite simple, this will be fix in v4

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



