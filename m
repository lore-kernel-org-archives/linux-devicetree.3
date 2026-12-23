Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985933;
	b=b7yDv7d7gZc3ffWgOrFpSw2p4t7at69DpOo7cooX/SJAnsQcWI57+n+N/L3A0B6ZwKyW
	 zKGvhUnmZum82XorOZOjEDTD9Inc8u6oJ/jgipcaYzBL4VH9eXrR27XVCwoLxZHZi4uiX
	 K+fuvRnIC+K8gBiXvuu5wMcIDyH+MOD58DOQHNqn4qm+GNiN/MtADNmcqMWHBkNMf8qRG
	 PMTXEyJbuJeJ3e96XCIe1msFemedvcpEP1c/E9IkVmGwTT7U2dbJgUCm6pEEyvoahMHrb
	 wL7NtVyIcIGniwAZ8O1vtT57T6E29e3SKRDe9EPfrUK1ZPnd3cJBgOMqabFxGTDm8Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+yjQnHNuT6Q+vg1q+SZmuBNc/JfSOMuXYbm3o1N0FnY=;
	b=p/hVxsqCK+D4FlZmgckfGEYPl126s7orl6FqmvShsSLZUQTbQjhpgoAaBKJqwEVaFBzY
	 rR08oH/XsgAeCtU0blafDGSsL/6KsmgldBGVGE4t6v+eNc38olWoocfFvgjmsSBj1ldUw
	 Fk73ge51rHxfDggf7RTVDjw3YaTfWbppy35t6MTwQEfaPQ8RxECsvSzHtWi26R95HAI0G
	 MN3lq/Ubfly25Gwl4LjfDcjFv4MQFqdBsKR8ueyqvQ+0trGrNFEaRQ5fySTVAbBt6/2wz
	 o6joAJcVti5Iku2Cun5YoanpYQN+DXX5zvpjYp7k8cwhKknMeBfjG6nzF2I9EINqZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAJDFUNa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F5F606A31A;
	Wed, 23 Dec 2026 00:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAJDFUNa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8E51F000D9;
	Wed, 23 Dec 2026 00:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985933;
	bh=+yjQnHNuT6Q+vg1q+SZmuBNc/JfSOMuXYbm3o1N0FnY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oAJDFUNa1ySzFPnJNEi03fIN034WjmP836J55/ObVZ7iGEYbZNyIpRmkjJUO9BM/W
	 McMxVmtnnA7e618agfcpXVOm0IB4rRcR2jzM1h0Nl7k2+V4GJuJL5jQPK2h8HQAlWw
	 CLLa9pBSNQlqj5Pptow+u2jeLhziKsjPmIeZhTvouS+7EaYPlqxW/+vCH/YoBRxEoF
	 VZm5X4VRu6xSFt13TQR4rHY1dne3aG8ezICrQC4zqUC2mhF8SOY/DLWkwVLTrkaNnY
	 4dQvpMNd4xW/ziTQUvh3gt3LUrCt8lyAvdzC2r2oZMwW0Ml+2eYGlZTsNC7nkZl/I7
	 d11MzBlSpiKOA==
Message-ID: <sashiko-outbox-285192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/14] arm64: dts: qcom: sm8150: drop CPU cooling maps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-9-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-9-5ac11efbcc23@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:32:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: sm8150: cpu7 loses all scheduler thermal
  pressure
- [Low] arm64: dts: qcom: sm8150: unnecessary passive polling after
  dropping maps
--

commit 7819f65356ac44493a97fbacbaa7ec45ac11c644
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sm8150: drop CPU cooling maps

This commit removes the cooling-maps nodes from all twelve CPU thermal zones
in sm8150.dtsi to leave CPU thermal mitigation to LMh.

> diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/q=
com/sm8150.dtsi
> index 0b7d3faf27340..8ccded3f605a7 100644
> --- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
> @@ -4679,23 +4679,6 @@ cpu0_crit: cpu-crit {
>  					type =3D "critical";
>  				};
>  			};
> -
> -			cooling-maps {
> -				map0 {
> -					trip =3D <&cpu0_alert0>;
> -					cooling-device =3D <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> -				};
> -				map1 {
> -					trip =3D <&cpu0_alert1>;
> -					cooling-device =3D <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> -				};
> -			};
>  		};

[Severity: Low]
Should polling-delay-passive also be dropped from these twelve CPU thermal
zones now that they have no cooling-maps?

When any passive trip at 90 C is crossed, thermal_trip_crossed() increments
tz->passive even with no cooling devices bound, and monitor_thermal_zone()
arms periodic 250 ms polling.  That causes up to 48 no-op timer wakeups per
second across the twelve zones until temperatures fall below hysteresis.

[ ... ]

> @@ -4980,23 +4861,6 @@ cpu7_top_crit: cpu-crit {
>  					type =3D "critical";
>  				};
>  			};
> -
> -			cooling-maps {
> -				map0 {
> -					trip =3D <&cpu7_top_alert0>;
> -					cooling-device =3D <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> -				};
> -				map1 {
> -					trip =3D <&cpu7_top_alert1>;
> -					cooling-device =3D <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> -							 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> -				};
> -			};
>  		};

[Severity: Medium]
Does dropping the cooling-maps leave cpu7 (freq-domain2) without any thermal
capacity pressure feedback to the scheduler?

In sm8150.dtsi, cpufreq_hw defines three frequency domains but only two
entries in interrupts-extended (<&lmh_cluster0 0>, <&lmh_cluster1 0>).
qcom_cpufreq_hw_lmh_init() looks up the LMh interrupt by domain index via
platform_get_irq_optional(), so data->throttle_irq stays -ENXIO for cpu7.

As a result, qcom_lmh_dcvs_notify() never calls arch_update_hw_pressure() f=
or
cpu7, and __qcom_cpufreq_hw_get() never reads its applied frequency from
reg_domain_state.

Without cooling-maps, both hw_load_avg and cpufreq_get_pressure() stay 0 for
cpu7 in get_actual_cpu_capacity() while cpu4..cpu6 report LMh pressure, whi=
ch
overestimates cpu7's capacity and biases task placement toward the throttled
prime core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom-cpufr=
eq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com?part=3D9
