Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380150;
	b=ps98IZKu3boWVSmFyyRTvFsrFY+vGxlZD/TOx+opk4gcslcJwo0FjoC21aJ3NQe7fqIw
	 3t3Yz20SeuNLICn/xOF2m7sCmeVINRIuj89rhLbsbdtYxeoqaLHl6Hycjd3ceGaBeGlBb
	 23+iqO0zjsH/UKO1v28RVMCLQGJheSvfjT7J1D49RnGIkSfIVchvGyloBBqBV8uo/1x+S
	 MsksbeEc8XH6g66p7aadd2jWN6O9w18ESEKWUwwdt7ppHbaeYSbhs8OckM5t4I5RuoyDQ
	 bJKN2brVKH87YKKS/WXUAphWXAnRWX1oTx0/mt8/5mX0zjacMMrmUgVKljYBJAQMH3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=34E1ot8SPGzh4OhsxdRJmH+DLvyut6gctsfrvja3238=;
	b=ojsv7M8+jmJglJl/kcQ1HFDpqNK7x7etDXJXnFXH5sHq/DvjcBHw7sO5UzsLYoO7EzfX
	 RCwlDxwwa49bjqsU6JoMAHiGeg7rVRS9DY/qQvGfm/QPD/5lSLHDQULcfEImKOa7wfQ/K
	 Lcjd6Mq0rhW+Sh09ON68+TNZreEMA/oyueBgIba/anMjgl5SvSb75CIiWieuCU/3qN/ex
	 NepEPvFOTwPFfUske2Yi1nCzJ4axUKwdLCHAea/SSNCvFAqMVVjyDz7VAiNxH/qfEvoc2
	 HzF+rlxN+ooIFWv8Z048ZegSmPEYfU2wZe2Cz4ZO6HQXCA7fynxC7t9SvJR7zJRM7dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g3KuHIqI;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81A9606A321
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81A9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g3KuHIqI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efce145bdbso2747768f8f.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798380148; x=1798984948; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=34E1ot8SPGzh4OhsxdRJmH+DLvyut6gctsfrvja3238=;
        b=g3KuHIqIivjFIiyA/2cQq4aPnmydk3i53mtPmm0Xg+uKQ/sRKEAFky1rBIUWHEiIs+
         mkXAq2RFmcQt4xR1ofBG0eENb06ubNeIVyZKHOMYxcPr2y/m4+2OvRQJie2F+1hlYcuF
         JH1vahveU3d4cmz4cbYceBWcRXrHW6MugaoUfDA5aocZLsJdl92GyfZrRP2reCMonpxj
         B4HoVr39CHeH2yr4tFHWFEsct3rCkc43imqQw94KVhN2idXXJc10FQvhXSldsd9yazHk
         MPE2iNLdvI5us7QoFT/jWWzvSX9o/Xj0GAeqxncl4P1EPP53u+2qJNHnpKOdg7Rwz9im
         vqgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798380148; x=1798984948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34E1ot8SPGzh4OhsxdRJmH+DLvyut6gctsfrvja3238=;
        b=Ps8VgQdhkYzV3FvSM88e47Qzk9AhAd7RIpBuzSwbhuWBTN8wD7V6sfVpJu1mg9p5lk
         deKGod3PHYxJROHKqIygDZEla3iYTiq0ui+N1E3K5v0uV4bBqMNWDr0ams6M8spk4uE/
         gEfNQ9wBbzfG+tDJLON3LbjYjenLQU1bnVBoWU/GaBsV0j44Z/hnD+43cHH2ZAktFepS
         TgEV7kb8XE/g1S/Y1i3SIfD1l+IHiZVcOBl5jQIX9d1r3YPBirRsZh1xh9FznCYokYGV
         lrQ5jeKpXv03UkkkskTdYGJejQtHpzN/+gHRMfoyNazY05o7lZ4ogHnOsKJE83X/AelR
         +jWg==
X-Forwarded-Encrypted: i=1; AL+hErH7nvfI/q8VOqU3AKZHancwYPrKMC8ZSq/67WGgFennIo5POWrgeRvq98Q+tTFpoYEq0buy4T7FBBXm@vger.kernel.org
X-Gm-Message-State: AB4q+uHstX5UYDHB8WDcB0NaBKiAWrCZgnXTOQHKoWfUfEidOxvo0fDz
	dQB5zIcEzqpBd11NThsuiwGxiWuroCACkGA3Xd62HKh3cSHpvLvCND6Idspq3Tqolf0=
X-Gm-Gg: AZFdTZeNGsBk29tkB6Gm5+Z6N34Lk+9towwfj6GQ+S+jgbbmfTemTFaMWLHqs9Q5Qt6
	wum40v9siBDrzlbkWBk9vdc4iPTjLWuH70vJs1/+vAYJSKEGozwofsmPvHYjxkkffrL0cX4TKfJ
	Wsgyz0YgZKnSN2ibLYvpA0oZmfpw1aT3xHappRi8beVYOMYM351GqqVmjk4Lzj6lUF60PX+5q5L
	Lng6WmLrvygVVxqUlZnWlEi7Td7VRjBljEHddk2ymq2geE35+BpPWCRDEgpAUaIpohDQVGhUWSY
	7C2SMTK7durLC5H5Yp9zMercMdJ644VUNemVvD0kz9tBtJ5bFBQpJGkthI1i2WReAL5Er7HiB0r
	YGOxpWqB+nk9NAfwLpTJTbbI/nM3xWpsLmw3301hmLYqjdnPk+u0niufHjAFl/P1BXcWMY5m1b7
	e9siw8mF2WnH5R6nL+fOJSNP3yMOx5rxcUVFkarP8N8OZWptL7gIfzg9RzHnoUynUo5I7tj6zZY
	cFxQmEauAVQXOMQrRmkSbrgwYgSTiB6Pj8g/MErC0LXZZFkwLzJ/PgACahdJiBBKxBSnJaofxXn
	lYnyq+2/ypjHD4xVHq6nTl+C70w5HgAzvAC6920V48xqNXWKRKlcIUwXxtC4RwtNufCyKkW0X2m
	ajg==
X-Received: by 2002:a5d:584c:0:b0:4f1:58dc:890f with SMTP id ffacd0b85a97d-4f158dc8b3fmr10995053f8f.9.1798380147828;
        Sun, 27 Dec 2026 06:02:27 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm52625271f8f.50.2026.12.27.06.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:02:25 -0800 (PST)
Date: Sun, 27 Dec 2026 15:02:22 +0100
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
Message-ID: <azEZi38YEIVuAT5v@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
 <azBmJwDKBRqGDbs7@monoceros>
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
	protocol="application/pgp-signature"; boundary="dwodsxigpgly4lu7"
Content-Disposition: inline
In-Reply-To: <azBmJwDKBRqGDbs7@monoceros>


--dwodsxigpgly4lu7
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

On Sun, Dec 27, 2026 at 02:26:15AM +0100, Uwe Kleine-K=F6nig wrote:
> Hello Stefan,
>=20
> On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> > Could you please check if os_check=3D0 as mention here [1] avoid the is=
sue?
>=20
> While the documentation suggests this would work, it doesn't.

After some reports in this thread that os_check=3D0 help, I double checked,
and I still confirm I get

 62.30 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
 62.93 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
 62.93 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
 62.45 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2=
712
 62.52
 62.53 The installed operating system (OS) does not indicate support for Ra=
spberry Pi 5
 62.60 Update the OS or set os_check=3D0 in config.txt to skip this check.

in the bootrom output with the following content of config.txt:

	# Do not modify this file!
	#
	# It is automatically generated upon install or update of either the
	# firmware or the Linux kernel.
	#
	# If you need to set boot-time parameters, do so via the
	# /etc/default/raspi-firmware, /etc/default/raspi-firmware-custom or
	# /etc/default/raspi-extra-cmdline files.

	# Switch the CPU from ARMv7 into ARMv8 (aarch64) mode
	arm_64bit=3D1
	os_check=3D0

	enable_uart=3D1
	upstream_kernel=3D1
	kernel=3Dvmlinuz-7.3.9+deb14-arm64
	# For details on the initramfs directive, see
	# https://www.raspberrypi.org/forums/viewtopic.php?f=3D63&t=3D10532
	initramfs initrd.img-7.3.9+deb14-arm64

	# Inserted by /etc/default/raspi-firmware-custom


	[pi5]
	device_tree=3Dbcm2712-d-rpi-5-b.dtb

Best regards
Uwe

--dwodsxigpgly4lu7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxGmsACgkQj4D7WH0S
/k4IaQf8CxsN1htLgIDfClkzmZuSQKEiDXj6LY8GE08/8RdECwxjNg96zR0FGXgT
gVlnQuqk4QUM646lNarQTs58LTHXdNqfi6jdq0AXgpFgG5dq06mspIiLHy5fIBCL
IMtLEMFvQs97gQdrNvqT6MElVwvlClTZJJBidg2/FexywF6nBwC2/xKYvhbcZ1zZ
xcbZHdvEdN1YAvIhKSLoh5bWe4IeptB4YxO7NWu9OkQiXvldSl0fu/22vhqP7xow
kzAqjtv6kMK5OzbDLY+j0fkP2S66QroIZLtdcgj+5/sZtCps/2xHsQIDOZsqiXHn
Cov0H+LQkSBdE/opnkN13hJ+gb6wog==
=+yhH
-----END PGP SIGNATURE-----

--dwodsxigpgly4lu7--
