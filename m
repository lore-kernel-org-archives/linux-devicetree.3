Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710407;
	b=llSIw4wGX9CtWZJ/Hhg44BeiXeojGRTyHFwLC4zF5C/le/zvYJr5adDE4zW/z/Fam3hC
	 vQJKjpD/uhklYR8FNGKh3NnXA4rCbYpcngDFWhHVNeNtyE7Nfq9LF5XkVgbtTycCKdI7X
	 mIMfrZCOE43EruPlP/pyPMQ+rqP/qc1+LYob9Y6hOnDOKan88RvpVb4pWjTEHjRKCMhQU
	 aNjdTHzrIgGHTpT9YQ4Vr88DgUxUpEGUVvtC1s3U7WEFnz066HPyKVemxjKWXHQKOaK+C
	 QvuOpXOfCnO+mbXIsiiaHdX38FLd6inX+CJhJf4QYCdpYy6OXjxDNOT6OpOSXAl5w6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q725CfvRfE1fOtFTpsr+0aboJGe0PYKqwSvMCEIC/ls=;
	b=Gt3Kez82MZG+wzGPa635dNrrm4Z6sQKaQTlqysiBsOyd+hFRpuCxRg2psOSc4j7SJLYf
	 bqWPx4rxqpq53yermYUYZOukTeL7uwDxR/0X1uFNK6puDLJigUZWTzaNC2vGuMTjVp1/9
	 NQbqZ14ogX9scbJPyEhcnKyNecGJEjUrAWcNXYWK/9EcBZnXDmdzFFLwcRWH/BZbm8bcZ
	 KfHZAode9N8QaDg3+GJXFEA4apGFUaUU9YctS4xlrE51nm+MsZJDJqjtPs+S6muI+Rsj9
	 zlUB9KnvY7pbdFs9vFEeWTYQJVKnnM229+jMst9ap1isIo426iIR49iqLx8pQx7zclw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxIVzOom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE3A606A31F;
	Thu, 31 Dec 2026 09:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxIVzOom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4611F000DA;
	Thu, 31 Dec 2026 09:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710406;
	bh=q725CfvRfE1fOtFTpsr+0aboJGe0PYKqwSvMCEIC/ls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CxIVzOom6akHJHr99SrXNyn+IOQAWG+1zFJ5C3Fs0VNsupdYWNfObklo0nakBYvnx
	 iIDVmh0rjiY5ZOU/NYwTIWqj0LrCm8aEaHdtdkQshxYW7T1QS9ZPzu0NR8G9YUE/Sc
	 pg6DOM+1XYeyaplQlWf6I8GPdCr7ul6dWg8NDNjunWom0UHZzyg6VHwkJFLx7njNEd
	 lIax3gHuQ+POihwcU419JCy8BYr+UVHTMbAhAqERZksjjBpdi4/dR8e2j0HZq99TkD
	 PhZmhdqqqqNdyp5cUKYoIJi5V2E//qsRPQeVkYQEGIYN4cGkCTRBCvTLcJOiA4Ch6Z
	 LcjHwj4XSH/Cg==
Message-ID: <sashiko-outbox-293802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/10] dt-bindings: iio: adc: Add "qcom,adc5-gen4"
 property for ADC channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-pmic5_gen4_adc-v3-1-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
 <20261231-pmic5_gen4_adc-v3-1-e0a9dd66e52a@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 09:46:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: adc: non-extensible boolean ABI for
  qcom,adc5-gen4
--

commit 05d20ced79aa870e0fbeb4ebfcaff692b20ca36a
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

dt-bindings: iio: adc: Add "qcom,adc5-gen4" property for ADC channels

This commit adds the boolean qcom,adc5-gen4 channel property to the
qcom,spmi-adc5-gen3 binding so channels on secondary PMICs with Gen4
ADC peripherals can be marked when the master PMIC has a Gen3 ADC.

> diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen=
3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
> index 149f4af8f4b8b..baa1e5d76e1f8 100644
> --- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
> @@ -83,6 +83,15 @@ patternProperties:
>            This property indicates ADC_TM monitoring is done on this chan=
nel.
>          type: boolean
> =20
> +      qcom,adc5-gen4:
> +        description:
> +          Indicates channel is of type ADC5 Gen4. This is needed in case=
s where
> +          the master PMIC has a Gen3 ADC peripheral, but some of the oth=
er PMICs
> +          it communicates with have Gen4 ADC peripherals, so channels of=
 those
> +          PMICs need to be marked as Gen4 to ensure their conversions are
> +          handled correctly.
> +        type: boolean

[Severity: Low]
Should qcom,adc5-gen4 be an optional per-channel compatible (or a single
non-boolean generation property) instead of a boolean flag?

Encoding the ADC generation as a boolean creates a non-extensible DT ABI:
later in this series, commit "dt-bindings: iio: adc: Add support for QCOM
PMIC5 Gen4 ADC" already has to add a second boolean (qcom,adc5-gen3) with
mutual-exclusion rules, and any future generation would add more.

In commit "iio: adc: qcom-spmi-adc5-gen3: Add support for QCOM PMIC5 Gen4
ADC", this flag selects a full Gen4 descriptor (channel table, decimation,
prescaling, and 16-bit scaling), which goes against writing-bindings.rst
guidance not to replace a specific compatible with ad-hoc properties.

The description also does not clarify that every channel on a Gen4 secondary
PMIC needs the property; omitting it silently falls back to Gen3 14-bit
scaling in qcom_vadc7_scale_hw_calib_therm(), returning -EINVAL for codes
>=3D 0x4000 or inaccurate readings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-pmic5_gen4=
_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com?part=3D1
