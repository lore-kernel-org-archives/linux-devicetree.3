Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590343;
	b=g/VgbGtgzbKceaX8pdDkg/CkD62GdBG5OYU4mUT9tu4QUOELGPwkPTA6zlMurEZAP2u3
	 8w8PmOWOJVINIfLk/zDv+x0hCvsH/otPtm0Nq1mbCbOMjwnuQ/bFyoLJMgOyCaeAjIOhg
	 Axbsfe4DNW6q6ULeOcx00uAD/xu+MKieTPLD6iwVENzxVu2qarkx+ilwj/RUmkyUu8f3i
	 3l+tzJ+wgk+8rNY3SVWIA/DQOAP9BTGPGIKlIpW37pZebdnnblaGK9IGqma1+8j4Kawxl
	 PJvzGVJfJPnEFhmL3EWNNVAwaocuP2RXO1VCeB1oBIQjxE0rCPW8NEJwA15o/VrLICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x+alUlGFhzyjtLM9Cml/VkBYLxhsktgPx3WHaktNbJ0=;
	b=f7BzMzv+d2s+ojuMpe88OaZ8zLZBfbG2VBKvBzAPQJ70wi1AnT2namPESxTze3gxKAh8
	 qm2MVyvTkzRjPV2Qeh2FsQC1M6uft3x2eV9F58xyqNrUyAG8KRRe3DMtrgc7YKunSq8HW
	 JVKwP0IGmvEs89focDZ0RWGHTQPGlPPgo7G+tSFd9zFZAKDitW52e+xdnYNiIFTKnZD0W
	 AcIWWfLfTANpeSmaxCc3MV56+HYs/PUOWOBEArf1JucKKOq6eaICjhrTijKD2uldWeNy3
	 JxIocTWig0TV9rpXKSAecXYkcyMITUKxgNHnKvUpCND4Hb2NhH526JU8x9LvwAmONiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BagvFn5q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1623B606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BagvFn5q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF331F000D9;
	Fri, 18 Dec 2026 10:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590342;
	bh=x+alUlGFhzyjtLM9Cml/VkBYLxhsktgPx3WHaktNbJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BagvFn5qlM+PK1Kq+SeNMIYDMm8oVolgo3hVCeXMFTu9a2q3igDCg3azqE87bElRG
	 evwVHrCrcSeBZlSqQDOSzdKe6bsm5fD2suwyue2eIMjyZSGBJEMSmloUr1lILHAJgM
	 o5JUFG3TP1yCf2RIrzAWWd0Ib5TGIesbg5DKKjpmhxDynlll++a/FdbgNlaCzxKvh3
	 zDJDc3htrtMtiVp7pdElGopIHKrE8tbLVSQb41CYhneKUi+tGZmwpm2/xP8FERk0n3
	 Jx53dh+uJcDXB79CsdFdfh4NBaGP6VXpkq28m8PL52PdvUwfxc/y9J0ZUQs5pikftl
	 W96uu74S5j4mw==
Message-ID: <sashiko-outbox-277345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] arm64: dts: qcom: sm8650-valve-deckard: enable
 audio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-4-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
 <20261218-topic-sm8650-deckard-audio-v1-4-4ea2d74eea09@linaro.org>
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
Date: Fri, 18 Dec 2026 10:39:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: missing SM8650 LPASS clock headers and clk
  drivers
- [High] ASoC: qcom: dead branch in sc8280xp_add_be_ops() breaks Deckard
  audio links
- [Low] arm64: dts: qcom: lpass_cpu iommus exceeds qcom,lpass-cpu.yaml
  maxItems
- [Low] arm64: dts: qcom: commit message claims nonexistent
  sm8650-lpass-cpu.dtsi
--

commit 017e3cd6bf4b453e8b44aa2193273f93dba554cd
Author: Neil Armstrong <neil.armstrong@linaro.org>

arm64: dts: qcom: sm8650-valve-deckard: enable audio

This commit adds the SM8650 sound card node with speaker and VA DMIC links
and enables the LPASS audio and clock controller nodes on Valve Deckard.

> Include sm8650-lpass-cpu.dtsi and add the SM8650 sound card with the
> speakers amplifiers on Senary MI2S and the DMICs on the VA macro.

[Severity: Low]
Does the commit message need updating?  No sm8650-lpass-cpu.dtsi exists in
the tree, and this patch includes dt-bindings/sound/qcom,lpass.h and enables
the LPASS nodes from sm8650.dtsi instead.

> diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm=
64/boot/dts/qcom/sm8650-valve-deckard.dts
> index af434a9d0c645..d6cc2c73ca25a 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts

[ ... ]

> @@ -221,6 +222,38 @@ framebuffer_mem: framebuffer-region@af400000 {
>  		};
>  	};
> =20
> +	sound: sound {
> +		compatible =3D "qcom,sm8650-sndcard", "qcom,sm8450-sndcard";
> +		model =3D "VALVE-DECKARD";
> +
> +		audio-routing =3D "VA DMIC0", "vdd-micb",
> +				"VA DMIC1", "vdd-micb";
> +
> +		speaker-dai-link {
> +			link-name =3D "SPKR Playback";
> +
> +			cpu {
> +				sound-dai =3D <&lpass_cpu MI2S_SENARY>;
> +			};
> +
> +			codec {
> +				sound-dai =3D <&left_spkr_i2s>, <&right_spkr_i2s>;
> +			};
> +		};
> +
> +		va-dai-link {
> +			link-name =3D "VA Capture";
> +
> +			cpu {
> +				sound-dai =3D <&lpass_cpu LPASS_CDC_DMA_VA_TX0>;
> +			};
> +
> +			codec {
> +				sound-dai =3D <&lpass_vamacro 0>;
> +			};
> +		};
> +	};

[Severity: High]
Can speaker-dai-link and va-dai-link ever reach sc8280xp_lpass_ops on
qcom,sm8650-sndcard?

Both links have a codec subnode and no platform subnode, so
qcom_snd_setup_dai_link() leaves link->no_pcm =3D=3D 0 and link->dynamic =
=3D=3D 0.
In sound/soc/qcom/sc8280xp.c, the first branch catches !link->dynamic and
makes the LPASS DSP-bypass branch unreachable:

sound/soc/qcom/sc8280xp.c:sc8280xp_add_be_ops() {
	...
		if (link->no_pcm =3D=3D 1 || !link->dynamic) {
			link->init =3D sc8280xp_snd_init;
			link->exit =3D sc8280xp_snd_exit;
			link->be_hw_params_fixup =3D sc8280xp_be_hw_params_fixup;
			link->ops =3D &sc8280xp_be_ops;
		} else if (!link->dynamic) {
			/* DSP Bypass link, neither a DPCM frontend nor a backend */
			link->init =3D sc8280xp_lpass_snd_init;
			link->ops =3D &sc8280xp_lpass_ops;
		}
	...
}

As a result, both links bind sc8280xp_be_ops and run
sc8280xp_snd_hw_params().  Because MI2S_SENARY (34) and
LPASS_CDC_DMA_VA_TX0 (25) collide with Q6DSP TDM port IDs,
sc8280xp_snd_hw_params() dispatches to sc8280xp_tdm_hw_params(), which
returns 0 early when no TDM slots are present in DT.  Neither
snd_soc_dai_set_fmt() on the max98390 speaker codecs nor
snd_soc_dai_set_sysclk() on lpass_cpu is ever called, breaking playback and
capture.

[ ... ]

> @@ -988,6 +1021,54 @@ eeprom@50 {
>  	};
>  };
> =20
> +&lpass_aon {
> +	status =3D "okay";
> +};
> +
> +&lpass_audiocc {
> +	status =3D "okay";
> +};
> +
> +&lpass_core {
> +	status =3D "okay";
> +};

[Severity: High]
Does enabling these LPASS clock controllers break DTB compilation and fail
to probe at runtime?

Commit "arm64: dts: qcom: sm8650: add the LPASS audio & clock controllers
nodes" added includes of dt-bindings/clock/qcom,lpasscorecc-sm8650.h and
dt-bindings/clock/qcom,lpassaudiocc-sm8650.h to sm8650.dtsi, but neither
header exists in include/dt-bindings/clock/.  In addition, none of
qcom,sm8650-lpassaoncc, qcom,sm8650-lpassaudiocc, qcom,sm8650-lpasscorecc,
or qcom,sm8650-lpasshm have drivers in drivers/clk/qcom/, so lpass_tlmm,
lpass_vamacro, and lpass_cpu will defer probe indefinitely at boot.

> +&lpass_cpu {
> +	status =3D "okay";

[Severity: Low]
Does enabling lpass_cpu fail dtbs_check against
Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml?

Commit "arm64: dts: qcom: sm8650: add the LPASS audio & clock controllers
nodes" defines four iommus entries on lpass_cpu in sm8650.dtsi, while the
binding enforces maxItems: 3 without an override for qcom,sm8650-lpass-cpu.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-topic-sm86=
50-deckard-audio-v1-0-4ea2d74eea09@linaro.org?part=3D4
