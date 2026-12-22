Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965826;
	b=ZquwI/RU5DxT2q1qWKehYwq28kdhuts39rpeR5JvKmDpABqJoh2huAIPTrRWckAbL646
	 q/AN2hey7krigDMGmXuMXfP7ITCg71auOWI3DnyerNEF+nZg7AwkbG/XLUX5vO6iQAPUQ
	 +JvYq7oAGbSEVYIrY2Cbm9HmgP+0u8vZABLOtmviVwZRxyrwxojikP8aQ+as+Igq/mRob
	 Ry7m/VU1YV6BcSDwOi0lZ4BT5xyqOOzX18u99YVJDvgVednYbfrEF8mqieNu+ZX+iZCa7
	 w9/dlada6ugccig9+4k3XJLU9hScjPB87nhLmEfQJ3EN/fnNk4Nzk6lIpq78JSwnNfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y8TPmTSwIqAyr1u87fbCTjH7f1yAgrqpuDej/Fd8B7s=;
	b=n8ObzToEwq6s0xwj+K50mXUGoWc4/1h68SYxWAfHffkjYAXgTbgEprdzXDaq7vzyDgfu
	 LUj/ZuF83gFcMdQzXo8Z3CSU410oQ0mzhMDYa/Yg5nl5BLgduxKLYzokvxgBCZ+aOrul3
	 xghmNjqUeUG3XGMKKYD8sXefHPYy4CPFQLsW881Bt53VQglZqOlqMRd0Hoeap+ZfkNGu2
	 d223LYVRJ7iJ6lxN+iBNDiZF6DUqTl6gNAv8urJTb5p+xNRbDv5pnfvfNB7K/nXCbthBx
	 zbkNsZD3ZgOOo5y0n+pou6CfEvLEM9rEyPlBPFWUzz7vmsXwFaK3svldpUHIjNTF34g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcGbMzH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FFE606A33D;
	Tue, 22 Dec 2026 18:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcGbMzH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308C91F000DC;
	Tue, 22 Dec 2026 18:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965826;
	bh=Y8TPmTSwIqAyr1u87fbCTjH7f1yAgrqpuDej/Fd8B7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YcGbMzH512+if6i27kwU5NVWeTUoY36P7sWqucLhMvX6uWNzAAGEMZ3cTBvvvc3S0
	 Xk2fGKdN/+txWiD9WpwuH9nftl7kWukGYsAhje2kTIzcrSxcGGN4IusmqlKovrU3In
	 8KM/K1Cf7b/3PYoIa0ltl+BfHJigNcCgZCChMVWfnuC+Vb2GrpDBr3YVyVmhanbUSi
	 GgCh0I2iKI/BsQTgd3V4R4jDfF9IMDHglggXVkbEADANG+JRTQMppXSaySOSfc9Q09
	 v78AqclZMx8CNa/Uf2Eafu/5MmzdBC7qGFWwNdAiw1bftpkOnFJLKrJ2N3/2Aj1tGy
	 NvS9YLcePouOA==
Message-ID: <sashiko-outbox-284857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/3] arm64: dts: qcom: Add sm8250-oneplus-common.dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frieder Hannenheim" <git@fhannenheim.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-kebab_dts-v7-2-e4c102dfe4a9@fhannenheim.net>
References: <20261222-kebab_dts-v7-0-e4c102dfe4a9@fhannenheim.net>
 <20261222-kebab_dts-v7-2-e4c102dfe4a9@fhannenheim.net>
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
Date: Tue, 22 Dec 2026 18:57:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: use generic regulator-* names for fixed
  regulators
- [Low] arm64: dts: qcom: unused serial1 alias and SPI4 pinctrl
  overrides
--

commit 4f4c8d4da3059b1b4d31c871a5e3a1d1407c6b41
Author: Frieder Hannenheim <git@fhannenheim.net>

arm64: dts: qcom: Add sm8250-oneplus-common.dtsi

This commit adds the common devicetree include file for OnePlus devices
based on the Qualcomm SM8250 SoC, defining shared reserved memory
regions, regulators, keys, UFS, and QUP nodes.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-oneplus-common.dtsi b/arch/a=
rm64/boot/dts/qcom/sm8250-oneplus-common.dtsi
> new file mode 100644
> index 0000000000000..48d53f612709d
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8250-oneplus-common.dtsi
> @@ -0,0 +1,515 @@

[ ... ]

> +	aliases {
> +		serial0 =3D &uart12;
> +		serial1 =3D &uart6;
> +	};

[Severity: Low]
Is the serial1 alias needed here when uart6 remains disabled across the
series?

Similarly, the &qup_spi4_cs_gpio and &qup_spi4_data_clk pinctrl overrides
later in this file have no consumers because spi4 remains disabled.  Both
could be dropped until uart6 and spi4 are enabled.

[ ... ]

> +	vph_pwr: vph-pwr-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vph_pwr";
> +		regulator-min-microvolt =3D <3700000>;
> +		regulator-max-microvolt =3D <3700000>;
> +		regulator-always-on;
> +	};
> +
> +	vreg_s4a_1p8: vreg-s4a-1p8 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vreg_s4a_1p8";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <1800000>;
> +		regulator-allow-set-load;
> +		regulator-always-on;
> +	};

[Severity: Low]
Should these fixed regulator nodes use generic regulator-* names, such as
regulator-vph-pwr and regulator-s4a-1p8?

Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
any node name not matching the regulator-* pattern as deprecated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-kebab_dts-=
v7-0-e4c102dfe4a9@fhannenheim.net?part=3D2
