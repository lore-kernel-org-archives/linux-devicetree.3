Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526079;
	b=uPeIyQRvNoENaKJD/1eA5tdH7cHVMImlb/LUZs0XJvpWCWuyGCv7GeR0BU5wHQ8Fe9eG
	 jKzTO3cIsT6rlZurlwkHQWaPXO7zbtKcHBWGVgmMnmQ5qLUjSvKI4+B28+szzEmFUhptc
	 DwgucIDghODOtSOp2ByJwRM9aM5kuDJD7gMl0Huh2uGP0eOWeDIu7o9vqvcoc4EBuNqD+
	 BXAGOqfPYPdo/qrkGyXIzxeMKqjI9BG2gmlSuU6i6ZaOy4mIWPjRngTzy2IdcpYLh0RV3
	 eKuPrcLRfnaPsphMeVZbJiF+3D1VZffNI4PgI+gK5EU05oGww81ymiMjUTK1gvfAYlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/NcbaBaQ/r83n2ngtB+LXL+luQhmy08mMGX7uXNgbzc=;
	b=0wXvQBPW94JKs34GAngINoqDNc+EM3ss61oxEJIyq+yDwQMsLojA8E5RRErt7SNCymua
	 Nb3V5kipPGCMNZWj/6eIDzlaLpUiOlN0xrnY2Ar4924Y0C3NSzYPfJRmjCBeQnmtE88Ek
	 zxqlCPE/jMIUCNV5YveWoJAlwhpPl+qbPgXTHP+UsyB9ZBN9OsdZ874QCFRN3YG4KIzzK
	 hYO1agdYqFcWBXq0NtBuJzgy4BY9gG8ICxw8mfRL2GGomE+c21zyOtGpafjYANmu9Fprj
	 mU40h909NXnl3vqFd+crwGEMelmQXIGopSmoVwiAvMTHtWY+OiPQcduGL8GXYhv5JLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HV0JvULY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6128B606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HV0JvULY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB10B1F000DB;
	Thu, 17 Dec 2026 16:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526078;
	bh=/NcbaBaQ/r83n2ngtB+LXL+luQhmy08mMGX7uXNgbzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HV0JvULYZZH09RzjCeOxUeqiBz+kPKGHJ2K9eS43AsoJ0XFElyewleEs9IWxLL54D
	 15shsqz93Li3RVdKT8MZrVHzXGjiuMXLq0lVddko4Lm8OTJbl3bL3l7SgN6I0vFP38
	 Q5AgKx5vfvdy1kJwrtj8l5BoNNvi6hT4r0UHf7H2OB13dhfOGJF+cZXUs4TAvMp4cs
	 +3HUB3KJ/X/4VhyGhMg92dRyNUI4yyZOEXQPsMBQ/3XO4u7C8/ijlxAkVwOMfmoTVb
	 llAiTNcRrtx12BJfo088yU46VhKdu2Zuh6z8Ssa0L4hHV/9ikeDiSIAcAm6mW+Cy3H
	 ApndXdcq/8vZA==
Message-ID: <sashiko-outbox-275691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/5] arm64: dts: qcom: shikra-cqm-evk: Enable sound
 card support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-shikra_audio_dts-v6-2-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
 <20261217-shikra_audio_dts-v6-2-d316a60a2e4e@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 16:47:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: qcom: qcom_snd_is_dsp_bypass_link() breaks shikra-cqm-evk
  SoundWire
- [Medium] arm64: dts: qcom: headset and VA DMIC capture links share
  vamacro DAI 0
--

commit a1e0c308c07c26dedcfc349576b9040b0be62b71
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: dts: qcom: shikra-cqm-evk: Enable sound card support

This commit enables the sound card on shikra-cqm-evk, including the PM4125
headset codec, WSA8855 external speaker, QAIF backend links, and the
required LPASS macro, SoundWire, regulator, and pinctrl nodes.

> diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boo=
t/dts/qcom/shikra-cqm-evk.dts
> index bde3b7d81acec..b76f4283e89bd 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> @@ -23,12 +23,125 @@ aliases {
[ ... ]
> +	sound: sound {
> +		compatible =3D "qcom,shikra-cqm-sndcard";
[ ... ]
> +		headset-capture-dai-link {
> +			link-name =3D "Headphones Capture";
> +
> +			codec {
> +				sound-dai =3D <&pmic4125_codec 1>,
> +					    <&swr1 0>,
> +					    <&vamacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&qaif_cpu VA_CODEC_DMA_TX_1>;
> +			};
> +		};
> +
> +		headset-playback-dai-link {
> +			link-name =3D "Headphones Playback";
> +
> +			codec {
> +				sound-dai =3D <&pmic4125_codec 0>,
> +					    <&swr0 0>,
> +					    <&rxmacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&qaif_cpu RX_CODEC_DMA_RX_1>;
> +			};
> +		};

[Severity: High]
Will headset playback and capture hit a NULL pointer dereference in
SoundWire hw_params?

Neither link defines a platform subnode, so qcom_snd_setup_dai_link()
leaves no_pcm and dynamic at 0.  qcom_snd_is_dsp_bypass_link() returns
!rtd->dai_link->no_pcm && !rtd->dai_link->dynamic, misclassifying these
QAIF links as lpass-cpu DSP-bypass links.

In qcom_snd_sdw_startup(), qcom_snd_is_sdw_dai() takes the DSP-bypass
branch, checks only LPASS_CDC_DMA_* IDs, and returns false for
VA_CODEC_DMA_TX_1 and RX_CODEC_DMA_RX_1.  That skips SoundWire stream
allocation and leaves the stream runtime pointer NULL.

When hw_params runs on either link, pm4125_sdw_hw_params() ->
sdw_stream_add_slave() -> sdw_master_rt_find() (and
qcom_swrm_hw_params() -> qcom_swrm_stream_alloc_ports()) dereferences
that NULL stream pointer.

During card init, sc8280xp_snd_init() -> qcom_snd_wcd_jack_setup() hits
the same qcom_snd_is_dsp_bypass_link() check and returns early without
calling snd_soc_component_set_jack(), leaving headset jack detection
unattached.

[ ... ]

> +		va-dmic-dai-link {
> +			link-name =3D "VA DMIC Capture";
> +
> +			codec {
> +				sound-dai =3D <&vamacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&qaif_cpu VA_CODEC_DMA_TX_0>;
> +			};
> +		};

[Severity: Medium]
Should headset-capture-dai-link use <&vamacro 1> instead of sharing
<&vamacro 0> with va-dmic-dai-link?

Both VA_CODEC_DMA_TX_1 and VA_CODEC_DMA_TX_0 bind to VA_MACRO_AIF1_CAP,
so they share VA_AIF1_CAP Mixer and va->active_ch_mask[0] in
sound/soc/codecs/lpass-va-macro.c.

va_macro_hw_params() and va_macro_digital_mute() iterate over
va->active_ch_mask[dai->id], so reconfiguring or muting either capture
stream clobbers the sample rate or mute state on decimators belonging
to the other.

Binding headset-capture-dai-link to <&vamacro 1> (VA_MACRO_AIF2_CAP)
gives each capture link its own VA macro AIF and mixer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-shikra_aud=
io_dts-v6-0-d316a60a2e4e@oss.qualcomm.com?part=3D2
