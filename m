Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270267;
	b=wu1m6Vj66O7S5b4ZCbn3DEDFemWqhEImkq/R/COz5+pbQr/Pl+yyHhrBxrR7EN/Nz5Ty
	 y06pwEit45VwcDDrqxZRBOnj0EpIdUHHgYUSQH1XwQrhALwSq4WLsYiT5hAbDxe4an0y/
	 DYYBZigMNQdnqWlu8jzPO5m+GT8Aq6myaUoHi6irjOFTpfRIH4S/a+v+fmbFZVxMNLv8T
	 4/7bVuoc3y5YXLesBsBmPJfYdU6YBg10WbhEDIkoCFwG+u7ocGCJFMz/mhQNrHkyI7JZE
	 X86cmniGs33C3fff3YDyDzfw6rdMMl3n1RteyzJ/fN9PxL550MuDHXNuAyXIbaPIQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ALmuWtKhlDLoG7qMTkhJfE8GeMbaySIbpPYH1i/ydfQ=;
	b=EQRWhA4bOTrtwYU2Nue+Mp7kT0PEHvl2fD+vmK0JE1w3fI8ATL+zc5jpPnMKz7G54Pb+
	 67IfO1d6ohJO5CAs8OWhF+CZ+CAFhHKAX0zVR11PFj6RiubJhigTsAAir5zdVjYgQ3Llw
	 65PLkemCGRlhC9zSJtYQ5yfk77Z5Uc5l/giu0dAJxp4BykiVUqAezX8rpX2jq+bRf2j2W
	 W0gN7e0HsxOPaF2Z8VABYQeL97yE3fdCHTAHNoPAJWr6FK8thgbDmYG4IpUTWgxsp/Wtl
	 4XbYGb6MaQzyTVD5ljmo6cYHOba9CQWfKEQybeq3PNckuWumdcaLXPlPos3zeLLk5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYaSrY6F;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07F4606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 07:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07F4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYaSrY6F
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso27289095e9.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 23:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270265; x=1798875065; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ALmuWtKhlDLoG7qMTkhJfE8GeMbaySIbpPYH1i/ydfQ=;
        b=eYaSrY6FhCIAGOToO7qEDFkFcGu3jqnGlhMzhO86y3jyIpc6KN4v7ZyAl0ua8qJagw
         dCnB9gnT432X7GvHIHl/xu4sqmahvX8iRN7uex8upHk4u7xkMGqVGioeWYLTPyh9Nv3m
         PFvdcyxSXdFQ39PvrlSmZG+GSKtVmszKezAxhpSHd+Xu/b0+RoNMofnKFOnFTZxTHDer
         weejSZdAevYh2VW2qSlZXrBlnMFru402UMRkPMFiULm+OdAuJst7XT8iYzIjYqhWbuZZ
         fcnLxFdjLcsGv1EFDBoM3gHcxYv6nGKDGBc6yyPBy+5SiC/Fb+rNyPpdonSFz/eDLWyw
         Y3Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270265; x=1798875065;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALmuWtKhlDLoG7qMTkhJfE8GeMbaySIbpPYH1i/ydfQ=;
        b=SGdCffEd6HMtWX43wMGBkKOzChm7zUWxUBhiJSoX3TWjaKblKQQzWpdLfpeusY2L0q
         6IlIWwZ3vbTf800rtAAoRj4m0nDRdwl2s37SDOGnuHoJfORLqaiu7gLO9POmfi5Un3gE
         QkfSkWwdtJt8Sswaf1vfW1WYjwyAd2mhBDWM2UcO1uZUDF7aqG8336FBGpriADLWe7uk
         BA1ZKed/t8DBd/Rb6YkF3zaWYCzsnlr/sHlwgpHAoTS2ozSZJ5YXonNh0LTJmuiM0dmz
         Y+R2VFW0ppl2NZp+o21g/x17WnwjaSrnxDhYuKXEJ5ccn/iFfTyhY+2AMaiiXP40ulv9
         rriA==
X-Forwarded-Encrypted: i=1; AL+hErFDsOYcsIGuzkb5cQdjeSTxwAa3rhr0k7Eiw58JvKpP3Ky7uPIGSRJA/T9DLP6VA0xZb5WHb3uk+mIj@vger.kernel.org
X-Gm-Message-State: AB4q+uFziirGIba6W+QcTEbsj6IZP8lf7/aHy2n2DrY7sVSgh6O07/Yr
	JkDT59ik/hnHVYspIeIFJUDToi1mbejKnCjBezBKQo+rIS1MZZ0T0EXhkGC7ltsB6mM=
X-Gm-Gg: AZFdTZf98e5qgNRrnmq3TrC3YACPqJ1tKTMcRa4Cc5Fd5vczMqRwlNAsCjOCoDTZD4M
	L/y59D67AA4Fmkt3eqxoUtSQfofeRt4IcvPLlFXJq+STnWpoHqbYsj0lnGMZZD2Hk0QgnXzLw8R
	EbIf2NyNhDtCA+1NfxBjgoju4FLghxcgP4k31NTEk4idGM+HKyPRkOndteSwZnxFqjk5fEtrqfL
	EHNFIemO1JBOpZNym96HJdPgE8toXRoCrFB1oG+WOwgNyzKLBTfgFhJe3/lFRi0WstoX8JX0QJa
	9TKD30umvU46kfzCUKwDcJcDCH/NAXswX8b7Mrpei5oEW9Ahme8wdme3keXcbaTqfAJGmuVJjpu
	HSvb5g1J6x169AZ4DCJ+4JmUHOWrqSn8dHYuzwtFFfQ7sbWkgE7QY4Yp2u4oPoRVnE4SRtr6RrH
	sQ2IqhcK92LYboF1yGmyf5Yk6IWEnEeyHCkUursDtLLOoj5Whm0BwN3XaTTPQOa1Ov361SN54MP
	iw1tjqTU/SVzN+hu+MSqNwml1FF2zV02h/PaSQtGFNn/WywgkLe8YymAKQ9RfqgAz8Bu7prMh87
	fEsfoBCSEuvjJn+zw+53AKAtoXSfOzYIMbxWwvPYNJ1xgAVjTNbi9TA=
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr217667635e9.29.1798270265126;
        Fri, 25 Dec 2026 23:31:05 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm364144285e9.0.2026.12.25.23.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:31:04 -0800 (PST)
Message-ID: <f461c1ad1c3dbcf877a483f499528de147ee838d.camel@linaro.org>
Subject: Re: [PATCH v2 1/6] power: supply: max17042_battery: Treat a missing
 platform IRQ as no IRQ
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:31:54 +0000
In-Reply-To: <20261224-b4-max17042-v2-1-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-1-56e1d576995b@enser.io>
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

On Thu, 2026-12-24 at 03:28 +0000, Erik Peterson via B4 Relay wrote:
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
> Use platform_get_irq_optional() and treat -ENXIO, which it returns
> when there is no interrupt, as no interrupt. Any other error is a real
> failure and fails the probe.
>=20
> Fixes: 0cd4f1f77ad4 ("power: supply: max17042: add platform driver varian=
t")
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
