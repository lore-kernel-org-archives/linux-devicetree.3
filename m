Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089345;
	b=jQk7yj9lEkqg6kIdPN/PvaXh26OZ0D1XLioTQoLJ6iM93Cm6fvd+uErIhS1a3MoZHNwB
	 xDjMgQfxVDEx4LJ3WnS85q3N8O2y96/j/ifhtQOkai5eZ3xHhEY89JHQLMbbf45pHYbMF
	 OEOOaWIPBUKeqlzUy4VCdd8hUrkuptVoxq5fOzT45gLttLzaNHPnqvzw/7u9rsErv4C+w
	 W/JoG29UWH7KlDoD/snzwAXSwFuNyMLzFa2dKv/69kEiM503788KZthbrf6GbicSlRwVL
	 rf9P7RhAgeMuecUDXkgHQ70aiY4dqwlYac/2WQMTAtDPoXBA3a6V2V1MOIi+exKRYbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b94/iEhvFBtO4rX++0CFJeXQ89sG2olTJAGSgJq5SoA=;
	b=V/tOU+tD7RUdh2F0/v/QQDJGbiNYqnaZVfT0y4itWfpILG/CSBa7rC825bw2crNXBfGw
	 AlNt9qMjbiR8CUfqCPI1bxXv/YgE++xDiryuvUp8It6IC6AC/+zW5jImmrEp0R1PpXWNm
	 Vy/sUNODu7Cju9kYoyge7E7nCa6Zry+33jWy14Ze+iSW2wsj576SL9L774nItW/RxF391
	 8er3zmKvwM/4dXg6v/NPmwMlTxQcN5BqAIpN0QQLjbYOuJZnuM6XMIUe2/80cugmfAlvk
	 aOwuN/A6ew068QMv54mgYW96eF0HxkLO0VbiLNrDQ4QdjAYCInf7XExJNDrlJ6P8xGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fxLzY69/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A280B606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxLzY69/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F091F00936;
	Sat, 12 Dec 2026 15:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089345;
	bh=b94/iEhvFBtO4rX++0CFJeXQ89sG2olTJAGSgJq5SoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fxLzY69/VfPac0PCtihlWchN83W7bVMr9noGMelOsIg6tU/QIfhnHnHZaStcgrV16
	 DG1VYPoJy6XsiSVR8DViPTMrM1/cAGw4604aF8sZ4Adf1CMlEKWtbQpc+suby7+IEE
	 lXggL/HWKTxBmS7Zj84GlLrIpDmnEOWqQoxum3PGv9m0sWXAR9KLnWp6xJzZU/jTNc
	 kmHTLnRT3/zupkNdEF0aKkAPEzfVOsmqakO2kN1r57ny6p6caCnzeMF0B010SAkRnM
	 f21kCSvBXfVK30er+VbKFcLisBeDRoJ3vLMUpUXn79sHoEccYrsf/eGLV5aljuoFsY
	 iPT/ZO7wJkSIw==
Message-ID: <sashiko-outbox-265734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] hwmon: (pcf8591) deprecate the driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-iio-pcf8591-v1-v3-3-ea1c1e66044b@qq.com>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
 <20261212-iio-pcf8591-v1-v3-3-ea1c1e66044b@qq.com>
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
Date: Sat, 12 Dec 2026 15:29:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: !PCF8591_ADC dependency fails to exclude modular
  SENSORS_PCF8591
--

commit a1521ecfc268f473b62356d8a5b019cde508737c
Author: Miao Tianzhong <3514767322@qq.com>

hwmon: (pcf8591) deprecate the driver

This commit marks the hwmon pcf8591 driver as deprecated in Kconfig and
documentation, and adds a !PCF8591_ADC dependency to prevent building it
alongside the new IIO driver.

> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index 37d8611932f1c..db22622ccdaaf 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -1962,8 +1962,8 @@ config SENSORS_NZXT_SMART2
>  source "drivers/hwmon/occ/Kconfig"
> =20
>  config SENSORS_PCF8591
> -	tristate "Philips PCF8591 ADC/DAC"
> -	depends on I2C
> +	tristate "Philips PCF8591 ADC/DAC (deprecated)"
> +	depends on I2C && !PCF8591_ADC

[Severity: Medium]
Does !PCF8591_ADC prevent SENSORS_PCF8591 from being built when
PCF8591_ADC=3Dm?

Because PCF8591_ADC is a tristate symbol, !PCF8591_ADC evaluates to m
when PCF8591_ADC=3Dm (such as in allmodconfig), leaving SENSORS_PCF8591
selectable as a module.  Both pcf8591.ko and pcf8591-adc.ko export the
same i2c:pcf8591 modalias, so they can race to bind the same device.

Using PCF8591_ADC=3Dn instead excludes SENSORS_PCF8591 for both y and m.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-iio-pcf859=
1-v1-v3-0-ea1c1e66044b@qq.com?part=3D3
