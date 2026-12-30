Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669998;
	b=OD2gOrC+XZuEaUviVHKRR4kwZAmS2ymzbsCqAJ3heap/W0YFV3ix8QoAGV6e0F/1lBMc
	 /VNxM5f7LUJlajvvQyeBy6V7VxI2GMziZMSfNFOpTelitXd6Nu8h1aZlFnRwbK4QkAU8I
	 JiBIJ60St2FxLNB+NJ9lm8cjwsjfT0mGcv/OPccB1na5FkpkPDsTzdM+LHV6XdBEAcO/+
	 UAmk2p6x7/t36+VwSF95tUjL35ygHilxztEDV/UYP/mgANBAl9dcTUAPtALVMzPHWA4nu
	 kvm7mdHKVMSIsjWJ7H/Ee5t8tBBTcHSAj4M8Qe0boQbRDcfu0ea1Lk2yi2YJSbROMaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NfB+IVDsWTHL8K2o0mvCcvS5Wij0HBmQO4hpDDmCl+k=;
	b=2gIg8g3gKNBNWwlPM7GGN/a5ICcHkNH1Vve2vURsAQwf8JkC1LqKYrAoqn/i7odF87O6
	 YVC06uvH61mtfeKVc1DRKhMwV07MXqqQ0lQHjVmxwiwfVcUAdIpFbBac34l8KoT/PFc08
	 FbMus+qdTPi4T6u3evUZEE3dqaGFCODj9CTwbxBzKL6mhVfFy3tfkKK0BMQSdMQRplFbn
	 UF0nzhLDpSmBZNG/iUcjWKwcDo1F3HOn2+yuUvLGYc01/gYCIG7pSx4wc2HpBw98qS8bz
	 85VKdDEsFT3UYglUB7OeAzwVMkKve6OUdGicnxVcPrW7gA561d6MrnQkum2KIbruTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJLVbSSu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81528606A31F;
	Wed, 30 Dec 2026 22:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJLVbSSu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3971F000DA;
	Wed, 30 Dec 2026 22:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798669998;
	bh=NfB+IVDsWTHL8K2o0mvCcvS5Wij0HBmQO4hpDDmCl+k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DJLVbSSu86iS6S5e6WVlmWSit3COTvvPDsogZd60JMT+RCMviyYXWeaRBLQ/aAo+o
	 loHOb26oWtFXDQc/c4ttvX0CcbJScdGu+GWnx2Q/0d/HO3esSiPb/n6rcJOVEFTBN5
	 KBhyI2Yhqs7UW5A65ndNy6WZayuYbNUcCPe+pQZvKj5+VDAJxxoAUNB2isfo4SH8no
	 H391RuRT2A5YvdVsxWIOfqup5FpaVUX+SFdoTY008OBB73/nJLP6y8E7IIBe3S+YGg
	 j2jAjUXKNrSo8KpRZ4JkhN1Wug+ZxbYulrA2kxKJX0fblcCW6uobN63nHdk4ZAlU4l
	 1z5SKq6MiDy5w==
Message-ID: <sashiko-outbox-293366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] arm64: dts: qcom: hawi-mtp: enable audio
 playback and capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasad Kumpatla" <prasad.kumpatla@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230222450.4076164-3-prasad.kumpatla@oss.qualcomm.com>
References: <20261230222450.4076164-1-prasad.kumpatla@oss.qualcomm.com>
 <20261230222450.4076164-3-prasad.kumpatla@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 22:33:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: hawi-mtp: wrong TDM slot mask on
  AIF_TDM_RX_1 cpu node
--

commit 8b9fdca7b334cfec0942a0c430febbb8597da440
Author: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

arm64: dts: qcom: hawi-mtp: enable audio playback and capture

This commit wires up audio playback and capture on the Hawi MTP board,
adding the sound card, WCD9395 codec, WSA8855 speaker amplifier,
SoundWire satellite nodes, and related pin states.

> diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/=
qcom/hawi-mtp.dts
> index c38e5fab7a2cb..8a029ed43d79d 100644
> --- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts

[ ... ]

> @@ -126,6 +156,94 @@ pmic_glink_dp_out: endpoint {
>  		};
>  	};
> =20
> +	hawi_sound: sound {
> +		compatible =3D "qcom,hawi-sndcard", "qcom,sm8450-sndcard";
> +		model =3D "HAWI-MTP";

[ ... ]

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
Should this cpu node use dai-tdm-slot-tx-mask instead of
dai-tdm-slot-rx-mask?

AIF_TDM_RX_1 is odd (181), so both q6tdm_set_tdm_slot() and
sc8280xp_be_hw_params_fixup() select tx_mask via (dai->id & 0x1).  With
tx_mask left as 0, backend channel-count fixup is skipped and
audioreach_audio_if_set_media_format() falls back to the topology mask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230222450.4076=
164-1-prasad.kumpatla@oss.qualcomm.com?part=3D2
