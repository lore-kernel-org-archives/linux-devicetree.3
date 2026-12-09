Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809380;
	b=BfzxnJDpT7yUdICBuCsalERbUVm+bR0HZ4rMmNO93ZrXR9yMz5QcCSkuQTnFiDmliMw5
	 iWkV8kv0yjp6t4TkeVoyOSaQQ1KIZdTOtRcropgpVW+z+uh8o2R+w4Ce5+arZly2I9ubh
	 y5xy5hSYn9bjoPaCZ1L9SBxdDak9d4Hg08lx9KD6EAqrs8iuMStQXsCwpn9X7d8xC2ZW0
	 Uf1SPOmVqhj+E4JS4srDGljaLV4VD5/S780gZWFlo5y2TeEa2AMOSX7q841mXQ/TqDrp+
	 Ay0OnYWR+ht6wHlJTKM/HPpupVx1qLM/pf7Ed0D1QPdU65nHrME58wlbPCFo9J1SRBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809380;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zin1Sh/PzVgQotdDqg01I2VlnhL2q00S7A283A/XcDs=;
	b=5P1+PcoonFwzYtCWLC5wZLakz/rVUYKrGwIv1z6gOhmO4CAJ1byJklnmNkayoaza7i+9
	 tAfwSWb/pl/8TA4Eu1k+J8lsHfWWPFDaU2f9nqa3wyfhM2pq6NDGGSzdcDguYSvmE08gF
	 XuY2Va+yQMbej/qvX1lrsdQNPW+5M4PULMb5YvmbRT6B5dTOxcZtxt8QV+JU0huvOiOaN
	 I0LuHparIhZgoacEyePPcFdePP5KWe916p6Mu+P+NGOJxvSjyoitGjWQk8V3S1MebFyLD
	 M5zpCJ2qgaFqWIZANFNswVQbLqLIlg+Vd0y2wJdixWVB4rbTsjZCuRe+ZppB6z+6VEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKFmuj45;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A376F606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKFmuj45
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B921F00936;
	Wed,  9 Dec 2026 09:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809380;
	bh=Zin1Sh/PzVgQotdDqg01I2VlnhL2q00S7A283A/XcDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MKFmuj459x2M/ocY469VZd7sNMWNRq9rWo0lOfg3dtDDpy/tyjyA9sM5dTRUHdR5E
	 b0qak4ZYQvMow8KWk8YRV+KCVZm1GbgVhFavbgkLn/cWHAERF0JNK1UjHUQDLhUN2g
	 k1+rUw3MI80/4THzZvD7SkRgXCfp0b3oQAXwqTx8hi9kKy36SZbYkCLlgUh6KZRAal
	 JGGTtjYL/yDfdX+V7luCkw0KuUAKqhQnuykbl2umtXEE/aBq9QpOsdsFXs6iJGce0Y
	 c8CeCSoRFAWx/x2tQxzdQJTLnbssoml2Ks7+sH2JWAvIeXiaxBH0bxWh6KdHvSZAwU
	 az5GAxhy+fp/Q==
Message-ID: <sashiko-outbox-258426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/6] arm64: dts: qcom: kodiak: use thermal hw-bin
 trips
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaurav Kohli" <gaurav.kohli@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-thermal_bin-v4-5-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
 <20261209-thermal_bin-v4-5-5edbbcddbca1@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 09:42:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: kodiak: removing temperature property breaks
  DT ABI
--

commit e9d2579fc4ea2d87d6e07c3d1c266cc8f704c884
Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

arm64: dts: qcom: kodiak: use thermal hw-bin trips

This commit adds jtag-id and feat-id nvmem cells to the kodiak qfprom and
tsens nodes and converts the CPU and GPU passive mitigation trips from a
fixed 95C temperature to per-bin values.

> diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/q=
com/kodiak.dtsi
> index 7a2ca56981407..678906df2b847 100644
> --- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi

[ ... ]

> @@ -7169,7 +7185,8 @@ cpu0_alert0: trip-point0 {
>  				};
> =20
>  				cpu0_alert1: trip-point1 {
> -					temperature =3D <95000>;
> +					temperature-bin-millicelsius =3D <95000>, <105000>;
> +					thermal-hw-bin =3D <0x1>, <0x2>;
>  					hysteresis =3D <2000>;
>  					type =3D "passive";
>  				};

[Severity: High]
Does removing the temperature property from cpu0_alert1 (and the other 13
CPU and GPU trip nodes) break DT backwards compatibility with older kernels?

In kernels before this series, thermal_of_populate_trip() requires a scalar
temperature property and returns -EINVAL when it is missing.  That causes
thermal_of_trips_init() and thermal_of_zone_register() to fail for the whole
zone.

Because tsens_register() ignores per-zone registration errors, booting this
DTB on an older kernel silently drops all 12 CPU thermal zones and both GPU
thermal zones, losing both passive throttling and the 110C thermal shutdown
trips.

Keeping temperature =3D <95000> as a fallback and letting newer kernels pre=
fer
temperature-bin-millicelsius would keep existing kernels working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-thermal_bi=
n-v4-0-5edbbcddbca1@oss.qualcomm.com?part=3D5
