Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711447;
	b=3oZOLW4IhdiiFqm4g6wz6myxv25UVQWJZd/RDy2E70oMLzqfUVmS4C6m2ibtG/zOGjWF
	 gIyJVSj4fd9RAOTRjRYERV7IW9HUJ+h+C4/C8WavRkkTW07D7LmoU0ARYqkXKfx05rlZR
	 2epqS3O2ip0e+5faiu27RMWmQKwcp28pjpjQIONRQQX0bUfrxiadq2mxTh8HSVaGrao9C
	 Gc00xtiLFeC9JK2TZwFduo482jWIY/GSEstQrQvjPQcNLgwJbax7Wy9y9VhH0vyZPoHs9
	 S+lakYYun/kZzruJh8BHl0KQeFpOodnz0C/NVYyqZUY/IDZ/msgIg9OQj0HFBlllXzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qoQI5joq62H+avjbJaW8yQkXhVK0IyqYkJqLkqMFCVg=;
	b=ddlGuWdF/jMeCcef6PP2VCNSklzcoHBtK652IOa5I4Rti6XoyyXOgukH58LabLNFt0RQ
	 gRMxA+IUdG3QcmLQtEnLLrWrztslwiLORpbTC7NZQTCofkPuj0lTeWF+7L/arvxHU+5Fe
	 JZUom7wRWbPvRfr5SWvTz/zYmBsKe9fbSfGW5L/EWAaxg6ZQLRIIuKxXSERLGaazXPsLK
	 FB+G5+hGFi9zGT8t+DRFw52Apu0E3y7iIvRYaBERGOBSTvtnxCqzN9XFxkiNS33XQy710
	 Xmkyfl0KR9RgYcr5lLPs2+/Fjgc1RwZdRl7mdKrrEZgND5N13JOgr6+C+6jIkuOPVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5Ace4YG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E46606A31F;
	Thu, 31 Dec 2026 10:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5Ace4YG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73FE91F000DB;
	Thu, 31 Dec 2026 10:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711446;
	bh=qoQI5joq62H+avjbJaW8yQkXhVK0IyqYkJqLkqMFCVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O5Ace4YGEnnWgyO4IxnBh6v63pPp/cwI+SV4vvQxcPqPd3VMdD6GapuYxwlCIATVp
	 SvxVeuOomgaimthpwJ1/AGu3UAYKG4VUBAeK2B5UloNaq4bNPMXByldUrG2w1686dr
	 drVHYyH0Fx5oMgxA3Rvjqe6YuhC5b4FXROqOVANNVkrPVXs6MY8V0lfls2Nj+gY6ps
	 U82dAwjTYqPcbeqgLknTXrFW/bKOEgmFm9l0cKtPqIJAIXocotw1NNsRvS88lFBzWe
	 XFQCzWHNy5NrpcyzhEltFLAtHsM7rYDkzHVl4mWgew/ZHkypKuVMxX+Hjh/IAiNYdB
	 JdS5PIzw4+0gQ==
Message-ID: <sashiko-outbox-293847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] arm64: dts: qcom: maili: Add ADC support for Maili
 MTP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-gen4_adc_dt-v1-7-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
 <20261231-gen4_adc_dt-v1-7-0e0a9903e8cd@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 10:04:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: temp-alarm io-channels permanently defer
  qpnp_tm_probe()
--

commit 000bd3e642ec1e022da21790139af97755c0a235
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

arm64: dts: qcom: maili: Add ADC support for Maili MTP

This commit adds PMK8850 ADC channel nodes and thermistor thermal zones
for Maili MTP, and wires the PMIC temp-alarm nodes to the ADC die
temperature channels.

> diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts=
/qcom/maili-mtp.dts
> index a5d6f4107290b..8540e2166eab9 100644
> --- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts

[ ... ]

> @@ -915,6 +1071,36 @@ volume_up_n: volume-up-n-state {
>  	};
>  };
> =20
> +&pmh0101_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 1)>;
> +	io-channel-names =3D "thermal";
> +};
> +
> +&pmh0110_d_e0_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
> +	io-channel-names =3D "thermal";
> +};
> +
> +&pmh0110_f_e0_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 5)>;
> +	io-channel-names =3D "thermal";
> +};
> +
> +&pmh0110_g_e0_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 6)>;
> +	io-channel-names =3D "thermal";
> +};
> +
> +&pmh0110_i_e0_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 8)>;
> +	io-channel-names =3D "thermal";
> +};
> +
> +&pmih0108_e1_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 7)>;
> +	io-channel-names =3D "thermal";
> +};
> +
>  &pmh0101_pwm {
>  	status =3D "okay";

[Severity: High]
Does wiring io-channels to pmk8850_vadc permanently defer probing for all
six PMIC temp-alarm thermal zones?

pmk8850_vadc in pmk8850.dtsi uses compatible "qcom,spmi-adc5-gen4", which
has no matching IIO ADC driver in the tree.  With io-channels set,
devm_iio_channel_get() -> __fwnode_iio_channel_get() returns -EPROBE_DEFER,
which qpnp_tm_probe() propagates instead of falling back to stage-only mode.

As a result, none of the six PMIC over-temperature thermal zones register
on Maili MTP, disabling OS-level PMIC over-temperature monitoring.

Additionally, "qcom,spmi-adc5-gen4" has no DT binding under
Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml, causing
dtbs_check failures on maili-mtp.dtb and leaving the new thermistor
thermal zones unbound.

Should this wait for the qcom,spmi-adc5-gen4 driver and binding, or defer
the temp-alarm io-channels wiring until they are in place?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-gen4_adc_d=
t-v1-0-0e0a9903e8cd@oss.qualcomm.com?part=3D7
