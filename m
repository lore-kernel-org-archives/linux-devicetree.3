Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287858;
	b=fwx29xx0xfw5ZpNjwItDDvwAif8g43R2NL/cFYvRVmnWdemvQbyKTcxhgwHwr8Eu3udG
	 XrnDfvXiqLgJGHRddZYMyPas9JkPkSEVvv4eHFQh+h1b2SughuZvGOu31iVlreMBLGKi6
	 +Oqj4sqigmLsKc64bZv3G7/0uQWhTFCg5C0fqgIuwVUmS6E5gMzIs9doKi7rzu5H3o5M5
	 OFGGL0aR0YMdwHL8XXPei6vqtM89Dk/pJdEZkleGmBx4Vksy1SUnM8cqHS0BLsLqj5pOr
	 9W4yI5AEHXixmnHRwqkejcdDRFXfrNMSL0ibkp7Gual1CCsy7wTY8ngTG9byU2Plwfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287858;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x+Irbk9r5v6zcG2X8BuXCgHnKDItuSVM9kSGkTgW1iM=;
	b=w4O93l6SLk3fIwtkb1ptu396OnDh47W6CalOvQkjoiheiBeq07ZaFHamjtWPZRsOXttM
	 IWSscXaPm1JTmvMvvxoT8/zndh6VqgIqVpBiNdi1kJT7Iqzg07scSygwjlJEOLI7gH7PR
	 0JYxcDgN+QIf7GXFOMcitdkQ0BVgrltjVMKTOEpbEhgcRRAgB8cy6KP1gQPh2xPDewF9v
	 scKlpOlM/2/801QtkiNZvhHoW0AlmXztfNcV9HXljnMp/9Aicr78XyWTn2D4v0yMXxGA5
	 Nq0hdyqvo4ExroaAQB4jGms/l06G2T0lU7VP2iKcPc16JN+pCFty9+EEWU0JwFVnXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ggwjPu/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B43606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 22:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggwjPu/p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2DF1F01564;
	Mon, 14 Dec 2026 22:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287857;
	bh=x+Irbk9r5v6zcG2X8BuXCgHnKDItuSVM9kSGkTgW1iM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ggwjPu/pN72Ufu4UCipzDHQNqzOaW8IUKUV5d21DDow4FTzmBsQkKoMNJqyiBzUAR
	 zypd+HFfZ2GVIqguxIDFoQWI5nbqr81mTtQiEv/v0sbiw7i/DDLaGq1xMuxt1gVt4L
	 8ymKlb3MYnQz4peItGtG99LtJ/x15o9BXYkvnUAq6AaKni9Qw6OoPGqkLGlj2vhdUJ
	 C1VRKxM2vYPZEHsJcEiawJhTPIGiQEY4bVOwpE03tzOKD8C9clROzbJdCZ4saq3uNh
	 3pRRZcXFQ8WaFaSJmr1H6zAWMMU5cmixz2MbD9kEuucMclI+mA0USAFp+eh+473ijD
	 YyGb4hMyBTclA==
Message-ID: <sashiko-outbox-269552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: maili-mtp: enable audio
 playback and capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasad Kumpatla" <prasad.kumpatla@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214222601.1920473-5-prasad.kumpatla@oss.qualcomm.com>
References: <20261214222601.1920473-1-prasad.kumpatla@oss.qualcomm.com>
 <20261214222601.1920473-5-prasad.kumpatla@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 22:37:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: maili-mtp commit message contradicts board
  and VDD_PX rail
- [Medium] arm64: dts: qcom: wsa-playback-dai-link cpu uses rx-mask for
  AIF_TDM_RX_1
- [Low] arm64: dts: qcom: q6apmbedai dai@40 unit-address mismatches
  AIF_TDM_RX_1
--

commit 46bea8e6fbc280d5d5336eb6a37c6bbcd2315db6
Author: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

> arm64: dts: qcom: maili-mtp: enable audio playback and capture
>
> Wire up the audio use cases on the Maili MTP board on top of the LPASS
> nodes added to the SoC dtsi, mirroring the Maili QRD board.
>
> Add the sound card with the TDM playback, WCD playback/capture and VA
> DMIC capture DAI links and the associated audio routing. Describe the
> WCD9395 codec, enable the RX and TX SoundWire controllers with their
> WCD RX/TX satellite ports, and add the WSA8855 speaker amplifier on
> i2c3. Configure the VA macro DMIC supply and the required TLMM pin
> states (WCD reset, WSA IRQ, WSA shutdown).
>
> The MTP and QRD boards share the same SoC and PMIC rails, so the same
> regulators (vreg_l2d_1p8, vreg_l4g_1p2, vreg_l15b_1p8, vreg_bob1,
> vreg_l1g_1p2, vreg_l10b_1p8) and the pmh0110_f_e0_gpios speaker
> shutdown GPIO from the shared pmh0110-kaanapali.dtsi apply unchanged.
>
> Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

[Severity: Medium]
Does this commit message match the patch and the Maili MTP hardware?

There is no Maili QRD devicetree in the tree, and the patch never uses
vreg_l1g_1p2 for audio; instead, wcd939x sets vdd-px-supply to
vreg_l3f_1p2 (1.2V-2.0V).  Which 1.2V rail physically supplies WCD9395
VDD_PX on Maili MTP?

The second paragraph also describes WSA shutdown as a TLMM pin state,
whereas wsa885x_spkr_sd_n is defined under pmh0110_f_e0_gpios.

> diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts=
/qcom/maili-mtp.dts
> index a5d6f4107290b..7c5bee318d5c8 100644
> --- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts

[ ... ]

> @@ -126,6 +156,94 @@ pmic_glink_dp_out: endpoint {
> +		wsa-playback-dai-link {
> +			link-name =3D "WSA Playback";
> +
> +			codec {
> +				sound-dai =3D <&wsa885x>;
> +				dai-tdm-slot-num =3D <2>;
> +				dai-tdm-slot-width =3D <32>;
> +				dai-tdm-slot-rx-mask =3D <1 1>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&q6apmbedai AIF_TDM_RX_1>;
> +				dai-tdm-slot-num =3D <2>;
> +				dai-tdm-slot-width =3D <32>;
> +				dai-tdm-slot-rx-mask =3D <1 1>;
> +			};

[Severity: Medium]
Should the cpu subnode use dai-tdm-slot-tx-mask instead of
dai-tdm-slot-rx-mask?

AIF_TDM_RX_1 is 181 (odd), and both q6tdm_set_tdm_slot() and
sc8280xp_be_hw_params_fixup() select the slot mask with:

sound/soc/qcom/qdsp6/q6apm-lpass-dais.c:q6tdm_set_tdm_slot() {
	...
	case AIF_TDM_RX_0 ... AIF_TDM_TX_12:
		slot_mask =3D (dai->id & 0x1) ? tx_mask : rx_mask;
	...
}

With dai-tdm-slot-tx-mask unset, tx_mask is 0 and the DT slot mask is
discarded.  q6tdm_set_tdm_slot() stores cfg->slot_mask =3D 0 (falling back
to topology module->slot_mask in audioreach_audio_if_set_media_format())
and sc8280xp_be_hw_params_fixup() skips deriving channels from DT.

[ ... ]

> @@ -953,6 +1113,15 @@ &pon_resin {
>  	status =3D "okay";
>  };
> =20
> +&q6apmbedai {
> +	dai@40 {
> +		reg =3D <AIF_TDM_RX_1>;
> +		clocks =3D <&q6prmcc LPASS_CLK_ID_QAIF_IF1_IBIT
> +			  LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
> +		clock-names =3D "bclk";
> +	};
> +};

[Severity: Low]
Should this node be named dai@b5 instead of dai@40?

AIF_TDM_RX_1 is defined as 181 (0xb5) in qcom,q6dsp-lpass-ports.h, so
dai@40 triggers a dtc W=3D1 and dtbs_check unit_address_vs_reg warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214222601.1920=
473-1-prasad.kumpatla@oss.qualcomm.com?part=3D4
