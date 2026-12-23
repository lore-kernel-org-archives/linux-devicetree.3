Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986122;
	b=Xczah/CxiVTQbCTTaNz7gw2fRGbgUcgOMSwwCFS7ccQr1VwngSR/WK9dSyoYp7l6sRFB
	 8LcZ/+NwWbr90YcECOtasv4ac861sn0+vZmNM1MaVbP0M/i1B0ebuKTrrWlrvlpQzbWu/
	 UnSypwduOBDP2aCgL2QU4i4ZQ3sTABf90u8TlbqjGUw9myH7RYgRTjH+vyDx2FQMadnkH
	 b/pda9hhl3YAwxntdKA2B/E1XhUZAfKrQKm18tmQwQJlMTqNiBfjFRdhWIBCxslJmRfDk
	 R4YyuZayEQ6HaTntem44AjhEi+emCaE8lkJpqhOBV8p11eUpWsrkemu0RDC0Ae8wTzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gCBTEQSlPnvYKgnHVDRDrkO/A8JCjBIXvnJ5jXSDEyQ=;
	b=wFbcDuNcKAMBe03AIxA7FX09C8CsRn2JsKAQ053UHsA4Ma5v8TCrQEvzVSBOonUhcVju
	 S6T30TqCr1HrbRmpDwLv9gUgju9X5XSg3PnWtVfh2pVkL8Ri69GvjQTFPIFeeCT4X9YnU
	 ST4uyiqRZSEfm9wiE+TeYmjA7UwT2cA2UvE+tFmfCfupsmI/YpgoSUz9Xu5DMfTSlDvo+
	 lqCtaoKfNZZGm9eSrfOfs13G2scPeZFXXIKj/mjG8c7AN1av6shiemp+9dwTGbqxFxLQK
	 QtHqei2clH3XG25+ffi764/78OIPSdWJ0bKv0fZdBGqHkisEWLiqesOJNw4SsPbUveA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otScRnxq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D020606A31A;
	Wed, 23 Dec 2026 00:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otScRnxq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE43F1F000D9;
	Wed, 23 Dec 2026 00:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986122;
	bh=gCBTEQSlPnvYKgnHVDRDrkO/A8JCjBIXvnJ5jXSDEyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=otScRnxqBdMTIKQp4ci7XYVVgjjh05lXYaifVm3OrQ8F9pIiu+S2xKrgv9zRk1Bdd
	 RzzmUxtjUvhlMGOkCcxtB3JMUw4T6JPm//EGLNeDQiEZ2mUW54+3LZYiupiO+MrDg9
	 NAbrVzCC98XwNkLA8hCCUv39bFBeI2/UweJgu527i88KkkgTtv4Ulp8NJmeiXjYLDg
	 Rkir7WklnkSE01yCXEgcV3eN3xY3tJyX9HZr8X5MSvG5Y8pE2bNxkY6i/M+w9qU0uE
	 7Ey5IcczTABt+NDLl4B+eFuuVGI2gaoDw+zB0jzTBnAIYndsdlKouON7nexdSIo1Kd
	 XCf+yKZfmx8ag==
Message-ID: <sashiko-outbox-285201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/14] arm64: dts: qcom: sm8250: drop CPU cooling maps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-10-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-10-5ac11efbcc23@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:35:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sm8250: leftover polling-delay-passive on CPU
  thermal zones
--

commit 6a67c9fbce55112efc8687444041bf0c5d66d27d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sm8250: drop CPU cooling maps

This commit removes the cooling-maps subnodes from all twelve CPU
thermal zones in sm8250.dtsi so CPU thermal mitigation is left to LMh.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/q=
com/sm8250.dtsi
> index 992284e64d38c..4597b6af0997e 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
> @@ -6351,23 +6351,6 @@ cpu0_crit: cpu-crit {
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
Should polling-delay-passive also be dropped from these twelve CPU
thermal zones now that their cooling-maps are gone?

Each zone still defines polling-delay-passive =3D <250> and two passive
trips at 90 C and 95 C.  Once a sensor crosses 90 C,
thermal_trip_crossed() increments tz->passive even with no cooling
devices bound, so monitor_thermal_zone() polls every 250 ms.

Since tsens0 monitors trips via interrupts through tsens_set_trips()
and step_wise_manage() has no bound cooling devices to update, that
polling runs without doing any mitigation work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom-cpufr=
eq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com?part=3D10
