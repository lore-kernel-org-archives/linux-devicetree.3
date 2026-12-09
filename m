Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804452;
	b=fFomC2knpOXdpDQmO5U1MHpbbJWF1YK2LAc6kYbNlq2sacpafHxbnf8FwGsIIC5NJT5Z
	 KayfhS186VMZ8h2chg8XzgmCAaayJ8W99VRBZWsjVHvm9Y0XE9JV8Yk0EIAYfLuBaSZp6
	 ogZQPXb5lJH0EUa+4mSWmNBS5L/OA+pDSQe2nc87GWUHgc08KgSqd1FeqE2daI+RIQbdn
	 AlnY5waEnVjgIXQaHAJR+PSiFfJfl/J9OTiVsf5y+z/wDOAcZTUenox1b0jUs0fADe+fn
	 fSl7lHpOD301GglbJYDuMpmXHXVKeXoogap1x1bf2I5bKEvT9zigwoAf5aTAFLPK0ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
	b=JGGA23hv3bJXfq9aPPmk5+URdIY2cNFPrmjkoY0o6DeyzVJbszjuXQrVWSMf+WWD6qsG
	 dAQpnlzp4mxyFJxugOYU8lkH2MBRpMjqhP3e/lOC523z3oqVWZ4hMQAOv5cgZVnvHJtWh
	 xv/Xoe0xABod/mRPMvhRX1yMCSIIAkHyq+bYhrIsEtnY7/7KPkRSe0Ez3RuxGPkXCUMqb
	 RvHL9E9JoU4gLMGbryNKKk2BL396gMgIUd8tC/ip03elUw6jSietg1yJvbJo5C1DJ/htA
	 sinO+UpBhKIkjm+iPz22QqmpxSjX6lyz+k0z3jKb5vgtdRYQV+Zgm7N8eGQ53qjZ2+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnozSlUn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A684606A33A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A684606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnozSlUn
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-675617e81f9so636962d50.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:20:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804451; cv=none;
        d=google.com; s=arc-20260327;
        b=gy20FVfoG/BmPG8Fqmf57pcB60hAD4cxZ7tSqy2JNQH76YQz4+YyU7n0Cp3/G2G/l+
         e4dJO4XPk8ZFAl8fnxLM9dPvk/VA0QwDILlyaEfIJpc24KmZ+WXDoy1UxsGYgLA+h7Uz
         3U0A+i21pnD1r6XoYn54B2ncRUL726sSYtSTHuQlQevgzaGgdlsPBQNWsYRDGlbDrLlR
         rrlfUYVP8FUpLkh6smgnndM+ALPdQ0biTyImpTrhGDm2CaGmiVGJf+SL4ZhE7GCRaC/4
         5J+D7QJiIGpXoLJFEqKiCafA9Y7f8MHp5IrSwpG1WDcCFfA0TpJuI9g7O5MSpw9lzlnj
         AiPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        fh=EYq4v+2200ZwPsitxMyPPzj+bQ6SHWhcN4CBP/5fDp8=;
        b=Dn0Bu4oJAO/Hb31C9h+WFHCbIUsGP2Wl6Ks8XYHNGWpIJff+TD94ZgNMUgRRoF1kYH
         fJ404d8wj65/lw9svHlV+DrOn1rSk4XGPFyysOHLlNV/889rJVMYCfsbn0byFWCOPD4S
         cmgHJMU4bvYieO4AEK9aRJNW6rOFQShdV2i6qFgWT3u7+AtueLwLmXzxXxUZAhwGCQr+
         8JDC4dKEfYQ/J+wTJq9N8bOwY4P161wtjp3YtQoIwG3QE6wwKg0cMuWmDnhUomwBbt1B
         dWvave3d1LiiuEtkFv00cCYyM4ymFu6zFSfEm7C1JQ30aM1BZTKFL9KRQebga4ogOXYk
         gCCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804451; x=1797409251; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=rnozSlUnv+t3T0EvX6zmoC7jHdGOH0r0vZFvQEYOUogagUE6DMkyuYMOX2kwAkgL91
         5qZ3ffMm3zQMIbpdyjIBwOaZJZI1AqxMV+qDR8QzDcUU+sJSfz335ugTHqh+4erUSh13
         xGTKeDvG5aUz4Lf6QCK/3VYZncOJ2t01hGtZa2ySFwZqIXfjj7gqphbpNHhDGNK4sB8F
         lc9COUeZeWUe9Jzy/6Q0gRb4fRTXqmuMvpTTRkH8Z45xx7FKeQfHH5TYpBlwkJPSfOBm
         UpEpp5Wont9S8KpVsHy0ke4mg3n/ExC/Nk/LKK75+8eqL2y4Py9xfyaPeX7BUHOjyvKP
         tQzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804451; x=1797409251;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=EzaYpI9+LcjqiUTKLcuCl66zTXC1fZ4Tx4xnx8y1v9WQJyVni5KVipgTHfDjYXmcu2
         6y8w9SaPJjGa1+RH19pIyE+UBsJQ9TtQfVOmdK2gDw55xmPnAofaASj2tFw30+9xkHw7
         7YiU6g3O5plmB7hqFQmZhQx00err+Sv+Q6RNv9mn/NQC0aHNSXv0wW2HRTT3JzY8l+gO
         /6LN4IQg3aAtQ+PXDLJQMbnhDP1ek7Ua4UbXHx4PWI3Qg/3GG7WJr1VJ6whNvqJwJaOh
         fHMgNLKyLjRk9p5Yo2rPtzrWjR0Xa+D2GER90/mGx/wvwAVCWemjce9XYKbWPsxHMsRC
         l91A==
X-Forwarded-Encrypted: i=1; AL+hErF051mD6oIYshnLNZyt2nHrlzZZrCZvbbZYGh/1b6+nIu0J9uKtAo0WJakRbXBIkn9si+ro6PkyA3Hr@vger.kernel.org
X-Gm-Message-State: APuU4Z9pFCENYVHOV3D/4yYTkgrQPkqLQiQcInEHST/ywaq8mfYAYNKq
	PEAIQ9H2dhskx0tkog9pi6AFkToRzyc3mTSMmsONVqFblOJNcjmDVRsHQHORRA2VUTKft2wMFQm
	aHN04TwUrVqiq2EUGRpq7AJ91TbckBFw=
X-Gm-Gg: AZFdTZeGhNeRpAdd++6231PMbkeuOC9lV0AXk6S05pSdFZIg1zwHjdg+YnuMyMPamzs
	U/F+MdRxEimn0BJzcIDbAwOEdHxg4Qsm03Zy6nySsJMO+xvMmOFCf4zRIbykrmTmqFcindf+UNW
	fYdNhODibS2Hoi6BciBTwhNNsgPKd8vUy/FrCMJ/l6QGPu94emNO5U9DpsqCNJC46KfKx5H0CkV
	j0Su26KDihlWxzZRbWAs1FVQmQGPoHg60Lh2oshUPKAouVQXrks49hOYhuCzHAQSYlSywva5VZt
	JC2oNvf76nZLDIaBitovRDbeeoFCMzCUrseQmiwZtzy1OXaHsENI23OKPE9+n7e8+igftYyfOIS
	JfPNfCK0bbLjIUS/24FriaDJy00HkASW2A9yu/wsBXxN0yXZpv7bdbVRAAeFQjKLNaydfVvLsQ8
	qb6k/NfYOhimdoLftG3KKKpr7qjUxfq6iUxUbi/g1e+yfEK6mhqKJ5BPEJRd+OoTBn1yzoNDeVd
	6nOaJGEDvceQbPSHVsq+KY21n/o+xpxwB7tcWc=
X-Received: by 2002:a05:690e:12c4:b0:680:2e6f:13ed with SMTP id
 956f58d0204a3-6802e6f16c4mr779984d50.26.1796804451444; Wed, 09 Dec 2026
 00:20:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:20:49 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 02:44:17 -0500
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-2-e0ae0c27901b@gmail.com> <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 00:20:49 -0800
X-Gm-Features: Aa3M54qjAoNfjlpYkaOqqq2W7UKma1e9VJWi6YUVa_UeDUhjX-MfZwz2aDSHtk0
Message-ID: <CAKb52UTTt-AgMh4U_WrAdQ0Mc20a6Xj8OFBQAhC29uxx8HXT1w@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 2/8] net: dsa: add a tagger for MediaTek DMA
 descriptor metadata
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

> If there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger?

Yes, if its conduit can express the port as a DSA user-port number on
switch 0. On TX the tagger puts that number in METADATA_HW_PORT_MUX.
The conduit encodes it in the descriptor. On RX the conduit decodes the
source port, and the DSA core calls dsa_conduit_find_user(dev, 0, port).
The descriptor layouts themselves can therefore differ.

The metadata has no switch index, queue or trap reason. A switch that
needs one of those would need additional information. MT7620 is the
only implementation I've tested. I've documented the switch-0 constraint
in the Kconfig help and commit message for v2.

Thanks,
Gleb


On Wed, 09 Dec 2026 01:23:58 +0100, Andrew Lunn <andrew@lunn.ch> wrote:
> > +config NET_DSA_TAG_MTK_OOB
> > +	tristate "Tag driver for MediaTek descriptor metadata"
> > +	help
> > +	  Say Y or M if you want to enable support for MediaTek switches
> > +	  whose frame engine selects the destination port in the transmit
> > +	  descriptor and reports the source port in the receive descriptor.
>
> I've not looked at this in too much detail, but how generic is it? If
> there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger? Or are we going to get into a naming
> mess?
>
> 	Andrew
