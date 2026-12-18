Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590179;
	b=s0RMEaXVz0jaC6Ci+w44F3eXmVLURBQvH5bkc9jHfWLerLAv+gIk1FIC/V79TidjJTSR
	 MVStWZjagnldiJxik8znTbV/LY2yBu87/N6njWvN6F9YFseNAefyWWcgRGxxHKmXPGa33
	 4ahl/nknF6u3elupicovroFLnI2/WfQ1PFv8gtqnRp43ORFfTrc4BcLGSLf+ObXz0zRDm
	 LbBUojsRyQgrIDfbfUl7W4otwvgPLsUjwg2duWYzfOJpRxvo1jj14+/1c/T4S/w6x4CHU
	 TufyWEAKpYZnvQJf51odc5x549xmJMdhN4jOc4G/Kyr2dkBjFOUllXkYXj/xPelmOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NoPa3OpLfOPpcqqyzlxuJwLWR7XmjpwIVrNrY72UQuI=;
	b=4T9mDi2mu1FG0JYlVrp0PrZ0ugK6Y4pm4PuHoSuuaYyLAgInA21pk6VmYNJoICETj8yh
	 iiX8ardbMwFyy3GQFZoL1O06ekhiP/HlnQHgBHcR9zyNtWStZqUL/ZmgrGvm79HOjao8H
	 CIO5JlKghA0v5EV48sfrSdkeHAK6vvQr3i4XbPhmRfWMbiHdA16Mt3pnb7DPQrQCFmbLX
	 mQhzB1KC9m8dqHfE+9l5m4endJFbfEoYFNK2GcZnSOH2ITSy9QbAui7nqNpJ1b+XWSv/I
	 mmRVlJ/CZV2LqqC/VqEjsKj/M4/hvWCdRQfn2zpX5b86iAzZHrNPN3fQHj+QBrVhoWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUq0pRXc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C7E606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUq0pRXc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C271F000D9;
	Fri, 18 Dec 2026 10:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590179;
	bh=NoPa3OpLfOPpcqqyzlxuJwLWR7XmjpwIVrNrY72UQuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OUq0pRXc+ZX3lK5tezY6RsAw/n/AnY6ZXY0wHSV2A4e+7vG37MBNBPFDVENnsc38t
	 rZwqFvE2+U/GzEY1xOfgg6tFUL6CRa5S0IT8KXE1eAvBqKJiaxk3L+8uK56lQ6t6/v
	 jkbswp5wjfkdkKHXsFEAJqMSnAElJbqziWqo4mYxE7aUxA+oE4wZNfJXA9B6S204lp
	 tKe9xXbnGVGk2ehz8uyBKnMm7Za/H3brwQCANfQLusMVcGGQsrCFnBYrmSVdB5Kv6y
	 2tKBT0Ls/ERzQLXqYYVIg+ENmYI0JMefhiPvhNr+V/yyPLoPn+WJtaX72oJ/mD7+gd
	 ypo64bYswV6iQ==
Message-ID: <sashiko-outbox-277334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] arm64: dts: qcom: sm8650: move Gunyah related nodes
 to sm8650-gunyah.dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-3-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
 <20261218-topic-sm8650-deckard-audio-v1-3-4ea2d74eea09@linaro.org>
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
Date: Fri, 18 Dec 2026 10:36:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: sm8650.dtsi uses LPASS macros from missing
  binding headers
- [Medium] arm64: dts: qcom: sm8650.dtsi leaves dangling video_mem
  phandle in iris
--

commit 2e6a13b7d0f33f64ff23d24e424f01b8de15e727
Author: Neil Armstrong <neil.armstrong@linaro.org>

arm64: dts: qcom: sm8650: move Gunyah related nodes to sm8650-gunyah.dtsi

This commit moves the Gunyah-specific reserved memory, remoteproc, SMP2P,
IPA, GPU zap shader, and q6prm LPASS clock definitions out of sm8650.dtsi
into sm8650-gunyah.dtsi, and switches the LPASS macros and lpass_tlmm in
sm8650.dtsi to direct hardware clocks and power domains.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi b/arch/arm64/boo=
t/dts/qcom/sm8650-gunyah.dtsi
> new file mode 100644
> index 0000000000000..d002b745da582
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi

[ ... ]

> +&iris {
> +	memory-region =3D <&video_mem>;
> +};

[Severity: Medium]
Should memory-region =3D <&video_mem> also be removed from the iris node in
sm8650.dtsi?

With video_mem moved to sm8650-gunyah.dtsi, the leftover reference in
sm8650.dtsi breaks dtc compilation for any non-Gunyah board that does not
define a video_mem label (sm8650-valve-deckard.dts only compiles because it
happens to define one), and makes this &iris override redundant.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/q=
com/sm8650.dtsi
> index ad4d2d3cf482d..4f89e77c70af1 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi

[ ... ]

>  		lpass_wsa2macro: codec@6aa0000 {
>  			compatible =3D "qcom,sm8650-lpass-wsa-macro", "qcom,sm8550-lpass-wsa-=
macro";
>  			reg =3D <0 0x06aa0000 0 0x1000>;
> -			clocks =3D <&q6prmcc LPASS_CLK_ID_WSA2_CORE_TX_MCLK LPASS_CLK_ATTRIBU=
TE_COUPLE_NO>,
> -				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> -				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +
> +			clocks =3D <&lpass_audiocc LPASS_AUDIO_CC_WSA2_MCLK_CLK>,
> +				 <&lpass_audiocc LPASS_AUDIO_CC_TX_MCLK_WSA2_CLK>,
>  				 <&lpass_vamacro>;
>  			clock-names =3D "mclk",
>  				      "macro",
> -				      "dcodec",
>  				      "fsgen";
> =20
> +			power-domains =3D <&lpass_hm LPASS_CORE_HM_GDSC>,
> +					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
> +			power-domain-names =3D "macro",
> +					     "dcodec";
>  			#clock-cells =3D <0>;
>  			clock-output-names =3D "wsa2-mclk";
>  			#sound-dai-cells =3D <1>;
> +			status =3D "disabled";
>  		};

[Severity: High]
Are the dt-bindings headers defining these LPASS clock and GDSC IDs missing
from the tree?

Neither include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h nor
include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h exists in the tree
(included by commit "arm64: dts: qcom: sm8650: add the LPASS audio & clock
controllers nodes").

As a result, building any sm8650-*.dtb fails on these LPASS macro and
lpass_tlmm references until the prerequisite binding header patches are
merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-topic-sm86=
50-deckard-audio-v1-0-4ea2d74eea09@linaro.org?part=3D3
