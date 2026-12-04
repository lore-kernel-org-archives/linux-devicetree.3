Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373189;
	b=Xfcss2GQxS/PgF+rwAhC6FRxnWcHAb3DNdY88XacpXhT5BnbLEAUxONF8py2TXIYjFU0
	 gN5POrRJjU0WjPzwfx1UfJxuQayQ+UWcTQo/3iZGarkbdBNTpsoOHTYFDUVYfMDBw9soH
	 v5qLdZqXYe+2Uxu/nLGl4WZDVo4l4Xq6N/fev53No+2kLPQpb4z1SUhlT8F3Cob1KprfQ
	 lbmqkDKgPgsPbgZFDOH5EUT7M2q9mbkmtvJGCsqyAjAapS/cq5tU8xl1vMFGrB7E4cbV1
	 sQrt1i90U4Um8FLrvLzw6BzlVskgoD7w785o/sOzmRZahPrNO2YfkfRcKDbuTDerfhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sqgAiHBfdxWyy6yligO0JfDeL3OEoRrO8qzw1ulbIt4=;
	b=NNOLwiR/HZ2MVxXKhb677w/nwdnJKNMgTcyvOngA4aeWzDcUsYwzOXkOuJLk63P8fNNd
	 a1DZZCHWnGDkIsxZ7gP8HEYLXQai/DyyglvHGjdjz55FfJ3OIC+xuOcQgmp2RohNMt9oH
	 pM5rHGSt5zNJfAeYcPLUUGwJIFrNJpVNWhSnemDbpRTVcmzCpM9xzZQnMXs+m3K5vGJAT
	 MHAwfU6MTpVzvuGJYBWf4Iuyffpvfq3neB5ZcsbY60tILU7HdTOQkPeU2V9gU4HUBkgdD
	 9xVYLl7q6MCH37uLEk4C2lXUgjUyZc9cB4EEkvmgGboG+kX+YrjYxt22sYTY0UMJjgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtVn+0aI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F79606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtVn+0aI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 786051F000CE;
	Fri,  4 Dec 2026 08:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373188;
	bh=sqgAiHBfdxWyy6yligO0JfDeL3OEoRrO8qzw1ulbIt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mtVn+0aIv9tmntrYYknjCVdRGTsDJgA4ambOj1K6SNpYOdv8Ui9T3DVl6xZ3jH2qr
	 i/mljncufl1pKoqyu55GwMg01g3Ibgjmys3QJ91hXn6yUwjxZu1P/+NwU+dCT62Hqr
	 Um4rv/HPcAMYS4vya3pjpn5nyBNurGwBN0Mtrf9/DniIweCX+R2lhHtisr8VNkkbUI
	 UwGPM+0Z6ox6YCBOubkw2LQC3ODN4RoqWkxLv+JHaTORj31+JhMkOm41Sl2qNNgX3a
	 cAB6XOxFU8sOEzJcHIHKUZ3WcYn8t3Q018t5ALe0w4KCoSpE0EOeznDXYTk3U50VO5
	 PXZbq0c2BT+Rg==
Message-ID: <sashiko-outbox-249399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] arm64: dts: qcom: sm7125-samsung: add fuel gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erikas Bitovtas" <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
References: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:33:08 +0000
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
- [Low] arm64: dts: qcom: sm7125-samsung: unused gpi_dma1 and qupv3_id_1
  enabled
--

commit ebee6ca2992e8f82a8e0bf30c5df3d165e9a0154
Author: Erikas Bitovtas <erikas99876@gmail.com>

arm64: dts: qcom: sm7125-samsung: add fuel gauge

This commit adds simple-battery nodes and enables the Silicon Mitus SM5714
fuel gauge along with GPI DMA and QUPv3 I2C controllers for Samsung Galaxy
A52 and A72.

> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/a=
rm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> index 59ef4921f31e9..d1abb5eff1b3a 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi

[ ... ]

> @@ -379,6 +385,25 @@ &dispcc {
>  	status =3D "disabled";
>  };
> =20
> +&gpi_dma0 {
> +	status =3D "okay";
> +};
> +
> +&gpi_dma1 {
> +	status =3D "okay";
> +};
> +
> +&i2c4 {
> +	status =3D "okay";

[ ... ]

> @@ -421,6 +446,20 @@ &qfprom {
>  	vcc-supply =3D <&vreg_l11a_1p8>;
>  };
> =20
> +/* External pull-up */
> +&qup_i2c4_default {
> +	drive-strength =3D <2>;
> +	bias-disable;
> +};
> +
> +&qupv3_id_0 {
> +	status =3D "okay";
> +};
> +
> +&qupv3_id_1 {
> +	status =3D "okay";
> +};

[Severity: Low]
Should gpi_dma1 and qupv3_id_1 stay disabled until a peripheral under them
is enabled?

In sc7180.dtsi, i2c4 is a child of qupv3_id_0 and references only gpi_dma0,
while every child serial engine under qupv3_id_1 remains disabled.  Enabling
both unused controllers probes them and registers unused DMA channels with
the default dma-channel-mask.

In addition, tlmm reserves GPIOs 59-62 (spi6 under qupv3_id_1) for a
TrustZone-owned fingerprint sensor, so enabling gpi_dma1 without an active
consumer or verified dma-channel-mask is premature.

The commit message also refers to enabling I2C controllers in the plural
when only i2c4 is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-sm7125-sam=
sung-fuelgauge-v3-1-af0083219ffd@gmail.com?part=3D1
