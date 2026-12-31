Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714564;
	b=diYCL01T2XFlALYweuch4zE01QlKkaIErT+EXBtx0Yvm872Gj3tTq/7WQA5hmuc4URu2
	 N8h9BlrXXxQA513lpH0NMPR2GfY1+6kD4WTCvOun1OFosHiP0rnwXBkYdtPBotjvINvcD
	 jHvbing2RkTeEPLABy5zVXEPBftCotDYveYiOSL9o4xeDgLyS79WObvJlCbS4J7VWnIJH
	 7i1S7eWd9a+aBoRvBo2QDB4cucL/UY/frEpGPBud9sGzpcrpKj++aRMCLoPKlRFwFIJc2
	 1yBqWsTI1gdWyr4+oAHRnoM61OQLoTfBs+QLfbS9Fzk4XTrJOHtbd/B6gYDaCN/6zNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/JcODWjpQ5nR3jlWmxTzo7zjXOtsY1jgYJERr23IINw=;
	b=ncheMji3Tq/vTqfKe2R4mlUdSYEJ4MCuOPPETCb8CigOacxJCSao/KGVmMzhmwb5IL3s
	 fmbPdOZMLS+ujxKeMVWp6nha5f5gQ8/8JbBewlXbSyqdjanwjfPfe7fhGRH0C9y5FC/p0
	 ZTlKjEsjxgg5RQUrfntUdjibPM42+EuNg6rZTqvy1HKe5yn1+GsSm3K2Q92Jq9IhXiyPD
	 g+IMN0wt40VaxuAAU8PsTfBbZzRLI1qRcIQBP9RHrENAP4nU8CB/4rkwey1TUKkBoBvB7
	 CySas8MIF5cz2fwcZpjLBwOTJdJ5R9OXlkTqAm9ydT6jWo2oB27mchPCd0Y29jNIR4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1SnNjGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11886606A68B;
	Thu, 31 Dec 2026 10:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1SnNjGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B338E1F000DB;
	Thu, 31 Dec 2026 10:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714563;
	bh=/JcODWjpQ5nR3jlWmxTzo7zjXOtsY1jgYJERr23IINw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a1SnNjGnqffxX1OC4fhX8REsljqjOvNnI3nKpKRDsm7ru2/M37hhVdXom2QdJTQ9D
	 3QCv2HrB3FcjGQnWBZbpyqpPn74Xj+EXZdoyO/+LUBj9Xrr8jgcltEkypUgo070h3w
	 s4Y6YV045ywnZzFsp/GzjK9EAFuDl+OQ2WQ2V5rEj8CdTpSM3QWXHmf+XdTu3OImcF
	 DBIerF9TPnmzvcP9/YdXARSgCILWO5ZkMFVd5ERCHSWviZUZ0ExH/Vy0SEyzMVlMij
	 2D4TCijPbfTIOTyU3BE2jcQlVletfpfIOeoldfqs5v+5PT7w55KRrMq9uuf2kFqXQV
	 1YAb1L7+DtErA==
Message-ID: <sashiko-outbox-293877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/6] arm64: dts: qcom: hamoa: add thermal hw-bin
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaurav Kohli" <gaurav.kohli@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-thermal_bin-v5-6-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
 <20261231-thermal_bin-v5-6-215c58f5d3ec@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 10:56:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: hamoa: hw-bin trips shadow IoT board GPU
  105C overrides
--

commit 51d5265c8193ef3ef030bc7d39a738ffd73f8d63
Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

arm64: dts: qcom: hamoa: add thermal hw-bin support

This commit adds the i-temp qfprom nvmem cell, wires the tsens0..tsens3
controllers to it, and adds hardware-binned 95C/105C temperatures to the
gpuss0_alert0..gpuss7_alert0 passive trip points in hamoa.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 7d540e8394522..461ab3dd0ba50 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi

[ ... ]

> @@ -9949,6 +9967,8 @@ map0 {
>  			trips {
>  				gpuss0_alert0: trip-point0 {
>  					temperature =3D <95000>;
> +					temperature-bin-millicelsius =3D <95000>, <105000>;
> +					thermal-hw-bin =3D <0x1>, <0x2>;
>  					hysteresis =3D <1000>;
>  					type =3D "passive";
>  				};

[Severity: Medium]
Do these inherited temperature-bin-millicelsius and thermal-hw-bin
properties shadow the board-level GPU 105C overrides in the four IoT
board DTS files?

hamoa-iot-evk.dts, hamoa-som-db5830.dts, hamoa-advantech-som-db5830.dts,
and purwa-iot-evk.dts override only temperature =3D <105000> on these GPU
trips.  tsens_compute_hw_version_i_temp() always reports 0x1 or 0x2, so
thermal_of_trip_read_temperature() always uses the binned property first.

On hw-bin-capable kernels, that silently drops those boards to 95C when
the i-temp bit is 0.  If fuse binning supersedes those overrides instead,
keeping temperature =3D <105000> makes non-hw-bin kernels throttle at 105C
rather than the 95C fallback stated in the commit message.

Also, hamoa-iot-evk.dts overrides nsp0_alert0..nsp3_alert0 to 105C while
hamoa.dtsi leaves NSP passive trips unbinned, leaving GPU and NSP binning
policy inconsistent on that board.

Should the four board DTS files either drop their temperature =3D <105000>
GPU overrides or override/delete temperature-bin-millicelsius and
thermal-hw-bin?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-thermal_bi=
n-v5-0-215c58f5d3ec@oss.qualcomm.com?part=3D6
