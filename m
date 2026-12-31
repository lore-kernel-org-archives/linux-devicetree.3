Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719134;
	b=zl+PWrPYjF++NzsBF4eWPgvikKYi0Lw8BwsVDYP0khDILpPRi7qqKdZjwSSjDK63qt1H
	 Ap8WYYfmXwsr8vNILTqcVK966ig7sBJY12vBNltDcW2dRjdfcNf6zOLMImUoHhRplrIUy
	 Awg5kYO0awhb7Jjy5MJ8x2K2yBoGmGPccEQtgnGyoySyMV1yns/x5zV4clKpF37HILzvD
	 zTGjsX1VUGA7L+YsXqrsW6HsJudAslrhE16a2afw7wXXiYN1M6ASmG/mXR3ackxleUsvS
	 rhPWZOJWaqhv1O/b3sl3TwsVqxkFEA2bRJgEBdnXw37kZyBKOqQDJonzOOLmrSelfHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719134;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=FuU9JyY7sWM7EA98xtkjgDipzx+EQW4voNLcjQ08HB8=;
	b=XHw76O2fzekX1KwTbkRvV4kf5S+xvjMIYS5LWtkpngLlqu7gRSXC+VmNniCp9TM0Dfcg
	 2kMhu0RA0pK+KUVnORFhmLfKdDEWhaC18Ju4fKC0JW+TsEhtJOGtBakRF3iVo3OzYFnhl
	 xwbfEphYBkk0Dwl4AP8kRn14iHcuqT6ihshy2DhamL1l4G6EE+OedBYVK3nvFACQ7Rr5e
	 S3jLF36JlrMkIeLxp6pljeMxFFlttFjoXesIm2aOYdKQFGJNlYQL7Z2tzS5wUZdOYiZAq
	 5dgkxOWGhm4k29UuGlxffhhNRVDlPvc1Gn2/myrwwejdXCSU1duw22puliZmbT/+UMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KDWDNmvb;
	arc=none smtp.remote-ip=91.218.175.175
Received: from out-175.mta0.migadu.com (out-175.mta0.migadu.com [91.218.175.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50596606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50596606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KDWDNmvb
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=S36vQ9R8gMMhp8DhrrCR1aITsOlDmWIXJCvY7KC9wto=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798719131; v=1; x=1799323931;
 b=KDWDNmvbxhznti2bKopU4y0puJe5XM04mNb/Kwsgj0ouXRTKXXuHx7EEodomfDpzjFVzIus+
 7+woxszObTqph8sDOYlrDgumUH5+LodD7MaEzD9q0SXrR1XotQFfzf5sea5bL/4J8K6a1Vt0Fql
 YpChidK4g6PtYow6OFliPuco=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cd5afcd3bfb078a9;
	Thu, 31 Dec 2026 12:12:10 +0000
X-Mizu-Trace-ID: cd5afcd3bfb078a9
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNYWPT3VFLL2.1G0R82MILJ4OC@alps1.migadu.com>
References: <20261231-gay-responsible-gecko-1bf6ff@quoll>
In-Reply-To: <20261231-gay-responsible-gecko-1bf6ff@quoll>
Subject: Re: [PATCH 1/3] dt-bindings: spmi: Describe an SPMI bus on GPIOs
Cc: <sboyd@kernel.org>, <abelvesa@kernel.org>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Trijal Saha"
 <trijalsaha2012@gmail.com>
From: "Luka Gejak" <luka.gejak@linux.dev>
Date: Thu, 31 Dec 2026 12:12:10 +0000

Hi Krzysztof,

On 12/31/2026 12:21 PM, Krzysztof Kozlowski wrote:
> On Wed, Dec 30, 2026 at 09:13:23PM -0500, Trijal Saha wrote:
> > On some Google Pixel phones, the host talks to the clock buffer of the
> > cellular modem over an SPMI bus that is wired to GPIOs. Add a binding
> > for such a bus.
> >=20
> > The host cannot detect other masters, so the bus must not be shared
> > during a transfer.
> >=20
> > Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
> > Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
> > Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
> > ---
> >  .../devicetree/bindings/spmi/spmi-gpio.yaml   | 76 +++++++++++++++++++
> >  1 file changed, 76 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.ya=
ml
>=20
> Feedback from Sashiko looks reasonable, please address it.
>=20

I addressed all six comments in v2, which I just sent. The GPIO
binding now uses the common SPMI schema. I also adjusted the bus
timing and made the driver stop on the first GPIO error.

Best regards,
Luka Gejak
