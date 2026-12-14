Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234719;
	b=wCL4+Xehw1Roy0QdtirkOE8/QAuTXtl4vn5eGl091OAu+kgVLsrIGQe8Tl4WVnvF8ANN
	 kA3rixW/x6G6zqoGVc0yCbXji3kDaOmP09xOehCIBKIjptBEPxyL5etclBE/OHCL1YAJR
	 oStj+Acmu9S9HHi+SRp7LOGEQHCQOSHUH/G4dIvK9/+HchM+bq7H0g7PP96Hb6QV5oRLI
	 Ig6H/Wiu9ArjD8PiLwPndDJd1P1YhavValez8y3dzE1f/ijv4rmKle1gYJYV5iRmMuIYn
	 0KESeMtNHfzK+lIQkcNGfejo1xsFTAuL1ICrR9uUJOaWH7Bw+jHhqM4HrfwHMHuxTYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QWoxPzH1e/aBplX/eIJPuS9FbsaAnMFjO4tussChxqQ=;
	b=ORPQlfre2kBM6ZYohaysm3p4GFeLKm7by3WtXv52F3cud4evBxvmQMiqCb+mPA4yelhI
	 P+7W60XjKWJd5VzFa1jUrXEhaeJjznUfSWAPcyFa/52gBXHINaVIOBJ8GmuNzQSxJidWj
	 pZGKEppi+M94z/iDvtmOraJpGkxqWpt7wAQzY7WKJFnMkqPn9mrdK+w0zodSnLsH+XJQj
	 +c8v+EoZaQgxzRBH7wA27G1a0m6cbq/vTrDLmGoZLV8S04yajpIAv9QuEu8u2B0OVacO5
	 R2zt4kfUUG5VT61MveabHOLdqj9zGbofV+UrtZJrKTbO8DpxzL9CsVc+lKXXljza2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dzd2vuwW;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B471606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B471606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dzd2vuwW
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so17928085e9.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234718; x=1797839518; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWoxPzH1e/aBplX/eIJPuS9FbsaAnMFjO4tussChxqQ=;
        b=dzd2vuwW+WCMQH4HXDqc+u8iEsfK6uTibDtzDiDoOhQLKZvt7zkoxBdknvluvkMnj7
         mdyb4Pe5Qr0XCQNd/QbHduZ4qtJbAzxG6VAwHXS93py/PsKjLXmkH04VGl6BZj0r+lHH
         7k8cj3SbPveHuqBH+6vbs+1tIMeIzXQKeLTEDO4Q3teH+XLSUTQFGWDWJu0OfV4yve1X
         X18cMUScTgMmptYaamG/bdUC3sfS2iyp/jQ2H7Ps/2pGnDaamC/+uWTNDhJqee8ffl/b
         +qgV4fMQMyN7SOzn5wTDLoMH5SsNqyDD1GnElknP1BXlLiQskPijhWdK5eheEY8PYSTN
         ceVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234718; x=1797839518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWoxPzH1e/aBplX/eIJPuS9FbsaAnMFjO4tussChxqQ=;
        b=k6IXrSr22RWQyb9GyiL8hpRF33V1njtpxSi6nmXWad8z7HMFjHMHwaQaSwKtpUENgC
         MEv1GKaLeZMG1i1p+wT/w1PbbjKi5GlveeT26o18aIRsbXQYJmebr8hBs+vnN0TzoOQM
         oAaTTOU5QdXI138hDGndawNFA63gMcf8ZjREq5NI5ftXnHUkW726jxd6JzviRoxB49Kh
         W+dA76v7JFTWAoGA2JHaAiZZT6Xf/auPa2j4+y1BSvN0vxuVXdvGbJYiNVsYM2PcNSGd
         u7xAAQrcrdSgkKncR3foFIa9cdvSkcveX9jYAE2AY0yKkmFHvYlaedhqngIz6HU3Moos
         yx2A==
X-Forwarded-Encrypted: i=1; AL+hErH9b402O85v5Of8CBeh1Okca8jWDkEu0rcQuUm0qf8CQu18rlVY39XP6ighuNARxQQxvmqKXvV1XEBH@vger.kernel.org
X-Gm-Message-State: APuU4Z++dxLpvcTfqigCarZx1jwlwBgNq9g8pa4lVFeD1fbLnQcSKpZ2
	mijy8T54TUT3VnqHns+BWDCy+FTka7mEq248N9kDlRlnKfxwvQCRY8oMjG81bcjiNZ8RqEF+KUT
	EuJEV3ic=
X-Gm-Gg: AZFdTZciTRBW8JtUIgiP9qZYNGjJk/CfmyWN1W0kdhjJk+WRILa/tb9rxXQzsyTl7UX
	6n/s+nWJ8+GarqrOwbl089ujsw9AQLO22E3+o+s2udqF07OwQ5sw4ztRpLuXMpNrCQZ2W/emPK7
	67ktRVZEstg5soNm+E2ZFjZUVd9BDPJuxO947BPvXqhk2yPE43H9G5nvTQU+MbN61AfIeY+HS/Z
	OmjG71aiQW9eTTlUNb2q3sP1O8vC2ejU+9R5lq7/Eb6B+Nf0KFwNc87wg/B20xZjrNf8bwoXI86
	9ddPEgk8P1SOthhtXk+ob4+QRU6zHhGpPfI8QQZGlFqLSrwCw2tKH/BVPODhx2ssv1ipjvT1Ql9
	aKeSUmxvu/z0sJube7gcsJrJ87Rv1KhFp5G64FjZk4VFp2uxudYs2N5Y5V2nPOzoCanVPeeP/VS
	9bQNUxEHka5pXsgPBzRRtWw86E3c+d4aGFkYQTlgQHUI6JOhU6/dUJPgWoLU9t8KFs9BJ8V301i
	H39J1r6I6XxL5DJkAM4mKPsoc9zSQHzs7kp1RTXdtY/SgK2l2xp6ahcBFEKjQJc0JyS7XSDnrvs
	90IKXw6bsMQpgLQ1tcOgG4h934DN9Bx8O6YiznrXJXe/X4S7r62AXyq9JfIR6AkBbHwbMAAGwB9
	4SHh9Mz+jy3/nx7qMlWKyBBeKqBMEOnI1nRVSbg==
X-Received: by 2002:a05:600c:4f84:b0:4bc:8888:bef6 with SMTP id 5b1f17b1804b1-4bc88d50b81mr59695925e9.18.1797234717691;
        Sun, 13 Dec 2026 23:51:57 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80859f15sm35175265e9.0.2026.12.13.23.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:51:57 -0800 (PST)
Date: Mon, 14 Dec 2026 08:51:55 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Maxwell Doose <maxwell@maxwelld.cc>, 
	Miao Tianzhong <3514767322@qq.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Aurelien Jarno <aurelien@aurel32.net>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <ax-f1RXGv0M1tXHh@monoceros>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
 <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>
 <axwUDVkSVeEq5LAk@monoceros>
 <ecccff05-fb1b-48a1-b403-d45ff8e0d9a7@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="itasgj2nn3tmtcsj"
Content-Disposition: inline
In-Reply-To: <ecccff05-fb1b-48a1-b403-d45ff8e0d9a7@roeck-us.net>


--itasgj2nn3tmtcsj
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
MIME-Version: 1.0

Hello Guenter,

On Fri, Dec 11, 2026 at 07:40:47AM -0800, Guenter Roeck wrote:
> On 12/11/26 07:19, Uwe Kleine-K=F6nig wrote:
> > On Thu, Dec 10, 2026 at 07:45:23PM -0800, Guenter Roeck wrote:
> > > Actually, just for fun, I asked Gemini (using neon-high) to convert
> > > the driver to an iio driver. A few minutes later I had the code below.
> > > Feel free to use it (or not) as starting point.
> > > [...]
> > > +#include <linux/i2c.h>
> > > [...]
> > > +#include <linux/mod_devicetable.h>
> >=20
> > <linux/mod_devicetable.h> is not supposed to be included here. So if you
> > pick up this driver, drop <linux/mod_devicetable.h>. <linux/i2c.h>
> > already provides you with both of_device_id and i2c_device_id.
>
> The submitted iio driver does not include mod_devicetable.h.

Yeah, "if you pick up this driver" was ment to the original patch
submitter if they pick up your prototype. Sorry if that was unclear.

Best regards
Uwe

--itasgj2nn3tmtcsj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfoBgACgkQj4D7WH0S
/k4QFAf6ApzVbu7BCAfBdiDc/X3bkBIyM2uWb/WHUG8U5JIykk2Z+EpltufshaX6
uIcD7Civ8TYEk3X/0Z5dqnWT65wkcuSX7mfVKbeJu4gWzM5bd/jgGVAeKdw0Dsgv
osg5tT+ph5gkEM82BvtQGsm172DQAHdNxEqL/llq3wFYqP16tZJ4uQI5CXmxAkWl
FC+qdPQlZTuEkwtqMEuNnmoycUQ2VfJDpuirBWblnjWxBHpLU+6GTZc0OCtK6JNz
hP5LRThwPKtKqiJMUJPm7BuyRpkVaFon1spDLQny7WW/WljPfR23ce1ZuK5iPhrn
NlfZ099eYyAYd+fqrieh1BkIjpf7dQ==
=WXSK
-----END PGP SIGNATURE-----

--itasgj2nn3tmtcsj--
