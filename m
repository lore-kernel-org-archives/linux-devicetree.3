Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929816;
	b=AJOZTCUvMJXe+S5cYEPRRlfgPOAcJtJ58Z6iRUsfwESBjmFRSlFh2jEvBV97tb3x4mb9
	 RYuRNrlcCnVItKa+hxGfJKafUT3QogJXFYw7CGLL8BNagzAB42QArQxtRJtluWHsT4Iwn
	 bnMa9uMoVvilNKjnlA8mqa7LJLCuYRxexDbmINZ8d6WN0fFhoPM2tQQfww9Dg35hk4XNU
	 xeSNkzxHYq2YsvukbL9d8esj9Gy7HwuUbPGg1Nump0qi4voI15ZtigPVjp9IAUikOxVmn
	 h7cQ9106rtKdkhAPyTylUrd4UTvoUsHfy/3sm9wVmld6xOAulZXMO42MGLT9ksC83rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8eJ43oMtYHdkMbqri1ewjjbMdGxDCdpDMom6PWa7F10=;
	b=WuCuNifhCKpBaWHE05U5l7oLXMv+jQRQR4iSCDqgpNAweNIuUrc1x6gszvBdp762zu/h
	 rR4xjrjwwZMN5HL+41DlduWEQCdQtMiFTDFvUZP5w2UiMc6fo1fBv29sln4oIj9M1AUt9
	 FDc0jplB7a2dvLjqGy0d21r/se1rsOnMalzlH89VER3sT50RxK5om9pDgQ2CPCeZATh+u
	 /5g6uL+U2/fHpzHLJcFOQ9kimt/acAVjbgBZIs/NR3yMRKGguGuD5V2WLvrCnUfZY5HKQ
	 g76d1lkRGfq7y/Q1jQeobvNf8Xa6b4jfWWLptbrlSOivezl0SWJG0xm3xwJb3CfpG7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5R1x5I9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD85606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5R1x5I9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5771F00936;
	Thu, 10 Dec 2026 19:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929815;
	bh=8eJ43oMtYHdkMbqri1ewjjbMdGxDCdpDMom6PWa7F10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h5R1x5I9mRfnAaLZ9UllTErGx1pmWFLr2XtEDDNacrCT3nVTlSI34RQF0BFEiDcJn
	 3Okx6rHESPSi5CxGyZP2VZOksjrnF8QpNyB2tQUbgwcwNQT2eCk/6/1cpZ50BIa/kh
	 6i4U13LDKf6mu2PpHfK+/CXhovmqAuVZXG+Al6oLsAKosoxPbOXGSS9e2wt8ib440q
	 fsUgyjVjGCbkufCPtdCIzqf0hd3FdH6J3PbCVnerhJvZ5gClo39o/djTD+5FqEfZmr
	 BIR9V9wuYVEDZrOKGLDS1mkuZsBRBtXmYKHy6KvaLvtbcaS4PIZWkgE3/JH7OnPPr8
	 fdSeA1tsizQFw==
Message-ID: <sashiko-outbox-261893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: eliza-mtp: Add sound (speakers,
 headset codec, dmics)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-eliza-mtp-audio-v1-2-6e7cea6ce035@oss.qualcomm.com>
References: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
 <20261211-eliza-mtp-audio-v1-2-6e7cea6ce035@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 19:10:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: eliza-mtp: missing qcom,sm8450-sndcard
  fallback compatible
- [Low] arm64: dts: qcom: eliza-mtp: redundant pinctrl properties in
  swr0 node
- [Low] arm64: dts: qcom: eliza-mtp: lpass_vamacro placed out of
  alphabetical order
--

commit 0bf5c4983604b8e03c7a30ec3836a72c0a6c4f2f
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: dts: qcom: eliza-mtp: Add sound (speakers, headset codec, dmics)

This commit adds audio support to the Eliza MTP devicetree, including the
WCD9395 codec, WSA8845 speakers on SoundWire, DMIC configuration on the VA
macro, and the sound card routing.

> diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts=
/qcom/eliza-mtp.dts
> index f5980516eae1e..1af68a2705399 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts

[ ... ]

> @@ -108,6 +136,90 @@ pmic_glink_sbu: endpoint {
>  		};
>  	};
> =20
> +	sound {
> +		compatible =3D "qcom,eliza-sndcard";

[Severity: Medium]
Should this include the "qcom,sm8450-sndcard" fallback compatible?

Documentation/devicetree/bindings/sound/qcom,sm8250.yaml requires
"qcom,eliza-sndcard" to be paired with "qcom,sm8450-sndcard" (as done in
eliza-evk.dtsi).  Omitting it causes dtbs_check to fail on eliza-mtp.dtb and
drops fallback matching on kernels that only recognize "qcom,sm8450-sndcard=
".

[ ... ]

> @@ -505,6 +617,14 @@ panel0_in: endpoint {
>  	};
>  };
> =20
> +&lpass_vamacro {
> +	pinctrl-0 =3D <&dmic01_default>, <&dmic23_default>;
> +	pinctrl-names =3D "default";
> +
> +	vdd-micb-supply =3D <&vreg_l11b>;
> +	qcom,dmic-sample-rate =3D <4800000>;
> +};
> +
>  &mdss_dsi0_out {

[Severity: Low]
Should &lpass_vamacro be placed between &i2c3 and &mdss?  Every other &label
override in eliza-mtp.dts is kept in alphabetical order, as recommended by
Documentation/devicetree/bindings/dts-coding-style.rst.

[ ... ]

> @@ -572,6 +692,99 @@ touchscreen@0 {
>  	};
>  };
> =20
> +&swr0 {
> +	pinctrl-0 =3D <&wsa_swr_active>;
> +	pinctrl-names =3D "default";
> +
> +	status =3D "okay";

[Severity: Low]
Are pinctrl-0 and pinctrl-names redundant here?  eliza.dtsi already sets
pinctrl-0 =3D <&wsa_swr_active> and pinctrl-names =3D "default" on swr0, and
&swr1 and &swr2 in this patch inherit their pinctrl from eliza.dtsi without
repeating them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-eliza-mtp-=
audio-v1-0-6e7cea6ce035@oss.qualcomm.com?part=3D2
