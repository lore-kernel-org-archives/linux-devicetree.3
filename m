Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895620;
	b=TSxA5R9DfZzqhr2fc3X+uOKtNXA30Q4CsWkwA6bp/s8RXG3rgujtvIhz1wVES9SU9Jk8
	 iKlSkJ6LtaMimxe939v+yOlyGRlnr/3xcnME7N46QNw2Y6x3XWx10UGi2XTcdVICrc3Wi
	 tTyep9KAQu4XDq/LcArf4r4uzV3Rf/rfQGaMlskGAgWktVB4mYiKjk+2n4cT1jxQseE9e
	 C3ZkUXi4fQbwwY5fVbC3Oo3VFjhgTiwdip4MZGyVbuaKv0j7ykFHz9W2Gs1Us6452L6B/
	 H25lEVVf+y5d+ffCX2ZuiemyXHX3FyuC9ozmw8/9R33vzRgKmN1dFvqsZHlXarT6icg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895620;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=aFCrw5rWVyguF5chJn5xts/0IDxPYSO7aLdeJyeDWiM=;
	b=sllQSpN/wo2Kb1s32d+FmjbyUWg4SnWByIgCxp3V5P+Ltc3pGUKO2r1S9GCkf21ABhun
	 mrv1oXQ148fne42jKYN9g0kSySoI5oq5Wlow6CXVuGCt7rLTTBtRqzUWAyccF/QXgP/9q
	 +D6GIgMT9mAi74TZ0ynKKpjTwSYiWh4/ENW1uLhX69KYtzuW/tMwS1xMHhIN2oH99U7L6
	 4JJxoFp2UpzykT/B30fPCPKqF3IBTglOs6czlHr9Jo1evf9vkUaJL3BAiuDU6vIRkwVdX
	 7DoOt2eTdBqzDAKCOdDqAiSvDY+3CBtD/Hc/pOiC736u/wq2FV9IczViOWar2C1F8pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LY7IcNTC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCC3606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FCC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LY7IcNTC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 292DAC08CB7;
	Thu, 10 Dec 2026 09:40:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8A7BE604ED;
	Thu, 10 Dec 2026 09:40:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AEAE711ED161C;
	Thu, 10 Dec 2026 10:40:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796895616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aFCrw5rWVyguF5chJn5xts/0IDxPYSO7aLdeJyeDWiM=;
	b=LY7IcNTCor/rNWZevuxtkiWK/ruYyJLDGvEn/4qW+d9xznKifJe/XVEZHxGDC0kN36PTpZ
	wdVsU78QRVyOcCLWrcnysD7ZxF7ZY8GznaU3Vu5x+/mHvbpVDjPUQy4MIelVB+rR4XLC8j
	gvfyGbbtNVj4FJCHGohIn1IHgKcyf+Q28O1tkc1w0iQ3xW9fZLFAf4tAS3uaU29vl+85h2
	6OM9MKWSLGYFS7Yrsr5MsxRd6aORXLKXQy0syAzc//V14CmoF3Gm2OWO6Own4MiwJkv3jJ
	1My9IBVTH45sPJRh6X2+8Lw+SEQvzYfiPx6jpwTMYQZM1CCYfISZYAaHxMXa8w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jacky Huang <ychuang570808@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,  Jacky Huang
 <ychuang3@nuvoton.com>,  Shan-Chun Hung <schung@nuvoton.com>,  Avi Fishman
 <avifishman70@gmail.com>,  Tomer Maimon <tmaimon77@gmail.com>,  Tali Perry
 <tali.perry1@gmail.com>,  Patrick Venture <venture@google.com>,  Nancy
 Yuen <yuenn@google.com>,  Benjamin Fair <benjaminfair@google.com>,  Rob
 Herring <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,  Arnd Bergmann <arnd@arndb.de>,
  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,  Steam Lin
 <STLin2@winbond.com>,  linux-arm-kernel@lists.infradead.org,
  openbmc@lists.ozlabs.org,  devicetree@vger.kernel.org,
  linux-kernel@vger.kernel.org,  Krzysztof Kozlowski <krzk@kernel.org>,
  Conor Dooley <conor.dooley@microchip.com>,  stable@vger.kernel.org
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
In-Reply-To: <ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com> (Jacky Huang's
	message of "Thu, 10 Dec 2026 13:47:56 +0800")
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
	<8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
	<ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 10:40:04 +0100
Message-ID: <87ecbp1nkb.fsf@bootlin.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hello,

> I noticed one issue with the ordering of patches 4 and 5. With the
> updated clock driver
> in clk-nuvoton (4154c8b3d3bc), hxt_gate falls back to the registered
> clock name
> "clk_hxt" when the DT has no named "hxt" input. Patch 4 removes that
> output name
> before patch 5 adds clock-names, so hxt_gate can be left without a
> parent at the
> intermediate commit.

That's actually right, thanks for pointing that.

> I'd suggest dropping patch 4 and applying patch 5 while keeping
> clock-output-names =3D "clk_hxt".
> The controller can still find the crystal through its named "hxt" input;
> the output name doesn't
> need to change.

I'd still like to remove the output name, since it becomes redundant
once the input is named. So rather than dropping patch 4, I'll invert 4
and 5. Since the patches touch the same context it's going to conflict,
so I'll respin the 2 last patches.

Thanks,
Miqu=C3=A8l
