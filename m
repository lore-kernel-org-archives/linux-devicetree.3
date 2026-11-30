Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046359;
	b=J1iAOKXkxB8lQP5Cg1AjqWWILQGJKh+iZI3bmWsAWIwzHkPf0Jy8D69V6Auy6WqbZ6gA
	 cDxfPEs+HKsJedTwvcnM+kLkO07RDj8TxfjJxWsoi+ow3HUp9eV9Ecd97lpP7iyCScyCp
	 nvQlVPKxJgH7jc+Wa3LtVJ9fcqCIPzpSWr/2jmp8GzMYOShf08uet4HU1F4eCBptbnnAn
	 95IlIGZetT43fT+64KoykHv6Iac+/BQL09KCYaS4d9OHHdnIjo41SIKx3QlzXbtXtwSCR
	 x7F+2udz4hipjZQm/bK+gVAtHYXb8npKhdvdDxmxVNu4Dy6Qq+peKY4e3qaAs3Dac0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ulw4/2HowjWFoRnWxBqL+4eU98sIHAM2i+Y+psHHbxI=;
	b=fbzBtewYvUnthogIFlv5BT06Jh81ZVlvOHrIh/wskciczvk5xvWggPvstbVxkKptH9PR
	 mLowpyxeR+YfPRn0cS4OLZrHsLbFyMWf2aoIP+ryTKCxMw4XGDk+UgS/tMbIWHxDqbDf9
	 LYIBVdIaMTNk1s2A+u6Js/+xgZ2g5bjQr7QlX1nj26ob5qom52Iog+PoOT1YA4RrmpOOD
	 qW3bSIoE0LuarS5oZyFsOIEdZvFJkqBGyMK5oGPzEvBF4fIvnergWFZhauE+wQeHbK2Z7
	 ZkS8ky7mINqGFQXkYzxJh4jCJdOwVD8IUVu9PMeyFgudw0q8ei8HP67SccndDKjjdyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=In4cYOFl;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761ED606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=In4cYOFl
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e47347279so6396980f8f.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796046358; x=1796651158; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ulw4/2HowjWFoRnWxBqL+4eU98sIHAM2i+Y+psHHbxI=;
        b=In4cYOFlRrzDodaseYm61VCXkXd1I8CaiFxShXabBiu1wC7a0pijRg4pHggMopaE/o
         ohplKTm37DRvkR3Np2ioTdRaYLd3YF/jacEanpkaXCONAmi60OpCuOklueqFrNznoA/c
         LMhrpY/yCj+ex41Wt1EMS+jdjSh8YbOMiLpFXWq9lQEyOg5lIOeKJHDwg1+cR/oH3eLj
         zX3WytRFTFD5x72k6OoDEKBEzsuL/I89fl8sXSXr/C9roHJF3vX0ALMnQSEiuI8loEoI
         Y7l2TCu5IUyfKZqRueGZnyQJANGz58JB3sWwy61De4EZRh8D92mG+UWNhOCYHa3NKzPj
         Ya8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046358; x=1796651158;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ulw4/2HowjWFoRnWxBqL+4eU98sIHAM2i+Y+psHHbxI=;
        b=dr7aIfuzqXhLmV13mbUrF32jMUb80rcW3IXrGdeTLjs6KJY9RUUNGeBK8uJs2esBO8
         kV2MJkoeMMecQn/hSWsNbuUrgUQBsf0HbyM3pnKbWyb1r+rgIO1+m2TIr/a+i6J1MeJm
         z5lwj6YeOqRQm0hCR7OkRh3oM4XoH4E2OAesvaTPtRH85fKnejEbe7KpRYht6XcABP3j
         E54KesfzROgqbW5bwL5D/YrzLuCgi+RcdJt5zxxdge5ZqQCmNsNog3a2LbCKzIMSBrr4
         3qbN6KivYoPy8utik+gZpD00aCA7Ay5W5xqgKvAp0oj+LUcGciLNiMfGBUuxB7SY8L+N
         eoPw==
X-Forwarded-Encrypted: i=1; AL+hErEyGGIS6KYI2BXrGqJ6iluNkriPfJcRwB4ejNLEMyH1TFiin/jyhMzNS8b2XgWKvFmnj62fPjiPZC8f@vger.kernel.org
X-Gm-Message-State: APuU4Z/kYK1Kg3yamIf0OladDNtyePjTQDTikhO9RqTQvbeQ9qiNbQPi
	1qUQbBEhkZoGpUJC2ELH9ZG9aMrk/0uDv6dtKGdNqgME6HHf86aqxtuaH20HUkpXOHg=
X-Gm-Gg: AZFdTZdy/wTH3L6zPGbFhFaIKiFpDJCU3B5Ti891UPI/DUDt3LfytL73U6lRzeF33oy
	X6uzkR0AaGu6FF3jPbWVTqH9oZeuMYW+xum8kkgfvKMjx8YNxiNL3c4p6LggvXs+cfiQ4LJq6B1
	Gjgb26aIFE0cs/1AQqZYy0lkz8/MxwRX+c6ZqKAQ8VOIKC1T1FTR36avm1WRlc1SgJRet++aQlw
	VQIwitWI5eX0n8Vwyz69Mkb37H3sgrjLUdFJnjwbOwT/lJe4Fsy3RiDJEg0HLVCQ3ArzYUaZiER
	ocuM3QEP8rjh1V19YJsc1FRQELpOutmUwC4cUwjeu0bCNHecall934+oAkojF8Xyl95lvTE13iN
	n/PMiZ9wvtXLg1AiY9b1JTtI7B1Y/KO0h6mtC9OhvCV0ZBcGQoJqVNO0TDuYtMp2+TZbHzqtWMm
	sI3Yhv36kv95zOCPGC5WQB5GvVMhG963R+ptdrhnH5Y7pRj9hNWaL0UuGxq1Sfx3Rq/JlwkBIS3
	mYmNLqLMrkeQzjTI6mwXpGfwrrsleLMZ2MJfTe3IY1YM+yjF+GCbS+81EQhigoa7799AK7IEL4p
	1CfD1NTH7hlQGPeREn+jcBKNdSjtoUD2SA==
X-Received: by 2002:a05:6000:26c1:b0:4b3:b495:d5ad with SMTP id ffacd0b85a97d-4b3b495d6efmr49412473f8f.23.1796046357645;
        Mon, 30 Nov 2026 05:45:57 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6bb989eesm64417314f8f.50.2026.11.30.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:45:56 -0800 (PST)
Date: Mon, 30 Nov 2026 14:45:55 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Xianwei Zhao <xianwei.zhao@amlogic.com>, devicetree@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
Message-ID: <aw19qgHbRH9oGfYL@monoceros>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
 <sashiko-outbox-241019@kernel.org>
 <aw18Za1zi5XLNV4r@monoceros>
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
	protocol="application/pgp-signature"; boundary="v5dej3uek6gsg335"
Content-Disposition: inline
In-Reply-To: <aw18Za1zi5XLNV4r@monoceros>


--v5dej3uek6gsg335
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
MIME-Version: 1.0

Hello,

On Mon, Nov 30, 2026 at 02:42:10PM +0100, Uwe Kleine-K=F6nig wrote:
> On Mon, Nov 30, 2026 at 12:06:44PM +0000, sashiko-bot@kernel.org wrote:
> > > pwm: meson: add the PWM count driver data
> > >
> > > To prepare adding support for XYZ which doesn't have 2 but 1
> > > PWM outputs, make the various loops iterater using chip->npwm
> > > instead of the constant MESON_NUM_PWMS.
> > >
> > > Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
> > > Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> >=20
> > [Severity: Low]
> > The commit message still contains the literal placeholder "XYZ" instead=
 of
> > naming the target Amlogic SoCs (S6, S7 and S7D) and has a typo in
> > "iterater".  It also omits that this patch adds npwm to struct
> > meson_pwm_data, sets .npwm =3D 2 for existing variants, and passes
> > pdata->npwm to devm_pwmchip_alloc() in meson_pwm_probe().
>=20
> The typo is mine, please still fix it :-)

I forgot to point out: Please don't describe every implementation detail
of the patch in the commit log. So mentioning that npwm is a per
compatible setting now is fine, but passing pdata->npwm to
devm_pwmchip_alloc() is too detailed.

Best regards
Uwe

--v5dej3uek6gsg335
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNfhAACgkQj4D7WH0S
/k7f5wf/aV0hCx4JcGS0JNLYrmQlW0D/882jHGyFjiv+e0ybE233JNiLc2OI+L0y
7wlpeWHIlcMooNYWwggb16jQpNpDV0MFB5qyejAQhz0GPzHIuckH7XG9f7zj+vHB
IAW75ddcCC3KC9vqpstrq9u87465OSSxOYuCSpckUD4RUyxV4dvnZVUcPuj1nPXd
lzb2AuIPPEahKpTNbwiPUC5a5vRphcjZG/UIGD2YDJtPWCG5aIhNDdoYJptGI7OE
8Sez/vhZQjZk2WaOjn61z6G1MqIVIPPOFFSJYR15j3rupRYf6P2abYLvukF/qoeT
MYNt1Uh9w/bZV6oigUMfeanWBj8mUg==
=t5Jn
-----END PGP SIGNATURE-----

--v5dej3uek6gsg335--
