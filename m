Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002805;
	b=G7iP/Bb5vGkWaapbcrHos1wVVb+5eifOdyFnbFSxvZ62VpLvFg/fTFMvmjuADlETksVq
	 gP+bb5R5AlGN2BIz6ENcnbqBPSlKNqvZZQ1DwDkZjPjXExJlr9sYK3BWfIIaA+neHBsqO
	 sHcG451ju10MK5k4qpYgHkMLnbcTLN7J4VkN1DoTFBV9Q9HMoJkDkhw56SaSX4E0RtpR8
	 vp4BurFZMMIbokqnwivKU91gHTdRe1DGFahUOEphDOQcJpFK38cjZI4sQLXKXiLZJdYqT
	 fGYnWC5rx3PjR7RToBAiFonDydobSHdFcz11XEKtt/kqJBHYyR++j2tREA64vjLM4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qk8WOT+n6C0QFg9w05w7GcMYIGGdQFydezAfdexC6wA=;
	b=x24JUr47FS7Lz046wEifUmXCBuNq/tdSaWN7keby2oc6MTaEKJ0vzPNmL8hfA9jdn059
	 J4D8s/pu6IDRWj93RWXxu0PaX0mzgKrckfBbX75/3ZMeVeeOtZ982vyLV4QYNbiz4hB8z
	 /E+VLKorysFgDxPVjORgDpfLlnKmme8Au5/SPtSSfPgYXsGsFQYdmOr3yABT9RahKoKyX
	 tziYBXa1Xdn/EcRHQvs3eM0lBSmiI9qzE8vlykt1qMQdA8CO0c+9CTMsXN+FIb7ycvvUb
	 vr4ZtO1s1IdMEjiGUGXdmIVh20ajOBw5vD8NLLCVsDxplSZsKYabCq6/wACfg8XNPbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0bjXwN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7CC606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0bjXwN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D331F01563;
	Fri, 11 Dec 2026 15:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002805;
	bh=qk8WOT+n6C0QFg9w05w7GcMYIGGdQFydezAfdexC6wA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q0bjXwN+Ut58r8IJSJHkgVIbd+zi3oys6BpJizEl7AOQ29U4MfBp9xucnEd2v81SF
	 Mn6xD1mnMPr8FtJjV7JdM0KmvDXkSSypI3t+I3djjnUwv/wRN1uDUBQFgOr9qcFDeJ
	 3BpFNOIGcjutlwSdIgkrLwj5CDm5dIPL7bFDgzIa8uz8C6BApAmNr+p8a/VSyT9veH
	 RuXVIupokCBBeF8VxsPF7OtF1k++vFwDV2a2lrp/oEH2nEawkex5BwIwyNB1rgjVkX
	 EiCbycg/VrM/wAygt75GAFH/wCg0PzfSVv/g58A76AKnuSoDCN4V3NnPzYrEXyNuK+
	 iww9fpVvIa5qg==
Message-ID: <sashiko-outbox-263813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] hwmon: (pcf8591) deprecate the driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-iio-pcf8591-v1-v2-3-803462724b7a@qq.com>
References: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
 <20261211-iio-pcf8591-v1-v2-3-803462724b7a@qq.com>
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
Date: Fri, 11 Dec 2026 15:26:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: !PCF8591_ADC dependency fails to exclude modular
  SENSORS_PCF8591
--

commit 2f14f31a3b51f257e190e5cc8b240ef28767a8b8
Author: Miao Tianzhong <3514767322@qq.com>

hwmon: (pcf8591) deprecate the driver

This commit marks the hwmon pcf8591 driver as deprecated in Kconfig and
documentation, and adds a Kconfig dependency to prevent building it
alongside the new IIO PCF8591_ADC driver.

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

Both PCF8591_ADC and SENSORS_PCF8591 are tristate symbols.  In Kconfig,
!m evaluates to m, so when PCF8591_ADC=3Dm (such as in allmodconfig builds),
SENSORS_PCF8591 remains selectable and can still be built as a module.

Because both pcf8591.ko and pcf8591-adc.ko export the same i2c:pcf8591
modalias, building both modules causes them to compete to bind the same
device at runtime.  Using PCF8591_ADC=3Dn instead of !PCF8591_ADC excludes
SENSORS_PCF8591 whenever PCF8591_ADC is enabled as y or m.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-iio-pcf859=
1-v1-v2-0-803462724b7a@qq.com?part=3D3
