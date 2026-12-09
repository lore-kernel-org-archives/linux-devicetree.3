Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816953;
	b=NXBL4/+VBwEZC2xoX5miSSMDf28C980MXB2WA8OIuNX8aUptDb/3uXxtyAp9/AwISs1R
	 Ro9JW6KO4ionSpUXda+lNKvQ3dKgGD4vTjjY/Gkc2NdecqizN4dqg/Q+Hvs8tNscrjJqx
	 r2DPW/Srb8pJO9qr6evPwDkIx/B5wEMxFQhMF8KJ5W/Ker/3IHoO9KSWqeWZAyZ/paC+D
	 MmXKHaWO55Rd9LWUrd61Qn9PH9/wbQ/Ez3EsdWeXbauN7UonU8rO28K3mYiSf06MqHOm3
	 9B38mqdLILq8oiOpVc1pCn4u0xmXBlAYCgXTKGDxMSTbVX9h5/+ugpfeqiBoQN8OMbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816953;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=Bj2jpyg+RBBo8qzPG3yvuQVfHtbw5G4Jqn7q8jY8FoM=;
	b=B5iye13FvhJmlBmvULr9YT9vHYQ58iKzQnfH2Nf31vMfw47Y8j5v9DhNK/DLtJkniFit
	 dRqmP0/z85h9NW91+ImGduPT3fk5o8v6/szaRphzS3jxJINhEBZHXl2TIzHGZL3uYmRIz
	 E/ldqlAQTXHirgQ0A0OKfSRRDqeu0BenWCK4fdVUln5ikxVcrXAKpLgqyyTjcDdpKUZ5Z
	 vdUYDRAPqUf5nNoEfoc7yDadc+VCpGUvTJpWJFyQsoiBYPblTsY3Zk0e6LClCOfPB0Z1m
	 lq8DSdM9xAFohSxfe86cTT3YYt+7kBUkVMZsWv1gkWrHWZN70Ckt75CAE+ks5ELlYMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JoalfXji;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6938E606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6938E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JoalfXji
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B10631A19D1;
	Wed,  9 Dec 2026 11:49:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 85976601DE;
	Wed,  9 Dec 2026 11:49:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AB20911ED0027;
	Wed, 09 Dec 2026 12:49:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796816945; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Bj2jpyg+RBBo8qzPG3yvuQVfHtbw5G4Jqn7q8jY8FoM=;
	b=JoalfXjiwqQUfsrmTYynNeNwz0JT0g1xR4QMAORLw1zMF/IqYetCu1w1Nv+Y4gjfIQs0dO
	Zg/4qFZyVNk1n+6Ah66nLLw1ipZmrgU/T6/Yl3BKDu3RdfFmOSiZJBdOXz7UIGQ2+HNwdS
	bSzaPTIxw2DoReJ94JkLeFCxFjipea3g17ZPXja8jQ9qH+PdSDf9czbv8fceQV56o7t/9L
	xbTkJ2haGCp7jwxXfXKEVCX3BF114J6j8laDo7f5xgqZsmZD7JfBzY5C9u0jmVXoUOtfpS
	uIuupfjJhjwH1JjfL4POugW0atBLuZBilOs3qj0S7Id8mMT/j4LI1Zx/hscD+g==
Message-ID: <9174f8ce8cdc222b0c6a665cffedaae7a8e56886.camel@bootlin.com>
Subject: Re: [PATCH v6 1/2] dt-bindings: mailbox: add Marvell MHU
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Petazzoni	 <thomas.petazzoni@bootlin.com>,
 Sunil Kovvuri Goutham <sgoutham@marvell.com>, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, 	thomas.richard@bootlin.com, George Cherian
 <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Date: Wed, 09 Dec 2026 12:48:58 +0100
In-Reply-To: <20261207-flawless-maize-koala-ed92b7@quoll>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
	 <20261207-flawless-maize-koala-ed92b7@quoll>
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

Le lundi 07 d=C3=A9cembre 2026 =C3=A0 04:48 +0100, Krzysztof Kozlowski a =
=C3=A9crit=C2=A0:
> On Thu, Dec 03, 2026 at 05:13:13PM +0100, Paul Cercueil wrote:
> > From: George Cherian <gcherian@marvell.com>
> >=20
> > Marvell Message Handling Unit is a mailbox controller present in
> > Marvell OcteonTx and OcteonTX2 SoC family.
> >=20
> > Signed-off-by: George Cherian <gcherian@marvell.com>
> > Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> > Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> > Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> > ---
> >=20
> > v6: Make OcteonTX2/CN10K fall back to OcteonTX
> >=20
>=20
> Binding looks fine in general, however Sashiko has valid comments.

Sashiko complains (among other things) that I don't have the device_type =
=3D "pci"
property. If I add it, then I also need to add a compatible string based on=
 the
PCI vendor/product ID, or the dtbs/binding check will fail.

In that case should I use the PCI ID compatible string as the base string l=
ike
this?

properties:
  compatible:
    items:
      - enum:
          - marvell,octeontx-mhu
          - marvell,octeontx2-mhu
          - marvell,cn10-mhu
      - const: pci177d,a067

Cheers,
-Paul
