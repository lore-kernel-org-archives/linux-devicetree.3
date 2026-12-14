Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287745;
	b=42r4rs6uUVfPNH1cC98y9JoI6RKCgxcSgPwpN4816Pal5ADgJVFz3IpR5tpkWpJnkVoA
	 iOAzV08yFqcTgoKxq99AUgQkGrZ78QQJbzVeelJUJSxjUo2hIrCKMXlgDbuyRMHDrmyYW
	 gmWHVuih7MmdaVmQCoKUjb9wdMKlNmTT01EBvwAw7O8iYghAdLBtmTa5wDjS8tnCiJBMP
	 7PaDBUjI+Pn9pUHNAT/uWh4VbfXpxMh2ho+3yAvNGT/3G4GwRykiy+EYxqh75Vm4thbmH
	 HQTyOawH+ziTQdtXUwOCIzTubAktkmfQEgC7pw/a89xGOAhEwkOUs9kDe5WRweRnjRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QnwB6+TcTeeiJWP7HRwd+uGEi+Ib1Rwf7r8vz/c3lwY=;
	b=cffYWYZHVM+REa2U9NuLQds6aQtsm/F1A2lNtOy2vdjWgpAKV4TYAnVbUkMGxBv0up2D
	 T54J0pTTLkc2LIlMt/9uAd7ZubMQoVMNjsdOVseMyyEH63ujUlqAoib0Xo8aCwXxVviUn
	 7YtAJJD4LuODu28i1winvEtqwXOI3jw8D/OY5fnbIpUQuVDLgCs16eZ0tIEO799Q5gPdU
	 nxSIwmcMATXRIQ2PDT62AO9OXYWCzhOJ2UPhsBZOa3J1tNsG2uzOIU+qgbSBYLYfwrbJs
	 t72qntIhj9qeCnHRZhnm+bnSZprdWrjnNJz12m8s9+7dVzUMYPEavYO7atQozaLszqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7qMrqBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDDF606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 22:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7qMrqBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3221F00936;
	Mon, 14 Dec 2026 22:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287745;
	bh=QnwB6+TcTeeiJWP7HRwd+uGEi+Ib1Rwf7r8vz/c3lwY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U7qMrqBUHZaZycjE/CUiVY+QYQurpak7IP4w1GBHZXglNtqM1Qb9APoEnI6KlfXM6
	 V1UaILQEu6ZaPh5liBf2BYzQ8b0OgKgj8vXCiKhdPwFbKCmMmvnkGQkjc0telvuRq3
	 7jWohuSsvpZWKe8hgq4qhn6e6Kin1EUw/lprwDevu3DQjMev5eY4jHEuI9X+ZpdjZF
	 wmv0Zvti9eD6Ig23xpxikmgnOtCX4xn3MciDpGP5Sq4+T+ZFcvrAOexRvgbXgRNmwc
	 V5oNeFJutceud5hb6md6iDRe3BmS8AsE2H4OP7kIqbY2r4HgZlX5OeAlQW+FuqhLqt
	 lXxiwFfhGchJw==
Message-ID: <sashiko-outbox-269550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] arm64: dts: qcom: hawi-mtp: enable audio
 playback and capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasad Kumpatla" <prasad.kumpatla@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214222601.1920473-3-prasad.kumpatla@oss.qualcomm.com>
References: <20261214222601.1920473-1-prasad.kumpatla@oss.qualcomm.com>
 <20261214222601.1920473-3-prasad.kumpatla@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 22:35:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: hawi-mtp: wrong TDM slot mask on
  AIF_TDM_RX_1 cpu node
- [Low] arm64: dts: qcom: hawi-mtp: dai@40 unit-address mismatches
  AIF_TDM_RX_1
--

commit 45cc5e296f0cc5a40d49e2cc021116b31b660a2b
Author: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

arm64: dts: qcom: hawi-mtp: enable audio playback and capture

This commit enables audio playback and capture on the Hawi MTP board by
adding the sound card, WCD9395 codec, WSA8855 speaker amplifier, SoundWire
devices, and related pin and DAI configuration.

> diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/=
qcom/hawi-mtp.dts
> index c38e5fab7a2cb..de2604d25c1a8 100644
> --- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts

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
Should the cpu node set dai-tdm-slot-tx-mask instead of
dai-tdm-slot-rx-mask?

AIF_TDM_RX_1 is 181 (0xb5), so q6tdm_set_tdm_slot() and
sc8280xp_be_hw_params_fixup() select tx_mask via (dai->id & 0x1).  Leaving
dai-tdm-slot-tx-mask unset leaves cfg->slot_mask as 0, so the DT slot mask
is ignored and the channel count fixup is skipped.

[ ... ]

> @@ -885,6 +1045,15 @@ &pon_resin {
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
Does dai@40 mismatch reg =3D <AIF_TDM_RX_1>?  AIF_TDM_RX_1 is 181 (0xb5), so
this triggers dtc unit_address_vs_reg and dtbs_check warnings; the node
should be dai@b5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214222601.1920=
473-1-prasad.kumpatla@oss.qualcomm.com?part=3D2
