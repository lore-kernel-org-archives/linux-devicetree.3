Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798334778;
	b=1jrMLhNKmwGcpP0iDAMPVTyk6S04mAyZPhK48I0ESdRM4H0XZjaIWYws8bmhxW+AvFS8
	 OsL9t/Rn4tZMo2CM7L3DeIZDt3LAHU4CYB6Qu21rxwyCexxFFbP0b5Y/3S5k9hdNWz+qz
	 WfePhRaqhdWexaX4VNMukVfJkdtkq3RA3fPIlRt9Uhox6XbattuyN1Kny7ksZQYExHGV0
	 WqwXvINbtBYEkHg1g7AqMNVk4rAoIicnDk6x0QaFSpe5RDn/gGzDz9dgLmvbtG2lcmyTT
	 42qGmDx+6Ochq7dBfU89eghqHImbtyqcXbZXfDpC7LCyWjzQhtyOFVLGLFJzLhnNvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798334778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
	b=bxptX6qYbRu+XL2rG7P3ltaSQyO9jZkhMbScjuvLuS0zou3Wq+JEu93rixnp0a3ng0xF
	 5vS+klWIN6+/iDbewsbSlwGsJiiImKFqD/djVjCgj09IHbgC90to3iR03ccBy6nPqdt77
	 43S7YWK5WZmkgrs5kXj/ttTTM9uAQeWq+JTRK09FLH+3+QN8DV7YwiGlnZBUAbQSQfQTo
	 NaACe3R1lw/dWINjVkGcXMjfvjRikPjHpPkVHTBzcxGc2pYUANT1CPfT1S2k6vsg6iu/k
	 MxSWy7VvIJfqqk4tuWLhdiRuaSi5hx2Dgmiti+39JwAaS2Gk+c3FOcIQbWEXalO4tSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AB3pPxMU;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23665606A31F
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 01:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23665606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AB3pPxMU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso30176315e9.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 17:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798334775; x=1798939575; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=AB3pPxMUPwNjGXEHVUjLqDkCfL3N+lCH2NEcwY/3GvYVdhlCPFxJdeuzA6mg5hLB3c
         Or9H0uibCX+NamOru90Rc1OAgJYQ7kutRRSw+psrRFon4z2cW222cwCcQyXbXqNr837O
         I/gwvcn85PoP2osB80/HkFRQcSr8k5BlAoRNczC1wkrAS7veugzS7/vjEtkf7FmNSXSD
         box7b8dXzfeqhE/tIg+hTKmShych1B2UnzIQmQN/XIe48j9z9KS8xH/QD/g3J4/HSyzC
         z9u1v+iNMhT20nG0mWvHoPrW/+mgkjLDW935uhljiHhsKfY7MFKJyefAE2r0lQqLiIfI
         XJeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798334775; x=1798939575;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=LETF0kNHQ7QN4wFG+miqFk30VPNzY0dhmvUBSLigxtBA7K2GfwdLDYRuESxiAcTgXj
         DnB6Gd36a+w4HGz9n4KgEdAS+NhRNh81zChvif0KCR4SAUZapDjC+tTDRSSDelo+H+/4
         doJqBR9NESPQUcA3sjzgH6iGeZ2rL4SLhQEGdKdehNgVzcVAz4rD6jhay9g5ZzO/s6f9
         rh7l7fvcgxlNHmA1J1vKFdb9CCSXbHvYtbGsT+ALKsavPU4SZ3ZV0agzbb0M2aPzMH9i
         DpD9sYw3fCH6nDKUWz4MZIKAbDy5LK97ObKs6I263wRkl67Oi4SmBkYLAF19o0PKloy3
         N6zg==
X-Forwarded-Encrypted: i=1; AL+hErG+PLf1y9/eAW3lyrN7F0WVQkrt0MdtiqbENnz79+JIwil8krFSnK+Ut9mwRO32121a/OiHhgaNFl1z@vger.kernel.org
X-Gm-Message-State: AB4q+uHqbO0oXKtPQN5uQIxA1QcdKagqZBNei/gatWvETGNm0Wg6X+O8
	4DTDreu4UpZVgx0L85L6by9uJ/q7PU6eGVxpMvVHggXpVRBHcDWVht32k33lJdOdvAo=
X-Gm-Gg: AZFdTZeMxYj130LcHmVaZvJUYcX0mE9xDEwTJRIsZSqJKSju29/kbBTzT+2VwLixN0W
	O1h/AH+tSfAnl/uNrhclbAaJP5UMwJgCMmS2sKM8uREIM6FFD/KRPqPCJD1eL3TRhvnOPRUIxx0
	97byR4rBy7mqYgoURttnjkCzZhadVa7IOsd5h9ah5DiFc/5GJwH+5iVqDIrCdgqq99BxBvDMh8Q
	9/3UtRQsLMhyJrBsaUmzvgjcdTokHnZt9a2sLrN1ayoDaCLEaK81tFJf9KoOkZJsZGwwzMmDy7m
	TsWqw1APNWmEhkOYahCnoJLbrJBQ+NEvilY8bM6E3g/lb+AJ/N2ZlYexC8+8bFwm28DfMvJPqQm
	55MeevnP/BTtXO3hg/EK2CTcd8luKW+5Vp84EJdG+X0IbJr5kWf3jLOJew/sR5jqrjIr9IPugr4
	slgPkDnUxWK+FRfa0yZoZJryM7J877WviuYyXRBA1+c9RLZ4S3IVR4j6CT5s/NvFshhJscDDIj8
	jwtRQtVxh3vavfKJHZlkebm7/ADISVztc8x8f+RRoPu2KfOvfiYBqZxwG6Ap+PtSNJ3CHwoEw49
	4XQHSqqnhDinsB3msp3A8Iqgg46Msx2KmJlvdIxFgOn0VvdfrB7JO8oy
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr248031195e9.11.1798334774942;
        Sat, 26 Dec 2026 17:26:14 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm52128977f8f.40.2026.12.26.17.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:26:13 -0800 (PST)
Date: Sun, 27 Dec 2026 02:26:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>, 
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <azBmJwDKBRqGDbs7@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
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
	protocol="application/pgp-signature"; boundary="cqtue2je4m4gjxsz"
Content-Disposition: inline
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>


--cqtue2je4m4gjxsz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hello Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?

While the documentation suggests this would work, it doesn't.

> Do you use U-Boot?

Nope.

> I don't have access to a RPi 5 D0 board, could you please test if adding the
> "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

# fdtget -t s /boot/firmware/bcm2712-d-rpi-5-b.dtb / compatible
raspberrypi,5-model-b-d0 brcm,bcm2712-d0 brcm,bcm2712

is good enough to make the machine boot again even after removing
os_check=0.

> I want to understand, why Gregor needs "arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible" to fix a crash during boot.

I guess the use case is U-Boot (or another boot loader different from
the rpi boot rom) then can refuse using a c stepping dtb on a d stepping
hardware and vice versa.

Best regards
Uwe

--cqtue2je4m4gjxsz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmswaS0ACgkQj4D7WH0S
/k6XUwf/RwmVXf6i/rSoP0ysM25BPOYfs+onFJiT3Jb+1FJe9p3BEJwT/K5AanDG
HJopUh+h+xKAVLkAvMGsrAFfJC08AbrqMHnYqNh68oSbXENZ8vIdxjquBrf9hBWl
zNWVEWAqWNtyLrJJyCE+UI7i3f3nG6xhLWxTLhgfJTFs1+ZwN9uD7Famw4OmV+o6
cNng8mY05yzsIwTk0nHBs08wucavXvnK446thNVEiTGXmjruLycbCPF5ZKZXhvEl
wkHErZp+fTn5aL0D8BAN0OdPA9b2RwA1sVykro41bt1mNTsndzbqsvrKbz3NevrZ
/yrWd0nVwV75SiZpWJcdFlMz0VuVhQ==
=IIWT
-----END PGP SIGNATURE-----

--cqtue2je4m4gjxsz--
