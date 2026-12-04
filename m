Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372704;
	b=2ZM9CCyeKPaH5IsdJXD4LpXxFXtVgqiWIN4gzrk2YGLSsKvSgQY5VUKeDXT83jP/xOg6
	 XgDe85HyuEumk5+Z8096Aoa282rXMSyC96ShBDjXLWhDwTLn4roE9u0E1WQ1cEnJJPHya
	 jXEIxxoPPlK1smAnBXTQUC3VqKFJBzpCVIfZTipD/AJ2GK1Gdke7RVUp7fDiE4LP7Mrtv
	 ktj2o1gYiGGOeA4pbu2q4tOJhCLflpF7QzbmFuo1Z8bemYb9gpfnfwHxsduM7F5W+bhy8
	 A1dd8QJfA0lWIMvlSvNuIqRu0KJ/8Nb1NkQ6BDbHrJsLQef9/U0QjNExp7FowFuN+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2eJpCYMLF8UaOVRxmBfnaQ+bcYO6Ikd6sKRLFjc01oo=;
	b=jYokDy2vEE8TQEqahfxkMJ6S/SdEF5gOseR9D6v3ZB41grBRfiM9nfAaBRIgSHVdIWkP
	 /j3IymJXtCxJLZMazxeR1LUuYcOI3CLGILpfYXlmRACsSpeauCxeYhKYzHgIVE/iYUHa+
	 47I1DcSMD7fLoucN3gwWCZ3KbxmqRw7A7P3c2UhoXlguY2EteAzkanj4KxFoMH6TrfzxB
	 7VLM0/psVu4YDM7s17hWQcV8+EoQTBVaEK8ZJWkPLcZNALiVhlPGKY4DQ28mHVd/IKxcM
	 O4uJZXZp3jgJCqVwBoCLjiiUQL9Zgvlfwh9mjDcoJGETAFythDot+Z/fjQu1zcCIeTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwqbfZGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FAA606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwqbfZGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30A1E1F000C2;
	Fri,  4 Dec 2026 08:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796372704;
	bh=2eJpCYMLF8UaOVRxmBfnaQ+bcYO6Ikd6sKRLFjc01oo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LwqbfZGP3zjj69pKMVCK948rdJAypUlbWDQuynERbJXEcrV3F+x6i1hpsKLw8S5SW
	 VCO/XT7LpVMnQoWka5qZvbhZxXxJIGMcsfwICBiT5hkIsJeklSqm0mqd4CO1cB0Ygo
	 aWM3UNSHMiXINqJp6hUkexrOW2P2wV7k2yiaLHg+7YuCu03qmV7OgCybTOJXkqXn/p
	 suEYvcoqqBATf5lLNv66Uqlt0lOgptW+J8J9kA6ANucm381ujesfGs6R9TH43ykfJo
	 n9hCZLZ1NKKJjcpZPttq7d26s+QtQIi+AL2pIQNDp6LlEewrgf/mtjwWrhvNDes00T
	 wZJPtRFzUWsDQ==
Message-ID: <sashiko-outbox-249389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/10] arm64: dts: qcom: sm8250: add the Titan camera
 NoC node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261204075339.4077387-9-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-9-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:25:03 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: sm8250: enabled cam_icc blocks global
  icc_sync_state()
--

commit cfeb43ff2651d8f982a4c0a3dda6ae47023c65b8
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

arm64: dts: qcom: sm8250: add the Titan camera NoC node

This commit adds the cam_icc interconnect provider node to the SM8250
devicetree for the Titan camera NoC.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/q=
com/sm8250.dtsi
> index 992284e64d38c..a8ed6d9847b18 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
> @@ -4407,6 +4407,56 @@ videocc: clock-controller@abf0000 {
>  			#power-domain-cells =3D <1>;
>  		};
> =20
> +		cam_icc: interconnect@ac42000 {
> +			compatible =3D "qcom,sm8250-cam-icc";
> +			reg =3D <0 0x0ac42000 0 0x8000>;

[ ... ]

> +			#interconnect-cells =3D <2>;

[Severity: High]
Can enabling cam_icc by default permanently block icc_sync_state() on
SM8250?

At boot, of_count_icc_providers() in drivers/interconnect/core.c counts
every available DT node with #interconnect-cells into providers_count.
Adding cam_icc without status =3D "disabled" raises providers_count from 12
to 13 across all SM8250 boards.

CONFIG_QCOM_CAM_ICC lives under MEDIA_SUPPORT (=3Dm in arm64 defconfig) and
depends on camcc (CONFIG_SM_CAMCC_8250, default m).  When either driver
is disabled or not loaded, cam_icc never binds and dev_sync_state() never
calls icc_sync_state() for it.

With count stuck below providers_count, synced_state never becomes true
and boot-time init_avg/init_peak floors are never cleared on any SM8250
interconnect.  This pins L3 cache (epss_l3), DDR, and system NoCs at
boot/maximum bandwidth and breaks low-power sleep states and suspend.

At minimum, should cam_icc be marked status =3D "disabled" in sm8250.dtsi
(matching camss, cci0, and cci1) while addressing how optional media
interconnect providers interact with global icc_sync_state()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204075339.4077=
387-1-atanas.filipov@oss.qualcomm.com?part=3D8
