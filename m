Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825778;
	b=mBHFEt7dWXHAJ7HNBgPcQ3GwhFZn3/9sa3HSz6NU586reSbA3FtWQlFhXs8VcJ7yQT9I
	 /tSaKRfcxjNoFSH19JPFioPARWBio9ZdavRYc9zqomKipYV8I1iHKJbAt1UUXN+tizySm
	 K8UwNMhkrRKKLksudozxEWD+OVhq6DNAI08OzqmJFdekliVWn+N83m7J8jS69bG4yB3pU
	 azkLkn92S4Flcb1tpTRkmthn4373WoMh4m1zsr2XxzuZh8psn14iNAh9Tmi530U1rMAPR
	 vqHW9i8EVV8D507XKrwzPYkAhyot3xl6Y+sIEBhV2dngykvHna64unGBHpn8Zcb590w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DkRPLHTJu0V0rFKPa2CQZhftFUeouZytXNoahIrJCHg=;
	b=L8Y9V8FItwtFTcSvICbr9ZkUsbHLFJ4oKXNzZLvhLWFOCWXRzvqdz72NBYhTR3labwUM
	 Glf8Q3hQiHiWjzE+3hgUX44sKI+NxZ8MOvudLUKbY6LZ01Vs9rAUn2z1iVxc3SnViexzy
	 9sEvjFcPM45vs78a7kvTxs9WV5BDVgaRPvprhelXeBH6JwFK/oSS/XoiVUHkahRsSywJi
	 0mPBSJi6/fWIetBn0hcb8rx339q7AZQ7QQvXxNO29InNzUlazyedMCd2rBxwCAQnUNuc2
	 sSS9HSjqvDoDm15SuXL3YbXlleQ0cVVGjdVL8PJkpgxhi61cwWMpRLFz70wnWxgtbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="A8/+blKK";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CC3606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CC3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A8/+blKK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso9767755e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796825776; x=1797430576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkRPLHTJu0V0rFKPa2CQZhftFUeouZytXNoahIrJCHg=;
        b=A8/+blKKSlkyplg9SWS3gY/nRkoSkbtQIOZeEjs3RzWLFANmfxyoO6uGkSiemqlJ9R
         EgMdjpyNltcm5piZht7QVHQbxyiHsf719xtFaYsfjy9Eopz7B+ZHIcqcnmVmR0BVlFxH
         hfYSQQkjDn3wrccZu9FhmkITgWDacoAmQwBRnRfPTPya+yi28hMR1eBGB2xG2VhsA3aT
         b1Se5UyWZAy2wOfnWlZdY/s8gsePpE+79/9Lm1HL2DfdlExbtVDWM6dAkqNLHPjp6+ew
         j2jTtsCz8CyRegA7516eOuagylAgs32XqFf4ta+lVJwBb4Gi0Xhh3qaIJz10D3k+zoLi
         1wrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825776; x=1797430576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkRPLHTJu0V0rFKPa2CQZhftFUeouZytXNoahIrJCHg=;
        b=bI4GR9zLaw8cGzjaOPZZjG5X3pVZdXKIMyqOBSjbu5B+xSygBHRvkJYwMMmi7FzgJx
         oLd7HViDSyWcbMdovnVIEIMrpcuW585VQA6vqH9aJ49zVSSzfLYs3hPecYvnwhH8jvn8
         glv53SuG1ZqN+/GIz8GqPP8ASPAwc6givpSHNAWl/U/D4RTB9DM93rxtDQ2PBOGNwNN8
         46N1pM4qiqtFAoimXvkzvjiE+lsH8PcGrZFza6qhcIRLMr15m+vZwOsGtOD4+QO+eLDj
         F+0bZx4uv7u1qBchOehpAyXYv/VjKqefKIV6zmXkBLYa8tyh9sg45lJHTvm/EiQ4vMyp
         i18Q==
X-Forwarded-Encrypted: i=1; AL+hErFUaEnLEDqMgHZcIviBVxoYlAWkaJgC+mAm8SwgTeIJzJKfebOGKFm8zomXY/obKdrVwrQNFFDIlv8k@vger.kernel.org
X-Gm-Message-State: APuU4Z9vNbrW7l/77RqFqzMKqvv6nuiEBfEwYUnevHBI3xSJwcMaPbgH
	A7PWa+mJGDmM6xxowbo2/Ml1IkSR/W0sGrrj438IVGZSlOJzgY/ICk/N7N/yjWRPq2c=
X-Gm-Gg: AZFdTZfoUmPnTL4q0J/hO9aDWxU3GpeREHWgU7p/rpxOqofJlTN+VAbIl93m8Qhzvtv
	DxKoQDMe7x7ZfwSj2uDAp+dz/4/+VxWVahz2GbsfUrX2xqY2vf1VFJzScaPxA/8O3oveIE+YOe4
	IsrpUSokiLoNzrF9aoCCXU0M95K+vCqADs3ag7b1sa8oyLUfxfEDNaVvrkdLLDsLeiteSmJp85Y
	oEmJSTys5jAeucWXeiYYXDyZEuVSzxG2mEL+NuvVPQdmd1kxbd0abf4Ry8GNWGUA6e/DIJWGBb8
	VnwXL1iW6N/w91NWJNoPDMTZnxnxZyUY97D7KvpwycErOGP285pe/k6Oklh/XjYQjFCI/sI0aeU
	v9P8GFpxYmXa6ZMw5TmR8pTsTLo+v6KDpIc8Ok7Q0Zaq+hchbXwjePszXFBJVEExqiGDOrW5yPe
	RDXwhKHZuOTACIzDQIcoIEv3QPCkIyRTu5aHPj3uMlkARnvYT0PRJ+F7tphoSr082uOcWqnbzzs
	Blhoe2D0pOUT3RSAConFGqwrMkhOMAAdlgimWMDqes4xJvTFTOsc80GpybGNpFisZKgyOK+NKNx
	46S55RMxlhx0AhDAE8MgKgcsMD2b4H7xdxyPQdzwClfrsNUl
X-Received: by 2002:a05:600c:3507:b0:4bb:71c1:3ca6 with SMTP id 5b1f17b1804b1-4bc0ed1d19bmr56245275e9.21.1796825775729;
        Wed, 09 Dec 2026 06:16:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ceaa10sm37681055e9.6.2026.12.09.06.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:16:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lee Jones <lee@kernel.org>, broonie@kernel.org
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Hans de Goede
 <hansg@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 linux-sunxi@lists.linux.dev, Sashiko <sashiko-bot@kernel.org>, Conor
 Dooley <conor.dooley@microchip.com>
Subject: Re: [GIT PULL] Immutable branch between MFD and Regulator due for
 the v7.5 merge window
In-Reply-To: <20261209083310.GG12361@kernel.org>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
 <20261209083310.GG12361@kernel.org>
Date: Wed, 09 Dec 2026 15:16:14 +0100
Message-ID: <1jy09ybkup.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On mer. 09 d=C3=A9c. 2026 at 08:33, Lee Jones <lee@kernel.org> wrote:

> Mark,
>
> The set without the Regulator patch which does not apply to v7.4-rc1.

It is based on v7.4-rc2 to deal with the devm_kzalloc rework that has
triggered lots of conflict in next.

Mark please let me know if prefer it rebased on something else.

>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-regu=
lator-v7.5
>
> for you to fetch changes up to d339479e1aa758dd50f1a66f601ee144f6dc1d23:
>
>   mfd: axp20x: Add support for AXP318W PMIC (2026-12-08 18:53:26 +0000)
>
> ----------------------------------------------------------------
> Immutable branch between MFD and Regulator due for the v7.5 merge window
> -----BEGIN PGP SIGNATURE-----
>
> iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsZEbwACgkQUa+KL4f8
> d2GfOA/9ES23QTL7BM0Fv5HC1RXYEewj+Tfsc0dE/z1kMz5COXenqB/yc5RSrQ31
> GO8TQreu1rvu9oSX/isCPxEd7GthnXWaJcA1N/RgvrqOWa8/q9njZ0cIQsqEKXLm
> TZmx2WVP0J8LL79GhuNkkUp690dmA1mhaogekMTT4fTuMRPuB5+nJ04Fn1p+uQkM
> J3uw5hENLPNGP3TyWiyjyv/fDbFSsI+cnidfkcGpYfkaCua7NFdpXyjiMM/FQeMi
> X+gHDRbydBUvL88a/e/FKNeEvOtfMyjQl0ilO7zLBYqXncycfir1UkMrO4ars32r
> khsAjJZePzEEFP7OAchXbrA+DxKacop6dasjNB1PBomw36uukfZ/Ae/fvWOpf2zK
> ghGRB6jQl5bakkH7pgLlGaFKIeNPZTIWCuFW/mPx37TAosgvcBT2NsJI6JMPsCVz
> wn3gHcp0Q4Bdjslsh7y+6MAlgiQlP8XR1kMW1RaeTWPBRueYWEvFhEY+ckdzNIuT
> uLQppSaaoNFLJdcdtt/PXjLu1zpcgnzZDLrXjhKX5pesGjvXhhuwLxEgeXF/tYay
> UUy+QRh2SsxIaD8lQz7Lcrm/4/phX7JkzmAxTko7ITK5/YFd37y7lcb8YzJjls9E
> 057Zfh320MnbYd3j5R9h87g+6F/JRe1DUkVVtbdWtoRamghPw70=3D
> =3DPRdl
> -----END PGP SIGNATURE-----
>
> ----------------------------------------------------------------
> Andre Przywara (2):
>       dt-bindings: mfd: x-powers,axp152: Document AXP318W
>       mfd: axp20x: Add support for AXP318W PMIC
>
> Jerome Brunet (2):
>       mfd: axp20x: Constify axp313 and axp717 cells
>       mfd: axp20x-i2c: Fix i2c instantiation
>
>  .../devicetree/bindings/mfd/x-powers,axp152.yaml   |  29 +++-
>  drivers/mfd/axp20x-i2c.c                           |  26 ++--
>  drivers/mfd/axp20x-rsb.c                           |   1 +
>  drivers/mfd/axp20x.c                               |  93 ++++++++++++-
>  include/linux/mfd/axp20x.h                         | 148 +++++++++++++++=
+++++-
>  5 files changed, 280 insertions(+), 17 deletions(-)
>
>
> --=20
> Lee Jones

--=20
Jerome
