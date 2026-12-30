Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640027;
	b=XOKDCHximIXplqsfOJ3cNRxcJcyWD2QbxVnUChfE5Rxc0c+pc+icfqyzw9v6CABDzayg
	 hJAirnnjg6f2qGIeyVf72gc3fjwIl9Ql/b+bcXZQwf6axGU+nOLRsQPj1EZbMhq4F+FCE
	 IXULvIQeFjEg+ntjSOQIa5hAjPDvCuvk0BU9MdvHWpZb+I+0IWWi0SOFrEePKBdyzFZT8
	 w0fBBWNwy01vgUUoKwWsXP0woovOnysTJhfquUuDYCtCX0TX3RjejR6VrTzP8X8O8cSfp
	 xx5L7jf2acqrvrqL5CkepYYP8Jp2NXJL6idyuSEVj6WFyltUJ/mW6dVTv7TdnJ0Amsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eblDOPlnV/yeY22jUiu8vk8X5nQYFgqmgtjMXaM0aoM=;
	b=tU8l3+7apZ6Dc3FeaslDj/DuDJ6ADb71NtSbTLt7c+kKqWwj9+oV53gdBa8ls8pbQgO1
	 O3FE2GsK0owTNg01SG2nUSGSZV3e5YtfF118WBaHRw8uwm8m8/3roDrZbrUfPxHlP3kZy
	 v7hj3EfwsNwY21SwsrDknqqiw3BYlGs1i/ONL/DnEzYYOR2VIUFkUlzvro27kA27XwI8Q
	 Y0s3tyxQ4SwVMp+0IT4WGo2Nbhm48tJH2Zjr/qjVGigbk+x+fsrrJ1TR9J2CWkjcLVAx2
	 7EplOhP4DownPDXELy8k6EBiFo2/twWj1bwfILXSEzMLXbsuxeSEkwFhtst1L+e71rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Itt888wG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DA4606A31F;
	Wed, 30 Dec 2026 14:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Itt888wG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DF7A1F000DA;
	Wed, 30 Dec 2026 14:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640027;
	bh=eblDOPlnV/yeY22jUiu8vk8X5nQYFgqmgtjMXaM0aoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Itt888wG5M0Bi+UkPC4lCQE81dmWmfT8DEatccKLvzEE+HClz2DMyya3kPBI7+CD+
	 yZmw72/4YpITS47aDgjufkHGdvbDkxIv9Odtu2qNhj8gnQRLoPXGDOvnoqhH9R42UD
	 3KCUaYn/BAxNjDObgX+c/WwWsjfd/2jXqmTMZTVhZWhGqljxaSqXr0dWwJLVlDHM8B
	 T4Zsbc0gVQk7/UuUOXCgNeVcYhGgf3OZN6C1xHwuCwcRx29yGQOH9z3ixjNQktxrj2
	 7ETGdLRmxYvGkKXuCMISjGXyFLGgpAmKr1Tjulkq8MDGVyzxF3Tuj+Wgf0NOm+1iI5
	 6XEP1PhqqGckA==
Message-ID: <sashiko-outbox-292918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10
 camera node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Illia Novikov" <illania22@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230140407.72041-4-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
 <20261230140407.72041-4-illania22@gmail.com>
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
Date: Wed, 30 Dec 2026 14:13:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: missing assigned-clocks for
  CAM_CC_MCLK0_CLK on camera_wide
- [Low] arm64: dts: qcom: deprecated non-generic fixed regulator node
  name
- [Low] arm64: dts: qcom: redundant camcc status okay override
--

commit 68a114e6d3dc425af5627248b04cad101ea80e4b
Author: Illia Novikov <illania22@gmail.com>

arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10 camera node

This commit adds the rear OV13B10 camera sensor node, its analog power
regulator, pinctrl state, and CAMSS/CCI wiring to the Xiaomi Pad 6 device
tree.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64=
/boot/dts/qcom/sm8250-xiaomi-pipa.dts
> index f11e4e244dffd..96f49a2b4ac7d 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts

[ ... ]

> @@ -79,6 +80,17 @@ bl_vddneg_5p5: bl-vddneg-regulator {
>  		regulator-boot-on;
>  	};
> =20
> +	camera_wide_vana: camera-wide-vana-regulator {
> +		compatible =3D "regulator-fixed";

[Severity: Low]
Should this node use a generic regulator-* name instead of
camera-wide-vana-regulator?  The fixed-regulator binding
(Documentation/devicetree/bindings/regulator/fixed-regulator.yaml)
deprecates node names not starting with "regulator".

[ ... ]

> @@ -401,6 +420,62 @@ vreg_l11c_3p0: ldo11 {
>  	};
>  };
> =20
> +&camcc {
> +	status =3D "okay";
> +};

[Severity: Low]
Is this &camcc override needed?  camcc (clock-controller@ad00000) is not
marked disabled in sm8250.dtsi, so it is already enabled by default and
this node is a no-op.

[ ... ]

> +&cci0_i2c0 {
> +	camera_wide: camera@10 {
> +		compatible =3D "ovti,ov13b10";
> +		reg =3D <0x10>;
> +
> +		avdd-supply =3D <&camera_wide_vana>;
> +		dvdd-supply =3D <&vreg_l3c_1p2>;
> +		dovdd-supply =3D <&vreg_l1c_1p8>;
> +
> +		clocks =3D <&camcc CAM_CC_MCLK0_CLK>;
> +		clock-frequency =3D <19200000>;

[Severity: Medium]
Can ov13b10 probe fail with -EINVAL here because CAM_CC_MCLK0_CLK is never
programmed to 19.2 MHz?

ov13b10_get_pm_resources() requests the clock via
devm_v4l2_sensor_clk_get(), which skips clk_set_rate() for device tree
nodes, ignoring clock-frequency.  It then requires clk_get_rate() to match
OV13B10_EXT_CLK (19.2 MHz) and fails probe with -EINVAL otherwise.

cam_cc_mclk0_clk_src is a multi-rate shared RCG whose boot rate reflects
whatever firmware or a prior boot left configured.  Adding
assigned-clocks =3D <&camcc CAM_CC_MCLK0_CLK> and
assigned-clock-rates =3D <19200000> guarantees 19.2 MHz before probe runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230140407.7204=
1-1-illania22@gmail.com?part=3D3
