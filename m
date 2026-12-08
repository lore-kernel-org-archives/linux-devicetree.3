Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753353;
	b=OYYgQ0e0nDZZELW2vZVOrlriZ7JBs7VnJxNaQ6e3ukO573NXZ2w224O8hDWsIf2+AQSx
	 3Rj/YDclymw+dpzIkrAHmWcPvUxBwHtFJmEMA4h0mj+4/QIeN9EjEKwpl6l3HvOUBNjHc
	 wWOxm/HY9HkpA+JMZweB1txCfKfBMAha3LvoraWTFOFlEiNWEE91T6M1QCTZ7DNpc8a40
	 ldFn3/EaNKjOeBjlNyrCvcRKDgn8KuU6R0EqoWw9z4SwkCzsyZ8ucjyHZP753j1AFOE6K
	 LSsjYGaft6MpNUpfR9hOGIkd/wspTR5KFLELoCN5IIufBusFLmPoBumNPmrLxHgv+cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
	b=wBR3GAEOVYkHZhJPO8ZhUpUoe6CCaGf+Az6su6TBG1tL20J99kW76EH0yAfgrws18B03
	 mIZN1OqlNjYdATLAfUYGWIQfnGGL0Ld0PMwUUxAyOnYuarEAsR6Wn4CzyzcvKiO5iqdBs
	 eg34ZdXWgDrx06aZTgwZzac2VaI+EXZhxFMfUUcscEZYJG9pACcSslVYA6GG2TSC/Ly4/
	 Vr/3lQEjt0v2AyOxR2fXzreUcMPsE7km09g0UJ7PYRlcLOENVIDwNxfRnoo2ZeEOdp3xV
	 P1AWF3m/B/xjEKvehHR8obHNwneeNHWbS0j7VbEF9vvxwaaj5pC6jToJGmrfyARcU8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="LBnU/1R3";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2849606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 18:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2849606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LBnU/1R3
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4aa5833c263so105708f8f.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796753351; x=1797358151; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=LBnU/1R3ZPZWnRZNbfMKWkaYR0uRXWZ97QjFKIKcA3hcJYxAYIT6Uedbx/56M+cFOK
         0SYFID1/SHTGnWhMBtxXJnE/A8IBvph663GclKqfGv++r1z5dpFJTSCi0Pn1fne9M5hX
         QN4LaakVJF7xnkt+NqKstGo0G08dZSxDQZAJMkFrz9HaFgCsMakr60N/V+x3egOjmjt3
         oJRlIzWoPdy/2YHP/tIRJZIXgyRJy86ItuAf+j66GdFHr1FN8ezm9q6h6OWlueFBABs8
         nULcqdwAPjLq11r0uhTSeIICFYZLgtAXrtQn4++Hyyo7J6iqfy1aaPj+RmsF/gPxccSS
         6ASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753351; x=1797358151;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=b7ZHNHtjNLL37qWeOS4VOxBBEriNiQ1MjJKIzMYu9OnI/HAvS+WUGPjvA6vjl6xdwT
         leOwSOAKrmTsdUdUfUgZhOZjT1JHrSGmAj5X1mJuH6jhWHoYWT5g4Hx874HYVzzD6qbO
         kTJW4zmMngQRQ5JtH85mjqVkD7tU3o85bQlEezPw1tiGaZGIIWXUbiccEmKn4LjNpcph
         v+4clqkohRI06KS5LJXvEncYEacYjERZjGjUVCBepOhB0KIwl37Y7P3UOJYCIYv6Lj5o
         jAyfdaWdO23vMd0OCNQUbGY4Br0+1Vm/deKP5sEuKpwEkIgYWXCP1zwtxymFe2a1YHEs
         zIyQ==
X-Forwarded-Encrypted: i=1; AL+hErGakSSXsdGYsSUbWKUUivD0P8MDE1Txdxl730YEbBwMXDjrux/uttpXSej+QeWEjGGW1l5eTCh6X6te@vger.kernel.org
X-Gm-Message-State: APuU4Z8vPU97OeDAwbAK3IHNiFuVT5tlctSiZh8kfQ37qvqPNCoiwjQd
	ST36r5vc1Rn6GlTjmEsJOvInY+vCBPe/BB3F3x1EV66toBIlvcPPfvvBx7nJy9fQ/hE=
X-Gm-Gg: AZFdTZd4WTbhoKW/qQhF3Gxr5PIVW1YRse6+uxV6RleT7JlGZpDIVMfwRxPIwl8n0JH
	nY1sTOeUajh16E/a4NjWhXPni9uUq3Zdtszqjnh17LQguOcPNEJiVojvIQPGlE7U0DNNvZgtFE+
	HbORSO+0ho3r0vToPzVCSbTB32QHbSMoKVvt73GCnTL+xH4V2QfePznIupCwFew6JaFg5d9Y9K8
	rx2U4VudfP6Dlc9Eeq+ls9MnW2aJ8gqAgrI+j9r2FPAnyFuD0/8k/NfVnskAR5o16TSU4nurglP
	c85faLyKoBX8VdL7KCd3mm/K2QZbaZtvfQrN6J7+5jsPDcBV1YlilMz7Q3ZN/RePipwBPcf9Z/A
	rExbqrmNKxBtsIndm7kYrqbSEQqdprqvPXk2B0aYDrcAxYuQQJK2hfQDbqDk9TtNfUsTpWLfIHC
	pSsGXWyzEAwf0NeokC+kUCbQSmjDyeI4VFVOxantBTgmqwQfiDfDeroFSTiW4/7b1fihMCF4lOn
	cSOfKi+VC5cuc7GznaooTZG7h6uVR8IgojZCHtti3nVyQ6aF6/pPoLJY01gU5PzHBq5iKSiDGwx
	pNcgcvBth6tk8KnGZQWlS3a7o3IQGguCq8P6kNoRgBzvzePcLaFkc+0=
X-Received: by 2002:a05:600c:3f0d:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bc0ed3d1b5mr2615025e9.21.1796753351096;
        Tue, 08 Dec 2026 10:09:11 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc0eca7d13sm3110875e9.8.2026.12.08.10.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:09:10 -0800 (PST)
Date: Tue, 8 Dec 2026 19:09:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Joonwon Kang <joonwonkang@google.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Subhash Jadavani <sjadavani@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
Message-ID: <axhGlm0Ju-qFYsfm@monoceros>
References: <20261207221902.1761867-1-dianders@chromium.org>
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
	protocol="application/pgp-signature"; boundary="u373kyqiogp3jmtj"
Content-Disposition: inline
In-Reply-To: <20261207221902.1761867-1-dianders@chromium.org>


--u373kyqiogp3jmtj
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 02:17:55PM -0800, Douglas Anderson wrote:
> - Remove unused headers/macros, add direct includes, drop double blank
>   line, use unsigned loop counters, and rename platform_driver to
>   goog_mba_driver (Jassi).

I guess due to "add direct includes" the driver grew an include of
<linux/mod_devicetable.h> in patch #4. That is wrong, please drop that
again. If you want full IWYU only include <linux/device-id/of.h>
instead. But IMHO better rely on <linux/platform_device.h> to provide
of_device_id and just drop <linux/mod_devicetable.h>.

<linux/mod_devicetable.h> is a dependency hog and I work on deleting
it.

Best regards
Uwe

--u373kyqiogp3jmtj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYR8AACgkQj4D7WH0S
/k7s3AgAt81JPq8V7E5VAX6lKmUxK9/UWJZHhq2d5+JgVgxfjP8gHtkopF7epleh
qzJ4ODeyuRqv5NLBbAXSRQ6Lu7EPHFRGvBw53RTexqvpSNkecoQG9OSa5tnklIHW
YoXs+KhtBUt5Z/bFGSfwiURj8ASPA53MW6fAZYX3qjTHH2AWbyQ3AQZwLV4vch9Q
KYuPqKRyfpvDCvnw8mQiM2sgvgH7ML270RyPMXj8uyuAEM3f/gKz0fDh+33kiGRk
udc9YAfHcJc/chvQ/cVqnBjp/FlSKifzJeQGHtHRpnCxC9KMsANgfBpQF4xpT1UW
BotxuTTh6P/ih2egJgQF43iXZ5UWqw==
=ZVAE
-----END PGP SIGNATURE-----

--u373kyqiogp3jmtj--
