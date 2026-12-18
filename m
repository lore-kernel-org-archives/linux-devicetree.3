Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590296;
	b=rgZRdN88UDKJc3C6PNBeGXN0keFgA36Lr4wuOIhGrZAp9plGZOo/PWhjfj38ntMUuqGQ
	 j3gAFivKS0nS3PWn/YruifkIT4ugcjzjcqsYtWSuUFHVz01k8ZP6eoLjX2k3nD7OBHa8I
	 9oRPshP93k29GcDOIX98cLSjHWluKJkK1/1q90RNRcIcIg7vqNA48/yvK/Vm6+YAosxbK
	 YovCBcDLuuI5/aB6Hf6P7NV6qv/njLJygO4ldZO/vulCR9NpzJcjE8i//M0fj0YFaOh2e
	 70mDZejKmSmpi0RZakTUzG1+k4QyWF7DQknCyeIY2K+eA3AAG+dmkc9UYffWIXUU1VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2VDTqZYK7qQaZIcpKx2RlMv4wbki04lsPw96A1v43Kg=;
	b=TrFeB64Nloj+ekG3OzrKHxydWIwDhcDsIlUUbZgLuzmPwB0ZRhi18hz1R4oxeozVF/wu
	 Xx8sVzHUtD39LueTa86rmEyZjHgCICtPszMvfH4+5BB1NkkkQmF7D99/T8Lk0s6nBvWfj
	 LWxIf2NQR3x0BovnTO8xTrjbkmZfjkT/8Ta/8DX5GLOSTTFF4VkwNX3s2jUh8P2047i/o
	 L4EwhZgVDgLQunq6XMeidMgaL9eyXqvXQ2ExHG0y8M4HlecJWMx52Z6xynVBKvYo8nfjn
	 J4oduPfNZBQOYHLBved7XCBxMe8CfvaSZeh4Z1RoI6rGrqojbUBsl6gLaRqQw8dPboA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipEaqmKv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B810606A337
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipEaqmKv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80081F000D9;
	Fri, 18 Dec 2026 10:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590295;
	bh=2VDTqZYK7qQaZIcpKx2RlMv4wbki04lsPw96A1v43Kg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ipEaqmKvz9ZzCZbQZFoqRQ5Igkytjfn12YLNtamNrIWR1WQkLBOhlIn2E5z5IXTLp
	 oYz5WJN2pV3sPVwFpxz73GKiYUB62SnLy+9HLTV7JT3T1B9MURHbnF8swRvSC/eOeA
	 OFon8Uf+W+q2xrto0c1IAxyIHrYu7QMxLPxtWY/wxRnmovH0AGlvKwYCvqrOrnM0iN
	 BVwWqm9gKIeE+eHycq+gcUQmcEOFsNvRpDsHYmBVrR8ozcltZXXtlbYjoe4DCfF1kC
	 Ml/z8q1waJ8kmyPjhSYTPawImGW9D3CV1buGEnTjQ9J59GRVqUTp7JsLhcEQes5wJJ
	 5Chf4/OpI5P3g==
Message-ID: <sashiko-outbox-277343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] arm64: dts: qcom: sm8650: add the LPASS audio &
 clock controllers nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-1-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
 <20261218-topic-sm8650-deckard-audio-v1-1-4ea2d74eea09@linaro.org>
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
Date: Fri, 18 Dec 2026 10:38:15 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: dts: qcom: sm8650: missing LPASS clock headers break DTB
  build
- [Medium] arm64: dts: qcom: sm8650: undocumented LPASS clock controller
  compatibles
- [Medium] arm64: dts: qcom: sm8650: lpass_cpu iommus count exceeds
  binding maxItems
- [Medium] arm64: dts: qcom: sm8650: lpass-va-cdc-dma-lpm 0x3000 fails
  MI2S_QUINARY
- [Low] arm64: dts: qcom: sm8650: non-generic node name audio@7b87000
--

commit 275076b293d347d99d192466d2dbe808d618ac3f
Author: Neil Armstrong <neil.armstrong@linaro.org>

arm64: dts: qcom: sm8650: add the LPASS audio & clock controllers nodes

This commit adds the LPASS audio clock controller nodes and the main
LPASS audio controller node to sm8650.dtsi, marked as reserved because
they are normally handled by the ADSP.

> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/q=
com/sm8650.dtsi
> index b886d850dda07..316c942de7859 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
> @@ -4,6 +4,8 @@
>   */
> =20
>  #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
> +#include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
> +#include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
>  #include <dt-bindings/clock/qcom,rpmh.h>

[Severity: High]
Do dt-bindings/clock/qcom,lpasscorecc-sm8650.h and
dt-bindings/clock/qcom,lpassaudiocc-sm8650.h exist in the tree yet?

Neither header is present under include/dt-bindings/clock/, and the
LPASS clock and GDSC IDs referenced by the new nodes are undefined, so
make dtbs fails for all SM8650 board DTBs under CONFIG_ARCH_QCOM.  The
clock binding headers need to land before this dtsi change.

[ ... ]

> @@ -4820,6 +4822,24 @@ swr0: soundwire@6b10000 {
>  			status =3D "disabled";
>  		};
> =20
> +		lpass_audiocc: clock-controller@6bc0000 {
> +			reg =3D <0 0x06bc0000 0 0x38000>;
> +			compatible =3D "qcom,sm8650-lpassaudiocc";

[Severity: Medium]
Are qcom,sm8650-lpassaudiocc, qcom,sm8650-lpassaoncc,
qcom,sm8650-lpasscorecc, and qcom,sm8650-lpasshm documented in a DT
binding schema or matched by a clock driver yet?

None of these four compatibles appear under
Documentation/devicetree/bindings/clock/ or drivers/clk/qcom/, so
make dtbs_check fails on all four nodes and any board enabling them
cannot bind the clock and power-domain providers needed by lpass_cpu.

[ ... ]

> +		lpass_cpu: audio@7b87000 {

[Severity: Low]
Should this node be named audio-controller@7b87000 instead of
audio@7b87000 to follow the generic DT node naming convention?

> +			compatible =3D "qcom,sm8650-lpass-cpu";
> +
> +			reg =3D <0 0x07b87000 0 0x68000>,
> +			      <0 0x07d00000 0 0x2b000>,
> +			      <0 0x06c80000 0 0x10000>,
> +			      <0 0x06b40000 0 0x2b000>,
> +			      <0 0x06d00000 0 0x2b000>,
> +			      <0 0x06d40000 0 0x3000>,
> +			      <0 0x06b80000 0 0x2b000>,
> +			      <0 0x06a40000 0 0x2b000>;
> +			reg-names =3D "lpass-hdmiif",
> +				    "lpass-lpaif",
> +				    "lpass-rxtx-cdc-dma-lpm",
> +				    "lpass-rxtx-lpaif",
> +				    "lpass-va-lpaif",
> +				    "lpass-va-cdc-dma-lpm",
> +				    "lpass-wsa-lpaif",
> +				    "lpass-aud-lpaif";

[Severity: Medium]
Is 0x3000 large enough for lpass-va-cdc-dma-lpm when MI2S_QUINARY is
enabled?

In sound/soc/qcom/lpass-sm8650.c, sm8650_lpaif_mi2s_desc maps MI2S_QUINARY
to LPASS_VA_CDC_LPM.  lpass_platform_allocate_lpm() requires
LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2 (0x4000) bytes and returns -EINVAL
otherwise, failing probe on any SM8650 board that enables MI2S_QUINARY.

Since lpass_vamacro starts at 0x06d44000, either this region should be
0x4000 if hardware exposes 16 KiB or the driver allocation check needs
to be updated for 12 KiB.

[ ... ]

> +			iommus =3D <&apps_smmu 0x1100 0>,
> +				 <&apps_smmu 0x1101 0>,
> +				 <&apps_smmu 0x1102 0>,
> +				 <&apps_smmu 0x1105 0>;

[Severity: Medium]
Can lpass_cpu list four iommus entries under the current binding?

Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml caps iommus
at maxItems: 3, so make dtbs_check fails for all SM8650 DTBs.  Either
the binding needs to allow four entries for qcom,sm8650-lpass-cpu or
the extra entry should be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-topic-sm86=
50-deckard-audio-v1-0-4ea2d74eea09@linaro.org?part=3D1
