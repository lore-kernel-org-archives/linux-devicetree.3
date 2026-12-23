Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986257;
	b=q47cWKnSUhuJ9Uf2JK6cePMhJEQuOlzfQt4ewpbVqLwuxGnfHts8aoeDMjPRzubnDuYj
	 ZULu4prkUxgwKQmkEti903aUM+FwUxa1E5xF9+oeFl7ZdUUCv4uYwXr0zeQa2Cf/KpP/1
	 V4aJ4qlk4o+C5bacVrq1YPsTFrtwQnUdBjoq+p2oDXT9bXX9oS2XA2HI1c8r/B+wUjgOM
	 GemqKjsEawDFpF7GieO6QtyIYg5tUdTDLorNsGImDNN5R5/mAG7tUeFJGFW9Vr8KIfaDx
	 +8rgAsmXX3VZpYqpU6PcjbtGfy2gp4E+3m5qEWA5xjkGhWUFzXikyMxCKSTa/XJufXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986257;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+JYtLvW42MoL6nknuJfzRDs8YwqPivbzXgF8AKStD4Q=;
	b=gDbvDrjQ07mtHsRMHnY/XCl9LcQ8aDszKO18WTXFaJZJSWvK5a50yU+YUGHiBFOOl42g
	 iVydYOJOn8/C5qbuOAGaHXn2xSDoktGeoUg4QadgQ5zrXakKTz1OomL4jU+xBJm4xEha3
	 oLKd2kIPz1gGk1+ngX6qFrkapMkTM5qm5r0vJNqivsJjAqn2u3u1PsSXmPHzYfqAnOkjY
	 QJvkZpszFVmcJiw4QbgEU4rfk+Sq0pbWNwxcf3Eb/AVKrNdgAtXVhIf6uxFzTTVNgk1CN
	 LAkgRG1tDIxHhn6YOJxLU5VtYb4bcM7gwPeNruL3VyhGogn4CV2+tOygdC7XoPT2Xmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHD7lcex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E4B606A31A;
	Wed, 23 Dec 2026 00:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHD7lcex
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF9F1F000D9;
	Wed, 23 Dec 2026 00:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986257;
	bh=+JYtLvW42MoL6nknuJfzRDs8YwqPivbzXgF8AKStD4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QHD7lcexDzEo1sBzBPrgYaKMw1aNBrOV9uB1K6qNqW9B5/7+2cwFl6XvFjPfPnbz5
	 CStWiAvTba7QgWfNJ3Ri3ZZrWiR8krk41dB6Kcw4G5/EULYSTnPfT0Ejr+VpBY+yNF
	 BcZIlIU5OOIvYOUFZ+wjzm7mOdW4yJX3hZO9BS/cldIyDlr+KxLAqZviml0efhCb/5
	 3QxyCq8F0FSoLIi51z9a+roLgmMwcHFX2WsNTnC6Xazh8a424KdD2G8Xwidc+6GhmD
	 zsI8E5lzDg2Ut1IAYKQkcRGV8MMtlz9lVfpkLAlSZFC5pZ4y3HzF4W18QyfbFd1a11
	 BkpkXqm8lgoAg==
Message-ID: <sashiko-outbox-285209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/14] arm64: dts: qcom: kodiak: drop CPU cooling maps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-12-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-12-5ac11efbcc23@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:37:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: kodiak: unused passive polling left on CPU
  thermal zones
--

commit a33ea620abb3b85c4991cf985b047197aa7cc2ca
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: kodiak: drop CPU cooling maps

This commit removes the cooling-maps nodes from the cpu0-thermal through
cpu11-thermal zones in kodiak.dtsi so that CPU thermal mitigation is left
to LMh.

> diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/q=
com/kodiak.dtsi
> index 3c68b84ee29e8..0d09ee155afec 100644
> --- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
> @@ -7186,23 +7186,6 @@ cpu0_crit: cpu-crit {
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
Should polling-delay-passive also be set to 0 (or removed) on cpu0-thermal
through cpu11-thermal now that their cooling-maps are gone?

These 12 zones still set polling-delay-passive =3D <250> with passive trips=
 at
90 C and 95 C.  thermal_trip_crossed() increments tz->passive even with no
cooling devices bound, so monitor_thermal_zone() keeps re-arming 250 ms
polling work on thermal_wq for up to 12 zones without doing any cooling.

Since tsens0 already supports hardware trip interrupts via tsens_set_trips(=
),
clearing polling-delay-passive avoids those wakeups and matches the other
cooling-less zones in kodiak.dtsi (such as aoss0-thermal).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom-cpufr=
eq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com?part=3D12
