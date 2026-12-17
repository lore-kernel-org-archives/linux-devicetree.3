Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526351;
	b=lFoWRdAuwEYnjQWa+Blye6IfbFrHtBBNiO9PqTadYlbBE7EJQNRR/zJBWe3uHNOZmlpE
	 xvcngIlvkReGzckdQLaJoiGYUqNQZPTZ3lKV9seZ5qYwJfJ2NcfWdOdATkyMNa0oQ6TX8
	 tEBUUcWKjv9ECtOkuvpm/uj1BP7Wsf1TuCP7bNPk8RryC+8xAhPAhs9a6X9jyGIBn+JOk
	 3AzP+5dhCpB2ydQl36TxV0QNbDl/wmJFH/an1Fo95xvEOGollOCqgxxVx9H7ckkRdVfRA
	 lKzt8uJaQ7Xl4yZg2U8TtMT4Gmu084mKFDCNKsk36qzHXv+ku+4KhY8dBhgbsbiFPuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526351;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DASzMNy6sFm3kyWWGQhXcqpeGR/IP4UBDHuEzxDAKY4=;
	b=WO52OuabWsRIYigX130rPl/V1dtlGFyuqihJIHZmJUlrvYJ4dm8YOEQA8+enbDgtDuPR
	 cW7UYSNvnVhdF1Wwyg1v+xAi3Qyv2y5KCXaqOyASHg0K0WoYKxUX89mSx90Wmlk6VM0pu
	 FRgvBl1ausUe+u0lUsJ8RPSMw2/Oq6+EfbN0Vfc67d3m9fOKG5ITlcGCQQ1vqdKucF4YA
	 sdXlWSxRkkDN1XI/Zh4Gq1kx5b8+xUBcQo5+mhHbeW4+h/oXEUpQpfwV4gkfAc3SFif/1
	 ihv7NIaNs4iny3NerntPQMWCGz4jFSrpu9vyJQ8ueA8fPGqC3yhgbG+AYc7hyuIi/2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqVhUjY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C3E606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqVhUjY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D72E1F000D9;
	Thu, 17 Dec 2026 16:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526351;
	bh=DASzMNy6sFm3kyWWGQhXcqpeGR/IP4UBDHuEzxDAKY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BqVhUjY8mw2UHIvl1Xopr3d/MdtvziIcaYJ64z+yJ9LuittH74WIKJXhN46DyRMNE
	 iaP69VDyUOeS6kV4NaOL6i2xPk3NfT5i0Gy27497WsDS3eNtQF/QRKadLGfkyTrfNF
	 mCKOJxWxBYRW7yxd2kvcm5L7hIz7UGJMKHyuvA98KTEFMQ2nx4aVd3f5SNzszWPWLh
	 tcXhZCzeeh56wCSjIiRrSETwF9o2L619oYD3Um6tVMgS+GLTBg+QWq0P6c5EMVgZqz
	 OqUPe4BBYjn8Om7+jSi/w++56HgGhK/CEoFuthYIyBg+KRKvpzqSOXb92BvOfuYq52
	 mYfT57B21FY7w==
Message-ID: <sashiko-outbox-275702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/5] arm64: dts: qcom: shikra-cqs-evk: Enable sound
 card support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-shikra_audio_dts-v6-3-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
 <20261217-shikra_audio_dts-v6-3-d316a60a2e4e@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 16:52:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: shikra-cqs-evk: duplicate vamacro 0 on VA
  capture links
--

commit 3329f10517978b207c9c742d65b16dd0d05eff0a
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: dts: qcom: shikra-cqs-evk: Enable sound card support

This commit enables audio support on the shikra-cqs-evk board by adding the
sound card node, PM4125 headset codec, WSA8855 speaker amplifier, LPASS
macro and SoundWire nodes, and the required pinctrl and regulator entries.

> diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boo=
t/dts/qcom/shikra-cqs-evk.dts
> index 2ded25c4304e6..0d43901155ebd 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
> @@ -23,6 +23,139 @@ aliases {

[ ... ]

> +		headset-capture-dai-link {
> +			link-name =3D "Headphones capture";
> +
> +			codec {
> +				sound-dai =3D <&pmic4125_codec 1>,
> +					<&swr1 0>,
> +					<&vamacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&q6apmbedai VA_CODEC_DMA_TX_1>;
> +			};
> +
> +			platform {
> +				sound-dai =3D <&q6apm>;
> +			};
> +		};

[ ... ]

> +		va-dmic-dai-link {
> +			link-name =3D "VA DMIC Capture";
> +
> +			codec {
> +				sound-dai =3D <&vamacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&q6apmbedai VA_CODEC_DMA_TX_0>;
> +			};
> +
> +			platform {
> +				sound-dai =3D <&q6apm>;
> +			};
> +		};

[Severity: Medium]
Should headset-capture-dai-link bind to <&vamacro 1> (VA_MACRO_AIF2_CAP)
instead of <&vamacro 0>?

Both headset-capture-dai-link and va-dmic-dai-link currently reference
<&vamacro 0>, which wires both VA_CODEC_DMA_TX_1 and VA_CODEC_DMA_TX_0 to
the same VA_AIF1 Capture widget, VA_AIF1_CAP Mixer, and active_ch_mask[0]
in sound/soc/codecs/lpass-va-macro.c.

DMIC and headset AMIC decimators then cannot be routed independently.  When
both paths capture concurrently, va_macro_hw_params() overwrites sample-rate
registers across both links, and stopping one stream skips
va_macro_digital_mute() while clearing the shared widget's active state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-shikra_aud=
io_dts-v6-0-d316a60a2e4e@oss.qualcomm.com?part=3D3
