Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451363;
	b=EGgjMX9BZ3LhuaajAFl/Oh1NbbqkZcZnPLcl2edMTimc9ArfNM/ww+SrMT5FYPMDFb6J
	 pXXF8KVsY+YDGDefUG2ft//z+u5iZYf/8GjSheBvF7abEkfAl8rUP+3GuG/w278f8M/OR
	 YtDwOLzyLAFANkuoVm5T/kAJkTaECNvfLAVmeabrKUikn6eiBpQlarY9lINQn28EoNu01
	 pKrN5ZyufJmgxgY/xEd3YA7wX++xj1uJBeYM0KBNUV5iVJABQwlD6owLARK1sibZaF1D6
	 ptTlTkfAbqWx+4NwBq0TW3WHg7r05I/3UMUWNBBbvJToCo/YvPdjHLZK0DuWHwVrRHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9mBvtMhQqSsM7jPInjvjtlWY25hGArLwu9UBYG2J3Hk=;
	b=jM4y0rvmsfTlYmmUcvdp28nlVNLEoxpyNqh2yRGktJv/QPqCZSssLlhptASMUrSz2+KN
	 M4ooPXvO/+a/lUdM1fUXunamYIWaZ36IqHuMQXoMN5S+KJh9Y6RPSGkkgQ8SCvlVKnyNI
	 Z5yOcjmDap9qlg28MV3KH87eJiGo3i6Cg25qaJnF0CtSdIVHw6/wvVlC18y9ycErR01CF
	 35JSCtV5SSeXSDvMDAjqDblH7dryD3r84WeVEZCoSZTeY2vPaf12PFsZZgnYnwHktgcMY
	 rj/UqcMgHFcLhHY/77KUk3jLfgtQ3DEp3tVBk7vJNJtwnf9J2KQ+S2JFLwMlk7BLNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="G3C79p/7";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0243606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0243606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=G3C79p/7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3022500f8f.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798451361; x=1799056161; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mBvtMhQqSsM7jPInjvjtlWY25hGArLwu9UBYG2J3Hk=;
        b=G3C79p/7Dm3Hhl5W7U0/9onlkMAqhogN90q9npMMGn55ZzoDAuGUGZJjlazkLYqiBw
         lHEz5ZakcSoXem6007ti8mPy2Z73dwH8J32ILnJPAdj+1tO7HQiokt8DDqoAQBPWyz96
         X4KSWNF9TJHMMdsx79+gvKYuRAX9M5XSkAaQN8uIDwMbw6wbZCJzLPhwzNad7EwF/Kag
         UOfK2devoEMPVaIudV/AgapW2QhC6FxuI91e6V4coWerQ5GgCLem+16YObKtJdE9fgqp
         J45GRRKTlaxfkUnw0Oq1gDnNYlv482k1dKmHr+LLZ5U4+F2j1jBlaLdgbWsaNtCUw4cl
         uUcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451361; x=1799056161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mBvtMhQqSsM7jPInjvjtlWY25hGArLwu9UBYG2J3Hk=;
        b=v2M0V5A7efyVYPMmDGCQ/xuv5Ct7NQBCqkYWlsiBMf+tcNjqdBkDFcdx6H3A+N4UP0
         k94WhZMibwv0K2tBcQPeVRKfTwIiHrqdQvEurXYamhkHWObaoYpE5Jtuobiwcd4o7+Z+
         ZUIwfmuZnBrpS9/NC8hug4Y5GeVMmTlnpMt3Kz+sL6Kp1xewQp6YqyK63vLdRUnOeefz
         UmsJXDfZBBmzHGzBXwZSmXi9Cr7LvI3RS1imuGFLYv2opUmVmlvMiqKMosKyWcPcc2QC
         ufSQV0j+7oJn733G8+7yFnx5Ka6hC16IsuX72D5lCnfIrar0UyvfDWu2nBU0PsmwKhvr
         AfGg==
X-Forwarded-Encrypted: i=1; AL+hErFKeRpKeO14jo6Abo/v4CdnQUpAtnBDTEKperVTsJvAJATW/uYzO3lyXaDGc3ONLLWNRD/aJpMfJqDO@vger.kernel.org
X-Gm-Message-State: AB4q+uE/eHtSoFF8IAN9PhDPcTqdqfvN+2bhJEOal4ECRSt5M/TTHp6L
	X1Gi+BE2dDvULNmjkB5Jh57jRdlyxXO/wambi07aUOIZnST3M0PHEAAHxr3h4f0XIjg=
X-Gm-Gg: AZFdTZfZ4BI0mbfGPKiMgc5Jeg96BHwQQk10uz3rWJzcbIExTIV13+qcM8tBVjMyttt
	AWWMVu4szzN2hIvmoq38455v6Yl7VXy8xjnXhQX2ULDNB0XXx1+t0+1155ybJzIgOhBn5fJG6xD
	z/zT/rkG6fU9JlbWKTqMCZXypKJeoZU5EW5mrLu7MWBEUZopuuOzepmSBsUIkTSN7ay1pODqJO+
	4ZwyxKsPbzaZXkJ9j8yK07HIE848xb4lVTRDP/4/2Mevbtdt1H/EEyNzZbJZvb2fToxHXdyEBGV
	L5Eqrc2LKObU6g7T0u3lPsshwMzIPw9YGuM6YHobwVzyrmIJRNQpxD1r2bdDy+9G6CgNdOanMYA
	J74PTFkmM6f5tlvjw9MNPRASqud1x5at9j+KzWOv9uTZ5n4u5d2c3X3fEKoGRw0qR0g9TvHb6BT
	34StzDAIjonWvyhwmQ7toV7I5oGmo0wJmVWslYcBtLE/0aPjUtNehtZqn3IM3omktB4fhUxDr5H
	2/ysVjWtRq4Ex1r9boPs4wTuTtfttE5uqK9LOtbO+hre6sbxcz9urK8OwgjRJSxKO0z7D500DGc
	xpMdQibniiuZvwEE319dVTViPxXBOn5OCbwKK59a891TU0fASGa5Q4pl
X-Received: by 2002:a05:6000:26cb:b0:4f1:57c9:5b5d with SMTP id ffacd0b85a97d-4f157c95ea8mr17112040f8f.17.1798451361101;
        Mon, 28 Dec 2026 01:49:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm51318398f8f.6.2026.12.28.01.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:49:20 -0800 (PST)
Date: Mon, 28 Dec 2026 10:49:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Xingjian Du <xingjian.du97@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] regulator: isl6271a: add DT support, mask readback,
 keep slew rate
Message-ID: <azIvzIXPh10geTJc@monoceros>
References: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
 <20261227-b4-series-2-isl6271a-v1-2-5854436b4ab5@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ah2sgiaifftcg7pa"
Content-Disposition: inline
In-Reply-To: <20261227-b4-series-2-isl6271a-v1-2-5854436b4ab5@gmail.com>


--ah2sgiaifftcg7pa
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] regulator: isl6271a: add DT support, mask readback,
 keep slew rate
MIME-Version: 1.0

Hello,

On Sun, Dec 27, 2026 at 11:38:53PM -0500, Xingjian Du wrote:
> diff --git a/drivers/regulator/isl6271a-regulator.c b/drivers/regulator/i=
sl6271a-regulator.c
> index 819324033..efcf82e3e 100644
> --- a/drivers/regulator/isl6271a-regulator.c
> +++ b/drivers/regulator/isl6271a-regulator.c
> @@ -8,6 +8,7 @@
>   */
> =20
>  #include <linux/kernel.h>
> +#include <linux/mod_devicetable.h>

Please don't add this header. The subsystem header (here linux/i2c.h)
already gives you of_device_id with less build dependencies.

Best regards
Uwe

--ah2sgiaifftcg7pa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyMJoACgkQj4D7WH0S
/k5zxAf/bK/TpKLkTDU2OPx9ulzkBWMbJqm7zM/Vuv8l+rQ3HGz4OjgCqfpVVI6S
Gvbh2XNyqWdQJy0GtDj4HkiPiRU/dir9VBQqOKHmpR8a8YjmaSC1K9FKiJWxEk9B
L+mdM1gMyNI4wwQA33vbVnyjY4PLl4k99SNRIVoeCvN33t15ZtTl3zXoIPx4upca
RDdFegXkCY6mdfMfWIcbq7+Fst2J7/44O4uB8AQlIzUdy00MdVHGz8HWlJ54glCc
YjiY4MV2VCD5Ee4EoeNLrYRLo7w2NW26bxcEDiYWNVYG+s5HIwL1ZXG4sAQD9tbr
bJB8rTRi016ebzYi+oZBwaQ4CqxCjg==
=BeQr
-----END PGP SIGNATURE-----

--ah2sgiaifftcg7pa--
