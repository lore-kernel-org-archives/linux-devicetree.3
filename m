Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600308;
	b=UvE9XAUHYKQqeyt9P/ajvrSz/hFIG7ihA85j/5/v/A9LEc+KCKgNN+7ur7X42pRFUpn+
	 ZcQ+m11PQuZa6PtsjSesnF9wQCWvcM7QxVQbZDdniRMkmL0Qm5q1W+VhJU6pFyIpBlRXt
	 zF2hD/gE52/EgZRqvwnvGU5xbODmp8UsS10Fjspm/Vx7RAouNmOEdqR81OroR3vNuY82r
	 D0VgvX9xUDnMWBooBovMLX6jXKEyZZYrNtHYn8671/IRDLSBuLglRsKQu7oYm/P9+pCBO
	 nrRp9Dmr7WNgFmWz/NsCDaZGzI4F+jKDtlUHMIKDuUaCLmRoNi9AKEnwVhO0gl2q3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xaX4xyZh5yKZtLWy4N+7SLZMrd1oh2/rWsuWeDVobZg=;
	b=F6DrWgN2cPTAk2a+zMb8brWcKP1fp044k3n8lGtlX64vnUOKDD6NJfZl/sdgELjtaODe
	 XQvKEYclUs9t0+BtpoDTmhAhrU/gZEEyMm0y12U7k9m4RFWjRWF4PjIs7WbsSOHfKhIOM
	 pZPlD5OBOAD9LPFRlRO41UoQVo9+pkl4w+BIWWIR49XUD1VBWGsWYI0nf2rOPqC1GQ+F7
	 23NNAS1mxhI5ZwrJDVlwwM/xektyaRCYVHApGKW/K3Li3/UHCDG5ceNzi/ecUbD2+A8nz
	 ei4fdlMfePmYQtEOABWTc6JkmmUkygKutRa5hXV9ERx79c9cpgsHCiMGxmtwwAKrSbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A48st+ww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E96F606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A48st+ww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 068391F000DB;
	Fri, 18 Dec 2026 13:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600308;
	bh=xaX4xyZh5yKZtLWy4N+7SLZMrd1oh2/rWsuWeDVobZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A48st+wwxoRuIhrVqnzSQuuP3vzj0XfQ+sUltCdL1TneifrEEXhw8phSskaOn6DzL
	 1WOiVrPEDqwBbLdJh+YwGXz5D8vfPdWOH1d0pGUgZOpORBNBcJiCV92Yjcur9jLZYj
	 als0GFmlToX0Hr4NNdxkZMZUka1jh0iF7/+l8+INCskSi9+uZjD05T6Kxqp59RsSl3
	 FLcMOWo7JT9c8JigKcd2k/KfNywJGqRjssuwIpN8ZYTz7pA+IA/Te+cpaQTWW+x8zu
	 VN6C/2PNuncJ9CX+hGNfj/Jl9JXV1d7gFOMfabtODSHUiYV3S7pbpQzTZo+UvJxMXT
	 sc7i33YBDu6Nw==
Message-ID: <sashiko-outbox-277769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: eliza-mtp: Add sound
 (speakers, headset codec, dmics)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-eliza-mtp-audio-v2-2-d2783c6eb803@oss.qualcomm.com>
References: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
 <20261218-eliza-mtp-audio-v2-2-d2783c6eb803@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 13:25:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: eliza-mtp: misordered lpass_vamacro and EOF
  blank line
--

commit 9f8210b503c55dca4d4bc8eced81f04adb5b1e68
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: dts: qcom: eliza-mtp: Add sound (speakers, headset codec, dmics)

This commit adds audio support for the Eliza MTP board, including the
WSA8845 speakers, WCD9395 codec, LPASS VA macro DMIC configuration, and
sound card routing.

> diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts=
/qcom/eliza-mtp.dts
> index f5980516eae1e..dd79f63c363e2 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts

[ ... ]

> @@ -671,3 +895,12 @@ &usb_hsphy {
> =20
>  	status =3D "okay";
>  };
> +
> +&lpass_vamacro {
> +	pinctrl-0 =3D <&dmic01_default>, <&dmic23_default>;
> +	pinctrl-names =3D "default";
> +
> +	vdd-micb-supply =3D <&vreg_l11b>;
> +	qcom,dmic-sample-rate =3D <4800000>;
> +};
> +

[Severity: Low]
Should &lpass_vamacro be placed alphabetically between &i2c3 and &mdss to
match the rest of the label overrides in this file and the ordering in
Documentation/devicetree/bindings/dts-coding-style.rst?

This hunk also adds a trailing blank line at the end of the file, which
triggers git diff --check warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-eliza-mtp-=
audio-v2-0-d2783c6eb803@oss.qualcomm.com?part=3D2
