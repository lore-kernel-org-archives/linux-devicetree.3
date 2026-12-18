Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603380;
	b=kNhW7O1C2RvqCAq6at25fbJm7rf8ECupIESEOYywbz5V8pl2RQfgyBnJpiEwrMefRs9r
	 g9BKYHqf+ngIkMZ87xEwjppp/B5CoibLufZ4oyY6GY2PQiVS0GxZWSEfKTsgdSfnHayit
	 vMGUyiKivuE0bhss4ky0qilgR6cNvh3Ay/OIMjVgCwBwtJuEqnZvQMADbuuidNmiRm6xh
	 mDmpyEAdwbIvcGUqarzncbKin31/2FpwasbZsFAL7/YakinMZt1ZBvLW5U6QlruhLtvID
	 e6nAQ8Xks1iR8hvUzImKcuoYc2MweBD/ZBwNz5ir0eGrHy7Dl5jkv11joq69xZXHjAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603380;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=wYjOXbSxHihNEXQ9nwa+B6d16VcUPeu6n5IoyJ5z1JA=;
	b=r4ph8F32g23eQO1XAwoJs/L2e5/UsCbTJFncr+d3VZgvr31Vp9ur8weBOWmAy2x93vv5
	 Z7fyba3aCqNsTLFRTfsD7GAOlpZSRFuj3s8dMluAFwXgdcqRdr4pLL2hNcs3eYjJ6xUI9
	 kgmX8dxfHMRgnsElxOYQeoXx6ERhsUZzxqWM7Vjm0y9Ce1yh6ppOTI7B0R4tkALai9+Ju
	 JkN50+3PQ4F6ZjWm6Y6TiS5atDMyz00InLF8a6bSIDuHyvBbPN3JzD9eEDc4aYsWUVvkr
	 jIbpPFf4KRzxAWa4g3gAlf91sOj/2gNsTtnSunjL9tioCglMJ3ME/mh+b8duiRbCMOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DEXiOhpo;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4B1606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4B1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DEXiOhpo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8C2614E41A20;
	Fri, 18 Dec 2026 14:16:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 57BD46044E;
	Fri, 18 Dec 2026 14:16:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6E90B103C1291;
	Fri, 18 Dec 2026 15:16:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797603373; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wYjOXbSxHihNEXQ9nwa+B6d16VcUPeu6n5IoyJ5z1JA=;
	b=DEXiOhpo6ttoIEP8rBg1dhIdw12pYA26vuw6N0RBxXUg2jbijNcW9mJIxbtP4fXEHFLQHC
	e5DQRwy+QcGpREGw6rhbiyeTxL7pibfTajFgbAosiq4GhW0GAlEFjGAII/cOcr5taG17Y8
	xx0rtR+0+TZClIF8P8T3FytHcVp9cvvjUHZ/1zVQbspSc+sVvuIZtCalHht1/AZz03on8S
	qEqbJpGfZYfLMt/gOr522upiZax0KH+rpUa4jszSodDt+ooTH3Qkzwb+lXf8mLmGN1RfYw
	xFxc/5GARy2SpX509pNMaIRJYedKMo7aDjZSPzA4bzzG4OwdhhPuLYjIV5CcQA==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: Conor Dooley <conor@kernel.org>
Cc: Jun Chang <jun.chang@metanoia-comm.com>, CL Wang <cl634@andestech.com>,
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Randolph Sheng-Kai =?UTF-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH 1/5] spi: dt-bindings: andestech,ae350-spi: add Metanoia MT2824
Date: Fri, 18 Dec 2026 15:16:05 +0100
Message-ID: <FyfTgeIxS9Wt362tIeYNTA@bootlin.com>
In-Reply-To: <20261216-culprit-thrift-d101bea565b7@spud>
References:
 <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-dominion-clustered-355c2315dbe4@spud>
 <20261216-culprit-thrift-d101bea565b7@spud>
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

On Wednesday, 16 December 2026 at 19:41:33 CET, Conor Dooley wrote:
> On Wed, Dec 16, 2026 at 06:38:44PM +0000, Conor Dooley wrote:
> > On Wed, Dec 16, 2026 at 03:02:21PM +0100, Beno=C3=AEt Monin wrote:
[...]
> > >  allOf:
> > >    - $ref: spi-controller.yaml#
> > > +  - if:
> > > +      properties:
> > > +        compatible:
> > > +          contains:
> > > +            const: metanoia,mt2824-spi
> > > +
> > > +    then:
> > > +      properties:
> > > +        clocks:
> > > +          minItems: 2
> > > +        clock-names:
> > > +          items:
> > > +            - const: spi_ref
> > > +            - const: pclk
> >=20
> > It's a clock by nature, don't repeat that. IMO, "ref" and "apb" would
> > suffice here.
> > Otherwise, seems okay.
>=20
> Hmm, additionally we usually want names to be defined at the top level,
> not in something specific to one device. Ideally, the first item in the
> list here would be the item shared wit the reference implementation.
> Makes me wonder though, does the ae350 implementation actually have two
> clocks inputs, but both are provided by the same source, so the
> binding's original author just said there was 1?
>=20
Ok, I will define the clock names at the top level and change to "ref" and
"apb". I will keep "ref" as the first item since it is what the ae350
expects as its single unnamed clock, so the DT ABI will not change. We can
modify later if Andes confirms that the ATCSPI200 in their ae350 has two
clock inputs.

> > pw-bot: changes-requested
> >=20
> > Thanks,
> > Conor.
> >=20
[...]

Thanks for the review,
=2D-=20
Beno=C3=AEt



