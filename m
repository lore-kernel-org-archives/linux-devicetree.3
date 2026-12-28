Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436651;
	b=oWOngPPTA+V6Fc49IzwnC2ZKHVphHp44annM+/wawrTPH8JWsvTlL8JcZ7uyrjEWw4MK
	 agqqrpGruJjPjK7f6hkcTIY9g2v+HulErim/obTaP08FaXczi/+/tYmEMpa20dG9Deoyd
	 FBAbTvNEhrbo+3gkBeJYxfvls1VA5Hv4//rhReZ0eeQ28KjybmxdsxKjBv0xfIA8iHPs2
	 ZvPLqanR3f60uNosQYLgwk7PY2MGwcIcTm07bBzofXXot60jxyvdnw6lAW62PfnVzq4RF
	 JM8AVMNby1ZSP3EWsNURSc3YwoiZWEPBDJZQiK6UyqcqkhkDvdYGvSHOCV7BpPuJrAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
	b=23Cxv9LeArpIRTQm1MOJssOB3YmLunvKOGvHxSIQTu6MAqmmTx9XoOh3+CtpcxyidAjp
	 kOn6/ALgbP1dAkpAgN4Rj2yHelGi10Sw8DF0n6CUlNGomb/lotkTU3ywo5CMS0OTB8szp
	 lamRiHqV/3C9sjBKneSGv8e6qifQ5CDkuF2J/cJynRwIqr5/NKg241HkwMLAWr+itKSNI
	 yqW+h58DE23yYowIOgfuXUV10/0WHymedFdnaIL5CYhzXKu1JFaBigP9kNgbNDGXwtcQ1
	 YG9Xlz28jeCk9xPGGw0/a2Oq2ddRz7NwwOS63eYjzofgyTC8GKXBj29di6rDoMokBLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FAAO9kvw;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E86606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E86606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FAAO9kvw
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so33826815e9.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 21:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798436649; x=1799041449; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
        b=FAAO9kvwSmmRy+HiysMySblkJXI2zT13FEjhtPPphKwfjY0ZGjecDHSkLoDJGFz1jt
         iKVBxPeZj6I9C+LcrzoF4kMLpEQDJSI0Vxm/xfAkDtvbyXEH8sMvO/NXbi+XybMrMoHB
         z3UyIVyHaR4wkfoatzFIuwS2QB5Ff4estwICBSdZlUZh5N+nDkhlcYwmzANJ0EHv3FDU
         51ySuCNEMgOhET3+g6Y9bnTFq6niZ5UXceAS/tLrsDyNTSFJ7oEYIUjfYInEcBz7C5nW
         d6xK103Z/ZIiR/1Kul0KxLOuOOT6bEg8nTBSU2BFCLno4rBi5Tb5zjqBbYPlF8b+mLgV
         11VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436649; x=1799041449;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=an88n/jp3cwlIBc5W09ifbHWe2vL6/vczqb+g9/eT4g=;
        b=cdjOneOCFre9uWThYEJ7O2i1vAUQsZykGyLpCggJk6GOZkOWoNO/32AM9FDa2etjoi
         VjmrlPnWhq48PBEhXHlzH+LU7i9ALYy2+VzWKKXJsWEbu2a0KtEFu7y8PTIpkFq/sAlf
         Gf0Ki1zzQ/dX/4COcbrP0l8/jiMMXwABoofL1WUhao1i4dFJ3IbsppubyPUa2rbEVGDh
         qxpoB0dA99qynEEcYYF9E8CPbcdgzxq//SrYuBXlMO/2jLjQjj2znvdq0A8/eUjjPZP4
         qkOmKyxtlT51JLA+HSE77tQGmKKlGEBli2beOzgxLHRmou1zk/gyJkJqfz7osumQ3eiE
         NITA==
X-Forwarded-Encrypted: i=1; AL+hErGH/0YO9o2xZ1tuFAOXRnkAaGQBotcBIFeiAoJIQAEKwqxRDNd8GFwQ3L5IrPSHeDCkGA35Tn/Mq/nx@vger.kernel.org
X-Gm-Message-State: AB4q+uES139Zbcd/m0EJ1gG8rTq0Et92/tgOCNF3gdE/vUod2kTlEgpz
	5CDfsLDYzwpXKaZu8BfLQDSLrF6bduutAVF/p8spT1Kdp/tl86ASpEiuSz7q+p2ks4g=
X-Gm-Gg: AZFdTZd+vcVzcNFtz1Hfn6HG/kGc0mVhd/2vrbCP7+iIXIQGzeL4IUClUvu+RkVqZGT
	MtrdstuZDEl886ohXnlBCJcE/xXjZ9ZfxBNPjI57bOlEUorbbRvNyjMXWlJBg7JeIACbGoB++Jn
	DipkUu1qpJIP7aiW6I9jM4hKzQq8s4lNKYFEFszzRoJfwUacWFkYRW6ESJlIb1TKRZl5wTTKdFe
	xN7qWkF0vRJP/96cNTRCLFB34K3XphTF/MZULKiBY2xweQeE6iFpL1rVpl92Jsotsa4WnHvW3Sj
	qEL4P9IM6eOHubX2+mPtsU2aEInbwWZYnciBsTvKNjjHPqf4zLhK7r4xVJVhGGBtiFnqx8WdZ6y
	/PbQr53B72SyngXWA7Pg4WmJqN2cz0J44fBTgw0qbMQzg3dXlIrsMlkOO69k9yu/uJAc9BFUq//
	/sSVi6r/yyV60CATn/FDKBr1BTZ6uCZO9EY8gyZSBbZB9BIFy4jawoGlWHWacQYvg70tfG3SXSa
	Vo+d/tUe5hECLkJrQVP0t9+fjT+Dt0O9UqBfAS9dtztemNORpJ05pKGXV/jGjX82cLGy1HG0dJ9
	ERYTn9RI2ABEFOvVwEpXIbgc4kinntK43wjkl6DOuBi/hm9MoYHlY4ifCEc18Jh61SoJeQLFIn2
	QmQ==
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr283015535e9.7.1798436648824;
        Sun, 27 Dec 2026 21:44:08 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm729276645e9.13.2026.12.27.21.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:44:06 -0800 (PST)
Date: Mon, 28 Dec 2026 06:44:03 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge driver
Message-ID: <azH2NgXUourRcTli@monoceros>
References: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
 <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>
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
	protocol="application/pgp-signature"; boundary="pqlaam6aovoztyod"
Content-Disposition: inline
In-Reply-To: <20261222234237.4193143-3-johannes.schneider@leica-geosystems.com>


--pqlaam6aovoztyod
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] i2c: add NXP SC18IM704 UART to I2C bus bridge driver
MIME-Version: 1.0

Hello Johannes,

On Tue, Dec 22, 2026 at 11:42:36PM +0000, Johannes Schneider wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/serdev.h>

Please rely on <linux/serdev.h> to provide of_device_id and drop
inclusion of <linux/mod_devicetable.h>.

The latter pulls in several unneeded *_device_id and thus increases the
build dependencies and I work on removing it so appreciate if no new
users are added.

Best regards
Uwe

--pqlaam6aovoztyod
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsx9x8ACgkQj4D7WH0S
/k7xOgf/ekBHidrC/ELupf3uLJCnQI85wctKuLOUQiDO1ukjU7q1CtPGt2tCU1aO
z1is6kRuOwkgBSZgkS9yn4lJV3xr5Y81gDh9qruVG0LEYqB93TcjV6rLcj4vwbpv
I5THZvd+Uujwk1WjI/oQWRdAzoZG1yzA0hbjwSNykLU5G9cZKs8BTwieOxepueEt
VBrtvHqq+LTrvosJ6bL4S6Y6aivHGS2drFWs69DcxFtK7BLm/8wyVY7Ek836+J32
om1c9QXVl2g/n+rw7pkXbUW7fbFuHue8ug46DdCMJGhHc86nTuq9wxoaROcAmzW+
+Y7cw5JQ8bgjow1Jcrk0F8jWobswRQ==
=IZ7L
-----END PGP SIGNATURE-----

--pqlaam6aovoztyod--
