Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840658;
	b=XM6BsLDO2f7Ce1hxznqI5f452f1xEJmgBiBVMy5E3cUXji+tTotP5V4OyD7NvEHSk4tq
	 JbhXcN5HHtMn1nAoMMhvyW/viCk50LDJEqQXgxvLEb7OPqqIWBW45m4u8cR2wSz8XjFwo
	 SxH34c/BEoxLdrXZpt5iKPUbjC1i1QUdJGoLdl1m5ljrgS6OlSdDBPk0CbNLzlqf7PmsL
	 Dwz2zCQzOAX1p6xrr5COktfbNykYXt4dCI9nRdzcN7n7zRw3YleFoNJtwSs12w8qYOi40
	 CjEw5BPDV1f2kIDCvR4DCAn4sO37Eng62nabqogoTkhNIk74bP+b4t6k+hbvV24Dy9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
	b=WbkH+AR2QLprjsPBibfQRvNJbO2Hfvi/6Ksy1m1FfTeEZHzOlP33Gp/NaiDweRsapjTP
	 i7oEmTNkfjEQP3odwN374IFCKobJfL3quyzcWM5VhvOuYurKekku6OXPCPaI3kNF+D5M5
	 lAcgALHKkTwG9yCK04IOCEQ+iOa+6tr+v5UaB++dFkiY3cPOlv6dLJz8vtvHKVC08xYVQ
	 J0z5UF8TLNGRgQ1sGbNmegAXTHunEvym5tebCzhEW59gC3NxZaRxTLTcbZDoVvyN3HoG9
	 1VdQFWJNRdqdgC8Ut/ow7LY7TfJputH7VbMWHcbS3EfhySSvWuo4rZ2xbHH3LY+RkZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gf4RGJAv;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C326606A684
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C326606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gf4RGJAv
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso859871f8f.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840656; x=1798445456; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=gf4RGJAv9C9NRXssSaNSLr8BtT0fVgcbzhDXNJ76FIZYR5N22f2F7QZBL+MiOAFQyZ
         TExdqOHiaIn3udSto8SXO44T1KSf44fNVOUpRnpctMZVVsfnXceOtQbn2H6TxV8E9fin
         d89/eA7+bSuQBj1jPs8QORCP2KZM7pNJ+RYkdcmvJshq8Uzzu7DdHmu255gLay/zpXbZ
         63LukmkhKG8le+7b08cc73rHRQV6w1c/uW7aTXPe3ln1qZjr11ni5pUFgVQuBISLlJvd
         0P+AykEogl8cPzxKniWY65hgWAbBUevxycLKHveRF55IG1H5a9f6GL8Xm4m3ann/x4yF
         Qhbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840656; x=1798445456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=HrJCmjRtdw3LqfoubJFspl+P3Lb444zMH4eR+iXIkdMZyZytmjq5MLJTSAxR0OfZgu
         0bL7bT7HpnJce3j0ptJY/PaqneZ/AWEBvrTEIEgKxBZ+pCjOELtluBDBE7DFuYI1wnMp
         XB9x3jSEWpzviPMM4+8j12lnebePoFvJt4tOQlNuTw5AXIGMBW5Pt6i1u9ygDMsLhID/
         pBmO1cjUFiB5TAhJ10+AbXWmpggE9KyZPj8Sr8D+1fioW8HnM5pJMLbUaIW6pETUOTNG
         17bXW93OHUKh+dBg03z1rF3aFKZiPo3WBk39+1EoIM3Rdp6FsVR+vRJCOxXzbqgQrzVQ
         NeTQ==
X-Forwarded-Encrypted: i=1; AL+hErGBQ+anE59IPI0LtaQvsOj7+fRtZq/dJ3qQKTVqQ4EqVhg6GjrlVvgiQB29vt8/ihKo6NOAuWjmOtXV@vger.kernel.org
X-Gm-Message-State: AB4q+uFKJCnzsDpJESX5QgFGv/ZLsFJX4celtpLoGB94ck3d2R+55VDg
	zxj+phNo7pG2UVDZd+Bx2ALbOgUcbFLrjAkCMVfDid4PIE9CUBlT2XZ22GpnIPh//Y8=
X-Gm-Gg: AZFdTZc0HxA7x8g7bfWgp5NQwyJlUvtRcW34ApGV7YGWh4SWj3//29g5guxj2TlXQCl
	Ut0jJsM4pE4iOT4g6dbEkz8J/474MDo5kIAe3Y1/jv/IlraQk4BTbf4pbdbyu9CKAoLGoXfUa8L
	N2OLnHlQjA1B21WFTEMi1ItYtMHrZBfS/MyOSrJy0n51R1rXUtTK2zo7nkx80t3iLFSaPtcBsfp
	7FBH9cA2bApXzdFC6OzXKQ66R6jNxumk2LmSGMn7wFpKk6tJYuvU8QWob6cOO8uZETuhhCfLGa4
	YZfb53wyDgnXZROsOFDjF1P8Ws+55rTDhOh55N2/fi2AeNxgXXLdEbLTOsMthSDiH9AaduRl9e1
	BmBY5JmK6CrQqSuKCJBHotGHscdieUTu5KPeifAxqFBTaxcbUJb8C85EB1bApdY0OeT8KPuKdfK
	aV1LLCXnSfJQsV5ruuGXth7WzDcczEqpX8kDiS38NItfxeaRa6UNklHb8hcD74QPW9cBc6FHjuR
	UJOXCMBOtIGBsabctQIta+11qzNphvfvADuPpvFnGhqNbijr8zmSlO1QsX9QBVvFrwC1tuADTpo
	k6MNl2NzHR1Mb1bHLr/3uMELyuPwH0xkqT2gYbhJz464oXaDRQAv46bj/46MQAnBK68oO1nngOl
	jPiCkTOUoFn+uDIDiHLJSOV1A3qTTdpK7q6sOMi5v87BBhtJsYP+48nGktNo=
X-Received: by 2002:adf:e011:0:10b0:4ee:6878:e2de with SMTP id ffacd0b85a97d-4eef349f648mr7277556f8f.5.1797840656115;
        Mon, 21 Dec 2026 00:10:56 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm15887079f8f.17.2026.12.21.00.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:10:55 -0800 (PST)
Date: Mon, 21 Dec 2026 09:10:53 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: lgirdwood@gmail.com, krzk+dt@kernel.org, lee@kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, broonie@kernel.org, 
	andre.draszik@linaro.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
Message-ID: <ayjeziTgMdfidFoG@monoceros>
References: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
 <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>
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
	protocol="application/pgp-signature"; boundary="72ochaaup7okub2b"
Content-Disposition: inline
In-Reply-To: <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>


--72ochaaup7okub2b
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 02:54:31PM +0000, Jiang Tianyou wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> is good enough to give you of_device_id and i2c_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe


--72ochaaup7okub2b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3wgACgkQj4D7WH0S
/k4aUQf+ICjWrqWIP4hbv/a6QwIUcWGbgfhlyWc9YjfFSI/zuN/7xc/obX8cJADQ
kOiHfrJBgstYpsotZC51rGjMPKyTi4XYozs/czO9sHVpVIPni6LxhQmQE9oA8v/4
gyiSgsI6QWGjaTSmK88/E/pavoZx0qGXp9vfmO6EofYcKNcmiG8Z3+b00cJQ1eva
dI7+lMb1jIQhajEBPpADdKyd9sNmSIY5JQj7vxgJ/6FQIHZuFgRJK9tWp8W6Cmus
909rewUmuBzMy9tVrmcAGPOpV8X796DVL6Jhdl5295EuapqLHywOhHmlOwyEe3Th
nblb0b49tMO+k/jWkjiq3dWYNrhuGg==
=wj7/
-----END PGP SIGNATURE-----

--72ochaaup7okub2b--
