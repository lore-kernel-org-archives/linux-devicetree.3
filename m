Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809848;
	b=LHV3dqRWfYjFEWww4M7qEbKTFk2zNuIkQyCZ/QGF4m/YvhT1P8egcX+X4R5SNKyBkUWr
	 TFSLsgHe0Si2O8CkIzOQIdvGTPiutP4BOGfZVfoEgtUc4dQzSndzKgrA3FX/deqdqV8fC
	 fUu4tdR9a9/IpIgc7pAePvWLchI6MmFJItgyPnDm0cDszLtWftblMv192iKH5X4SDqAHH
	 16bV0+j/cwlBFu7628zoimHEZBhBbRb/T9RLkru9SxwNk3OLtIFHWHPWQtSZeKVSeemJU
	 nMP6RhqUPwXQItN/g2VHck6ANCxQ5U/dpA3uzyzbJ4W+k1RTQQblMF5NaTuYfgnX1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JTDPpdHvcJU7HFe0ps5i9l+fLserJbdxLa8LgEPUvzg=;
	b=1FVZgap13LjseTX5iUBwRJjJvJUI39d7Jmr7bt2+BZX1JcPrQt/wc36PlNw3aXTpudwn
	 BNr1+0KhkZdLK4QDjQ+2CDht7MFOdhHclzGjpP8w9K2DdRMWTIDn6nBiJdVZmLvS0+ZyL
	 FN771Bfh1OcHcWG1HFHHeYDZ7LEQiVs4ALA1dUOkAhlJ0YT/XDl5mT+NSRixF8UA9EudK
	 h8Qt4Aez+nR0AThDQrwi9tNubWydpm1mCU1vY3kzSL/TqdJfO1BhH9glflQjXfajp933E
	 1Ndq3lXyG2wSbxpplNL4dig2pgFgntQt4/TgRWHwKagSdg1depXZmgLNoEY1bMhdVsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeHSN9SP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E20E606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeHSN9SP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F4D81F00A04;
	Wed,  9 Dec 2026 09:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809847;
	bh=JTDPpdHvcJU7HFe0ps5i9l+fLserJbdxLa8LgEPUvzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EeHSN9SPRCApaB/ELrHk7HpT4J+T+hQSY4JdhVREtp7cyoqixg1rxe7rujN/0W6ax
	 /RJAZiKjdoYDO0q1JaiYeM3yWM1dw79qAXcdCv6CU+wXitCwrkr6Re4ZYhz+C9zFfW
	 bksX5a13JKymK363ev8QVSRD5mDUXFeEfErLxy+JyPBX8fRQYEZt3zPy9Rni1KNiUg
	 0xt5ujDxd/be/QlbR40tn/7LZAyR2lH4wX0npehc3QIPxyLs7nwayqZizxNh8pUuP8
	 ebwztaGcJD/dbFM0Hiepia9MBxEX7qirqTe0N11r5BKdDQHCsSGAcsB6lcJdqVXofu
	 C0SyF0pClushg==
Message-ID: <sashiko-outbox-258446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/6] arm64: dts: qcom: hamoa: add thermal hw-bin
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaurav Kohli" <gaurav.kohli@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-thermal_bin-v4-6-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
 <20261209-thermal_bin-v4-6-5edbbcddbca1@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 09:50:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: hamoa: removing temperature property breaks
  old kernels
--

commit 4316ffcab420123516e6d8ba9ebd37a665392a95
Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

arm64: dts: qcom: hamoa: add thermal hw-bin support

This commit adds the i-temp nvmem cell to qfprom and wires it to the tsens
controllers in hamoa.dtsi.  It replaces the fixed GPU passive trip
temperature with hardware-binned trip values and removes the board-specific
105C overrides.

> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 7d540e8394522..1d01f8edc7016 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi

[ ... ]

> @@ -9948,7 +9966,8 @@ map0 {
> =20
>  			trips {
>  				gpuss0_alert0: trip-point0 {
> -					temperature =3D <95000>;
> +					temperature-bin-millicelsius =3D <95000>, <105000>;
> +					thermal-hw-bin =3D <0x1>, <0x2>;
>  					hysteresis =3D <1000>;
>  					type =3D "passive";
>  				};

[Severity: Medium]
Does removing the temperature property from gpuss0_alert0 through
gpuss7_alert0 break GPU thermal zones on older kernels?

On kernels without commit "thermal: add hardware-binning trip-point
filtering support", thermal_of_populate_trip() requires the temperature
property and returns -EINVAL when it is missing.

Because thermal_of_trips_init() and thermal_of_zone_register() abort the
entire zone on any trip failure, all GPU thermal zones are dropped, losing
both passive throttling and the 115000 mC shutdown trip.

Documentation/process/maintainer-soc.rst notes that DTS changes
incompatible with older kernels should land after the driver and document
the impact in the commit message.

Keeping temperature =3D <95000> as a fallback alongside
temperature-bin-millicelsius (relaxing oneOf in thermal-zones.yaml and
checking temperature-bin-millicelsius first in
thermal_of_trip_read_temperature()) would preserve backwards compatibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-thermal_bi=
n-v4-0-5edbbcddbca1@oss.qualcomm.com?part=3D6
