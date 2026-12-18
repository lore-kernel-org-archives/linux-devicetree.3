Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613877;
	b=rlV51Hh3OE4XtNYI1orijH4dsacLJUZ5XVVfkw7aW2q5SDmNJ+KzlnLNwtUgWMlGlBcV
	 x5iVmBjGTz5gG96AIi/Tk98AU/hpv3zZQ9O5mlJjX/miOedOE2TRsx7Uu9/928oQ8QC/p
	 QHKPYK5uWnFRxoF7il5P6B6i7ELHCzrmLqf6JWkPIJnoSpCchcaMENSyj3vYKxdHNiblF
	 hIe+GrTC6hY0UGbprmnkCWlLQ+4NF/CTRrPC76B99DM3JMfS8MyqYX0xkczWMny821yxN
	 Zc1vYwLgXBsk6RdknacxfnfE/apDvAgDnPeyD6Xn8hsZrnxKlgqbt1gps9KdkyzfGwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OfKZ0ReKHj8jEIyUmZ3+LYLbRgJ++U7nm/QOdo3YC78=;
	b=xh7GCqZ3SG1hhwxvejElRy3DLJd7vZKdfY9MjpPH+I92TXFUzMb3A8jchgOQOn3mgr/p
	 pxXFDx/MjgBBnDrMxe4Gkk8UTRH02Cc6me9pVq0IuXSjB2YJ588uXLR/tSSSaOZuzzhRn
	 T6TiEvs0sSJM+9vlJH1koQad59N2LIhGzqNtT+lFSEwYqvVmtxSXpVed7tO7hF/bbiS7Q
	 U+l93oDAd6874ei0sjS3rNntQnjMQFTe4xcELfRaPV8xPYK7GrTKAWBK7K0LvSwcOGG4C
	 MqzzdRtFgLJ+KLcVs1vY19ifSkRDdGehKQgE2J9/0rJ9X6nRTJ+uBQOSjx3tT5HgohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U1D6wxuG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565C5606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565C5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U1D6wxuG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ee6f64b432so28354f8f.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797613876; x=1798218676; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OfKZ0ReKHj8jEIyUmZ3+LYLbRgJ++U7nm/QOdo3YC78=;
        b=U1D6wxuGC3VyhvGWVb/iy7sRAg1zcqbFoorrUXwtK+EW5NDWtNL6R0hiqRZLR7Tec6
         fZV5U/JZQC2KulKvutpDS9uoFhwlUCCPKQxTvmcdWxN6346+wjBTjAfLLhhvPod1lNad
         IpkmDcD6VITgmOWtjPXR+G7pj4B2fg9SLouoTDSOSHpWUkgDZbShhtzQFPfgIBGMZdnM
         n80nbmPDWhUBNdXVl+DPQfNR8hERLGWJElqBsussUiR2ICn9DXMCUINzWsMGye34toae
         2WLl2bD0/qsonlRg2oBSmOVnickaj1W7NKDCtUy0UaYIgY+aI7HBnV/QZ1Bw12xkSNl0
         oQRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613876; x=1798218676;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfKZ0ReKHj8jEIyUmZ3+LYLbRgJ++U7nm/QOdo3YC78=;
        b=h+/9TDqcMUz6lF7ZDjkzw1w9MDpr5Wya06eggfcTTBoi9F6fKSTTjZBPvve3LxuveV
         AkfiHpLMn42q84Fb1goSD9je4pQq0PPQz6jKpxoUYCiAe/UGDas8jWeIKno/ksRToDG5
         21hZQQ2AEbHCYyXd5lwU8gWgrBSZuw5SB92MvZ5S7vKdiU/bF2SWaYjiMofxpmZWpttg
         BRZcPH3IgvKFHwQFcckuzVViGtKqp0xhTsP08toZLdGQ1baliVCVFKw9GhMT5fC6NhTs
         CeNHAJHovo212ady4r3uK9Eu/6G0cDxvcRDpxEj/JIH2Z1AnyIt/9dm8tCVyce6czshs
         /U6g==
X-Forwarded-Encrypted: i=1; AL+hErEUUYoLdShT1I8MIX0H+Sl3OMYYTPBTN++iEPQfqgMszqzlGTppJeYzNH/6waTrEiO3SfTetfEVPJ3d@vger.kernel.org
X-Gm-Message-State: AB4q+uFUQVobfRXsAGrBJSWQz4v5t6Jee4X20FiwSeRmdWQPatlxKSPw
	NwTuTUTQsk5U0O3FmYfs/H66OXKKjdyQ5XTThSc9oX6+KAqqdkPcdzunSpLXD87o8FY=
X-Gm-Gg: AZFdTZdro3A8yoL2Tvp8ecoQIPtQGOmVGLrrSmhFAppMsTU1VRwXZzonG7XHlaon9lT
	w7N0JDm6oNnMboMsdvyjw/BB6AUK7n4scQ6SNSIogUJX2QgjCOlIYwoF4YJw0o80tpRdQlCeqHv
	bGq4IaMZ+T1+8ndtzZ5M9QBuCGVI4j3PzkefPJBhfjNcf7I4y6nkx+519b3WkhoGtWywaM1a3eg
	Sj/yH9ikaE2KlzPP1fhIu/8nUEEgZHQT4EULkwtcasMeN5iqfSX9boWMHoX2KbEHYc4+Wa+htpu
	LNt5qkw55VxuxexvKLTrIaVkAHXwZmhw1/nmNUGUKPrSZnup4+NisyZNIkzNOsNdDmo4xxugrJ6
	62AjAuSzBrElj2FvIBBe/8XT1KLqmrF+T8VUK7tMmp6v2LrRsPBATgK7n6EcsN/Z2pxfYDdixfe
	tofEVAwpCzwW75HAscFjxpSJyg8U0AuqfWEKSSTrwpInuerVUC9VPvHDgZb/QXI6gfPmOWTzaDH
	aNCGQWwLgSWex8neBHJWmI1b1ud6vEaJEeCVJJty1TORuH19Yctwfkb8NO3fw40FI08oEiaM/7e
	BZlv7CtoxhjCr4NYu2ETjX6KW7qsRJQtlv8Oq8Dr2H7Akdpp4GmTkajQ9LJHiEcba5QwZcAKhuQ
	D0JCne8nvOZBB8ZXVQDTzg/Kz51uP7picoMh8OA==
X-Received: by 2002:a05:6000:2311:b0:4a7:518f:bea6 with SMTP id ffacd0b85a97d-4ec1edcba8bmr10889842f8f.28.1797613875715;
        Fri, 18 Dec 2026 09:11:15 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm19384611f8f.42.2026.12.18.09.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:11:15 -0800 (PST)
Date: Fri, 18 Dec 2026 18:11:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Siddhant Kumar <Siddhant.Kumar@synopsys.com>, 
	Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com
Subject: Re: [PATCH v4 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
Message-ID: <ayVovfkZVZeJffwB@monoceros>
References: <20261218071053.127477-1-prakriti@synopsys.com>
 <20261218071053.127477-3-prakriti@synopsys.com>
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
	protocol="application/pgp-signature"; boundary="zgvspzltxmwpxe4g"
Content-Disposition: inline
In-Reply-To: <20261218071053.127477-3-prakriti@synopsys.com>


--zgvspzltxmwpxe4g
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/5] spi: dw-g2: Add support for Synopsys DWC SSI
 v2.02a controller
MIME-Version: 1.0

Hello,

On Fri, Dec 18, 2026 at 12:40:44PM +0530, Prakriti Sharma wrote:
> diff --git a/drivers/spi/spi-dw-g2-mmio.c b/drivers/spi/spi-dw-g2-mmio.c
> new file mode 100644
> index 000000000000..a851088fc3c5
> --- /dev/null
> +++ b/drivers/spi/spi-dw-g2-mmio.c
> @@ -0,0 +1,159 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> +
> +#include <linux/clk.h>
> +#include <linux/interrupt.h>
> +#include <linux/kstrtox.h>
> +#include <linux/module.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/mutex.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> as it provides more stuff
than you actually need. There is no need for a replacement, as you
already get of_device_id via <linux/platform_device.h>.

Best regards
Uwe

--zgvspzltxmwpxe4g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslaSwACgkQj4D7WH0S
/k6/Gwf8DRgYcDqP9IsYRFkCSuGC3lVEvyInV7J6ty4jOPI8tB1Ioi7agpS4yu7Y
pi7ba3SxJjwcyYxsV8jPrKSd4l7KGRSoIuZyef5/p/a7f72Ruqf5a2K5fwfE22RO
wM54jJYc+Ln3pED/Qv7AtFYpvnzUEWXBgkFB53HVDO+hp+fGcktMOTtirJ4sZ43a
uRVaX8HbMbSTB/bqvSMZ+1j/DCW+Nm85+JPcfETfEk2Y6bK0wRhDbBdoDVQFSjlz
E6B0/X5CQH3v7gKkWenagCHlzYfLPgpHZBRGuxyxyyPLyxUi6P3kprextsFEJ4cv
SMnr+mqH3/SQfB3y1cmjWo5s0+7cJA==
=pvj6
-----END PGP SIGNATURE-----

--zgvspzltxmwpxe4g--
