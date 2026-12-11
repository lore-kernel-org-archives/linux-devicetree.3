Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985905;
	b=wW7Irsuf8QHbT7ZETO9nkaL25X7EAsDRstazger7oIpHt63zBRsaxZATMiBHRjnGctIs
	 lkIiNuEe784VkFUokr5BICG34JSt+AJISWZ70eAxwiR3zW6URWfB0MmfQ/vSCbAEXksKy
	 aJXWeE2xZ0ma1dBXMu/CLTAJ/E9+EdYEOqRAHbX0IZoYWDKH2fRh25LdHcC1GfpfXed8O
	 rY2+qAckdt3KcKo+nO2gcMsDViLSi2/+R7h6jnp1SB1YMz8eyyvmHwGyu6FkEiMLRyQJV
	 z9IKKWzVm8oWqr7hU9iHmuzLfJnMo5awlassxyr0ob3DPmyzz/PLTOx7XgqeMLdRtig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985905;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=r3Qfiz/6qqhLvVKPHS8ieBvyi6Zlu5whZwBe4l+aqP8=;
	b=jPm56PPECTam7+Kq4NQf5JijHan935YkKJEmi5r8Yby7pnBHyEJYiMxfaGV9OAdkREeu
	 aPGUftnvSqsJEN0sDlF112EGB/f0hkt/r3vJ/7wrtcC2fpUt3hnqNzQcm9WBKuiLkICCd
	 ech08hBpMwgmE3GKIkAcpI2X33984/nXnslYrsWmWY1I3uLZhOMBRATpJ4MBiXMzfL8Dc
	 2aQs2uS0XbGCzvvX2C0mAhx10Sladv5lQrbRPDYuROKLd83o6OVdZ5/bhiEXSaldjgvd4
	 3wdgMDDZNGztbKAZHtnG/lXeywJ5h96nRSReWbMvmdJJYs2RJaGIb1hQQUIcwm1uFhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=drlaOUSD;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3F4606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3F4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=drlaOUSD
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C9CDBC0A3C0;
	Fri, 11 Dec 2026 10:45:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D1A6B60223;
	Fri, 11 Dec 2026 10:45:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BD9B611ED10FB;
	Fri, 11 Dec 2026 11:44:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796985901; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=r3Qfiz/6qqhLvVKPHS8ieBvyi6Zlu5whZwBe4l+aqP8=;
	b=drlaOUSDY2oAwfXsQQtwu39NHMF/nKJ7FKvIBia8zRiVA3qu9E2JoUXNhkJSo9TEN7bl0R
	D9+GfcNHu/nEszdk+RiqYj8AEJT4A7lBSOCWyRZ+S9gkQw42qlF7uqYmHuE1WqWZ8rnFgS
	Usbeh+/D1SWZ5gKvr4vkpZWsX3bwFPFQ0n+uvW3t8DY/OVb6SdjcplGWYR2kaP1G3j29Ws
	MVzwZK5xY9o5NnTBVxjfwt0KQr25LLoRzDd7O51GuatvwmkS8Tro9ENumVGH9oLj1mGOfJ
	SR4jiLps+Riy2oXw0zq85IC2lIycRzaP7mvBwKFnU8rNt2Jto0Xa1KrBO9FGrA==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: Conor Dooley <conor@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jun Chang <jun.chang@metanoia-comm.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Randolph Sheng-Kai =?UTF-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
Date: Fri, 11 Dec 2026 11:44:55 +0100
Message-ID: <jK1YueY2TG6Chfbc6XTuew@bootlin.com>
In-Reply-To: <20261210-nuclear-tipoff-bc3d2d2c0667@spud>
References:
 <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-1-3b9858947189@bootlin.com>
 <20261210-nuclear-tipoff-bc3d2d2c0667@spud>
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

On Thursday, 10 December 2026 at 19:48:36 CET, Conor Dooley wrote:
> On Thu, Dec 10, 2026 at 11:57:32AM +0100, Beno=C3=AEt Monin wrote:
> > Document the MT2824 PLL clock controller. It takes the external
> > reference clock and generates the platform clocks (pclk, pclk/2,
> > pclk/4, and the PLL out3 clock). The rates are programmed by the boot
> > firmware and are read-only from Linux.
> >=20
> > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
> > ---
> >  .../bindings/clock/metanoia,mt2824-pll.yaml        | 55 ++++++++++++++=
++++++++
> >  include/dt-bindings/clock/metanoia,mt2824-pll.h    | 16 +++++++
> >  2 files changed, 71 insertions(+)
> >=20
> > diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pl=
l.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
> > new file mode 100644
> > index 000000000000..83ad8a08fa20
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
> > @@ -0,0 +1,55 @@
> > +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/clock/metanoia,mt2824-pll.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Metanoia MT2824 PLL Clock Controller
> > +
> > +maintainers:
> > +  - Jun Chang <jun.chang@metanoia-comm.com>
> > +
> > +description: |
> > +  The MT2824 PLL block generates the platform clocks from the external
> > +  reference: pclk, pclk/2, pclk/4 and pll-out3.
> > +
> > +  The clock rates are read-only; the boot firmware programs the PLL.
>=20
> Then it is probably not read only? E.g. if there was firmware using this
> devicetree node the statement here would be false.
>=20
True, I will reword or drop that.

> > +
> > +properties:
> > +  compatible:
> > +    const: metanoia,mt2824-pll
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  clocks:
> > +    maxItems: 1
> > +    description: external reference clock.
> > +
> > +  '#clock-cells':
> > +    const: 1
> > +    description:
> > +      See <dt-bindings/clock/metanoia,mt2824-pll.h> for the valid indi=
ces.
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - '#clock-cells'
> > +
> > +additionalProperties: false
> > +
> > +examples:
> > +  - |
> > +    ext_clk: ext-clk {
> > +        compatible =3D "fixed-clock";
> > +        #clock-cells =3D <0>;
> > +        clock-frequency =3D <20000000>;
> > +    };
>=20
> Drop this node, the tooling will falsify providers.
>=20
Ok, I will drop it then.

> > +
> > +    clock-controller@10040000 {
> > +        compatible =3D "metanoia,mt2824-pll";
> > +        reg =3D <0x10040000 0x20>;
> > +        clocks =3D <&ext_clk>;
> > +        #clock-cells =3D <1>;
> > +    };
> > diff --git a/include/dt-bindings/clock/metanoia,mt2824-pll.h b/include/=
dt-bindings/clock/metanoia,mt2824-pll.h
> > new file mode 100644
> > index 000000000000..2abe657eff4d
> > --- /dev/null
> > +++ b/include/dt-bindings/clock/metanoia,mt2824-pll.h
> > @@ -0,0 +1,16 @@
> > +/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
> > +/*
> > + * Copyright (C) 2026 Metanoia Communications Inc.
> > + */
> > +
> > +#ifndef _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
> > +#define _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
> > +
> > +#define MT2824_PLL_PCLK		0
> > +#define MT2824_PLL_PCLK_DIV2	1
> > +#define MT2824_PLL_PCLK_DIV4	2
> > +#define MT2824_PLL_OUT3		3
> > +
>=20
> > +#define MT2824_PLL_NR_CLKS	4
>=20
> Drop this, it does not belong in a binding.
>=20
Ok, and I will also drop the "NR" in the other binding.

> pw-bot: changes-requested
>=20
> Thanks,
> Conor.
>=20
> > +
> > +#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H */
> >=20
>=20

Best regards,
=2D-=20
Beno=C3=AEt



