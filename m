Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798111256;
	b=Eyh/fzqQqPqX0Bln8deX1mJsmfXWYwa0sr5nf2GVBOzHcEDamPGgX9bKsnthNDeij37t
	 Up8fTvZ9N8ea25JBLWA1XAcNEysQk2DgDoWpNe1Rtbl+ZRwZUeSQjQ+8dYLQFY3phe42m
	 KE9npESVuWQCYMEdF+66RM5RCm3HnOVssA9FlOm2nQEAI6CtJXNsGZDOstmUq0FiaTJbB
	 bRAXYURO0AQy3rW0rYlNoN4YLDzVJtVaMNiVk7C9prDKLoaQqTIASlOXw1I3l+u9oiqdX
	 VOoDu7zfWaTokXHBz93DrtJC2tCHN1CZ5XGuOgSfQH7g1vO2ZqzOuPQYf3uYC4GXq2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
	b=0i3TMXQ2eJJFLFZjHIdySUCIZeCMZbj/uiGyfk5Gtxt8NnMlWb/6ujUhbeXkdZW9QPXz
	 VwdF242xescxKYNgwEbEXCezX34EA8dF9uE3d3911OCJk8UXTCXiZkhl2S9fl99XtaaIr
	 xWIpFhyAPUESqzoct4VcK9A5B4WQnV2y1nV2z0fcAMUEb/PrhryDwl2WJHCYvCNTgvIOH
	 /+DMO8jky4Ms5KvepNs+JwkCfcRoCbkHKStHk+BHFwHRW+6rdg9s0K71sYrAUSRhvwpuL
	 L3gw3WMdjVBlG9NCnDdHtpSZwLtRxThmGgneTMdEviKLEZ/bKBDkSmvxeJD02JaePiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSUgAG+k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E52606A327
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E52606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSUgAG+k
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-866bde3393eso21008a34.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111255; cv=none;
        d=google.com; s=arc-20260327;
        b=hiaG9E/mZ7YjJtluxqWWGbTWQxMetQm+iJWSXkhDIVQGpjo+NOpRXzp8kYc2gW1a8U
         4r5lP3vCluPTIx2hIlRL72LaQTTLu7YlIOI1NleJABNh/srO3yIR1hrAFu3ZobAPmfcm
         XFW74PIUpdZeN/E2vIpmxNj0v0bmrwOE+ayrvQalAENwDoOs5PvqwFprnSpQ3b5Q4t94
         zVOkVKzkcnCtHFq5ru5mUb1mIiI56ZCKccfPf13shdVfBFhclXGXi3TEGXE/2dpGCnal
         +iTh3ppjV/6D2XLt/VAuArdrvGfC3FrmoYOVqoaF7EfQI13troBYLjkD2mL1MIlirdkZ
         OfOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        fh=8pd1FbEgpcT9IFL7VAnOLZ8c4vNXKGD8x6hfma7lMWk=;
        b=FqdxACvFb36uY+/Lde/3fQQ+ZESec4AyKqUHMbJlPAYlWveil/mJWV2lSEx9Fhz0ns
         7B/sw7WkLASVb7XPHxsH6lfIznNtYH8UIUAofo3LPE1pjw4YfwZPMoalASajqmP0cLAy
         nnwvTtuKg2Iu0bLcS7lhUWtigUzG+W0FUHbZfTduBlPuLbXKXH6IZ5j9l+yADdDxu7zC
         e/OwQRC+3Q7ggRb5KWmtGl6RuxzGJJ7zaX4Rjs7KJeIBEIG7tv5r9IvQOA3Qyfy8dXXu
         2iGWXaXnWR68m4rnVwNcjLhhG7kiZ1FJKaGpBt+u4o73NcPvOe577cJ/Hqrm5my6ORTe
         cKCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111255; x=1798716055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=WSUgAG+kZHEoCREe7FfzoCy60rlZwUVlHAkRDTT40EgLYOZ2i4gCH7Y34gsLLnSDXm
         OrCOlEXuP0jlEealYchoZoysto2Vqv84qdcgkTW6v1v58PSozfo0KyhuKo2QkYVpzyGo
         Nm9xvcDOPUSWh1FULYF/8avD7Ld1bmd16vTzKXhDUYLGg9gUNFTU9MpvzwtJG/P/Ps+W
         JVMJB1g1wKiNKzrjMy35SC5eIqE5xfRuW8cc805f5SYV0ZtxWRCXtCxvX1tGMn7ZKg1Z
         uKj7U+pUP140NS3EdSkTViHa9jaa7ao5r+1j9mYJmwv6AI08XBy3x6Pt8ZMuYnhRf6HF
         mw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111255; x=1798716055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=Gh1GsQK1YlAKDZs8HJntkHH6jVG/R9gHst3uPjrXfbY0p2I0w1v5R9Gpi2v0rRpVBF
         CNcww/jFhkzcQza/gl5CrDAsWTCtjS942WyC+2LEHo63KzdlKQ41CcYtdCr6Vy/NLTf7
         cU+Tyb0tvi2+wAlLVomDWPlU8VSTxj+yIkHXnT+BJMFaliFqlLuR4/4omjvzp+fsGVPv
         vq8CGLSC/b3qHcmhnXt/2Mv6319Bo7mOznFGFB7NEcF41Jh2SaN6EGW9XGXpuyzWzIqQ
         JBr1Fs5QyABEZpgx54kko9C2UMtvHazV2iqCX6bQKa/cIs0oWa2Xy5O29GCtLRood+Rj
         vOhg==
X-Forwarded-Encrypted: i=1; AL+hErEbA+6cc09hRM6Nnw4EyeGrFlPa3WuJFJsmK9YQNF9EZQjT2HejKWy8xkMblwJpDLipNSPzuu3xrvsq@vger.kernel.org
X-Gm-Message-State: AB4q+uHelnXfFuFspX/yuehKN5mZJXGRJcDgsAOZlk5HjCOo7nGt4yJZ
	saAUFr41d+CNEx2gKMtgyot+YXa1cIuwQA95kS54aWpV0wohC3EbQKhYrP5M+dW7ZmOp+ZSkIAz
	cpc0K3/X4qxCvR8eB/qaqfScHL+Gotz4=
X-Gm-Gg: AZFdTZdBlx5w6e6rtzNhZvKjKiF1Bq2Gl81C5PgmUNXe5ws+eDIry8tj6nuTH7YCeEh
	Bzrcis5w+R64itUBEsgtG/93q5ghtN4XFF7bv6C6UobVzKqBtbyQY2ZFiK5eGBeie4NJu1GW/JO
	nY7m4eUztr7NRRI6RahkYp6msFXZatz4ByKoaSpmEXWHQ2aBf5nb8f4TtxQyIuvaBJMZGkjPJRk
	a4v3IkW2kstsCrIIWS2+RBLE0Eigh277GPVq9EkB2PDoe2xLXMC4ZnTlJgNfmB0JvolpqueADYj
	ZcWCaonpCNeGMwLlQ6hBwzKIzIIO+iQCqtbiBz1S57MaCANPJptYQ8CgUcpvvmgbueUORNlRFSM
	QdBh2wo1jEMZCofCLtR64PHbQOy0aJyZgbyDBc/BvoVi4aK5HLF672yuMBZSFKwHOqUNtBbPsv6
	5uST6pY0Lz8FEL7ctUEIIO3ZKm
X-Received: by 2002:a05:6808:164c:b0:50a:6fcf:d287 with SMTP id
 5614622812f47-589a3345400mr8465557b6e.37.1798111254896; Thu, 24 Dec 2026
 03:20:54 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com> <20261223095529.953352-2-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-2-akkun11.open@gmail.com>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Thu, 24 Dec 2026 19:20:43 +0800
X-Gm-Features: Aa3M54pW6aKVwwCkbC88rTf9bUIib1fhc3GSKQad7_dTLBRljciQF4VpxZocFxw
Message-ID: <CAJsYDVJGSQSTKX+nzA98CZMzuD6CPSHzOC4Ngsege-+UJ6_3og@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Ryder Lee <ryder.lee@mediatek.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi!

On Wed, Dec 23, 2026 at 5:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Since MT7629's TOPRGU reset layout is not compatible with that of
> MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
> controller support") added dedicated reset support for MT7629.
> As a result, `mediatek,mt7629-wdt` is no longer compatible with
> `mediatek,mt6589-wdt`.
>
> Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
> fallback as deprecated.

I would consider mt7629 wdt hardware compatible with the mt6589-wdt
driver, as everything mt6589-wdt has is available on mt7629.
You just don't get to control the extra reset line without the new reset
number patch.

--=20
Regards,
Chuanhong Guo
