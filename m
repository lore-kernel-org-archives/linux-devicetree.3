Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728799;
	b=356y6fUBwtm2O81nfRbk2Ljaz+3ZOknjjdQfgGm9kUnNp+5zQzdXYR/laccj8gjrE+xN
	 VLriSiJpAS5B7NFY9lHW2pVSYq5IpkvlSiql1YdKFEbfDmg7qvaDkeZu91d6DZpJiacbe
	 9mIF1U+d0BVZfkbDuls5jDMm6v0MHU19l5dJxptXf2NYwxWCnf82wZwav6jutTycmsgcu
	 XNHcNL2+cZTf3k0UD26LLqDcRrPU/bcIRyDD+8s6Tp3+HaRDG4poG+RtF9J2d/xRZMQlt
	 lzl7OzXKQ0hle7tv0yCmwyxTmvcR/Sxftvg8EZKanfkKddbbvlp/P/+SWo+fbUujxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KrUgqZbggzqoTmjWbzshbRsOyAQca9IPQRrfk7YY7W0=;
	b=Os6jwdVtFWJKo/zKk4RvLdVOjG0TIlF0P37bYGbrx/TlzEGuTfhWfazwBIhLLQLZkUpL
	 z57VQAT0+gb3CWJZTAeaDL0t1R5UeE8K6TP9ZgJDtb9sV66OREAbm00VY7QdAR2+txztj
	 kUvDan0sUpk5+x+27vgVUmjIgpHwqZErROREHm+/dL0rmWAD6ejfp6UQw8fq42Px2fk34
	 d8bznQbIK0HuCYUGNoMszzJLvcWRObiFFO5bN9e7ggUkyxFOoW9+XH3V0708np13t5dqF
	 3VV+KnX2Ex/aB7kR81RII6sGndU8VeQFHjUfVsvUpxEf28krrRRkCavLFH61xiEHpVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INrCrFx1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06378606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INrCrFx1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73A1F1F000DA;
	Thu, 31 Dec 2026 14:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728798;
	bh=KrUgqZbggzqoTmjWbzshbRsOyAQca9IPQRrfk7YY7W0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INrCrFx1Sy2aRcUX3h8jNQsmac2OP7v3WnmMeNaqMPBl73E+fuS0ej9A69JUeI8WX
	 SLe44unWlX2+WmjlUlX4VDNIQ4N8fxq1TZSgAS8ITvOd/8CZ65HjpwM1+7swkvW45m
	 LewMLW4RFclgdNL3p/kXAES+KzevEyzIFJ/Ax5dQ9GK4x+XfYVS2hxhRmm0WVBcf4i
	 GYziMHgYPZnw+iFGlyecFfoww6VwOzypAE1lEUfXKiOGlNXN4r/5xbOG2g+twSdZnV
	 EvlI5GoaLh7rUX/aky+E3wlS3N2nkHdn4cKWFDi8yJmhhmUiZsu8AwaK1IjPy/qQfd
	 dEEKkqmQEMF0g==
Message-ID: <sashiko-outbox-294023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] iio: dac: ad5758: add CRC support for the SPI
 frames
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruce Tsao" <bruce.tsao@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-ad5413-upstream-v3-7-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
 <20261231-ad5413-upstream-v3-7-cdb880ce3280@analog.com>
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
Date: Thu, 31 Dec 2026 14:53:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: dac: ad5758: UAF racing DO_ONCE_SLEEPABLE() in probe
  with rmmod
--

commit dce4867c54018e482d1b3b310e52d6b5415e7437
Author: Bruce Tsao <bruce.tsao@analog.com>

iio: dac: ad5758: add CRC support for the SPI frames

This commit adds CRC-8 computation to ad5758_spi_fill_frame() for chips
with has_crc set and populates the shared CRC-8 table on first probe via
DO_ONCE_SLEEPABLE().

> diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
> index 3658552ec8001..de74335e6b29e 100644
> --- a/drivers/iio/dac/ad5758.c
> +++ b/drivers/iio/dac/ad5758.c

[ ... ]

> @@ -922,6 +928,10 @@ static int ad5758_probe(struct spi_device *spi)
>  		return dev_err_probe(&spi->dev, ret,
>  				     "Failed to enable the AVSS supply\n");
> =20
> +	/* CRC-8, polynomial x^8 + x^2 + x + 1 */
> +	if (st->chip->has_crc)
> +		DO_ONCE_SLEEPABLE(crc8_populate_msb, ad5758_crc8_table, 0x07);
> +
>  	ret =3D ad5758_init(st);
>  	if (ret < 0) {
>  		dev_err(&spi->dev, "AD5758 init failed\n");

[Severity: Medium]
Can DO_ONCE_SLEEPABLE() in ad5758_probe() cause a use-after-free on the
module memory if the first probe of a CRC-enabled device races with
rmmod?

Driver probe callbacks do not hold a module reference on THIS_MODULE.
If ad5758_probe() runs after module_init() (for example via bind_store())
concurrently with delete_module(), try_stop_module() can drop mod->refcnt
to zero and then wait in bus_remove_driver() while probe is running:

CPU0 (rmmod)            CPU1 (probe)              kworker
delete_module()         bind_store()
  try_stop_module()       ...
    mod->refcnt =3D 0       ad5758_probe()
  mod->exit()
    bus_remove_driver()
      /* waits */
                            DO_ONCE_SLEEPABLE()
                              once_disable_jump()
                                __module_get()
                                schedule_work()
                          /* probe returns */
  free_module(mod)
                                                  once_deferred()
                                                    static_branch_disable()
                                                      <-- use-after-free

once_disable_jump() calls __module_get() without checking if the module
is live, so the increment is ignored after try_stop_module().  Because
delete_module() does not flush system_wq before free_module(),
once_deferred() dereferences the freed static key and struct module.

Populating ad5758_crc8_table once in module_init() before
spi_register_driver() would avoid DO_ONCE_SLEEPABLE() and this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ad5413-ups=
tream-v3-0-cdb880ce3280@analog.com?part=3D7
