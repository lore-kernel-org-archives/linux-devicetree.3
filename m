Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848449;
	b=ha/05PCDIJWq5DMLUeNywBajAdauDis6uw2UAGBmWfEAygfePZsgaEZsfGKV5isZAK7Y
	 S2N7hWZUL/h/+Ckk8McvFFQ57Ye78Hr0JpMn1JdF3V7huEPQJtkcMf7u74XVg4c5zWEyi
	 ndjDUzappcEZCeKso03Opy8uK4MJua+uG0yLhAbkM89fKSLeZ+vUsJpyr7QDJUko+Bv/o
	 WVigqYYLKCDNTnRKwZdmRey6x9lclFGDQlvyoymoIHeLmci+fzjRFmxc2bXZadAlvVtx/
	 MwCnGqkoaDuJ0XC970Q6BtPox7W7vlz8l8hc1FfUZNzbDV5FqpiFDxPsdMSGnAx9gsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=TR8NIdvXljGABMx7lSoCoTKQSWGezVHetZDAiOU4sDo=;
	b=eX9xPTGv6bRADvI+qv24ICdo4ceIQo78GR8kf7DnhwBPcQ62IroWl0uQMCCba0F6w76n
	 0Aypa+0bDXgKxvxhVneBbOYFIddKUhdhwlmIzSomPNI8GdfCSdKsraFYNLltzmXl6wHTG
	 A0ohDSzUv58+enKZQy/Dh0kJZm/b8ITRtod0kiLqjNCEvQynrg1B+OpojQwQcqdJtJ7KY
	 33W3X1/NWJ/XbIIwuH1GygfpWii3Up5VAWIzZqOF3xKdO7/9+16weMqMpnkzgwkCCUd7x
	 2YVbJ2T2Jurqe2uqPzlnWeeGdUqaVKclvajEam3JfcAtjFCQMiModr+gSkyryPN0rXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dl8zvSi9;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C80606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C80606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dl8zvSi9
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so790953f8f.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797848447; x=1798453247; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TR8NIdvXljGABMx7lSoCoTKQSWGezVHetZDAiOU4sDo=;
        b=dl8zvSi9NgUpe7BSMiNqFf9fcgshz6Zyg5VuGcVaRKyKIn+96iteXslco60FjczXSJ
         nYun+u1oFD8i7s6ycmRSOnpkHAQn+z8KyuBHDf67D0yfJIdGYhYBXp6UuTWQBtD/hPUo
         l+Wv8/X5AzlO/eBES8r0+69lHqmGDK6UIjirT5Ojz5+oft9WOo8mX2/QkeeAxbxHa/78
         Jiro9VJEfCLpljP3gYCxiyUE+LBG1UyHIbR257XxdAa/ZZMv2joJtIsZCUGJlZ7LP2Xi
         Qvh1C2XtR1pYN4rNok/9gP9qvoecGT2y6iuY1G0zXEeZP4PzjuO4wBk8ZtU11x76aHU5
         gqtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848447; x=1798453247;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TR8NIdvXljGABMx7lSoCoTKQSWGezVHetZDAiOU4sDo=;
        b=ZDKeEJiqibt80Mav2TtUEKntg4eqPivE26FAe/6H3U9xlOVsZ2M5YbOnIGYbtO98K+
         sIefGPWsOIUY0vcV+yM7S7TCCcvdCkgNo8UI/hZxIsiJU/UjMzNJcsJfGv9jol9khBzb
         XCyyd1+nTP0Plr6z7E2Rdgu/EejPWRlni6//5ez2YxajThddVYnMVGLk+3fp+4B8wd4D
         Tw3BKjkkdPom5sZlr7tCi+SJv/1G/8s5onESE95+7AP0lD8/MXFobOYJZVPkzqFqqaJO
         pHWj5TJQtAsB6FN0IyGF/yvAFkRvuO2HRJWW7amPUgCt3Wg/B3nvkffIbHGkx7Ir3gAl
         HL3g==
X-Forwarded-Encrypted: i=1; AL+hErGD3VscOMQ9XzjxPs/Elac6y9ZKGoKEmAnYY7VS/VqafAW5k7mCUyXNaq1H5g/mL+N6rxqvmfWF5nki@vger.kernel.org
X-Gm-Message-State: AB4q+uGYZQlev/xvTQCtZrN21OowBUdLgoDWCsouCdi3vem6KvAzCPIu
	9buD6mn78IDEpJqLyMt+M3p6RygAFcpxirCi6FZNKm4KKF6xibhESovSI6aOQM2R5hI=
X-Gm-Gg: AZFdTZekF9jz8ZG2tdkE5KUZIu0yKxcNsv0/EbtApmnHE+qZWJcLVojosSZZCKyMKRs
	cy2oTLxupIrnZBcfDRjLToPHsuqpestbc8Am+MMvGNoMZbruyHGMoaVyrg6jtMfPzhW+keCC6Fq
	JWA0rXPLKg9hti6QKBEQt066oEcEvVzALnjKPEQ7idfSE7XRs4rdgR/OKVrl7HGKiwNbLQiC8Sc
	dY0vVHtRmNs3M2/Xb5EJgGpzkQJ3kQxIrYBFbnsw8DtyxVgXsu4klcCEZTuAMI6zR3xL2PUyxxx
	E+QgS+5H0vxngl2+pkVZEBKrL1gedxrHEvuyTz5TLTa8Gt9sb7t4sAJMKCcHk/0kacACe0jFb6I
	fjWmu+38GZ9VLdMkLshDAZzsEBvoE7ghnOCRwCByC+GC5dSmtV88oKtnjqVEJfaoJVKUxE0aj0/
	xVlLv/ESYf1GaaJV/x2TWHmSNkhLr+L+8wCXaOfhq3epudjE5AsgK6c5UpYNrMg7ct+8sdIIlyS
	5hjfD/VKV06/0sKHKEp1rnSW5fD6mmNkJLSwbZsPsyycwfHQocdXyTtCXJMNfo+f898mtO6ya2m
	iWAsCLOxdkf2TRnsyUHfZZDEc4cxsBARwxGEkWLgvj5c/EjCtkYlozi0/lmZeSWaNXlvWaiG2Pw
	X
X-Received: by 2002:a5d:6584:0:b0:4ba:18fa:1187 with SMTP id ffacd0b85a97d-4eee37bf69cmr8445360f8f.46.1797848446910;
        Mon, 21 Dec 2026 02:20:46 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm15730367f8f.43.2026.12.21.02.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:20:46 -0800 (PST)
Message-ID: <f17b9103ae57ee38a8040a847a165629fd553d02.camel@linaro.org>
Subject: Re: [PATCH 1/5] power: supply: max17042_battery: Treat a missing
 platform IRQ as no IRQ
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 10:21:33 +0000
In-Reply-To: <20261221-b4-max17042-v1-1-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-1-90ae61a26cc5@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erik,

Thanks for your patch!

On Mon, 2026-12-21 at 07:48 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> The platform driver serves gauges that a multi-function device registers
> as a cell, such as the MAX77705's. Such a cell may have no interrupt,
> and max17042_probe() supports that: irq 0 means "no ALRT interrupt".
> But max17042_platform_probe() uses platform_get_irq(), which logs an
> error and returns -ENXIO when there is no interrupt, and
> max17042_probe() then passes that negative number to
> devm_request_threaded_irq():
>=20
> =C2=A0 max17042 max77705-battery.0.auto: error -ENXIO: IRQ index 0 not fo=
und
> =C2=A0 max17042 max77705-battery.0.auto: Failed to get IRQ
>=20
> This happens on a Samsung Galaxy Tab S7+, whose MAX77705 gauge is
> registered by simple-mfd-i2c without an interrupt. The gauge then works
> without alerts, as it should, after two misleading errors.
>=20
> Use platform_get_irq_optional(). Pass a probe deferral on, and treat any
> other error as no interrupt, as the I2C probe path does for a client
> without one.
>=20
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>=20
> Signed-off-by: Erik Peterson <emcp@enser.io>

Missing Fixes:

> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index e965659cd49a..71f2e82833fb 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c
> @@ -1608,7 +1608,11 @@ static int max17042_platform_probe(struct platform=
_device *pdev)
> =C2=A0=09device_set_of_node_from_dev(dev, dev->parent);
> =C2=A0
> =C2=A0=09id =3D platform_get_device_id(pdev);
> -=09irq =3D platform_get_irq(pdev, 0);
> +=09irq =3D platform_get_irq_optional(pdev, 0);
> +=09if (irq =3D=3D -EPROBE_DEFER)
> +=09=09return irq;
> +=09if (irq < 0)
> +=09=09irq =3D 0;

I think this should be something like the following instead:

    irq =3D platform_get_irq_optional(pdev, 0);
    if (irq =3D=3D -ENXIO)
        irq =3D 0;
    else if (irq < 0)
        return dev_err_probe ...

You still need to propagate errors other than ENXIO instead of
swallowing them. platform_get_irq_optional() returns -ENXIO when
no interrupt is present and other negative errors indicate real
failures, not just EPROBE_DEFER.


Cheers,
Andre'
