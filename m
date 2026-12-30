Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640094;
	b=Ak3aTaggMXfkuVGo23aVmEasZdbOboV05x9vLoIzgbv7JkSpfABKQreJqtUECMjZasvy
	 uYIJkyKBrAQuIVR3gDrIsd+4xjdLvgICUCQQv2H0/E2RBwDgeKgNHUkBwZjWAilpzhfyu
	 hVIFpjKjbYTpJHwfm7p4Z8bGWoJvmgnVB7J544LHdtMTCpnTpjKfbqmsk6jWyMfA9PWim
	 r1HuYG52PmF3sTSEVHS//r6++bP4IGVzuj+OZpLea50NkLqBvXgHk2ohVs/jtqywMWOCj
	 YUtK9GsCeg8CpNEHLFWce03pnmuYVpgasYfUMpGDRv5xPfQrwKbVB5BD4F4errxUyZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D881Gbu0dcHXkWGN3YEjSBpsSX7CzW93ygAmy50zOEM=;
	b=ZYbI0IWDsx/+Y2iMl+NndjyhGbRzHt1s6a92nel2qLfcMwCWoc/4+LndDsmz91wCpTdd
	 t3CAlxDTAeq0rWuuAzhGP0vTOIE07faukMp0qCoLD3VUtY0Gj5R16I8fLyfDW+IeG9N/0
	 CpiIisr6IH1EScsdu4Z5k1+oQ37MY8KUku+kTlPwI9VQvnCUj7sjyJ9/4txclD1LxY53t
	 TKZhxxAhENOus+sAH5/8i40AfFeiqM7iuzwqAy8UfiZo9PijZxZHaLq9NqL/XGkvVCnGY
	 wWb3Ln03q7CNo6GamtkblIpKOFCmRVpUS0wwCdOyg/78Ym/siW3fyUKfZ2DFwY0ZQrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnJoEVPi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6177F606A31F;
	Wed, 30 Dec 2026 14:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnJoEVPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 002CE1F000DB;
	Wed, 30 Dec 2026 14:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640094;
	bh=D881Gbu0dcHXkWGN3YEjSBpsSX7CzW93ygAmy50zOEM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SnJoEVPi3fuUUo7eAIisAsUdPfZWOELMO2+o5ZqJBjptNAvJfhGF4SRMq5l8DivrC
	 a3gJTe0P7xAnsnc6K8x5EnCj+6+3YEDazb1h/n4J8NZMqgbA1bGeVgyOfyyDH1Vjq/
	 HQ72tlaaTmc1wFnLVZ6T9641hBplFUf7sfmfh7akSyI8O3Cisjnw2glspJ7nGm/mgO
	 BYmwHFvMBtGFo6e6z6JXYh+HlcT4XXClTWT3gWL1q44h3P4vvEul0o5Q4dFJLgaU9H
	 ZegYUawVXByWlfzTLjjhok+5Cf1zKd1L3IMhnDoXKDqgPrC+bDnEuV2gxnYpry4+xC
	 2bnUl7KmPoTKw==
Message-ID: <sashiko-outbox-292919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] media: i2c: ov13b10: add OF match support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Illia Novikov" <illania22@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230140407.72041-3-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
 <20261230140407.72041-3-illania22@gmail.com>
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
Date: Wed, 30 Dec 2026 14:14:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: ov13b10: CONFIG_OF guard and of_match_ptr() break ACPI
  PRP0001 matching
--

commit 79922fe51421a872f951ff7c070ab783b2520f22
Author: Illia Novikov <illania22@gmail.com>

media: i2c: ov13b10: add OF match support

This commit adds an OF match table for the OV13B10 sensor driver and hooks
it into ov13b10_i2c_driver.

> diff --git a/drivers/media/i2c/ov13b10.c b/drivers/media/i2c/ov13b10.c
> index 242a958341267..c25c5be9aa6ae 100644
> --- a/drivers/media/i2c/ov13b10.c
> +++ b/drivers/media/i2c/ov13b10.c
> @@ -1706,11 +1706,20 @@ static const struct acpi_device_id ov13b10_acpi_i=
ds[] =3D {
>  MODULE_DEVICE_TABLE(acpi, ov13b10_acpi_ids);
>  #endif
> =20
> +#ifdef CONFIG_OF
> +static const struct of_device_id ov13b10_of_match[] =3D {
> +	{ .compatible  =3D "ovti,ov13b10" },
> +	{ /* sentinel */}
> +};
> +MODULE_DEVICE_TABLE(of, ov13b10_of_match);
> +#endif
> +
>  static struct i2c_driver ov13b10_i2c_driver =3D {
>  	.driver =3D {
>  		.name =3D "ov13b10",
>  		.pm =3D pm_ptr(&ov13b10_pm_ops),
>  		.acpi_match_table =3D ACPI_PTR(ov13b10_acpi_ids),
> +		.of_match_table =3D of_match_ptr(ov13b10_of_match),

[Severity: Medium]
Does guarding ov13b10_of_match with CONFIG_OF and using of_match_ptr() break
ACPI PRP0001 matching?

When CONFIG_ACPI is enabled without CONFIG_OF, of_match_ptr() expands to NU=
LL
and the OF modalias table is compiled out.  acpi_driver_match_device() still
uses drv->of_match_table to match PRP0001 devices against DT compatible
strings, so the sensor will not probe or autoload via PRP0001 on those buil=
ds.

Defining ov13b10_of_match unconditionally, assigning
.of_match_table =3D ov13b10_of_match directly, and explicitly including
linux/mod_devicetable.h avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230140407.7204=
1-1-illania22@gmail.com?part=3D2
