Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806454;
	b=hm6LIGYODeEqaaiphwnzJcf6IRwmr3FEtrFXxNW75grPjigmWdSsajyvHqgJ1OvRoqap
	 9qN9uPa5kCUwjS27BO/hNl3ENBwXoXlAVrxHXlTLky7oUdmewrobC1Let4Kg6ABXJ0y5F
	 1UYd0cGNDE+llwSaFtHHI7ixc0IWAD1UCUuo1tjc1I1/Vtduh7AyxmZO/iBwuu0OEufA3
	 o7rikLmwO2HEi9EGArZIUBCBw4UWyNoSuHFiMzn+sj5jsNYq6uXjFxmY3bZQz58Bx/xGa
	 /seLMb/NNRYsQtQ50UH9f5p20L+8vrQU/AHohWx6qqTP0Qe/wjNjrjHyAuckr/VeviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806454;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=QkghnhgvqKQ6c2/sNPj7cIvG+XrgsWiDdE8QRIPG7hc=;
	b=vQ72CtHnL/de/Ku3aHrWOz6oZHysCp4Nbx0v3LTSnW8swD9ujLx29mPkFELa2+l7fkaS
	 BSgJjVqyI0zx0vI7ijVrhl4h4jqKnS+jZdzWlpsOckoZw9oKro0+IgklGNC7dpKmLffCx
	 pxBaRaMu8lAJpPJN81CTo/YyVYN1HAyzKskglXG5LqbNTRTQTzbU4dCul4gJS9q0dncBU
	 SSm3oe2leyxwNCYprRwGJ8JIsqEAb88whvmUKDLo4D//luPrhJouqqfo/alIcLymuHvik
	 4RJ8+adWO6Y8CPS4Aqjx5cQVH5qfGI/kMP1BeGD4VraUyvh53IX5CTZFOiQy1untsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2AZOfrFl;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2710606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2710606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2AZOfrFl
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EF8D7C08CA3;
	Wed,  9 Dec 2026 08:54:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EFE68601DE;
	Wed,  9 Dec 2026 08:54:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A4AC211ED06B8;
	Wed, 09 Dec 2026 09:54:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796806446; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=QkghnhgvqKQ6c2/sNPj7cIvG+XrgsWiDdE8QRIPG7hc=;
	b=2AZOfrFlpPTcCvSVqePLiyFJ3VM1ixHzTZbO9qEXz4Mjhw4KCAHU8XUp2lB8AAqHrKMoSR
	UtogcLbBL9pn9I/QfxO/YRF+7dJG11jg/58SyRNIVZjvcgZNZs4hg04jI6vCtLIy/eguO/
	3PlFNvYjsKCI5atYlObxxfqd27JenuCha4cY/m1UITmSsDb3XAd58d/7GRH/xdmSLVt39r
	Jbj4H86GhCXrFw0doFg98AFjQL/jNLG17AaV7DDTf8UPns5xDIqHqcbn/LkFNEKKbxJr4B
	7AlPr0mmhu8kYDC9skIqlSiQGjgI+BLY72qy1yEHkU0PCwgUYjbeChH9pkoJSw==
Message-ID: <368be45940b59fbe2dfe97a0611c4715317300a6.camel@bootlin.com>
Subject: Re: [PATCH v6 2/2] mailbox: marvell-mhu: add Marvell MHU driver
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Petazzoni	 <thomas.petazzoni@bootlin.com>,
 Sunil Kovvuri Goutham <sgoutham@marvell.com>, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, 	thomas.richard@bootlin.com, George Cherian
 <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Date: Wed, 09 Dec 2026 09:53:58 +0100
In-Reply-To: <20261207-peach-penguin-of-triumph-0afcbf@quoll>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
	 <20261203161314.150563-2-paul.cercueil@bootlin.com>
	 <20261207-peach-penguin-of-triumph-0afcbf@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Krzysztof,

Le lundi 07 d=C3=A9cembre 2026 =C3=A0 04:47 +0100, Krzysztof Kozlowski a =
=C3=A9crit=C2=A0:
> On Thu, Dec 03, 2026 at 05:13:14PM +0100, Paul Cercueil wrote:
> > v2:
> > =C2=A0- Add Kconfig dependency on PCI
> > =C2=A0- Order includes properly
> > =C2=A0- Remove duplicated macros
> > =C2=A0- Pass a pointer to the "mhu" variable to mrvl_mhu_setup_irq(), i=
nstead
> > =C2=A0=C2=A0 of getting it from drvdata. Then we don't even need to set=
 drvdata.
> > =C2=A0- Use devm functions unconditionally. This fixes an issue where
> > =C2=A0=C2=A0 pci_free_irq_vectors() was called while IRQs were still in=
 place.
> > =C2=A0=C2=A0 It also allows to drop mrvl_mhu_remove().
> > =C2=A0- Use pcim_iomap_region() instead of pcim_request_region() +
> > =C2=A0=C2=A0 pcim_iomap().
> > =C2=A0- Enable IRQ in .startup(), disable it in .shutdown().
> > =C2=A0- ACK the IRQ after calling mbox_chan_received_data()
> > =C2=A0- Fix register used for polling TX done
> > =C2=A0- Clean up macros
> > ---
> > =C2=A0MAINTAINERS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> > =C2=A0drivers/mailbox/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 11 ++
> > =C2=A0drivers/mailbox/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=
=A0 2 +
> > =C2=A0drivers/mailbox/marvell_mhu.c | 237 +++++++++++++++++++++++++++++=
+++++
> > =C2=A04 files changed, 251 insertions(+)
> > =C2=A0create mode 100644 drivers/mailbox/marvell_mhu.c
> >=20
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 8f6f98acc8fc..06c49bef8390 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -15830,6 +15830,7 @@ M:	Sujeet Baranwal <sbaranwal@marvell.com>
> > =C2=A0M:	George Cherian <gcherian@marvell.com>
> > =C2=A0S:	Maintained
> > =C2=A0F:	Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> > +F:	drivers/mailbox/marvell_mhu.c
>=20
> You nominated other people as maintainers, so please get their Acks on
> this that they have capacity/time to maintain the driver.
>=20
> > =C2=A0
> > =C2=A0MARVELL MV643XX ETHERNET DRIVER
> > =C2=A0M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
> > diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> > index ab869769e278..62744399cdb8 100644
> > --- a/drivers/mailbox/Kconfig
> > +++ b/drivers/mailbox/Kconfig
> > @@ -195,6 +195,17 @@ config MAILBOX_TEST
> > =C2=A0	=C2=A0 Test client to help with testing new Controller driver
> > =C2=A0	=C2=A0 implementations.
> > =C2=A0
> > +config MARVELL_MHU
> > +	tristate "Marvell Message Handling Unit"
> > +	depends on (ARM64 || COMPILE_TEST) && 64BIT
>=20
> ARM64 || (COMPILE_TEST && 64BIT)
>=20
> The other way is confusing... but what exactly is needed here from
> 64-bit for compile test?

readq() is only defined on 64-bit.

Cheers,
-Paul
