Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758226;
	b=q5uG7SPG2UGq0k+QMSyJgQeWxVQ+3x4PUZXpcBVZ2skRplwH0Yd8DvuZicXMhkxHKU5D
	 y1Zd480hNFskJ5LeYl0aIkvBpCBLeFlnF01rWi+jhj9Rv5EAuFoCZSOhdt9g+ZBw9Em41
	 E+lduZ71Lso7hvH1z8RnHUMYyreF4q0NcYFJpU8fbyDjvv1fizDB9VljOBMVqeOU5yzn5
	 DtGLmA9Jl1sVWkZBTfUWytrsSI/biCBo062aCteD9/T3WuKqBGaTyKJSDdlR0w9wka4y8
	 iRRbbZfxlV8A7XL0t/lP4kP7KpKspqHmuZp87OjDNQuTCLzI5cEpbCmekOIwDCcvBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aik2jBOvkgF7Rh5chhUmukga5cN+mZnurMCoHx+Jz5o=;
	b=2DI78y0h+htgr81YcrpfuzMx6rT4swqSt5X0Anh7lr69pYVl00UZeozNFQxCP37M+gEn
	 h06pgnDqepBgVdaMMebA/ZQof6N5x9Lq3rIipygbBsuk/FZNFLuB5Z/AYo4WJQagNh1fy
	 IwxlWg8opui6nuz6OocFlsaZaZkpFKXu4i9lxHWHAy34c//ZRGL4prqzmyZfus8mYS65E
	 9ClqB7Dwo585y+oQQqnrqCj1rkoqSuz3SwpjIV3DPc3WkFXPvbTamzFnrTkqSuxSfra5V
	 96/ZBeMxKYL/47Qh8elIk/ITFAhHjc8vmnx9ZT2XG7lzfwo35gALb871S2IOGqer/pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHfqG5GD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DC1606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 09:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHfqG5GD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70BF41F000D9;
	Sun, 20 Dec 2026 09:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758225;
	bh=aik2jBOvkgF7Rh5chhUmukga5cN+mZnurMCoHx+Jz5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oHfqG5GDdF5tNVT9F8eFLgDsNCV5w0w9t8Z/I5PPNXgBFbD4KQn+SI5XzQZyJ1XLt
	 8ptN+NK08yUoUm7U1HXoBo63u4TGi5nS/fZ3yfew/beWqCcVnM0fZ9hGbjsR7YNLhG
	 YrmrF3gP2vRqtvXHuoUD9SHy5smqPQLCyne+Kry5/ufGptMFHK1Ki5gi2rv2LTWSvz
	 2qW9EnXjgpxFHosNE2X1Gu/JwBjO5+0x1XnWSx8l0DwpwlwmePGY6vOCBmSz1WVbzH
	 4lzXrDZK0UFew37fNRY/C+4vB4fwxXojLqwyw3LsMIfvaTp7umLcXJKcrfJkrATlte
	 CfbZC2HkNdv4w==
Message-ID: <sashiko-outbox-280212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] regulator: Add support for Samsung S2MPB02
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-regulator-s2mpb02-v1-2-5159300e96fa@gmail.com>
References: <20261220-regulator-s2mpb02-v1-0-5159300e96fa@gmail.com>
 <20261220-regulator-s2mpb02-v1-2-5159300e96fa@gmail.com>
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
Date: Sun, 20 Dec 2026 09:17:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] regulator: s2mpb02: use named initializer in s2mpb02_i2c_id
--

commit ac4378c0e0a5a9a32c3cf8de2d2e601beb8d6ba5
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

regulator: Add support for Samsung S2MPB02

This commit adds a regulator driver for the Samsung S2MPB02 companion PMIC,
registering its two buck converters and eighteen LDOs over I2C.

> diff --git a/drivers/regulator/s2mpb02-regulator.c b/drivers/regulator/s2=
mpb02-regulator.c
> new file mode 100644
> index 0000000000000..9011979db4b1b
> --- /dev/null
> +++ b/drivers/regulator/s2mpb02-regulator.c

[ ... ]

> +static const struct i2c_device_id s2mpb02_i2c_id[] =3D {
> +	{ "s2mpb02" },
> +	{ }
> +};

[Severity: Low]
Should this new struct i2c_device_id entry use a named initializer
(.name =3D "s2mpb02") to follow the I2C subsystem convention?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-regulator-=
s2mpb02-v1-0-5159300e96fa@gmail.com?part=3D2
