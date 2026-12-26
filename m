Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278227;
	b=2p49YeSi38hZQZ1MO78e9OLLlqXN13J1kIjS+/cOWa/EVg11VQv5yxNUFFNUYpTfTXTK
	 Nuw8baaLgbBfPpWttzuq7G9Z5ZWGyMAbEPd2O02zIsrWOikBE+IHP4LryuS+VpOssj1lT
	 AieySSK6+A6dlIAVbq8PiFDIvBzb8WBncdRqVN9JbEIyJym7myhq6F+OThuC4DFdI8cXF
	 SfXPJZx595T96NifaNqlBRcd8PJsLeYfWfMvVn9a61pe2+A04G8jglS0kGrDiOCxxJGGH
	 FqVmggQ8LL65SDhHMi8B9JlkFx4a//gA3T+cHhx/byRaI/7Q8/aw6LWY9lFW7fTBu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cp+54o+Nhj9q9HQaXOHpRXtrPpCPx2NNQA5e/99NpFs=;
	b=MkHc1bi4VP0cSF8Y0FSJtYqFsDT49vVfot4nbg8r5L+knCn38MM19snVE0iGih1wCzl1
	 DSf8dYu2g0fqJUwdGyD2OQWIx2pyThax7Fx7cUgDQIt9msIbGTeXvQ9yZF6rr9bSHYea3
	 Zj7CyI3w7KcaICwpuS6ah4Sr5qf1h7oGTEznSvrCzzF4issvzSI89CmbNGeA4DJ/5wjuQ
	 CPDnlJL/Kdn3xldIe/YCQc7MEDHWX2+Hro73CfvQpx4hl9oP8OZXSo2HTjhC/q3ZCRaSf
	 j4l+1S/TLpTyyvOJBMsB9TPRrk+YuKw1PEeAv4gf0px/HS8aaJV3HvhdWhJvNP6zlWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFVhuooi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B303606A321;
	Sat, 26 Dec 2026 09:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFVhuooi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832EE1F000D9;
	Sat, 26 Dec 2026 09:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798278226;
	bh=cp+54o+Nhj9q9HQaXOHpRXtrPpCPx2NNQA5e/99NpFs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LFVhuooiu/mb295nvfie6kKvJt76uSU3e+YrGtZqglWC85G2eREVD70iNM0ECx0Jx
	 nvOzbd0JslC6fmaaYTsnXNE+kAM8XB01MjEoYSr1n3Ic9kAus1IXYAijB5sCYE69B1
	 H7QSjs78RyC64jHDBhH3Wgfn5zKhVhlGihQnDjxF57rcKG8AqoSoeE9NYc4LoYmc8Y
	 zL6ZUIWNoTPlPq0Wi3Nht29dfZVLsrcTONhmobqGEzhnyxxu7+TQZ8dwzg3728PXEw
	 d2cfv+m9p/g9qOCpi+2MI7jXd0X//OmaGfCAqitNO0aJWGhKf/p2G4VjZh3ksboW4n
	 YM+htshWS+yoQ==
Message-ID: <sashiko-outbox-288785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: sm6125: Add TSENS and thermal
 zones
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roman Linev" <admin@mswin.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226093459.3957913-3-admin@mswin.me>
References: <20261226093459.3957913-1-admin@mswin.me>
 <20261226093459.3957913-3-admin@mswin.me>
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
Date: Sat, 26 Dec 2026 09:43:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: single-CPU cooling-device phandles break
  cluster1 binding
- [Low] arm64: dts: qcom: gpu-thermal polls every 250 ms without
  cooling-maps
--

commit e60aa0b09bc642253a7dc2b3038285c02c8c9b6b
Author: Roman Linev <admin@mswin.me>

arm64: dts: qcom: sm6125: Add TSENS and thermal zones

This commit adds the TSENS v2 thermal sensor node, CPU cooling-cells,
and thermal zones to the SM6125 device tree.

Link: https://github.com/MiCode/Xiaomi_Kernel_OpenSource/blob/d3766fc8cda2d=
96de2850faa9ce58e5a37ea9f9c/arch/arm64/boot/dts/qcom/trinket.dtsi#L1151-L11=
59
Link: https://github.com/MiCode/Xiaomi_Kernel_OpenSource/blob/d3766fc8cda2d=
96de2850faa9ce58e5a37ea9f9c/arch/arm64/boot/dts/qcom/trinket-thermal.dtsi#L=
209-L563

> diff --git a/arch/arm64/boot/dts/qcom/sm6125.dtsi b/arch/arm64/boot/dts/q=
com/sm6125.dtsi
> index 5f558b54807ef..7b1fcb95f2aa3 100644
> --- a/arch/arm64/boot/dts/qcom/sm6125.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm6125.dtsi

[ ... ]

> @@ -1635,6 +1657,322 @@ intc: interrupt-controller@f200000 {
>  		};
>  	};
> =20
> +	thermal-zones {

[ ... ]

> +		cpu4-thermal {
> +			polling-delay-passive =3D <250>;
> +
> +			thermal-sensors =3D <&tsens0 9>;
> +
> +			cooling-maps {
> +				map0 {
> +					trip =3D <&cpu4_alert0>;
> +					cooling-device =3D <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> +				};
> +			};

[ ... ]

> +		cpu5-thermal {
> +			polling-delay-passive =3D <250>;
> +
> +			thermal-sensors =3D <&tsens0 10>;
> +
> +			cooling-maps {
> +				map0 {
> +					trip =3D <&cpu5_alert0>;
> +					cooling-device =3D <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> +				};
> +			};

[ ... ]

> +		cpu6-thermal {
> +			polling-delay-passive =3D <250>;
> +
> +			thermal-sensors =3D <&tsens0 11>;
> +
> +			cooling-maps {
> +				map0 {
> +					trip =3D <&cpu6_alert0>;
> +					cooling-device =3D <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> +				};
> +			};

[ ... ]

> +		cpu7-thermal {
> +			polling-delay-passive =3D <250>;
> +
> +			thermal-sensors =3D <&tsens0 12>;
> +
> +			cooling-maps {
> +				map0 {
> +					trip =3D <&cpu7_alert0>;
> +					cooling-device =3D <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> +				};
> +			};

[Severity: Medium]
Will cpu5-thermal through cpu7-thermal fail to bind to the cluster1
cpufreq cooling device once cpufreq is enabled on SM6125?

SM6125 has two per-cluster frequency domains (qcom,sm6125-cpufreq-hw), so
cluster1 (cpu4 through cpu7) shares one cpufreq policy.  cpufreq_online()
calls of_cpufreq_cooling_register() once per policy and binds the cooling
device only to policy->cpu's DT node (normally &cpu4).

Because thermal_of_get_cooling_spec() checks cooling_spec.np =3D=3D cdev->n=
p,
zones listing only &cpu5, &cpu6, or &cpu7 fail to bind on normal boot, and
cpu4-thermal fails if cpu4 is offline at policy creation.  Unbound zones
poll without throttling until the 115 C shutdown trip fires.

Listing all four cluster1 CPUs (&cpu4 through &cpu7) in cooling-device for
each of cpu4-thermal through cpu7-thermal would let every zone bind
regardless of which CPU brings up the policy.

[ ... ]

> +		gpu-thermal {
> +			polling-delay-passive =3D <250>;
> +
> +			thermal-sensors =3D <&tsens0 15>;
> +
> +			trips {
> +				trip-point0 {
> +					temperature =3D <85000>;
> +					hysteresis =3D <1000>;
> +					type =3D "passive";
> +				};
> +
> +				trip-point1 {
> +					temperature =3D <95000>;
> +					hysteresis =3D <2000>;
> +					type =3D "passive";
> +				};
> +
> +				trip-point2 {
> +					temperature =3D <115000>;
> +					hysteresis =3D <1000>;
> +					type =3D "critical";
> +				};
> +			};
> +		};

[Severity: Low]
Does gpu-thermal need polling-delay-passive without any cooling-maps?

thermal_trip_crossed() increments tz->passive on crossing a passive trip
even with no cooling device bound, so monitor_thermal_zone() polls every
250 ms once sensor 15 reaches 85 C until it drops below 84 C.

Because tsens_set_trips() already arms hardware threshold interrupts, this
causes unnecessary wakeups and TSENS reads with no cooling action.
Omitting polling-delay-passive until a GPU cooling device and cooling-maps
are added would match the other zones without cooling-maps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226093459.3957=
913-1-admin@mswin.me?part=3D2
