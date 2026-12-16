Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413563;
	b=K5EbPRk93vfIzBmZg2vecKGPGmdyZ4bnrIq/DXv9Ihc0A0JU5lqziDJ/wkBdcdMu1PhR
	 FilxVBxoZ6TahxcpEXid27wKPFhatJ9tm8tdx6y1l/zdjlcGrtXeJ0xoRWtH/I4I15UXw
	 T6cZaG6sqBFlKMMbaf6RNmAu/1Tp5Xfb4+SpMAvHqQpfM+w7vsbgf+ZAsRA+dzSQvNZjJ
	 Bva2hNgnsCRzbhkkj42wzImdGCPTvCl/byOpfPAp6vPvjPszCvsqx4ffIahIfK8Q1jho9
	 VDUSk+kzTiKkdV8ET/jCx0BBa+rfneqBIvEUHD3Rgb1awyQYxJz0R8Tr8OEbSYtJvRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
	b=ibvZrjPF1QNERhpYHDyUqYp5gLAiPbG1kM+nXFsTN4Lj/8jJvO8MdFs73sN3Bca3osCK
	 bN2CG2mWDSJiL9zWMwHxTw5PiOY+dJal1xNwXOOuz2+HXZzfFEbcUveScYXjfGnbkHd4Z
	 WIRxhcQX+1WXeTz/q3CPBcULGeZyhOiDY8VUdwyr6BzcSdLd/S1bJVV9GF8rfAYGTRe2h
	 2+bWEmJa6sGki5402PeVX8NAKOXhWeWuBWnOWGOhqJ9RN5f7FHfRmEesjBZ6URtNvPuZZ
	 O8VhQCr4kwvigbVHHyAl15D/cbXa1McvZOb88pYYtRAukJeVBtf85rFnHrgpNX96Q2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="lr/dqUBj";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BE8606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BE8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lr/dqUBj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so16302535e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797413560; x=1798018360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=lr/dqUBjYrsILFOSEJWTun4V/4AGjLLVh46Sxh8kweliujYGQYVXVmwviSYk9xYhGp
         ESUNCDeznZm5KTKilqD4H96Xru7UoaZ/+GsfKMvnU3vrLX0dZGck+TrsOCcs5PlajWDY
         E7eRH8vZw5B2DXZpDe7ZAZ/ffT11Y9ntE2a49PPdruvfujKYKv8xIbTuUcGUl2lg1VtN
         /UBmos3irHIJh6fGAScej6z8uK3QBS5X42uK5j9C9WuCx2DrMbgvM7z3kwOPkrt7PG6J
         xHeRfg+7gRej3ycoTv/TH+AmKR4i6Ha0rGys6Bs4a4Ub9HoM3UF+kNpbRPNNa6f6D6nV
         YpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413560; x=1798018360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=LAFN0JGotrniBAZ3Inh2INq42QzH/pR+VV2isyXrm70mhQTTAxQ2bHii7/3nb4XnGm
         MCxXOhzt0vDSVtodixyhel3YME1sK3UP5u3FKrwHASF51uQsNWFglGXqU3gXdwGnmc2K
         cWUkE8a4Vvhhei1VN+Ux1JiVGxBaMzePdVR4U6PI8ROFtNIrbJtXGT6KKvP/ILq5m2FX
         gf2gHnfmMREhB441q+YL9R/Jm91nwIYeNYfsZosi/Ai3MkPOJwJfXnWqRP8RE2FXPk9s
         8mG/47D5tuUo1bkGMrnnpp7fG0Q5hLimH9hCPH4BYNJfVxh8WWG4OJcverTPMuH0c/a7
         WDRA==
X-Forwarded-Encrypted: i=1; AL+hErHmALcQ1WPDLZtgBhNg0Nhr/8k+yrBIYD4j3Liryp6as8YdMh4BAyMBFTZ9X0hYyM1AS35J3wnycURf@vger.kernel.org
X-Gm-Message-State: AB4q+uEb0hxzIkx36ic9NkjwQQPJ+Vuy9ahWuLJliUolZvOomuC7WEUM
	OILbfOT9yPhjX2s6WOSRF+dZ6KOzGFglslMfac8N0Jq0KwAG8nuDB6yw6Pg0zqExYTM=
X-Gm-Gg: AZFdTZfQqRhPCC887NHxUSfIfVUy2cx1rHTf9DFczIOXn0a1+Mz6lKGXOGMa3s6iA3c
	32CE64RBKjzUPh7uPXNjd8fsrjfR5l1gAYOCBaPivCI7h4mmMtmq/0GTyOx7jU4a0Y5xWr1/6Xl
	vx83LSh/+XK3xIinY9CUvF3EynpXZJnfcDR1i2w4aaaOAL6pVYNTCjJUzFcaKzGhFu+MePNiDsw
	8vDnBjGvLWr6QaAwOc7ldr4gw2KO9/uraD5PRct6bJ/yKgP1mHmeBkrtZ+NlL5Cb0CJC6CkRkg3
	uxdi+bVRovuZM6qPkU4GZPEmAHwguzHRwJrTYDi3KGAuDr1wxuMJRu3tMN3TDUkMF6VwSOQQvwv
	FoOv0SzI9FtHbq1DdfIlUIet+fBoglABItVjltvCnjHw02kF2HkZalejQd3rgVJK0arKGyZPJQ4
	ahnGGJwDtT+WFmJcEODGaUVr2oDfBboVFzU/K819eRnwCvZCJovyRDVIzzXov9pIyEs0YigzMfH
	rON78MrHtJg6G91DP+oYkdXPIBBHIoVVHV1wvzt7g4qJqrYTpwtrI9+9/myBdABq2n0jLFKRf6n
	2n8YOgxr5SABYPBWMzBIctnHDRLb8ZMSLwj665JBfpXBf1F2XN0k51JUHpbptMevLjc9oyg8+gw
	Fi657RHVd4PbIxf5vIIyx9hUAX3v97cFPlChhPw==
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr33149805e9.1.1797413560359;
        Wed, 16 Dec 2026 01:32:40 -0800 (PST)
Received: from localhost (p200300f65f125a0899534a4ad1e99e51.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:9953:4a4a:d1e9:9e51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm146525035e9.8.2026.12.16.01.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:32:35 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-iio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
Message-ID: <ayJaAeK_1vtuB2y3@monoceros>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="knwwmgmpq4vu4lgs"
Content-Disposition: inline
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>


--knwwmgmpq4vu4lgs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 06:38:07PM +0100, Olivier Moysan wrote:
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. That file is about to go
away and <linux/platform_device.h> already gives you of_device_id with
less dependencies added.

If you really want to do full IWYU (I'd say: In this case don't, just
rely on <linux/platform_device.h> for of_device_id), use
<linux/device-id/of.h> instead.

Best regards
Uwe

--knwwmgmpq4vu4lgs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiWq8ACgkQj4D7WH0S
/k5DFwf/X8eV1qVojShL1m7ZzrJfQ6cch9NIzYN1CjnIAKt33g5v24PG9AuLHd07
aRPVIAlEYKFP0xIT5cTlLQoXlqm9/rrYe9MAohyi2VKqeUTuutvkyqY6hl+C/yIQ
b128Le8789EV4uJjXnd4T66ww1kf4IQDu7mWHlfxANogTSx2R1DEoTWt20whqARe
PuHJGpOPB0O9s8m6KURYdakX1aU2IeGhlCpEiyWL+rxcHMBEU+rVHlxjvCL4/m6K
F4tTNDZ44aEYXPWuEm8JRfFOg3q0+hSxtHAp+5Q8L6oLc2dXZa84h33SUx/NOAgR
3zeY7h4phE9/CA0D6JpXKYFW1POpbA==
=bc/u
-----END PGP SIGNATURE-----

--knwwmgmpq4vu4lgs--
