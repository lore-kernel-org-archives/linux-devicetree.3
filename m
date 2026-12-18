Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614314;
	b=uGl61heJ3Pm/R0aa+bVgBEbamg68TbwzRWfBJnLjrNJHJkzfWU7he6DfmbWC4XV+71ZS
	 Pnz/kVtbfPces1gXRDmYoxcoFG/9nnQvwDX/8FoFZeNzEuT436SF5MV6eL5jrNovdFgH2
	 IjqiAp4OSTUR26mxzYRofl3VjWDpTPewem9j7Z0MhoJFIU/H9bQg63hubXF5OXtg6eDh9
	 2WKByI5ZgIcFnn2BZErs/pqjI8fhv5hTkWS50wkfKUwNOz6a09pyX5/y1mtFV2tPZK6Ka
	 GTljeugOJ3Jx6uFj4k8bLpkf1IhByArDmsAsbUesCUIkkREWhXdSReuhqnMWe0fuoIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
	b=Pt/KZRLHQs8WBYqr5hlag0x7mnC47SD/68bQ22TUaSNtkBqS8cULUBg6UN8HflBwf3Cl
	 z1JDs1+9X+rlqiJHgSmRzOOep6M7aXNCrejNczRkTnUm6A1n1V0KsRm6wT7DAMk/y2NEL
	 NM1e4gc1pkWhaAYDHMZUwIrb+nRfDwPUynpMANlKIG0zSoNqB7vFzREkp27WhbRdQUeWW
	 Z1/f0r8E5L5kETWOIAfAXivsxeGwiEd1FYA6z1nSuddpQTWGUQCZEja7J3FOsST+9EU5r
	 lGMJh3P2kC8j0ZTTffcgeTnz5MdhYrc2N0tUBTGY8DjJSuM+HkRmUjC9kg3/nsY0Ciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="b/w8mnUa";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CDC606A68C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CDC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b/w8mnUa
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso18766155e9.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797614312; x=1798219112; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
        b=b/w8mnUaj9bbOhdg+xEsvd3W8mDV3pEwOUaewiqcHOUiQ3AhFv2YHxqzl3mVpbC0qj
         1xRRN7D8Tdv44ydgeaYq6wU5ft/raGrKEPTh53FsbCWauqthjE3YiTnkey0oWQqGd8ZL
         BxwBO6THCny7OXEzk5ZhZtD517+4k5uarpeq8zw1yI6X+a8cg58vXRNTtqFpqvIN34IT
         w1S3Rw0heOQB14NR+TzFPmwc88Re9GYm5R9qeBZKThDk83u7oQ3oVoNeua9kxFS8vUjJ
         uhNb2IzNBb1Nr9j0PjEFEDJGANbcLedogdPFvj9NYcRcbQUdbsVcpLleDoLirOwfaLjZ
         R7mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614312; x=1798219112;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
        b=NZow7q6dq42FXpP6it10uCnpnDPSmbQc01zZkfpiBKYfDsygt70Lxj9a9qT1eFvHTx
         22FhilSiRcfcFLsWpW09+puquJnPjMUIg9npTvmcWp0tZy3N8rWgoHQoQo4PmU0ifZw6
         CpjR08+knTBqusq3UTOammA8BDfA+pxNSp28/8kqFarNafo9TVUvGL7zoUNWhmzeZHhZ
         1CNlvKzyh6eWGsFRgZm/cne4qGnXuHe5H+V2pd1pXpLkqLYExjkQeRsm2LPcRya6Wk+Y
         GVWQNO70tNyBF7pEFEFBJWCH7qr65TbViAgJpNlyrLoqqaQMOwXxKx891LAmNPSbTJd/
         sE0Q==
X-Forwarded-Encrypted: i=1; AL+hErHoiEFGleDDwrVsRkaGZyRlxQ1ABpTM+k8mG7cXYcer4hpHTw1i2OXgMMZe6vLVUq5Aub103LGLwjzQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFjJVO+5TlNHeD5+mPC8o74pzYpwiRNiOPCiMOLWNHzyg1tJX9T
	VdjtcmSnI0taarjKnXMJ2wNk9Itp6g5W8qw9RYV+evRgWevTV72b6+bBFb+Q0yfu1xE=
X-Gm-Gg: AZFdTZeYjojn6Isf0WpJt/Or4qaqNgzOtTUHT338G4k5UabKOKy9C/1ZcYE++jo8kpm
	7v/16hnzj4ucDahjn277PDxUYNYGhD7G9HhC4mE2Ypa2EMSMMYBcExKXOSTyEsiHTOhv/zMdSEn
	pd7N6p1jrRE9SmxkbUfla69JWQMi12ulAT+UH7+tR5qCfMH5pokWoLi0axFN1rA6Fbw9BRQhsxb
	hBZxr5Za9QwaL6b/WecmzcvVXrXwSBZNnf0HHGoE0BxhiJoZsW8Z2OFn5QYXbNsur8PpTiLGiyF
	fPbRKm6UzHOwS9I0BhAjV0UNzWs3cfeKCjbmtS6mc4Ie8BdvUyN0B8sn6R8axMHhKh/kHeKT/WV
	Q1vP2I2chQXlZhr4I1O1tXuOyqEN8pJZ/H+6Vskl0v2qJMH7N6G4t2M2X4Nhwk2ckb2SPVc7dsD
	Xn6a6ccF5WeklWCRQd7gSFGOqzfErTTXEhwyHSorbSb2XeNh1D1ZjhPQ02bK1JWkA5MlbcfmcSh
	hY3nY+UzOL2+rwfYS4LsOUNF4BkWUhtbWR0ADCkypUnH+KFWegcu1qj3bCLKyxF5++T6INMH0CT
	d9w5NH3YjgeIYhuubg+jWoILvOgfWaNMN7dogIH//OAUbk6DEVVMlmWxgFIHqc67ozionmmkBjf
	W6FdHom+JbpCyEmgyQBuVrZ8k3gG8ukrD00V2bQ==
X-Received: by 2002:a05:600c:1989:b0:4bd:9057:57c1 with SMTP id 5b1f17b1804b1-4bda5ee383bmr50399465e9.1.1797614312556;
        Fri, 18 Dec 2026 09:18:32 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm10541543f8f.6.2026.12.18.09.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:18:31 -0800 (PST)
Date: Fri, 18 Dec 2026 18:18:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: michielvanbeers@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
Message-ID: <ayVpQGGG2SibpSlD@monoceros>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-2-812e15abee9d@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5evzia5wwgdzzyt6"
Content-Disposition: inline
In-Reply-To: <20261218-max17135-v3-2-812e15abee9d@gmail.com>


--5evzia5wwgdzzyt6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
MIME-Version: 1.0

Hello
On Fri, Dec 18, 2026 at 11:22:04AM +0100, Michiel van Beers via B4 Relay wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. You only need
of_device_id in your driver and <linux/i2c.h> already gives you that.
So there is no need for a replacement.
I wonder what made you add that in v3, v2 was ok in that regard. I
didn't spot a reason in the cover letter and the review thread for v2.

Best regards
Uwe

--5evzia5wwgdzzyt6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslauAACgkQj4D7WH0S
/k4czQf/X13U6ff8XeCHJu/LYfUnLodRA2reBvWWK9YCTYFUeUUcUqYUsINGW7Au
RB7ilAbOEYu+F64uzVxUBkxs4+ZeOermGZVQOxcIBnrqXmOuQkcGL8iO5Y65gb1L
eWV6NYMvEkBf3M2IlZVOfefo+A3xGJ/TqKLntz8Xm923Xj5g0g55zl5ZqxBW1MnY
VVanhlsKxVoXbATNFLDZsdxY797oemxzIQbkKuhbvEU5h96Iuk5f5NEfCd5pe3iL
JHzri5W+H/5y30z2SlJ2TYAHOf+p8jQS9okF7wRq+H/gCvV+IVW7rv850dcu1RSO
BXrRZ/gXodwwACYe2gBLTBaBGosRJA==
=3JmL
-----END PGP SIGNATURE-----

--5evzia5wwgdzzyt6--
