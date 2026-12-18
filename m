Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606258;
	b=OXIUq3jPr5z6E4awdspnSlAb3VdabT/ZKca3i0tA/3sDAjgs/TLaORpBruTCmhGC9c5j
	 nHFL0rkBbHNlwAMBlRQSXLyKkv10MStWFHvmby/5ETO7FUi/S7mW9EQLC51idDWeg0nx6
	 TrmvkOzjbJjsXtW7gwK356yV6AakgKV0ytOXq+8rCHapBr2jzm949kZZpmbUVKqAsxfX9
	 xMg7AIeuHeF1k6xS7PVvY9MzSEl26IZrpNEAVmH+AxoiKvm9o+18d012anXl44e3MhAXs
	 m2Bm6ABsFjd3/O9bn7AefzGnfMoOKh/Hc23lfazefUQmH4rlq4y4nhxaVsgEjyyfpyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RRdM9uC5pds9bYkS/ZpiJ11Jvrga771iAIru0ENiCiA=;
	b=5DLdbpoZc7X8PbwCjkZcdy+EXkrUbSGJswS8M3LRk5fIUD7LRU+bg9+X1kRi992JZeWx
	 +/3FIjlyVtByvpQk5yrxeurkriWemNW/6IVhE03pwMIJTRc0gilWTO6WNP7zqEEg2EG43
	 Y3B9/uTZ0RmomENOyYwzmscsForo/7gkHKbn7HoqGRwXuB68uVE/jZnR+tI/EbXe4kBQp
	 ORIE4IBO0rstZOICnNUyi1/y8+hcA/PikKvfCrLvoRRpJgNSY90fka6yF2t6poUbIM0be
	 IToBR6zCTarlqwybgUi3op8oVXJSCRDIXLHd1WP6wtvnA8OeeM34MK9wwMiHV28fAlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcCOyEdO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5AA606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcCOyEdO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF621F000DE;
	Fri, 18 Dec 2026 15:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606257;
	bh=RRdM9uC5pds9bYkS/ZpiJ11Jvrga771iAIru0ENiCiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NcCOyEdO/bzm1m5sXKb5SYNQYsrLkKyEH73O9A6YAlfqye06zK23Q6Twa0D9UXHkU
	 gBTVxBctZHLDhvMnvs8CADW3TixInH1H8qbZ8/Q4Qh9FHywWcZiueRKT17mnhYzACC
	 ZvaYfHayqyjfc2i2QtUs6niyoNIu4rRpnAYovHkKI5objyWDHphmpsJqXDwMzBlLYo
	 Chy83vg7pYQvWa77T9JFmEx5Y7jTXer+C48Z2T93Q8G0Rn4RAiElg0eia695ge+0Kq
	 1xR2eBfxcIarP93jIRZVFiGFt9zsXmAgCR+VkdX/ODrakiShJsxxpfo2su/wC2/Q0J
	 x29falbuh0UiQ==
Message-ID: <sashiko-outbox-277978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] iio: temperature: tmp117: add support for HIGH
 and LOW alerts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Bonnefille" <thomas.bonnefille@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-add-tmp117-notif-v2-2-7e817047dd35@bootlin.com>
References: <20261218-add-tmp117-notif-v2-0-7e817047dd35@bootlin.com>
 <20261218-add-tmp117-notif-v2-2-7e817047dd35@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:04:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iio: tmp117: missing CFGR alert mode, pin, and polarity setup
  before IRQ
- [Low] iio: tmp117: redundant dev_err_probe() after
  devm_request_threaded_irq()
- [Low] iio: tmp117: missing direct linux/interrupt.h include
--

commit 558cd662d286687af01315985e85bd5b70683900
Author: Thomas Bonnefille <thomas.bonnefille@bootlin.com>

iio: temperature: tmp117: add support for HIGH and LOW alerts

This commit adds high and low temperature threshold alert support to the
TMP117/116/119 driver, exposing threshold event attributes and handling
interrupts from the alert pin.

> diff --git a/drivers/iio/temperature/tmp117.c b/drivers/iio/temperature/t=
mp117.c
> index 74cb8d62bef3c..ca90a8b71586a 100644
> --- a/drivers/iio/temperature/tmp117.c
> +++ b/drivers/iio/temperature/tmp117.c
> @@ -22,9 +22,12 @@
>  #include <linux/regulator/consumer.h>
> =20
>  #include <linux/iio/iio.h>
> +#include <linux/iio/events.h>

[Severity: Low]
Should this file include linux/interrupt.h directly?

tmp117_interrupt_handler() and tmp117_probe() use irqreturn_t, IRQ_NONE,
IRQ_HANDLED, IRQF_ONESHOT, and devm_request_threaded_irq(), which currently
only compile via a transitive include chain.

[ ... ]

> @@ -208,6 +319,14 @@ static int tmp117_probe(struct i2c_client *client)
>  	indio_dev->num_channels =3D match_data->num_channels;
>  	indio_dev->name =3D match_data->name;
> =20
> +	if (client->irq) {
> +		ret =3D devm_request_threaded_irq(&client->dev, client->irq,
> +						NULL, tmp117_interrupt_handler,
> +						IRQF_ONESHOT, match_data->name,
> +						indio_dev);

[Severity: High]
Does tmp117_probe() need to configure TMP117_REG_CFGR before requesting
client->irq?

The chip loads TMP117_REG_CFGR from EEPROM on power-up, while
tmp117_interrupt_handler() assumes Alert mode (T/nA =3D 0) where reading
TMP117_REG_CFGR deasserts the pin.  If Therm mode (T/nA =3D 1) is set, a
level-triggered IRQ will storm and saturate I2C, and LOW_Alert never fires.

If DR/Alert (bit 2) is set, data-ready pulses cause repeated IRQ_NONE retur=
ns
until the IRQ core disables the line.  If POL (bit 3) disagrees with
irq_get_trigger_type(client->irq), the idle pin can trigger an immediate IRQ
storm on probe.

Before requesting the IRQ, tmp117_probe() should validate
irq_get_trigger_type(client->irq), clear T/nA and DR/Alert, and program POL=
 in
TMP117_REG_CFGR to match.

> +		if (ret)
> +			return dev_err_probe(&client->dev, ret, "irq request error\n");

[Severity: Low]
Can this return ret directly instead of calling dev_err_probe()?

devm_request_threaded_irq() already logs failures through dev_err_probe() v=
ia
devm_request_result(), so this prints a duplicate error message and can
overwrite a more specific deferred-probe reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-add-tmp117=
-notif-v2-0-7e817047dd35@bootlin.com?part=3D2
