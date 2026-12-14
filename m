Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236604;
	b=AreWxSCDBtTWmWIKoxY9EgR8EBfumvI7XRztJfGzK8jM39cPlWeR+3SSuB73nNy6vRfH
	 P3b6aDo32ZwvUQkdthRth5wSOonIatY/jaVEF2JkfQzwlQrs6CiMQVJfUkfuGfoHC0GLC
	 Kq0/p698n/gHv6MLMkC1OZrhN5Kv6KTSrpLtMBF8irQP2ky8Xi/4YkIPKjSxNRQLuEAgq
	 /r0ZmLmWqqmi+/wBuJ5SQmnh8C+d6lcWJ5R5aNwXMRscP7Qfrwq5hCQ+miAKoOtc8mK69
	 lk/cFe7C3cIOd1BELL1Gf4s+7obWHoM09fYMMZe0ymNQRPfQJxrQqzR+AyxW3BSu9kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
	b=GmyDpa4xBY6ZW9fLRet7tUhsG8fR7EaWJ30oQu8K4+1kXvRvCB/4j4LgkKpBWoCAvDWY
	 rpLlw8gbjLJqkhlue0KWJkT7gL1b/I63sCKGcZDO8iu7TvyVcWY05tdMA3+BSnfmnl5if
	 vSpoIFoknA8xrFsbQUeubc59YKkVDbJiACOFIXngR4w0QTewyankjOQp3DMO/iLJhzbKE
	 FxtDAN7dJTilsTA9Tb8HUrHa+/YHEoPyRUgO813iG5EkCj13E72idDjKsdhb63cmHvU9z
	 Yc3J9SmRI+4k/dPtL0DXjIf8/4SxuRrTMij1TldSPYVfvXAiglEkuBqtoIF2tgMcw1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TORIaju5;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A325A606A331
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A325A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TORIaju5
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18255185e9.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236602; x=1797841402; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
        b=TORIaju5fHwhZQ8h1Bga86rKNYWFUY1vv15poO6q+0qtomCnR3QV9vr1BvAizjmVv6
         4zJJ3DAnBGHhmnXC7pziIb+5mzD1bmIekXstkBtmiMiF0FUveKoSnKbSxNNZSWAXn5AL
         v9dtb/FJKv9u6Ss8MR1aOGK18K+CPxgQMmCN47SmIcNCh16xFbLkPMMqWBqkAQLGVpEo
         GKYmvTkBt5hDJVmUhId99zigFC5OlOpp2ScqMPFu2D9qjvRw7Ip9Yr3K114peNYGFaYO
         itiHwlpkUhBA19V9pBlp9r7nFFpowoP6ttCWHEaq8kerD5NKQUfxxwNH+nheFyAzSS3M
         /zyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236602; x=1797841402;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
        b=aZHtQTY+7OpiGxmpOmVWPuAf12CFfrSPJdf6FXoCRusSXa0NTcnn4CoxbsRCRybtgL
         xhyhUjFMnbouJLL3oGTvZCGRFunAStGw9rt1AM1/hdW/5uOV62hjaAmVumXOv3xMv2yL
         SCOuRACijKwaUn/GIVbXpIlGTbMvm1U+vx7tedEY+qr1RKSQh/3/2UfT33kouO6V2ZPe
         8iyubN2z5igc4pEMsQWywbuf+OLXQUUBdb7JDYrnT1Qu9p7NvU/wFhm4Es2J0ScbmFZs
         UOcu8A7+1NneEvQmtpbgezs77RQLyZhC1bTfBSBhJfWvSdRwHbnPVF1U7tvdRxxlfAZQ
         n6nw==
X-Forwarded-Encrypted: i=1; AL+hErFxzVjQfrgOrNBxvos3x3le5BIl8IoO5nc/zZhr2bA4tD3Kh9QAS4Pv3lY03uanRiLE9CzZ+ZA2lsPd@vger.kernel.org
X-Gm-Message-State: APuU4Z8qIvWl3MzFkI7d/Fy0oa38L+9/WaRU5rSmq5i8aSLjMLppiA4l
	IfLmr4RWkYNe68qa9S1MBpHt0t4NsJjkH6c0kT1GjstWRzMtnBUfBAT2LFVoPp7Ikyg=
X-Gm-Gg: AZFdTZfhAOhm5f7ut9RG3RpSrz+NFlMC5oCdTpeQpm/ykjqfUtbXJkOGQWqpMRymXIO
	HUvX0N4E8xhpUz63fsnD+nFJhPZbCBd5LGrVavt1yx0gLB5SwSeGVUG7dD6HwNxpHvbcF/KKJKT
	WVezRm+HGL9I/I5COtaVEGtba9ZP+GihTWuWgOQfIay/VdxrCMm28ie3c9Gi0I6sbrpuZOoNZgf
	ll63kqyEyUspNC+tLam4/tZCrmze8nCCiQOzWoSUmomymbkdJPeHhF4Gyzy8AxjiwXOp1dc8BD8
	GR+6VrgtAMRlwdYqNVKWe/+7ONS9zr8dsoK/KxEtUoYN8GlhPSlP1rTE7ViBvb2YY5onVwgwdC1
	4wJQOSGMGGbjVNOmPjY7eOp/kL6Ty2+AVWHnmPa87Q96gklIhlHpNQ1Ht8Mlkly0umvrSfrECg2
	WlSYAAxEzNXJWQn3xOYW4U+knrAhCkWvIRGprwJBzJt+R+P1HsPO1bgY55NOqceBy86y76RSQgc
	Prc4MSeuxUmcuUqK+spHlLHO6AAh+p0ipXbsznYEuDUYT7F/zJNQ8MNQj8c4QvPiKnDN2rOnc8V
	XdntwkIxmaLydp+wDR3dch8T6AvYy53THyKnTrDMfGuJaQle5Z6dPZFOh1luFY7nPDNblXTtF4d
	CcQMtAAepw9jvatHeZOaKj8EqckzQSxXz04DABzlAVSox6xWAgerVfm2Nc68=
X-Received: by 2002:a05:600d:8650:20b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc31c2569amr90567455e9.8.1797236601990;
        Mon, 14 Dec 2026 00:23:21 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd83e8c221sm45050085e9.11.2026.12.14.00.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:23:21 -0800 (PST)
Date: Mon, 14 Dec 2026 09:23:19 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
Message-ID: <ax-nRwr9AtbbxmXT@monoceros>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
 <20261211204902.2497797-3-angelo.compagnucci@gmail.com>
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
	protocol="application/pgp-signature"; boundary="wd5dpfhk65r4ak5g"
Content-Disposition: inline
In-Reply-To: <20261211204902.2497797-3-angelo.compagnucci@gmail.com>


--wd5dpfhk65r4ak5g
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
MIME-Version: 1.0

Hello again,

On Fri, Dec 11, 2026 at 09:49:02PM +0100, Angelo Compagnucci wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Please drop <linux/mod_devicetable.h>. You shouldn't need it in the
presence of <linux/platform_device.h> (for a platform driver).

Best regards
Uwe

--wd5dpfhk65r4ak5g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfp3QACgkQj4D7WH0S
/k7fegf+Jmw349YATMkwJy+CSTjYO4wUmW+KSgb19XhL+ITxLb/roBzwCAcsvq4C
VaDgYFuUDwCllL/6so/gqTLLdVUU/b88WIZQJrMUQP24EWyCa+PJlVqXzpRVBFbe
bqFfTXQNC7Qiqj563n6FWmCUAnpM8PpZhFxv8W+f2W/xhhIqqaKeLWIzejDeemjc
/Ar8LhFutRloF+lyPfcNfVzvMM6RejHZq4ACMnnRpvR5jmICmJh432sTELjm35kf
nUb/9RKnlXqQv4vSSfKfIxCjqKiJ4joqkhAsnO0EDDBWR+Zl4wiUGW7mIPOrTs2s
ezwm4B0aW2IC5KqODK4X1hKgUrsm0A==
=svBL
-----END PGP SIGNATURE-----

--wd5dpfhk65r4ak5g--
