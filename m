Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280219;
	b=Lx0PQPYnNJTOzianz7Rt20Kg8SxMUXXJ5JH5s16XmkptUrPZxRnnKw9dRA7SXEtXNcMY
	 wxJF4yCDp0efrThJR3d6gk7dGEPYtnSFchaD1sEt/OWEQzoqq5Zps23EFofE/bWUELZ+h
	 CAsDBTpoj/IW+hOSog3Pi2AD/x1NW00A4Bm9XaALI1iMIWWqCM0ztezTJ8C0tiB6zMb8v
	 CKAnJOoaIsFZGIBVRu75CHCisVzDq79Go4G8rDwInJy5dErrP896o2oOEmrkn6fk3Wvv/
	 i9ffatK5Nq8XeBPPTM8QFY9utTIx/kjYIwJsqI5G0jDNppCh+IoafLvQgmBvctW0eVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=heCqDZGR1eBXnPmnGNMb9FfA1qE8LBz4/uoq3re5U4E=;
	b=T1uvwCuFRA/3V8a/DNySOHTvNQAv/Grf5NF8RXHddC4YJsPsSVM9TqXtnDp/f55qCitv
	 +zDVObJct2xrJnKqBO68/nWPMutFwOIjeS35BJf+5DaTq3dYmIrcpx0BNXo1beE8DLL/w
	 VhU0fk5QgWVfxKwVEWCSfS43IKmbL6EBfbzHN8XE0vfEYnGd44OYdlwyLsttXC5dc/K6r
	 6CZc1KpX0fD19EulUM4vt1ps2OpzWCm6C80C11KhicefRnNVu9LRFYmse68Gg2DWIAVtA
	 wve24+A8BXz0G+XIqofOgUVDiO8KClxVvJ7PSWc1UotpX3UKI/2kK+wjmKq8Vsthqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="e9scF/Nr";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98FF606A321
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98FF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e9scF/Nr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1629615f8f.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280217; x=1797885017; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=heCqDZGR1eBXnPmnGNMb9FfA1qE8LBz4/uoq3re5U4E=;
        b=e9scF/NrzWxo8ackha/HFqsm921s4STbZJBk9eJfhc6sScw25YMClBPTbe203tIajX
         ZvVxRQUBzi94TXG/I1EOb0DgSyNKK3B1Uhnbd8H3iroQ+7zGqczMPhSpkdoCVCIh7jCO
         y13TTpcMY8gjhO4Q8UWOw1U315303QEYYvxVxaeoEWatQiNUtbAZizKJGiPPQ62O+mdS
         5VP7F6JL24UH9ZEqSEsnZs5dyO80endXxMeDkNn4t07KbZvklpJIgjNA6Feqs/DSFA9q
         HLWULgCSjatbbioEvBojXZRLmaPvnvMyt2aSRSeAL7fNY0ORTwNFiS27VfEY+zHDTSUI
         P8YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280217; x=1797885017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=heCqDZGR1eBXnPmnGNMb9FfA1qE8LBz4/uoq3re5U4E=;
        b=CCRLRBV3pH5XSXT1frsx/zTqJA6caiXTRGzHum3aUaYQNFKNJQ1W705S0QmsUpC4yd
         cKCqek9JMOwstFC98KfEmir5VfJpoFbVq7ZLcWLFqDY24ex3QI4gH31apd6w7hpeOcVf
         /ebEeGjPOGVXd5yLa2t3jSSOBJJIf2Iuy8bfoKqM2QDJCZwA/AEKWNRzVgrG85fEfCIS
         4Sm6dDRTZqH9vjLrZ2y8rRjL7sYNn+CNSMuEIRZQNgSic4DG+8LPOVPdDgcDmlfpZcrb
         Ua9tUGehpmgIqiccr+lf9vuJiapsVoFWL1mPFR7S5lVguh9lfLeU/UJWDbMN9MV5B+zS
         UVQg==
X-Forwarded-Encrypted: i=1; AL+hErGc5E5TXpt9cA47jzKA4QkLH/yggkAlyB+yAi6CXKpaqzYfs3I3gQNE2X5/bBHs7FgtAYqkmRpHMJbx@vger.kernel.org
X-Gm-Message-State: APuU4Z8nMRAGJXlaqqS4opXQTjGWvL41KGRpEMd2gBzw3VO+j58ztuB3
	JGogxjIlnXB4KhoZfPSsS5456eupMet97+Q3Pc4kaapyCnTXG7E5dv+sWhOoWdmx+yw=
X-Gm-Gg: AZFdTZe1OQX7nj5R/Sg9+/urjJ+e6vwqBlUP7X3xJrXwsqzPZHweLN15HHmWnBGRT88
	gdmOl6M8aiGoRbU4yrdYjBzdiZ5veqU1X/zSBucHhZ2aJgwBaxLeJoJqYihdHlbTs3KBJ/9LGCa
	Jfjo+Pua/fE4JgHhEIsRKKU7UWAR9dDcjpCSfnASoyCF/MhTKVrOEVfXSaILFrXFsdOSOqnx8LH
	KB7p2hfIOlVm4pnkSu+lEE/fQky6tNJqLZmDEr5q76lmDQwe0keXHp5KZn5JZMDTx4hsQpQTOXj
	ENrQ9qnvs4/DGu2JYfZQWxqyKGkaYVzq3jvPWUKR3F9Dzz2ElqYvgPtKzswLQvVpWa+dJawgs4a
	uXXGSJKS7MmLwn+nT5ukVlXDFE50rXsoQ76M9PxuB+pQ65tIddQHMw45B+MdrA3YLz2tXu9ugaK
	VDD486ozzuZFB8ks3qG69eHHXL9THKSZq4bdKISm1fhVddQoHEI1h/xhBdQUug+p4AhChvx3JEo
	oTX2rnB9eANRF6SXOMOuO7I6olN1pRBgXcyjMr52T2YcJh9PFh5/JioeoY1/TAtQns4V8SQGzTg
	s/JTRdgBZ0Woj/Vte8ncPQNg4rxYOoxb4gZu6EQVV4+vfvhg9O37bS0OkQ==
X-Received: by 2002:a05:600c:3542:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc34d4c004mr170811615e9.19.1797280217185;
        Mon, 14 Dec 2026 12:30:17 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89716e35sm30557015e9.4.2026.12.14.12.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:30:16 -0800 (PST)
Date: Mon, 14 Dec 2026 21:30:14 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <ayBRnESegbOh8bm8@monoceros>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <20261214165301.24998-3-cheng-yang.chou@linux.dev>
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
	protocol="application/pgp-signature"; boundary="3xpt272gm57lsfcp"
Content-Disposition: inline
In-Reply-To: <20261214165301.24998-3-cheng-yang.chou@linux.dev>


--3xpt272gm57lsfcp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 12:52:53AM +0800, Cheng-Yang Chou wrote:
> +#include <linux/mod_devicetable.h>

Please drop <linux/mod_devicetable.h>. of_device_id is already provided
by <linux/platform_device.h> without pulling in all the *_device_id that
create unneeded build dependencies.

> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Best regards
Uwe

--3xpt272gm57lsfcp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUdMACgkQj4D7WH0S
/k4FMgf+MHxGM2soKwhGLT+CP6ca8vNb/stmbN2xFK96raYgwLQaKMSj5Qu1rY0X
ZW3BlncYXiTwNB9rAKhNVUYp4e+cQoxAzzT6opCl6B9GJ4w0i3MeD8WRyzIYi/eR
eYsvVPSJICBrlR63ia9mqoyCafgHGz21IjL+UwFxpaMKcUpOhYLkbCceZALMI6Hy
b423LiqCI3tTsZnP1fCpdAg25BDAABL/GBlxUXO63Sd+ibZQCWspFgxf+UKakNYe
GrC8qh8qpBQgzIAZtzy4YanwlYoWpan6QjTy91jFsgGddjfMt8wJiCiaVThd1N5T
MFC2DFDVrFR9tkAaTZyrVBoFgTQHBA==
=Q4MH
-----END PGP SIGNATURE-----

--3xpt272gm57lsfcp--
