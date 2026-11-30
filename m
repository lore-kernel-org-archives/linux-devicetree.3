Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075359;
	b=hnRG16tb8Hczov/Xv+vibzuR++y4vW1jHyGEdfBeMINFzsn+S1W5SRBAMKAURZYrzZv5
	 XwPqGlM81ZiG7KFYIONOJjAZaHtknsQGjmMGLBzBm+kA2dDOlmpdJmaVoY+FIKh7JMOwl
	 9Gy/d1Crrf7oGh1v3Vv7DZonyeGx1NDoN7cSX8rkLDinRLjQ2lwE6nct4KHKXSJIshd6j
	 /e9s/Ol6cc8X2oQ/mi3ArJr9VVaMVnsNU0TwLVM+o5fRReA2wwGyw/r/PA+S+if0Z0i/e
	 u8sleHQ7Q+pFTOPEYJo1FafwWfeR3L3SbxPlhvAkGhbSMPTMnaFI0kdgNMhsbKyggtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075359;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rMniYXLCu2RJimHOvhoO5wWAPattxpLAVUEd2uSvGgE=;
	b=h1lNYMymR936D/aqTBQf74cHujTrT9MbjE6XZcyYsSVCl+F64NwKhJQANHqixMHJ+sl1
	 S2XqfRAu7H6WxYZj3sSonCNu//xPfuSnSi7pN0Bp5GBobITGOMdle4XjeLyIPIVgCilbM
	 br+HziqYWabyE199AK51CD3rvaVSuAArOZzknQ6dQLJM/3s/93l+7XwyYjCOsVw01D7S/
	 hC1yo3x317qOFpiuIBgXCrKPSUNea/3gm5R9KDxwoY//9S+y4febCkgkwwK1UBxCnQiRU
	 6mg3srWKAvnbKkL+JCTXtV0q2NDGKb4ZGFxNIdF8Dk/ILBuK49foVuYDjOFt+HQdSuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbQliXAo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8C4606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbQliXAo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855EE1F0089A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075358;
	bh=rMniYXLCu2RJimHOvhoO5wWAPattxpLAVUEd2uSvGgE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kbQliXAo3hgnQaktPRl/TLZ2M3Im2iJ2Wef6BxcjRAG9vbf+KwCho90F+ypvw3fjk
	 qtlWhu4dymsmjuQ7fajbMicGCu+68HA0fASjQmI6A3I09+XVkJfdi1ZTq13sj4uLEQ
	 58TIPUaKJzCLtYSWVXfcRJyIfDz78XJ3Qx4VLeHqRR2vjjuf9Fi+D+Yaf6ADoZTGxb
	 j0kO0OkqVQD9LwFAFmlc45Kn65LvHGjmFartCHfFzRlF8sWi19FyZ/1DzllKFij+uE
	 k0lM9tT+p/ud12UvZu+QpuUd3HC8y03aNg0JXJxQZl38mX8ClLWDJnJ/1MbSo+dlE7
	 cBe1VW3HbnZWQ==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c102ad8420so5739557e87.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:49:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFui1qu3Vw6fJjrIdCO9ZYi66i551vQlOfDyuVLU+a+K2GlHQDz0/CG5f7Bl7msIUH681z4W+W/hTUd@vger.kernel.org
X-Gm-Message-State: APuU4Z+KQpJcrwqNzbLx+dMjndMGi6iGZq1EqwNUIhK/16cDV559Ccx5
	3eFRh4V6wtkzyNsxZBWfQUJmoS+g2nn8+P63dapS1Wp352kFamgVy2RIHJes+9riETG30Vvpudz
	LhohPjjeT4K1TeqHyaj7qQlVgFf/BSr4=
X-Received: by 2002:a05:6512:4006:b0:5c3:24fb:4fa9 with SMTP id
 2adb3069b0e04-5c324fb5137mr5659241e87.29.1796075357320; Mon, 30 Nov 2026
 13:49:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <sashiko-outbox-228534@kernel.org> <20261123040142.48880-1-joseph@telaak.dev>
In-Reply-To: <20261123040142.48880-1-joseph@telaak.dev>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:49:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLn0uqJvQPb0ZTZsuaVANe8GqO+jADj0fSFK2g=jf8cG8Q@mail.gmail.com>
X-Gm-Features: Aa3M54rrqGtN4vmxEjsUSIubW6aFiWY0hhRDN1Dk9WGwsdpFIOuj9B678FDgzqs
Message-ID: <CAD++jLn0uqJvQPb0ZTZsuaVANe8GqO+jADj0fSFK2g=jf8cG8Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] gpio: Add Siflower GPIO controller driver
To: Joseph Telaak <joseph@telaak.dev>
Cc: sashiko-bot@kernel.org, Bartosz Golaszewski <brgl@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 5:02=E2=80=AFAM Joseph Telaak <joseph@telaak.dev> w=
rote:

> > Can irq_chip callbacks dereference priv->gpio before it is initialized =
or
> > after it has been freed?
>
> For teardown, v4 will follow gpiolib's own irqchip order. The chained
> handlers will go in after devm_gpio_regmap_register(), and one devm
> action added after them will remove the handlers and dispose of the
> mappings before gpio-regmap unregisters. That will also cover the
> undisposed mappings.
>
> Probe is harder. gpio-regmap takes the domain only at registration, so
> the domain can be found from its fwnode before priv->gpio is set, and a
> consumer that requests an IRQ in that window passes NULL to
> gpio_regmap_reqres_irq(). gpio-rtd1625 and gpio-axiado-sgpio are set up
> the same way. I see two ways to close it:
>
>   1. sf_gpio_irq_request_resources() would return -EPROBE_DEFER until
>      priv->gpio is set (smp_store_release()/smp_load_acquire()).
>   2. A gpio-regmap change so the driver gets the gpio_regmap before the
>      gpiochip is added, for example from an init callback in
>      gpio_regmap_config.
>
> Linus, Bartosz, Michael: which would you prefer, or is there a better
> way?

Does this ever happen i practice or is this Sashiko complaining
about hardware glitches?

I think it's safe to ignore if your hardware tests are working.

If you really want to fix it I would say approach (2) persued in
a separate patch.

Yours,
Linus Walleij
