Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676811;
	b=WI/eB+f1H9Z1O0aJ4t87P+4DljnNzpaFmv1thTgeiiS/lTxVgR0ww6pCd/D48mRVTJ2K
	 FgJC9URtLilpsJuMQYnptZKY/5Oz5ZEt+p08QdTn1SRprOp2sDZ6LdsYgFm9I/2a+kQD1
	 1A2TImsgddIa2/mRXp+nTpRfiYz2n/WL/xLI0/y55hD+ryqel/eXdAw213cRDnsUY6ZYF
	 YPSjI6fXbEtsgvHuFzEQsi4PGyFeICi57HAltst9AzeHnKCC3uPOJzVzLyh+IhjMubVSK
	 kEPIo29vcrJtGLUV7POYRi1yv/1VLPwlBKXuVWoutqw/pllvIjyv7bZRLDHq8Yh5Qhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8rttujKbLqrz0ugy1faiMIecoBBEJ4hfH3zt1kQ2Ba8=;
	b=37T+COGKI25oV62rSSHmN6OhIGt02m1ULPJAnvqAQ5iK8W9cFJdLpl4BxSXSz5ysz1/q
	 n4KZG+uMpfl1J/e6I8saQHpybmbXAafnPOPVFj9rYukRoRV5msAoSkCyS5XkXJf8qFg95
	 SvKKMW3yGOtj9bxwnxDwMU0KRXG7dGZPJATrYI4LYKScqm/hnq+J+JFTlEZ/Y577FE0u/
	 nkyX2MnVg+USfXG18IqE4HSdBr1767PMdbDTBAdmducmAQ5N3eZMnMRhj1Yv4I15a+HSb
	 GzGuJjGBzLciCqK3EnNGzsXJ8SihxZ8D24VKHQIMcEOVuHae4nOLJbttpvYq6VojZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llvJv6gP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC5E606A31F;
	Thu, 31 Dec 2026 00:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llvJv6gP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418B31F000DA;
	Thu, 31 Dec 2026 00:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676811;
	bh=8rttujKbLqrz0ugy1faiMIecoBBEJ4hfH3zt1kQ2Ba8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=llvJv6gPvGUm3qc0DpKTqLRyAfSdQpqwFu/bjBppR1JeD5l5/lZ1nMneOTMqmM0Bq
	 Bg7o+Q+tqAHvdOMTPu6s/hoAKs18PEVkKEzKR03W4/idNni9lbcXXm7jaJHLNHTl+/
	 aB3AJwX0XhbfWew66KcOZapuSOuwiwqEFUtEjkbhyRSpaCn8A6AjaKb5keQaV1NCPw
	 GRme/NEcRohbrL2mAwupIjvR1mK0IcQWsnovZ6jUmUHp5i+3XxlqEeAemrZfg9AN4q
	 /hy3D5vN9cve+2rzzaaK0X/r/EUgfb+Z7EHMvCGLMeJUz98C9RzlU+lx3ONcD3Yemm
	 DIURToO2WlpZg==
Message-ID: <sashiko-outbox-293420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: nord: Add GPU cooling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-nord-gpu1-v3-2-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
 <20261231-nord-gpu1-v3-2-85d21872d466@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 00:26:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: nord: 10 ms passive polling on disabled-GPU
  thermal zones
--

commit be2e3ec31e21288ea9ebad84dd183d423f8e660a
Author: Aastha Pandey <aastha.pandey@oss.qualcomm.com>

arm64: dts: qcom: nord: Add GPU cooling

This commit adds passive polling delays and GPU cooling maps to 16 GPU
thermal zones in nord.dtsi so the Adreno 753 GPU is throttled at 105 C.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index ccbdf4c4381ac..ca5cc3d61a6e3 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[ ... ]

> @@ -5680,12 +5681,12 @@ trip-point1 {
>  		};
> =20
>  		gpuss-0-thermal {
> -			polling-delay-passive =3D <0>;
> +			polling-delay-passive =3D <10>;
>  			polling-delay =3D <0>;
>  			thermal-sensors =3D <&tsens6 1>;

[Severity: Medium]
Does setting polling-delay-passive to 10 ms in shared nord.dtsi cause
unnecessary periodic polling on GearVM and other boards where gpu_0
remains disabled?

Although no cooling device binds to these 16 zones when gpu_0 is
disabled, tsens6 and tsens7 stay enabled.  Crossing a passive trip
makes thermal_trip_crossed() increment tz->passive even with no bound
cooling device, so monitor_thermal_zone() arms 10 ms polling per zone.

Because 10 ms is at most HZ, round_jiffies_relative() coalescing is
bypassed.  Between 105 C and the 95 C hysteresis floor, all 16 zones
wake independently every 10 ms to read TSENS registers and run
step_wise_manage() over empty thermal_instances lists.

Moving polling-delay-passive and cooling-maps into nord-embedded.dtsi
would avoid these wakeups on GearVM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-nord-gpu1-=
v3-0-85d21872d466@oss.qualcomm.com?part=3D2
