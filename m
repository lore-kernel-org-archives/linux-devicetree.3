Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089428;
	b=yDPtWHqJSDUX18KwtpHYhtQXnlYH1rcSPTCpdjWOu/sa9WzuptzkczRS7KOhvHxyMWuo
	 hfx95fX+hcwYBgHUCy4KiX9gizvrFDQr+NSeVitQEhsl/2kqJ5+ka4UO3Ym9reXyiySkF
	 H/PdeHCAW6wFMvxx0MINdt4pMJxpXlxlft2vw7nSjhHhHiQoN3rSUKXmKrsg4kBxfvPfQ
	 WHEwEPtn9jjEsPWq3mIE1uBwAQqWCj8Sq5pbEaq9trj/4NLGzMD5w72RDWOdg1JiIr1aq
	 Rx3sHSmsG5x61Bk6ePlKXrx/YhSSAX9cTVZO9TuzspyezrozPpKQmd2mfdWCu8/s9Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zlz9fEmlcK64e8qI//bl9TK6JaRCvUe/B+QsLfPILlI=;
	b=nc3RZtVEq+rlXV16pDoaPtsjCzuzpW5Rot2e39zIikP1YrzTro+xTKpOzbXh+w9GSaJ6
	 1LAIdXGbD7C3EWWpa2fq3U+QftZncyeeH0U53bRYXJHr/QghF58xWkbkZb6GBqn+/ODDO
	 NFKXQyUmHj110cZvmEHckFFeKZPS+alD1RvKY3nYsnSNR+SvS08SDzfiyFMBWGSdRBxX7
	 wzSjrOv/TLnmX/MPzWy4RZMEXaIX2k1NnPDsmsAJ1ftOyAfO0w5PeT6RvfbvPPr6aqFi1
	 ysHXuLOdRTfFZeq18SuerapbGUR9N32kBmYNiBMkMpzM+TCfzo9Dd6MozsWlatqEVoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoFtrPYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830F9606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoFtrPYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389AA1F01562;
	Sat, 12 Dec 2026 15:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089428;
	bh=Zlz9fEmlcK64e8qI//bl9TK6JaRCvUe/B+QsLfPILlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hoFtrPYVs0Tg90owlhxXW4qr9qj7A9dhUZ7GdFoWG0DQWMT5haA5YIgkdmz1AV00M
	 MrKFGZ8DZFhwnglHTOK3hEFDUeIdyNZGwHlc83OjVd35do+C314TM+P+Ioh+c5mwYp
	 dc3Lk2ys4PkemiNLgY1RRKk9rEJp5dO2u29ceRZRV78jTeU9ZINfcfP1dS7x6HyYlP
	 DEvkHa6f8HpwyJbjmXdeijfX7vi/VpLPgRUxfOA5Y0mIMtH29swGPZS9zA3M0s8Xa/
	 mqpFAiAA+tEPPR7HlPtE6AGAUmaCFkxXCMfHDkVv60e7neypTakb3MshFf5DHl49pR
	 +W/b3gyDwdW+A==
Message-ID: <sashiko-outbox-265735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: iio: adc: add NXP PCF8591
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-iio-pcf8591-v1-v3-1-ea1c1e66044b@qq.com>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
 <20261212-iio-pcf8591-v1-v3-1-ea1c1e66044b@qq.com>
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
Date: Sat, 12 Dec 2026 15:30:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: iio: adc: ambiguous #io-channel-cells mapping in
  nxp,pcf8591
--

commit a6387945f172e7d6b5d497870e6c88633c641134
Author: Miao Tianzhong <3514767322@qq.com>

dt-bindings: iio: adc: add NXP PCF8591

This commit adds a Devicetree binding schema for the NXP PCF8591 8-bit
A/D and D/A converter, describing its required supplies, optional
external clock, and #io-channel-cells property.

> diff --git a/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml b=
/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
> new file mode 100644
> index 0000000000000..6719536a23bf8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml

[ ... ]

> +  "#io-channel-cells":
> +    const: 1
> +    description:
> +      The four analog inputs are channels 0 to 3 (AIN0 to AIN3). The
> +      analog output is output channel 0.

[Severity: Medium]
As reported by Jonathan Cameron on v2 [1], does this #io-channel-cells
description create an ambiguous channel mapping?

With #io-channel-cells set to 1, __fwnode_iio_simple_xlate() maps the
single cell directly into a flat indio_dev->channels[] index with no
input/output namespace.  Since both AIN0 and the analog output are
described as channel 0, io-channels =3D <&adc 0> always resolves to AIN0.

In commit "iio: adc: add NXP PCF8591 driver", the driver has no
fwnode_xlate callback, so indices 0 to 3 are the single-ended inputs,
4 to 7 are the differential inputs (omitted here), and 8 is the analog
output.

Should this document a non-overlapping 1-cell index mapping matching the
driver, or use two cells with a matching fwnode_xlate implementation?

[1] https://lore.kernel.org/r/20261212021216.7fa1ffba@jic23-hlaptop

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-iio-pcf859=
1-v1-v3-0-ea1c1e66044b@qq.com?part=3D1
