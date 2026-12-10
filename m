Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917083;
	b=HmXmgj71YJVMqcT9GRvLuumg5TXbcVZt95NOTcwJ4VBEsNIY8hPYeelrNQEGTyFc/U6G
	 VZJYZp94vD75hwV7m1oG1I+i16O67ogl5DemuEqCX38FQViDtJlTpWSkJMStxtbYf0BgL
	 onWrJsPKcD3PzlpArsvwLSRiniemGjXUL6CSetorFnFSZjZGSp8BDB6URr/1GVuFbMzbr
	 xaJ1RVSZD9glrZEdy5cqENhVz2gFrXxHwo1oPGEXSkhnDCcYGHasEsCEHvEu/ANo6qnr8
	 bPle/krkQggXejb9kfU2XTij7OoLJZk+OyAD7vB3Yy1j5liafsovUoSQ44QUTMK0l/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917083;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=ZPeze2ZypZNPcMGUshlWmqRefR4W0SCQeJDcQkw5BFI=;
	b=wmRR1tq93w2JTKlM82PSpePy7qISb2s6PqclILTxP3rFFW0i3famUThFjQ3RI1qRSf4A
	 qPA9TfZ9+Gvb9kzRd1HsEZ0p5YOreGd4NsMKLNq1WdYgCmSke04mWMgsnB+7jdwbpG2Ec
	 w0lLVmNv9cLuXlpKf9Xbpt1CWI0Ngfx/T0d+fYITlWg7HODwDkiIkSoK+C9np+44tAZpw
	 //JwTr2oaVSizaPB4xpr3engCxgowbUcoWYH3/OxDUssUIjf2Mjzo+9BzjMFrAbOeYEql
	 UK3bCnsSAOePS3xYpVCxYgz1O+iG9WHotVkcBzEGMur9AeSCtBs+/439aLeWZ4NiCCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1UBp1ra0;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714F8606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1UBp1ra0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B3B461A1A19;
	Thu, 10 Dec 2026 15:38:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 797E7604ED;
	Thu, 10 Dec 2026 15:38:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0748E11ED09CB;
	Thu, 10 Dec 2026 16:37:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796917074; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZPeze2ZypZNPcMGUshlWmqRefR4W0SCQeJDcQkw5BFI=;
	b=1UBp1ra0lkzCfYyFrj1cCfxy/35F/priXYSbSM1cpGhRXD1aM7tmABgo4TbeYq3fBLBRWd
	nQFTpj6fZd43ps3GOU14nl1y/JUunEvzRVdwUQlq4/R/ffvJihJG3UDED/09vXeSvui6FC
	cmnIyCUHyekPansMtteG733ESRlV+Jcw9iyfUVtNbcgccEW2NcES430qW7rPf0APDGMego
	UfO+CovP/+WVG/b/kOpToJ5lmEQu34Xf0yD8/lspTVg5U1yLqSbzR1VTYg6ublnd40QHh0
	qdELJM0Fy/9+VMu4Ac20CtPc6Ti9WF3on6XcBnxO3kkS0gZ4pBNgbRpQ6O/ujw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org
Subject:
 Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to prepare for
 rewrite
Date: Thu, 10 Dec 2026 16:37:43 +0100
Message-ID: <0420OYevTHmsT14GFwnEtg@bootlin.com>
In-Reply-To: <a18488183e9999a060568a07a8e87ba178319716.camel@pengutronix.de>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
 <a18488183e9999a060568a07a8e87ba178319716.camel@pengutronix.de>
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

On Thursday, December 10, 2026 at 4:20=E2=80=AFPM, Philipp Zabel wrote:
> On Do, 2026-12-10 at 15:57 +0100, Benjamin Robin wrote:
> > Prepare for the Torrent PHY driver rewrite by shortening and
> > standardizing names and grouping related helpers. In particular, shorten
> > the `cdns_torrent_` prefix to `tp_` (for "Torrent PHY"), rename the
> > PHY state pointer from `cdns_phy` to `tp_data`, and rename the per-link
> > instance pointer from `inst` to `link`.
> >=20
> > Move clock-provider, reset, power management, port configuration and
> > DisplayPort helpers into functional groups to make subsequent changes
> > easier to follow.
> >=20
> > No functional change intended.
> >=20
> > Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> > ---
> >  drivers/phy/cadence/phy-cadence-torrent.c | 1131 ++++++++++++++-------=
=2D-------
> >  1 file changed, 565 insertions(+), 566 deletions(-)
> >=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 42d60102c0f8..6f4a3579b056 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> [...]
> > @@ -344,17 +372,17 @@ enum cdns_torrent_ssc_mode {
> >  			CDNS_TORRENT_KEY(CLK_ANY, CLK_ANY, \
> >  					 (link0), (link1), ANY_SSC)
> > =20
> > -struct cdns_torrent_inst {
> > +struct tp_link {
> >  	struct phy *phy;
> > -	u32 mlane;
> > +	struct reset_control *lnk_rst;
> >  	enum cdns_torrent_phy_type phy_type;
> > +	u32 mlane;
> >  	u32 num_lanes;
> > -	struct reset_control *lnk_rst;
> >  	enum cdns_torrent_ssc_mode ssc_mode;
> >  };
> > =20
>=20
> What is this reordering for? The commit message doesn't say.

The reordering is to prepare for the Torrent PHY driver rewrite, to
stay a bit closer to the final version, and to reduce the diff in the
large commit that rewrites most of the driver.
It also removes at least one hole in the structure: on 64-bit CPUs,
a 4-byte hole would appear after `mlane`.

In the next version, I will try to improve the commit message to
explain that.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



