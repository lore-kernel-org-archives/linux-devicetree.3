Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796098636;
	b=behVrJZ9JRoT7P1nARnYkzFIfEZsPMVpvIjIio2nRRYqY8Oi8OxOrbdRTZw81X5gaqO8
	 RBYk1UUicjaW452V0Jcs9mOQsgfbeI4kHgfMlhH9uwxRKyRK6rWTRM0bAYzpdfTBeigB+
	 SjGOeeLsWiaURcKnl/clplqaumpDRccQZRJD3y6zRb0mnXd19PcEcYA2fzRW9Kh/YXMXD
	 AfA/4YmjtLzvfnX6LoUnEx8OeROBiwyEwVhmupRQgUx/NBg74LWwdMEfzdH5AFmiGmMB+
	 5ifcudLz/rwJg1NBD/ViHiqA0KS1djziViBJcJy0gCd6/wVZxbCDpfv8KIg2Qq3uklg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
	b=XQZIBNrSQtMGTawqCccQ82xXNxfaP4fFILihcFHQC1H89UWmeKNJ2KDkJnuIh+tmfKVZ
	 yj690RfS0OMQhaKaGTuk5o437LgXw36Cxfhraire0liFHr5TLU+oeBU0ZXG9cL5WKsmDH
	 xnvTwFVmcOxiXsWsA0ORj2qUZMlQfwbMo+gLoTRxxcZmjUqvPLbRMhqNKo4PP7ZvCXsuQ
	 eR1T7V/UCaKm5BijOMNsODqdiUM+tz9rwXcaOMKdXK1CrxiIkKaJ/oJrxF/F70iEWyoQc
	 ZttqyVlU+jIl9c0O+1cTY7s22f8Qb4LNg3xBGYRRuj4wyYvrEDgdur1ERdOlFCfgewA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="n/Wbkw6K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1083606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 04:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1083606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n/Wbkw6K
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c506a231b88so1491751866b.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 20:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796098634; cv=none;
        d=google.com; s=arc-20260327;
        b=XUO3UH5RzqU8yqf0X/LoBHHK3gtyWM9Oen14BpuxWedvV7v7BTmgfJX8V63PSggQfF
         HSd+0UMjTSXv2H5IkeG1qm/QWUw7G5X+7bClI5WZ+oylBTV/8DdT0UxhIfJnKkPGLgkw
         7pG89v418HwGc7WGmGtOxL21SzmhTzH/fXSFDtNAuOBr9C6GTxY9h0HKWMBsw5HgNuo7
         /ve+EkTV5x5MouG780yKx+9rH5rIRc0WpJzywAY5qh1xLBXVKeCkOjYXhzxQQDL5z3yE
         31vs4xuo0rRxpx5df3537VRQyKN4kCJTV9tUDugA/88N/mY+Lwk2SGBEjNf/B53OuBLG
         WE6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        fh=JB/QpS/hTDQfkVYw5xLjMn5kTEEXjsUH3udhECdyXNM=;
        b=WynqHWel7+8cYOySOUYBgabNQXspLmYyldG0RQW83lBxPqP1gLJ8ZcKIeURAtMha03
         hmwOpYPGWmcFX2O+w6rq8U7ILEH6EW1e/NPO8ub2aVwh7ZWNDVmhnsHE1zxG4s3Epz3m
         ka29KWSeb5TjY+2wdtfcDkOUeawlk+PFJHWVbC/WYO0zJdMB8bCEyWIU769ChiLwh5k6
         +VDtwj+27ux71ZISc6issm9e6kzn6Oi8bulpnpn+ximZnmsqs3NuGfjqPLKrSsJLn6Eh
         +7xZMC/FXx5Zwsd7e3m6X5WeEg59kEkekMfQLDNQNrnIDgnbFGtxwp1wOd0gINtOVuuf
         Ia6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796098634; x=1796703434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=n/Wbkw6KnjB2v7OLgNhJUgmGLw7AXWsZJ8l5gvztP5fN/frmnrPnfAR0wPYqYJXB8l
         ZOnBqD3MPjNvEtF/JQnP62VFqGZbFOSt+197xuz7D+D6QZJQC9tB0fzvRoupVndML2Bh
         a7Y/OfFRlQ3GNwVW9pkSiWtUAw0wmcR85VjeN4sijBt8m3JnyxngYBfYpQq+/pPJJI/r
         MCexRmSjNlWnR0iKdBvcQBCdx0s6jhWFTBtV6eb5Ew/fYJxdTGiWstwmIHnRcxOFTRXJ
         BfwJnIW3ZZW33yv2/erm7pA0xOK4RS0DPje9JDLxL0DBd2sIRnXn1nOaEUoq2+byIPQ4
         o91w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098634; x=1796703434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=gwNJOs2aH4R/SaJNCqwvGSlAMmWaZB1JIbmVG55wvx6APgRrW+hiCsfkG/keyTPmow
         slHM+zEtswnO+xKvuq7vnGmzG+EP6TsbNRhaY6CAvIZ/e30pVnfkJoiQPbhZf3fP5oT0
         8J2ShGLfn8M3CRT0QNcow+WShKCMkk31vnDq94JkDS8rr7ReXLvZxfbjlIyxeYvjGul/
         blbwKQ3IsSLgIHDW0+P7oQuGUAIx+10j2xn/J5QqHPqJ8K4eMyRfppm0acySNr4QVkMj
         9csNegfBgkuuyQFg8iWCgpypoQhJe6SspPV+xT5Qa9GnDtKBJmYZb8pBgJ0bPcq5oRKe
         u/Ng==
X-Forwarded-Encrypted: i=1; AL+hErGOAMuWuw2S/wpB5qzvS4RVFC3mwEkmeBPoYNLDOkg0ITnG5JpyPxanO3D5kcL3x5i6GeavJIgdCw/Q@vger.kernel.org
X-Gm-Message-State: APuU4Z8o5iXmfbOKgR6jvsTXleWZUt3xPkgRZlWyPwjP2CyJ3iYkY7gG
	9wK7qmfAqX70bAZOmdAdnCaeHA/rrEcPh19qAw3Fv98irMurzP/cV/ZG75ZMjd9TNRdGr0TxV8t
	kFuH1JYL2x+4Zb0i2Ie5TE8H2rbOjdlX2590G6qpWAQ==
X-Gm-Gg: AZFdTZc23QOqWALWbZhXm91qTpkzcZqIohNchCkZqCXFEqF5QDxabmXeramq1RKw2I6
	PEWZtmuG+V/BbLLyhVVejKvic1ZZKOXm9ZeKx425SK7bqahFo+pXjBNrfAQL2Ns3UA1yo4BOJnH
	X6sM3zac6nGhvNK5zRlRj4yPp36FEf3bfGNADydbvjIef0ZdHkUMxRhuGWYcmC5o3rtYXP2USqt
	mciEU1/qMd5LKl8fCJ3sT5kLQMc8A5L5wAbY7BTFisRuc5QNe9a6CrluwU6R++edQmnpMa3eMmT
	7IqrBB2k52LGuejxdGULyfKoceWfwFzD4GTVIFjlV+1xla6u4Urry1vEVlW3JwZvlrDqOXvEPCf
	f/rhGFFcYTUxFs3ntKnlig2gxz1dGrBy9ZcBuBOZ9eKTsDKxZ1ZlwI7HlMj9L2oPb4mo5kg==
X-Received: by 2002:a17:907:da02:b0:c2d:c247:5400 with SMTP id
 a640c23a62f3a-c513a8493eemr2755967366b.27.1796098634356; Mon, 30 Nov 2026
 20:17:14 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
In-Reply-To: <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 08:17:03 +0400
X-Gm-Features: Aa3M54plSF1eA09Q0cL7WIfy0wAeuPuZ4CGP8AUtgQ--JfFStizyCdZty5LD-5E
Message-ID: <CAKTNdwFHOTjzBaFJkKpcwTsxVQUc=FG3u4o9urO6noWFCJzfcQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: Andrew Lunn <andrew@lunn.ch>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Ryan Leung <untilscour@protonmail.com>, Ricardo Pardini <ricardo@pardini.net>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:30=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > @@ -142,7 +239,11 @@ int of_get_mac_address(struct device_node *np, u8 =
*addr)
> >       if (!ret)
> >               return 0;
> >
> > -     return of_get_mac_address_nvmem(np, addr);
> > +     ret =3D of_get_mac_address_nvmem(np, addr);
> > +     if (!ret || ret =3D=3D -EPROBE_DEFER)
> > +             return ret;
>
> You need to be careful here. There might be devices which currently
> work because they return EPROBE_DEFER here and try again later.

But that's exactly why I'm catching EPROBE_DEFER and returning it
immediately, so that the driver core can retry once the NVMEM cell
appears, instead of falling through to the next case. Am I missing
anything?

> Also, none of the other sources of the MAC address in this function
> special case it.

I don't think any of the others can defer, because they don't rely on
an external provider. While NVMEM relies on the nvmem driver, which
might be a module.

Best regards,
Alexey
