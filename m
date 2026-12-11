Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002391;
	b=N6RD4AcY96QWHd5cjFfRIQPlVXyLoLPOnzAp9fJ6CMAf8uJKu69xR/KW5gv+8cMg7CXS
	 sJkIfzhXs4n+GWEpMPoSGoZTSDxtJl6iHZuSolK8g4XpttJ7IylHFaQgvH2Xn9BIChaB7
	 UUHIA6O0AlCZp3z1CbjE/jS6CPm+SaFK7xgOX2wvZr3T5tY1PLjhtsPQv4/pyO4f0Pe/8
	 +xAi+Wo3+90WVifQ4ZVdpgmQS75kuZ7cKZEW4mxr3fCLPr62IT9Wfun3/zqmRYRreqNes
	 KU2XO3WkOLappKypS/eqEX06+mtsRHgnja7kMhLFdY8OmIeuUxmP/uE5PEL6cJIVwyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
	b=N/ov80iLMERuYQHdLA+MceYAr4qQ5m4lnnwiYJBkL691xZD4oST+V4qrthV4pHx40bXQ
	 pG0pkPyp7Sqzix1deJD1WuvQ9S0afL2UcBWutkjCaPCCK/ol3TMu9Xwij8lcTFVJ+cS8K
	 c4ReoqffeqsQ1fXVE7+cJ1teHOa+8GhbMKWt4ZT+N0qIzHR/BzIAs5/cVQLbRe3bTijvV
	 4kY6ELMtOlAItnF0lwL5odPr+kqkM2wC4TtLxpvZ3KobbpnHo98q8sxoCG+AHdakEXEwT
	 1ujJjpoG8wM7YxB+AKruxJkRkn0upkA57fpSggIV0sL0WF4FMvuaMoRrUtYYxA3MciQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fHyGe56z;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62DE606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fHyGe56z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso7873375e9.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797002389; x=1797607189; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
        b=fHyGe56z3X6M/fT/hngjb8v6scI9LV1+dETbGYjQz2BOlSB5d59tWqIOBS1YV2vjYi
         ciC98GplfT1TAEruIuR2ES+noZ4guupV4DDpJgry509CVW+8vKfC9xR50XUFujQ04Cqc
         od0U8nPld7LaeXkhFbwMNFbzsJonIgMRg8JkDNbe3EutGVAxRj/y9sxv9E5POW4hnFbH
         IeA6RoYMow4xWgpPRIBecG3wqIRscGeYghDc69T3dfZq0rDendJRRrfog4g9iFI9H6Bm
         LFJjbtT97p0WGh7AbJG02FXkEjCvQxL7UvzvLXU20I0z9P/loVuZhLXslWAZEAra18aI
         lqkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002389; x=1797607189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
        b=t0DeByFrEKB+3SZrlEvsvqAMnx45fJqOhetoL9sKGNHdB1BthUk4QOkmT1yVDfn3t1
         WhhvxlTNAFTORIP1r4yQiko5hR73m2rHxKiKborcwpPLNepvy6tFCbeuwmYarePIEIsm
         wT36A91hnURY5onmlh5G7DDQcYCunSanaIO1ylP3cC2pAcXfuRlZ+K0Ph8KU75M+0Jmp
         /630P7rhwb2RzG88dFXIsNrb3VQml5tAHd/+C6uK+qS+JNo4RqEvhHYei2wRPML4r/pK
         1CtVIetpkKSH5OO2s22CEn23Q8ft1t054zbsxSqV4GBEt7ahesFr2AWIWrXMc9x1fqpP
         lhCQ==
X-Forwarded-Encrypted: i=1; AL+hErHt/iHphGoFPKTYVT//Egelx6bJpiGGyl/HBfOEw+PWdmcdZxZZEwTzdEyhzUGncRVEvrYUTYSjBJwE@vger.kernel.org
X-Gm-Message-State: APuU4Z/uwJ5RqL80P0En129SruBouh2La9vUBmKibBNaWBwu4hylAh/s
	oFr9yJVFjW1O1RfJpgkBV7ErRXn339LXmfTtErDttp98zKdy3DOfQyT+A+AjhBRTNwU=
X-Gm-Gg: AZFdTZeMqos9TLZBkfsoFouengtm/4Io3Bo255LKwForgZzwcnC5xLSUZyrv+afy8mW
	vO/9RFIfU/rtLhVvX6rUSHQdwlgqb21kMfG1EP6omuExqnAuhOD2LDZh8gIXQlpVbFP/eWAyFBd
	3Oh7Q7RS1GW/LmruUSJHM88Hhs0IlO1tEiR+/Ktzvp8JlBRxua3vgIw06JZXCHZA7AmhRHyMdEK
	/CRODggnUh53KwTEVLOPq0zJKeQcuijA2KAmklErOdOq9Cc/00C8KqnSD+ftogj4iAGpJqoZQ6R
	pu+rZhctG1KeWwrlLI73QgV/TMgIXhI0fYqF655cAHuBsJUoazx3IqTlMfWWKH/W+sQr4TbujDz
	LfH329MY3ARBfJmHyCEmf5hfOL2EI6YBFls4Uel32mn4V5NfojDlRZDWZzgoEa7S0285L9iv3FB
	YpTUUSk1Cp6mQ0tuAQtrgEEAW2wlnVXPPTCBq98YoDaZV8D3AVp0vEhp5mB/D/e1rRX06lPpPir
	veopze0IUEwzVEEBtbOLcNKeXvHtyETRombchsSA4a9IMncy1z1hNx8aehYl81dGLiIFn17zLko
	5tO3tjw+3qXHSoYJJ3rxcD6UfX13DYjVUAj9Ulw70acvCZRfQMLzTvJlAFuyx/S7mawgnPORkrR
	56708AZysjdnWAH54GbKQcoy8EkeQAwqa16DNuWpXRkFYMpQvyxb6hwwF1g==
X-Received: by 2002:a05:600c:1d06:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bc27b66887mr60062775e9.19.1797002389269;
        Fri, 11 Dec 2026 07:19:49 -0800 (PST)
Received: from localhost (p200300f65f125a08f20b099b6d8c11bb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:f20b:99b:6d8c:11bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm67297845e9.2.2026.12.11.07.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:19:48 -0800 (PST)
Date: Fri, 11 Dec 2026 16:19:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Maxwell Doose <maxwell@maxwelld.cc>
Cc: Guenter Roeck <linux@roeck-us.net>, Miao Tianzhong <3514767322@qq.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Aurelien Jarno <aurelien@aurel32.net>, 
	linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <axwUDVkSVeEq5LAk@monoceros>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
 <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="rxz7rizhol7gh62y"
Content-Disposition: inline
In-Reply-To: <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>


--rxz7rizhol7gh62y
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 07:45:23PM -0800, Guenter Roeck wrote:
> Actually, just for fun, I asked Gemini (using neon-high) to convert
> the driver to an iio driver. A few minutes later I had the code below.
> Feel free to use it (or not) as starting point.
> [...]
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

<linux/mod_devicetable.h> is not supposed to be included here. So if you
pick up this driver, drop <linux/mod_devicetable.h>. <linux/i2c.h>
already provides you with both of_device_id and i2c_device_id.

Best regards
Uwe

--rxz7rizhol7gh62y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmscFI4ACgkQj4D7WH0S
/k51IAgAsxCtaGfgXNt3ZpdG44lhCX+gtqbk1dRUTDcYUtELwZctY/OLrB1U2sOu
0NcsbIIJeM08/q6kwtnvh3Y4Rx2xXC/tQFR9/AyquRwmTgZl6OFfll/ZEPBIBya1
Nnp5XWowDFXoPGlZ0qulOIGK+jF8M8VD4xHrOublZE2qXcnkndA0Xd5113yjtPj2
fcYY3Wo1cZXF7LeXj+PGIUyip/5geASlfwH8mJIQY86oQvG7S3y0Pwn69YkCfrxT
A2uM1Y7XQM69BMQbtthKDRyvXzFcPrcIFTClXoNo5DvjsmYhCy31HN+Jb/Xp5dFi
SFKMUeYg6TSi/8vNxfOeuFJHU2In0w==
=qC4F
-----END PGP SIGNATURE-----

--rxz7rizhol7gh62y--
