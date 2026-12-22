Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941550;
	b=aBtPXYEydFCICHQKIEP7EB51iO2y9tsPORQrUAmlvE5LqYPp0yRb4AtKBP/l9ND0U9bz
	 dw2b1auR4zF0s2MyJsUeRyFzNZcOfq0nQjvwn3mR3rl3gpGFN9PMv/rmP7hedhAmCkO8U
	 v/w/NM/cPK6Qvdr7KKyjwBirCf1ZlPWQJaREhqHrXiClPZzQWcnTkIp1HqW0DgbeTfk/a
	 o1v6CQQ/yEPn65Sbu3Rp3FC3YiWRdw126sX10GxceBEMQ3Xx6rMOCv+8tt/MgqJAAU8na
	 dQU4en3dskPvezqXKn3VYiM8QhjmVE/yiZj77Aktn4/XCmWrVkRSi0EusM3WiK0ve3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LkFNAWscz4MV7UlrHF2UQp39sHlIwzfSYN36o0NFMnA=;
	b=yCYAU5G5jIlNQO7DuKP2mOSgaiu0B2r3PLsABDIdYNI555zzv87nuBahzUdz8v/+JQn6
	 IuR47krWjgC4XIB4P7kDjla81CNfs9jmuDV20lx8X7kkjEm4PRXcGwogWAxUC0L7tQ50Q
	 otSxO6o3L12+aBq/yDM/OtVia9kTw65AiDDb/FLA9OucXfw+bzwnxkkxRs/Ao4MW1t6uh
	 mWSqtqNNC/MIftzA8xk/SzzytAwo+ZSBEmgPq0ScMg5ta4YqYCQ8ihch/NBGmQ2fjSYI2
	 P6Rfshj7dLIqIBejNjHk9X8DUBAWRGWSgvo+lLy/r6IN4pXRRPQ3iKuMEC/VkDdeBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzeKZPnX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABB0606A31A;
	Tue, 22 Dec 2026 12:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzeKZPnX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E3B1F000D9;
	Tue, 22 Dec 2026 12:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941550;
	bh=LkFNAWscz4MV7UlrHF2UQp39sHlIwzfSYN36o0NFMnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gzeKZPnXtBDUB/Grojr+QA1r0l0TiRcXRtY4M/QRln3KSD2quf/PnUJnqR6BhuX/k
	 mwTmbVp/+Ma248TGpvPqoVLXLIU2ypQijWQmceaTEtXaX/7z1lfxr1Pijwzz6CZ/Y8
	 jL8+0utJv/YOM3riVQI2gQQRudyg/bwWX99rhSxO1UXrd1SdOKV1OO8u0Fy8wA8iAl
	 wUuH+H86OfL1QLL2y+lebZA3YZvmxrQtIqhwd55k8HzqWUnVh+V+/eBFOxk7sGokb5
	 S7GpJSburz+38zPfOTME/53Zi3PncTr+AJd91kOXx7KS51ucBHOjJsZVAUp7Rr2U3d
	 pNqSd+j2gKA5A==
Message-ID: <sashiko-outbox-284242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: mahua: Fix GPUSS 2-4 thermal
 zones
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anuj Tripathi" <anuj.tripathi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-mahua_kalambo_dt_changes-v1-1-021a4fa31b3b@oss.qualcomm.com>
References: <20261222-mahua_kalambo_dt_changes-v1-0-021a4fa31b3b@oss.qualcomm.com>
 <20261222-mahua_kalambo_dt_changes-v1-1-021a4fa31b3b@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 12:12:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: mahua: gpuss-2/3/4 passive trips retain
  5000 mC hysteresis
--

commit 92d68c2446a74a397a8aebb94426c57ee43cc2b9
Author: Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>

arm64: dts: qcom: mahua: Fix GPUSS 2-4 thermal zones

This commit wires up the Mahua-specific gpuss-2, gpuss-3, and gpuss-4
thermal zones for GPU throttling by adding polling-delay-passive,
cooling-maps, and 95 C passive trip points.

> diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qc=
om/mahua.dtsi
> index e7141f8c9e0d3..a3cbb7e3aa981 100644
> --- a/arch/arm64/boot/dts/qcom/mahua.dtsi
> +++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
> @@ -349,13 +349,22 @@ &thermal_video_0 {
> =20
>  &thermal_zones {
>  	gpuss-2-thermal {
> +		polling-delay-passive =3D <100>;
> +
>  		thermal-sensors =3D <&tsens5 12>;
> =20
> +		cooling-maps {
> +			map0 {
> +				trip =3D <&gpuss2_alert0>;
> +				cooling-device =3D <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> +			};
> +		};
> +
>  		trips {
> -			trip-point0 {
> -				temperature =3D <90000>;
> +			gpuss2_alert0: trip-point0 {
> +				temperature =3D <95000>;
>  				hysteresis =3D <5000>;
> -				type =3D "hot";
> +				type =3D "passive";
>  			};

[Severity: Medium]
Should hysteresis be updated to <1000> here (and on gpuss3_alert0 and
gpuss4_alert0 below)?

Commit 7d260e77d88f ("arm64: dts: qcom: glymur: Add GPU cooling") lowered
hysteresis from 5000 to 1000 when converting the inherited GPU and GPUSS
zones in glymur.dtsi to 95 C passive trips.

Leaving hysteresis at 5000 sets the release threshold to 90 C instead of
94 C in move_to_trips_reached().  Once any of gpuss-2/3/4 reaches 95 C,
it will keep the shared GPU cooling device throttled and 100 ms passive
polling active down to 90 C even after the sibling zones have unthrottled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mahua_kala=
mbo_dt_changes-v1-0-021a4fa31b3b@oss.qualcomm.com?part=3D1
