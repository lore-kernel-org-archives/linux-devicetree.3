Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225962;
	b=cW0ZapkPPgVK9IqvbubkB6ikJUComdCsrfwV2ECx05fwccSdYQ0o0RyHNWhcmgXxH/ZC
	 fGdHB3NRdfF1NAp6m6oZ/E1XRwCQ9WqSm9Zid37nJOIwPq/E4WIQFjt59su2VoihflxJH
	 OmwpCWlzG3ywSGy6fI8vWmz3L56H1WUjwU5RjUp5BCoLDLm3KRoFoRMBKQCdlS9yjjbLq
	 dVq58YjwLu0RI3pAnlCdO5H95yWaJ61xm5WNzJx3+YJldyLeSLZhfZEJG+JGKaPLLBb1O
	 WVwWNSVyVZp98RVS4IcFHHoA7uqLRcDjsUMRVO98W+xN16I9ZeL5WdXKlEWhNUW/KpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=VejugpyDqxrzxPXA7gwWHlsvaeD3f2j6gtnT0B4JSAI=;
	b=euVyGsmiSyzEskrqc7f54eWtQ5fJj9AgMx0W+uNFCmRon/vuTgN+/PKWBmg7Nb+Y68Tc
	 OwRySipWZTAhHPwOE7nvANqLQ2j5SazxuAQXX1rRktuTbSUcd/Nz7YKqrHHhmywHzEozi
	 9IUUvvtFm2d14mk916B/4ab2JgSF17ggOKrlbMEHLsxv8X8JODHAP5+vruOr4fw/WKP0P
	 eTNcv0a641rh3ViMycV9KnqrENuzZd7mCgLYi2Btnw1hGcTPUl1zcLrF1LQ30dZs0MO+0
	 0tiaoryY4SyVTSTwryujLv5yfOEcENUfsr4nmuP/jdPdAwKejXolSXknEdLTEaVf55w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="pdfOac/M";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4B5606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pdfOac/M
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a05b210703so6245996b3a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796225961; x=1796830761; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VejugpyDqxrzxPXA7gwWHlsvaeD3f2j6gtnT0B4JSAI=;
        b=pdfOac/MOjA9hCO/Uqx7gRZq02/IB9jJXCqFKv1dmzU2Mum3fbN9g7Ia3ntFzpDe0k
         CYgJFSax6j89NX/2h6mm+0kNrQFPNyhw1M9cIPJkbJMdTFa9Dm+GI3Qe6vL4r7QZc8le
         rXoIO+w/3Q7jHTszjblMljZYst54Gd8iAid1ShO1+NjCLVI2rkLmDdUx5y4aGuZX9Ofm
         PMjBC/wfp8pVA9GQNHpdGNLPvSeAYNiGOhH/pah6wKBzNMA87YYVjWIe5adhKXfUInAe
         Y7QUVo1I2nhV46MBb9TaA+SL/Vgwr2i42zfi7Nh5HIzSEgV6Mh1mo84MUUV5XNInhAs4
         kieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225961; x=1796830761;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VejugpyDqxrzxPXA7gwWHlsvaeD3f2j6gtnT0B4JSAI=;
        b=KVwGoOE8p4sdOKHjscHZ03/C7iWUa4o00spTKDS8FBUVRHXdtkKHfv3FzTU72ImjCn
         Cm/fSUiLJBTNjfz28SqTOblb8aTFU/cLmmvFBDV0H7IlsDVHh2250vQj6BG3kIjaEhIc
         BUOlN/IUEb+xjTdvCVOWsPfL5UljeunkK9BWMp4SLq1Tlr1SHUcg00WxVgHKsPJXX1w+
         ONuAJRPF/BL/T6xHMTnzJFBZZeSgXrhBnWuh1tG3fAGBiqOBqFXXZv7wPd8ZmcFVZDOO
         TPiNpOERVLoyfciaZ8WKNfpWBZLOxV1RSW6latyl+SKBey2C9hN2YfFW0aB19z/Pk7le
         X6wA==
X-Forwarded-Encrypted: i=1; AL+hErHJ9C7WEqD3VdNgngB2Jxbsth0+6SHO1t35bsktAzOz6QiwLBpFbKirplAmHJSsv3RmRx0t7d4bqdIY@vger.kernel.org
X-Gm-Message-State: APuU4Z+florXYcLov2jLmXGH4igUZjHPA1QgYXo2iFqMBxhAWfQ8xE23
	Kxlv6CX/YNsIdho2sSYgvai+Of7OdEQrlc1WewKG/2nj/b74GQAgBCEavOurLPOaaWc=
X-Gm-Gg: AZFdTZcITkF1Q3nINj+qdJ6qpBfinCV7DR2YyUUOK6PkWTiK4givwXekf8ihnhhPO3w
	Oylf9sjQzYM7EvQ5H0hSgyeurThqieZFxGe6rT4VN2l8TFggpvt7SVhAQUe3JlFmunS1O/C0YBd
	15Je6m+V9zY1WTQ/xNhqypC3RCcei9OSa9EKhNs+bMF5uUj3nsYPpACg4/i2P2LEXVs5UJghQpC
	+vwflkKtonoIWCeBL89z050328+B5jJW09guDTuIE6XVf2KlB1DBv55wda1Gd5JubwHYt7dr2WS
	yIzKdTj5gtNPYCP+XYlrV2SV84CySrzrQc0DaKyfq3YI9R7TI9AM/sNr3YO4yIbpcMqy3w+7/Fv
	nZ5zmuIkWpuSYFvtD46FiYJ2aMQFWW5rfa1U9amH1uS6+2y9D8mG6Sc+i3YlMq4TRY3cR2/bpVl
	LJ5ZZJqKEhdKCaIAmrTusuIy4VeeDVG8o1Otw/X1dB32dSKJmX1vVjjV291IAVzk1wSxt177Ojj
	io0cSDDB5C8twpHc3xGyuUV20A9roNseHYjQl11eWh3YZJ1luWrKtcTdjpRhuHH24laXk5s2B8a
	ims8VIzrcBLhhpsLlrblCVMzIU8=
X-Received: by 2002:a05:6a20:244f:b0:3e0:c102:33d8 with SMTP id adf61e73a8af0-4014c253b58mr46364770637.56.1796225961088;
        Wed, 02 Dec 2026 07:39:21 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8c87343fe6csm22501802b3a.37.2026.12.02.07.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:39:20 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>, Ettore Chimenti
 <ettore.chimenti@linaro.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, Christopher Obbard
 <chris.obbard@oss.qualcomm.com>, Roger Quadros <rogerq@kernel.org>, Aaro
 Koskinen <aaro.koskinen@iki.fi>, linux-omap@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
In-Reply-To: <662dd13c-1e75-4b2a-b80d-bb112560078f@linaro.org>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
 <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
 <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
 <662dd13c-1e75-4b2a-b80d-bb112560078f@linaro.org>
Date: Wed, 02 Dec 2026 07:39:19 -0800
Message-ID: <7hpkvjofo8.fsf@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Andrew Goodbody <andrew.goodbody@linaro.org> writes:

> On 02/12/2026 01:16, Kevin Hilman (TI) wrote:
>> Ettore Chimenti <ettore.chimenti@linaro.org> writes:
>> 
>>> From: Andrew Goodbody <andrew.goodbody@linaro.org>
>>>
>>> The SD card lines use external pullups and so the internal pullups need
>>> to be disabled so that they do not cause contention on the lines.
>>> This bug was revealed by correcting the effective bit mask of
>>> the pinctrl device. Use the correct macro for DM8168.
>>>
>>> Also fix typo in comment SD_DAT2->SD_DAT3.
>>>
>>> Fixes: 86800ffe84055 ("ARM: dts: omap: dm816x: Correct pinctrl register")
>> 
>> This commit id doesn't exist upstream; it was probably from a local
>> tree. The commit with this title is:
>> 
>>    158ecce9c32a ("ARM: dts: omap: dm816x: Correct pinctrl register")
>> 
>> which was merged for v7.1. I've applied the series with the Fixes: tag
>> updated to point there. Could you confirm that's the commit you meant?
>> 
>> Kevin
>
> Yes, that is correct. My apologies, I must have taken the the hash from 
> my working tree.

Thanks for confirming.  This series now queued up with that minor fixup.

Kevin

