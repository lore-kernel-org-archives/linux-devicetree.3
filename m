Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969156;
	b=hU2yqDukZmEcn1dMelIFLBD6xdWdDOufZys4y7dW/SlR8hqYrKKbOIchsNtG+BTJ1Jwr
	 FN972dVPo6z4huaKCtHsxe4Ek+e2gl4xs0P3IQPX5s5O+rRi6jkh1W0VJj35tYsTi09P4
	 NpIR5x1qo4kipheECzlIl8OVXb4Vg8Uz3f9+Jtlkqi9VwhGZbDvueULxg1fvWtz4HiAOH
	 1hV3L9MeS3638py69gdwOyWHsjmU1OI044aLNjl34Dqe2SKdlsiStTT5a6ohKCLr8cQkO
	 H76nGxjlr+QFFFx6xuOlFSjYemxutvxM00Y3aK1XR/gM39Z+cRWlPbYfRhGhp/akZSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DBHnC/Il0SIEImwEv0xZgmBfZuw/r6a/rYN7FVnfVIA=;
	b=YNJFITlRVw6RA+VL2C+lOZ+oDkrQdvzikuJigQ8vkrvhSpOYICjtNqBrCl57wSvl7J1L
	 H5Wl5Gs8D3j3FWE7pErLyrwtjzPxyIkoXX0yuqVZxfttvpIQ8niK9zix/fnA0hlDE2Zp+
	 hBd1ZS2SPJVpYmYjx4f9mL9HefDknmtTwjGdVnvxe/5iH7+TAklmmx5cHDdYMV9YqxOz2
	 kXrF0Wbf0i+eFMuW+2x0mqDqAB/HZ0RjzuG7bFCs7q3+iE899Hy1RvAfDjytXsc1swksw
	 ZEm2UZbecH5XMks+JEd/OyBl08Wut3kYSNdvHdvnxGqH8dNL9Dod83pQDqfTZUq2KIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOHDrzeu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFF5606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOHDrzeu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702451F0092B;
	Fri, 11 Dec 2026 06:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969155;
	bh=DBHnC/Il0SIEImwEv0xZgmBfZuw/r6a/rYN7FVnfVIA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dOHDrzeu/7QzpLaDsiu4ApnMYpWIycrnbQkKRGy+fRBgjsjypLmNlY/PTO2sEEbod
	 iqwMZ19yXwVJSVYkiChDTOsbpuZer2Fo6x8s2JI0F1IzfxTL1r9dXO0HcMNmffG0IL
	 CdWuyaaz1LDed4jWfgdoMulKZJplrVjMUTs49n5fUwlpLj5yjpYbG1zzFpdsTwkCrt
	 T5V2Ie99mFcO54FC3otdf12ofhf3L8ADjS67KdpbabgV/+K8h5gh5tQFjGT9BbmS66
	 nvARyVahPpV04BkVFhfPUDH8y+jcSjz6WNWGtowBAQi7gjMcL2+lHJ3sw5mIz1D3mg
	 NEuYkMDyYixHg==
Message-ID: <sashiko-outbox-262627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
 <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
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
Date: Fri, 11 Dec 2026 06:05:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: pcf8591-adc lacks Kconfig exclusion against
  SENSORS_PCF8591
--

commit 05aa17f346237fac9ec6d183280a578e8067a55e
Author: Miao Tianzhong <3514767322@qq.com>

iio: adc: add NXP PCF8591 driver

This commit adds an IIO driver (pcf8591-adc) for the NXP PCF8591 8-bit
ADC/DAC over I2C, exposing single-ended and differential input channels
along with the analog output channel and optional vdd/vref supplies.

> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> index a802d8ee4dd9c..3ac74385ac747 100644
> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -1391,6 +1391,16 @@ config PALMAS_GPADC
>  	  is used in smartphones and tablets and supports a 16 channel
>  	  general purpose ADC.
> =20
> +config PCF8591_ADC
> +	tristate "NXP PCF8591 8-bit ADC/DAC driver"
> +	depends on I2C

[Severity: Medium]
Should PCF8591_ADC exclude SENSORS_PCF8591 in Kconfig?

Both pcf8591-adc.c and drivers/hwmon/pcf8591.c declare the same pcf8591
i2c_device_id entry.  When both drivers are built-in, drivers/hwmon/
initializes ahead of drivers/iio/, so the hwmon driver binds first to
every PCF8591 device.

This includes DT nxp,pcf8591 nodes, because i2c_device_match() falls
through to i2c_match_id() against the stripped client->name when
of_match_table is NULL.  That leaves pcf8591-adc unreachable and the
vdd/vref supplies unmanaged.

When both are built as modules, both also export the i2c:pcf8591 modalias
and race on autoload.  Adding !SENSORS_PCF8591 (as INA2XX_ADC does with
!SENSORS_INA2XX) or SENSORS_PCF8591=3Dn to the depends line would avoid the
conflict until the hwmon driver is removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-iio-pcf859=
1-v1-v1-0-916dc73e6190@qq.com?part=3D2
