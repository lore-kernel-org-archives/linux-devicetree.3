Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670059;
	b=wg74r5JvR3cdliQmwkFfiaPZK5ZBJ08I8usFSqRvOXYiDjwGO9d2Xep/wqOAJu+tiWVa
	 saTJriH5lHONZDqXBLTWr22gir4cAIrzmCrJ40/T9oh1InVbh4bg6eUA03YfKHimtGNMC
	 ocA2mEuFWMg/ss857yCQzllUSpdRfOYpAPMvHejxsACpXPuRkn1euDjocVb3UG17qVxTK
	 oXYSUdCg+aqkczHWFBc9vUJS5XLj+rWRxVFub6roBpErkWvaJbT3ZGxwVI/HL/c+oIyKu
	 OfAFoTJewl5yqjzXIFYyIqMZ6I8s3nZ0dvOMBlCmhM0ZMW0JsSRGSVIf8V871C0FbDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KDb1VoyTqTsgxrdLdQOxmPiw9zsaxFXSIzTIDrUuIVo=;
	b=1EoK2qtMQ4oE8nwMA0u7XSKqySCM42QuDNqIB6VC0h7ooytWc8rc7Grn51snq3OIUcDd
	 /MHArcT0rUSQLeQNSDtwmAmnWKvfCbUoI6jh8OwSh7JCe7xnI58pSU0sz+/A3M71qC8mQ
	 YglH6n/9ktXENe002rVrvOMU98k8eyIpN/2KMoSPNs8V3iR/VUZ5cNNTivEUCJ14oThnM
	 pbiCQBDPuso02pu9yt33sZE3uF6kUmJ0/eSEiaM/V3NkfHvOGQBJZXdwCN2p8uoPS7zYB
	 Y98WFaOv3YAieEkANggk0RE3n+dkL6tkIQAHn5N0IQSe+/q2DMTi/KEb6VMKYQE+0FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ2Ul3EX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9946606A31F;
	Wed, 30 Dec 2026 22:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ2Ul3EX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FAE11F000DA;
	Wed, 30 Dec 2026 22:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670059;
	bh=KDb1VoyTqTsgxrdLdQOxmPiw9zsaxFXSIzTIDrUuIVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OQ2Ul3EX7wojcGcOpaFcs91IG/355T+kzMEgu9CogG1G5tP4DCKvorjClJ12mWOfo
	 T2exmFPSeUxPcl7v5u1Uvin3E/+90hmWQAZNw4SP5ZBDk01p7BftXt0UyernAf9kRx
	 bOrgDZFxL2Q4Wh0HwFYkpHQ+KARRkmEqTNwVnm/JxNGvPd05lv3RdYx4W6+C+JloIX
	 wBKNd8VvqI4rnhcb7xUPiuokWnfINU7ZpoeZiwbMZCVmhMNfO115a3JCXrXTQfS7Mj
	 bBjPeK4uR7XZTJPdjbQ8advYQF3koV2vv6JFUDGbuuYkZqbYOMgWFJzsmUOXV7rEa4
	 bq8PMM7Ty9t0w==
Message-ID: <sashiko-outbox-293367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: maili-mtp: enable audio
 playback and capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasad Kumpatla" <prasad.kumpatla@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230222450.4076164-5-prasad.kumpatla@oss.qualcomm.com>
References: <20261230222450.4076164-1-prasad.kumpatla@oss.qualcomm.com>
 <20261230222450.4076164-5-prasad.kumpatla@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 22:34:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: maili-mtp: wrong TDM slot mask on
  AIF_TDM_RX_1 cpu node
- [Low] arm64: dts: qcom: maili-mtp: commit message lists WSA shutdown
  under TLMM
--

commit ca1ae944f5871537723dff24c5cef73202180d0a
Author: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

arm64: dts: qcom: maili-mtp: enable audio playback and capture

This commit enables audio playback and capture on the Maili MTP board by
adding the sound card, WCD9395 codec, SoundWire links, WSA8855 speaker
amplifier, and associated pin states.

> Configure the VA macro DMIC supply and the required TLMM pin
> states (WCD reset, WSA IRQ, WSA shutdown).

[Severity: Low]
Is "WSA shutdown" accurate to list under TLMM pin states?  The diff adds
only WCD reset (wcd_default) and WSA IRQ (wsa885x_irq_gpio) under &tlmm,
while WSA shutdown (wsa885x_spkr_sd_n) is defined under the PMIC GPIO
controller &pmh0110_f_e0_gpios, as the following paragraph notes.

> diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts=
/qcom/maili-mtp.dts
> index a5d6f4107290b..23fd5d77a2a5c 100644
> --- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts

[ ... ]

> @@ -126,6 +156,94 @@ pmic_glink_dp_out: endpoint {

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
Should the cpu subnode use dai-tdm-slot-tx-mask instead of
dai-tdm-slot-rx-mask?

AIF_TDM_RX_1 has an odd DAI ID (181), and q6tdm_set_tdm_slot() selects
tx_mask for odd IDs via (dai->id & 0x1) ? tx_mask : rx_mask.  With only
dai-tdm-slot-rx-mask set, tx_mask remains 0 and cfg->slot_mask is stored
as 0.

As a result, audioreach_audio_if_set_media_format() ignores the DT slot
mask and falls back to the topology default, and
sc8280xp_be_hw_params_fixup() skips deriving channel constraints from DT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230222450.4076=
164-1-prasad.kumpatla@oss.qualcomm.com?part=3D4
