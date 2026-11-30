Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032644;
	b=tOYd4es7bDp22HFbOD+lsWOjv9tkbrDNYerBw1mHYOPIvy94OvtPP3EVaoDDPElF7ku7
	 eOynL0Dxn1AHV9TkhzBeMPv1VZhEnAaaxTla5Wh8HAAIpAAn/gh5PGmfvLk3oc78l3xa3
	 imlIR6Bvgaq2YRXyXp6OFLBLboCEmyq+AfBtcG/2pkB6S43e8NIjn5VBr+Jr3pJSlvc10
	 f9ZpEw02AWDuOjcrTjR+Bs1e7tqymraMxVnwx0tNqHue9SbBlJDPNGSVkYkwIcvpU/4IJ
	 xDIxBARieXJwDiR++NdW0MQotHV4UZjx/1yeBlj00WsMvY4UvW2stRXUiKixM0kZq/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
	b=zisfPhyGIJ5kl7VhmEKKfhdL6S5s1M/Eqkpk0329897iNY+yC69FA7ypyTw6cXJwm3N0
	 ZcuL00dcogoQKsJTOdrKOdvwUNaP1vVa8YNAVxjhhypYcNVsVGuq30oETm19FmbpXuIXT
	 aMI9efe18p0XRPqr669lOql2ymmcanXrweM4TcdH2GumfjXAsXSt43tXcIB0+ESpE5gO6
	 e3ZYiArSB7TsYIUOl0HHYiZMs+6v/JVIebzcgJXQYeAysenJGBlXpnJlwlfxxQnxw4dw2
	 pYr4UOuYLcd1zvEjx+5oqQsF/tsqCZVSh3XUA/3mGHoaegpRZXkJJDouSPtesyx+vng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlvEDxRQ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C26606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C26606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlvEDxRQ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so43979145e9.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796032637; x=1796637437; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=FlvEDxRQvSnxStMmR90EdAFWTGggowORGm5tIGMwPaSm2ieHAJeHBWDx7zXEr8WCqn
         3/VihOM9FOd2kv0/BVHD7IPtVTaZZkXNfYzjdOq3F1+ExyzRTy+ct8CyZPODbfE5WQtw
         ae/sZY59qzfezO7vfXrOE4Bo1S4zcNUB1N8TZh3Vy3ThcyU3F3qsIqSaf+MiUoyvwtNj
         W01WixuRQ9T6htOeRdV1ru59VCq/kpPqgFQeGXrbBmi8SCGhqPiO8QRYn7d47fZXdwv1
         mWJH+q/HHMYZaZQqLwAYZfFbX8pb/8sajA3DlxYmMoK3yeRN9ndf0fNrAtzgDLxxVSiP
         CcSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032637; x=1796637437;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=Oq/4K+vcP/sH9m0bBLEHanM9loRV8AT1+vj0oh/EZ3Po4WgLJSSutWxDeJYVI7UD38
         v5pF4DNJQuaxkl36u5DFDEahGf1x8EaNikbwUMepnn0fEIjZmetxSeL1D2bLkuEIanGE
         1B8C8GzZgvsom70JPYsY4e8aUUxGbvtgFPS4JKOavT2+ZdiC+v+KwBE8Z3YSP9RVdQTd
         VSIXIjvnuiX+YGP4ykvr+gpzfUhApw/pdO9giLCi5tuv1AOsy5Bgr7D5/KdqLVhqHMhh
         bTeeyQABRSq/b8/bb5OgQYwhutbClSBTdofUXiPIsTkkWJW30gXdGNYmMLW8ObVsiv/j
         bhbw==
X-Forwarded-Encrypted: i=1; AL+hErGVTzTKQoq3FwVBviN4StSFKHY3EwCH16xvNZkD8rdY0eMAQNfGvBd6A8dEwv31xxnvW6ovPaIBC+BV@vger.kernel.org
X-Gm-Message-State: APuU4Z/DehEj26cgYrWAol363qWiO6bFxwKgv0uewzKin2ujJHUecptY
	45tOQ3pGUWiBU9j9RIscxmc7RH5UEQWVGw9dFVEXXPCH4akrGUYV6+2yi/1wdZNUJ0I=
X-Gm-Gg: AZFdTZem2pYwlWDamiDZrUz8nTOmJFwFybJal4Spxo1oVMo0I0zdQBeayyiHZR3gaZL
	GNVAPCeV2Jel00si3IG6xsNgpROfk8ZywhnTXLHslU+AlYahGYT/DPXd6oTHDtMJZvEDhTGC7gJ
	35lD6QGFHtGlkiDKQoccolYRxG5ev3hWzj5/myhIhvDO2V9R7Nz+GX1bG2/iGl3HjKBZWkVO/HQ
	tqpSC37B1CyDDBI6rbseV9b0ny/1meaEZ71D1+tDytfAdvMXrJObp5gHNZk4rMMzZxAJTs1heVK
	ZIEe8V3P5ICaasQ55EXTP4FaZFJXSBievMRmOZhDKH39T0ApSIeH9MaVlY5setD0IyKsr7BR7bY
	+jkg9+Mm9xLNQhHzt5K7r3pmV9bqCq1puHSmqMGozDPmswajHqst/x0fy7V/8OuTgxcR0ga7BiD
	05kVkc83YeQnI410F4+u6Z58cwF8CUE8xB7vLg973kYjTm7NQWz37xEqpNnUUugbgeZuDRqhcUF
	H/OtlkCeL1XHmO9YMD5CR/O653Idu0fu0r0hb4n947RGS4HWNQLMSzFlC9i4j5XzZXaqgPpb6Bj
	jPs3MlSSJaf4VeteWx0UK+ZQ9Fcj+aBGZg8=
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr628677485e9.13.1796032637155;
        Mon, 30 Nov 2026 01:57:17 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm781540715e9.2.2026.11.30.01.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:57:16 -0800 (PST)
Message-ID: <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin	 <peter.griffin@linaro.org>, Tudor Ambarus
 <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 09:57:33 +0000
In-Reply-To: <awz3XATT4k0l4T0Z@google.com>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
	 <awz3XATT4k0l4T0Z@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lukas,

Thank you for your patch! Great to see others working on Pixel :-)

On Sun, 2026-11-29 at 20:12 -0800, Dmitry Torokhov wrote:
> Hi Lukas,
>=20
> On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
> > =C2=A0struct s6sy761_data {
> > -	struct i2c_client *client;
> > +	struct device *dev;
> > +	const struct s6sy761_bus_ops *bus_ops;
>=20
> Would the driver benefit from using regmap instead of
> hand-rolled transport accessors?

For an example (there are others of course), commits 5338709089b7 680ef5791=
5db
did a similar split into transport and common code.

Cheers,
Andre'
