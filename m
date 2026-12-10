Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891901;
	b=1Mm9woESdbRz6pQ4/DugumdzcmkpdM4J4WHkuAkkIxuIXJsSHCg21bmPX5EhgEmc9NFF
	 tIJwFrLPEN5WI/xquk4LTLGyy7reOxKzxfY1QDohhTwT/5qDifiP5ZcbuDwy4W4Uok4ik
	 EA7aAPDE21JUhdppp9eaEvaFcEEAo4utyEk5qzzz5FzlSh3Ki5ksvqeZiAe/b/bJhaTp4
	 iJtwMwX9665+lggMdTJN6w8qtPqP1khAWhjKEDjAIlB7Hu2JooFF4VMJskCjCnH4LmsHE
	 uTNZOLD3t8P9XOzdnuiNaHSjRKdTFxqbK+QF8jNef2+II7y2HkwvIIQof6Ta61ptoOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891901;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=ZHXjmq89DYR2zfotOz4zrqpbUnj9C3CP4hGWQtB1Gf4=;
	b=rugU8ApCNb3rBhTFTZSLFlRkMCzh6UJvjk46oZNzTVaocNvcppLidHDoW4gANfB41sEi
	 KVqTQmFG1rqIDqCHryLKVy7yRxrRHDww3w7HEc4Zk1G37h6Iv1k2Q+JdAlwCXhNLJc9cF
	 3m4K7lk2uZa8+0Lbz/hzzu7wAKNvDyr1/3gkpyuHRdeBpmlQKxPWG68Gm9eDp/5gVctqG
	 AfqHl5hh0qUS3ARZvK8Hv1ldYlnP/7h6Iw5x+1S9eJioZuJbJ+P0XSKCOl4pNC2TIrmNt
	 rkTe15/7h4evn1sVcq84LMFgAHBGLuOExXuvBJd19ZhltLbLcWf7zwzLg6JxJ9S0MMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SE8+TvQi;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB93606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB93606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SE8+TvQi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C01D5C08CB8;
	Thu, 10 Dec 2026 08:38:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 56795604ED;
	Thu, 10 Dec 2026 08:38:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9AFA511ED0AC4;
	Thu, 10 Dec 2026 09:38:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796891898; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZHXjmq89DYR2zfotOz4zrqpbUnj9C3CP4hGWQtB1Gf4=;
	b=SE8+TvQi1Tqmw+j9Dgq61W8Bn+TQq3b35vxCIITxUmOPTfD0mXMKNgddTmxjCEACMrYF1U
	dxejQh4TQbTqDDaA3ujqqGk2NuMntaw+6dGrH4C7iNnU02M65msxrwLxl4ieveJLf/OtKI
	ZAwpGYKWOa54JbVBICxjgYnIwKmSKY2vOlv9sqPBiSIOUKRZj/msudXuPBX3JOuzjED09y
	CVlqzijm3NwRn+f7BGY5BWo//Rxnv/+3PGrK6qkTWhL4Fo11LN48DUeP/lGB2O4OtKGrv1
	LA9YgVpThzTxZstdTP/eNHlfOgkcPm4R76doE7kHXSYuIw9nwhz6O0KxEKsVaA==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: Conor Dooley <conor@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jun Chang <jun.chang@metanoia-comm.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Randolph Sheng-Kai =?UTF-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: reset: add Metanoia MT2824
Date: Thu, 10 Dec 2026 09:38:12 +0100
Message-ID: <NBwKo2cxRFWWqWk2jeqYhA@bootlin.com>
In-Reply-To: <20261209-hamstring-manlike-053fd78f18ec@spud>
References:
 <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
 <20261209-uncut-elevator-f482e135e013@spud>
 <20261209-hamstring-manlike-053fd78f18ec@spud>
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

On Wednesday, 9 December 2026 at 19:02:45 CET, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 06:00:12PM +0000, Conor Dooley wrote:
> > On Wed, Dec 09, 2026 at 04:28:50PM +0100, Beno=C3=AEt Monin wrote:
> > > Document the reset block found in the Metanoia MT2824 SoC.
> > >=20
> > > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > > Signed-off-by: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
> > > ---
> > >  .../bindings/reset/metanoia,mt2824-reset.yaml      | 40 ++++++++++++=
++++++++++
> > >  1 file changed, 40 insertions(+)
> > >=20
> > > diff --git a/Documentation/devicetree/bindings/reset/metanoia,mt2824-=
reset.yaml b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.=
yaml
> > > new file mode 100644
> > > index 000000000000..a1cbc0829927
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.y=
aml
> > > @@ -0,0 +1,40 @@
> > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > +%YAML 1.2
> > > +---
> > > +$id: http://devicetree.org/schemas/reset/metanoia,mt2824-reset.yaml#
> > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > +
> > > +title: Metanoia Reset Controller
> > > +
> > > +maintainers:
> > > +  - Jun Chang <jun.chang@metanoia-comm.com>
> > > +
> > > +description: |
> > > +  The Metanoia MT2824 reset controller provides two reset functions:
> > > +  a system reset request, used to reboot the SoC, and the individual
> > > +  reset lines of the on-chip controllers.
> > > +
> > > +properties:
> > > +  compatible:
> > > +    const: metanoia,mt2824-reset
> > > +
> > > +  reg:
> > > +    maxItems: 1
> > > +
> > > +  "#reset-cells":
> > > +    const: 1
> > > +
> > > +required:
> > > +  - compatible
> > > +  - reg
> > > +  - "#reset-cells"
> > > +
> > > +additionalProperties: false
> > > +
> > > +examples:
> > > +  - |
> > > +    reset-controller@10000000 {
> > > +        compatible =3D "metanoia,mt2824-reset";
> > > +        reg =3D <0x10000000 0x20>;
> >=20
> > Suspect region size. Please provide a relatively clean soc dts where I
> > can see this in use, that demonstrates that this should not actual be a
> > syscon.
>=20
> I found one myself, but it's not exactly conclusive.. I assume that
> there isn't going to be $something-else at 0x1...24?
>=20
Yes, there is nothing at 0x10000024. The range of the RST block is only 0x20
bytes. The next block in the memory map starts at 0x10010000.

> >=20
> > Thanks,
> > Conor.
> >=20
> > > +        #reset-cells =3D <1>;
> > > +    };
> > >=20
>=20
>=20
>=20


Best regards,
=2D-=20
Beno=C3=AEt Monin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



