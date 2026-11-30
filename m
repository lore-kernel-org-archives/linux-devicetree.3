Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031386;
	b=Or34zNU4MoCXK3iAflVdIqRxUauh+Ogj3hUAdbvZ/p+9e+SwMo1k38wPR8Owz3cO+F2n
	 dwgnzOXvJrgVe6GZgphvIyUOgv+prgztDrjxZmrlUAUVdNw8y5GiXWddpETeGr0sxfWAc
	 SOmJGGrK8FFTqtMmPsMzLaWdkI8+c1vNiFW1Ciz+PjMuofKCQbuH7D2iKz/9Pta5lveB0
	 zOlh9uOnzQy+R6JCJb3Ile81FmV6QsMFhUcgvQZhouP1kdd1o11ayEK38mAQV/7TdjHeJ
	 L0lNzwFQECjUtQ4fXd0xP4K5IQLpKA+Mdr0lR1s8uU9suK/iIl6YIvYk4Mnc0GQtgVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
	b=DyTVuVOX+l3pKSeI0XDoXQGsA3WbbtTH1EG132y5+dblcZLmNUja4Pu7gfv65CuIrsO3
	 GryMxjCBmyJ4CPIRVJbnQoBS3qdyFcoQFbeaYvCbyT9Ou0ZHnCuBvJbye0aEMnO78UDGl
	 jcrYGRgW+T+qzODa06CN6ac2aPH7dpe+n5EtlGoc80uqFooGTj2Ivzq7zFdy1uDHPfIaZ
	 vxrkq0Z2+YXYijZsvE/JdwSM58/5lq0DdQrOzbdOJVVgjdk5o4ktHofWPREPHnfPwx/Mr
	 1FrQbgDQU21MJ2C4Ro06FjUynBzn00GiehMY/OL2l659isWUmrdXnyHzn2iiPr35VNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9spRbXP;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739FF606A33C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 739FF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9spRbXP
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so92777625e9.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031385; x=1796636185; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
        b=l9spRbXPZQqW7xYlyQhH/HoPFEwIjBhh3B6NoanF3Na5z/cQqN2F9nZ6vH0tmsF98i
         s+l1XzpQL7TgUFWndJ14FjXyGgXke4y53UpRUdXcvKjc6NbYBIuruAdc5VDgPyzLOXDU
         u5n4IRNFPoNOZ3JBND2eRl8mKKJYe2PSOLtnwdFhb5yyYBjZIm3bYEg3C9tasaHgLwXL
         1Ccjf063zzy7eYCg+BXPr355zFixwUqpuY7yHXoJgavtzp7NsWwUVmuNxHMXFWyQ5JJD
         Isj02VxFaGf4pQdnpB7+Ypn/snGQzPL10izcIiIJJzSjmtu7Rn95MlmBoKkd9LYurVtG
         3vPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031385; x=1796636185;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFXSRwrRfRzERi0IU0veRbFEZDnMe5mBUrBtw7Yzy0s=;
        b=wpAxNh1X26dH5lC99jS+B2toRGYJ45MwDmWr3318F/RUBNuN+tp1Tzx3Lo+Mw89auX
         ezkcKQSHXwaosU8cuPlgcJ6lcni8pdB+MCXpcXgNaUBKvQQY/vUTr+P8iiiS2fn0cLpE
         YcMgdx0MOg3mDzXH4oH7h63HInO9eICPLP5oLPTy4v0vYNhLGKQUn+RUWn9I0I1GgJBa
         sVfNQyNlq71qy1l8KuVDi6rGDI/8BqBkjAvah+DyeI+VFa9aEcx2CrJ6MO60Ctlv8lAt
         QAd5+8yDFmclC4aJYl5HqhjpmiqTIa9fLi5uZIRjrt1s3ocndA44RYKtf+3eV+uR+BMQ
         iMnQ==
X-Forwarded-Encrypted: i=1; AL+hErEpPmDQIVSU6t9fC83IXBg0g5D1Mb45y8KEGxyAqJvmclHS5n/iGinFXPwXCQFf88lK1Ge2lp1xFhCj@vger.kernel.org
X-Gm-Message-State: APuU4Z8e0o0Wu7b1LnrGj4FeUArZpd5jWLCt4mAA56fa4EV7h3g13aFy
	5IQCyfonE0/FLhMbg0biBADqXtVPJZQhC1SyJ0SKUvCf7Sll/30zFuFz8rB4gtfx3tc=
X-Gm-Gg: AZFdTZdNVqnxskp04PTLP1E8U0o+Ba2tTxljaWVeNUwgXlPKrb3jC2U0rE6MXR808KL
	iYLY6ykiLMBIPlg0p47IFZTi2IbB1M6I5g59mUKAYR/J08u34zXoUPJNv8glXf8+1rXEc3CvhN1
	vy/9DyjpE7oCfIHwDJSCMraIjhhYTtplP87rzDcAkZfnufMS9pJZMpFq40vDwYr+ViPUdYDhMiW
	JEa+HD5Q2FWA+Og+VovnuvCWIhTdBq0xKwBupmRNO1sq8xrWmUYtA4mm5ZTLKpNqsBV3MC6nNvi
	Biq32CGx6pMOSvBHmZQV2+77RL6CxCW18GrMr64JX0SAyBFntmLwIWdgApylbGdx89/9+cX1Fou
	hD1AZvFfQQAMqi7LwWpXWm/U9zvY9dQDxqwV7xJWmM5faa/sPE+T6+PzNUO7Jgc0eB0jVjbzACk
	U7eSCndZU297fbaCODxYq1NvAqPGlv+E7G52MPbHILIyhUmYqLqPIDzpo5s2whqP/ojyNG283ki
	2Sg1Cny42X8+QKxGJ3bWivNkt0j2RmPfSq9KeK/UvAWsKgpAHDQFJWJ56ofP+DxqVIH66R+mGoY
	8rAFcwQPpv1gw3CGl1ddzEEWZBiNOUD2YzWkptxiU5odRIArI4pQvrA3YOw7IBE9aHx2zSCfmI0
	pzlaSP9rknR+06LyerL883rwLChF7L3tSmY/W
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr623049935e9.3.1796031384768;
        Mon, 30 Nov 2026 01:36:24 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb90660cb4sm901500475e9.2.2026.11.30.01.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:36:24 -0800 (PST)
Date: Mon, 30 Nov 2026 10:36:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Henrik Rydberg <rydberg@bitmath.org>, 
	Svyatoslav Ryhel <clamor95@gmail.com>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/2] Input: add Maxim MAX11936 touchscreen driver
Message-ID: <aw1DBJkxptRqqwJB@monoceros>
References: <20261129-upstream-touch-max11936-v1-0-6f98b121b56b@tsv-stahl-riesa.de>
 <20261129-upstream-touch-max11936-v1-2-6f98b121b56b@tsv-stahl-riesa.de>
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
	protocol="application/pgp-signature"; boundary="lgf5vtx7a63axtlk"
Content-Disposition: inline
In-Reply-To: <20261129-upstream-touch-max11936-v1-2-6f98b121b56b@tsv-stahl-riesa.de>


--lgf5vtx7a63axtlk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH RFC 2/2] Input: add Maxim MAX11936 touchscreen driver
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 07:54:49PM +0100, Patrick Fischer wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/spi/spi.h>

<linux/spi/spi.h> already provides spi_device_is and of_device_id
without the additional headers (and thus build dependencies) that
<linux/mod_devicetable.h> gives you. So please drop the latter.

Best regards
Uwe

--lgf5vtx7a63axtlk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQ5QACgkQj4D7WH0S
/k4f2ggAgrYCiVrReBClzX9tXpyN/Z1+tT/fvYHL7HQWZLv7l/P6RWMjxgt7F8NJ
k6WiqxVTjM7xd9xKISGPsOfOgHcs7yvCosT+desh5mpes8TWqfRt1S36xwl67uKQ
ab68V0iP/bG9Va/qdsjbcKeINVyUbhUXYzeVBmgH8Fwr0gVLmeftekGsviqb20P4
qNW2iafXCeXZ4q+kEg1SAkKd74g1ANyLYW6P5mfIwLEltW+CelVBRTIH3u7Xcick
b4n4/8Gn0qxffet34jwmLWGnWcwKapqIe1VFwrxHifW/9RhgKPxZrdKCnpjcJ8Vy
7XbGYIDjOxstZMx97fD3DqKAlQbm8g==
=2snB
-----END PGP SIGNATURE-----

--lgf5vtx7a63axtlk--
