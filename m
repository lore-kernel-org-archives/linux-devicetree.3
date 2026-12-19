Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655671;
	b=a0nIFoLk75loXdj98PhM5+Hvbqq/LSgHOkOjIb47ukiG1laaDJE76kf5lxnZ0NomGr42
	 XQ939zCxxHgp4LTmaeJcVtYw2u7JDxfBPJAUVJN3dfaNxn97TxzPnEEb4TwncNAY/7G72
	 BN4N0d09sS2EaGL34XdiC9mNCqHF6VSAHX++dmxa004wFJl9XpvqlwM5VbqOnHcR0bKFZ
	 kJh6Pkc03Mwh3eCGcdmLqfdJfostFbfhSdV4WFzknupU5Lyh8gT3fPd/yW63HdbX5tV2o
	 K/l2LyQCk6J1k72XTvkcndkZRnOUzuKiBh/Y2xWnN063Baxc0lS4rmndyoaObxHixMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GLCi3i/oOkloxAMnliXRG3knEt9YOJW2kRWznAu4Ypo=;
	b=jENLe4mvpQtYAX4bR3zM/lh7sU8QzIbkQncf7NNfNE+wW+4TfFrPW1gjHHEil+YICwKx
	 6sHNULYeIi9mq762W6G2FgLK8RpfQfBdDuw1L9dkPL8QkCuVFKnYJIdunOtbY7XifEp7w
	 DWBQVzS9aEzg67a49lTZWKiVSMQAtAafujts4OEN0YJTS/UgNiGX+Jsi+ApUi3tnqexRE
	 EnkTKR5E3DJF1pXA5hcec+F5SalZ9k+kziE2qJsfyjHEXwquCp5kFef/Q35tdWdHEG+p4
	 lBMEqvywF9AbD2b+ov1YQd7I5FdefEJ4tBqZt6WgMm6S03HsDBhowmcymy9x7IkODIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HODGQyN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AC7606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HODGQyN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF6961F000DB;
	Sat, 19 Dec 2026 04:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655670;
	bh=GLCi3i/oOkloxAMnliXRG3knEt9YOJW2kRWznAu4Ypo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HODGQyN2bLrEoLI2ezBaNQysxWRFKHSt+MjcCVcACToSDeJjTzwjYZkjwzVcVYJjt
	 mqk6tEk8elGMpHzZ9OrGVeveCRrq7UWuM/P9SiZ1NCFIIT8FLiWNrTN3yJs+WyCJXs
	 GB6/X4mA96ISMelEMRux7iUlpwqYHUubHfn14GxxPRtLDxsWqhBl0BTxGRDPPrMUjm
	 r3pmbbFDzEEABJQsGwTvppqS5WBdfqwOgXflI6YEHqTV8WVr3NComyzJHeoMwRdvPM
	 UUbZXnnYi2BNuK+/red+WYlHMP/7gbprj/+lYexDgNEC9cXoz7Ozi0uIpgdp4Fb8nZ
	 HBPlbOFE+KNyA==
Message-ID: <sashiko-outbox-279005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: exynos: add initial support for
 Samsung Galaxy A6
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?xYF1a2FzeiBMZWJpZWR6acWEc2tp?= <kernel@lvkasz.us>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-a6lte-dts-v2-2-04e02f8673b3@lvkasz.us>
References: <20261219-a6lte-dts-v2-0-04e02f8673b3@lvkasz.us>
 <20261219-a6lte-dts-v2-2-04e02f8673b3@lvkasz.us>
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
Date: Sat, 19 Dec 2026 04:47:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: exynos: vdd_ldo25 and vdd_ldo33 lack boot-on and
  always-on
--

commit fe95a05243d8fe5767dd2f36016a215933c332b1
Author: =C5=81ukasz Lebiedzi=C5=84ski <kernel@lvkasz.us>

arm64: dts: exynos: add initial support for Samsung Galaxy A6

This commit adds initial devicetree support for the Samsung Galaxy A6
(a6lte), an Exynos7870 handset using simple-framebuffer for display.

> diff --git a/arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts b/arch/arm64=
/boot/dts/exynos/exynos7870-a6lte.dts
> new file mode 100644
> index 0000000000000..f9402265194b5
> --- /dev/null
> +++ b/arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts

[ ... ]

> +			vdd_ldo25: ldo25 {
> +				regulator-name =3D "vdd_ldo25";
> +				regulator-min-microvolt =3D <800000>;
> +				regulator-max-microvolt =3D <2375000>;
> +				regulator-ramp-delay =3D <12000>;
> +			};

[ ... ]

> +			vdd_ldo33: ldo33 {
> +				regulator-name =3D "vdd_ldo33";
> +				regulator-min-microvolt =3D <3300000>;
> +				regulator-max-microvolt =3D <3300000>;
> +				regulator-ramp-delay =3D <12000>;
> +			};

[Severity: Medium]
Should vdd_ldo25 and vdd_ldo33 have regulator-boot-on and
regulator-always-on?

Neither regulator has a DT consumer, so regulator_late_cleanup() will
disable them after boot if left enabled by the bootloader.  If either
rail powers an unmanaged SoC block or the display pipeline behind
simple-framebuffer, cutting power can break hardware or hang the board.

All five existing Exynos7870 board devicetrees mark vdd_ldo25 with both
properties, and four of them (all except exynos7870-j5y17lte.dts) do
the same for vdd_ldo33.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-a6lte-dts-=
v2-0-04e02f8673b3@lvkasz.us?part=3D2
