Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202911;
	b=WwEsb1PvbAz8HFIuuNV3uaApvE79cM3yBJIJdsZa/ofpWYpdv+6RJAn4pJ020oS0DCgP
	 gMC3/C0r25qTfs8ETdCwPtu5AL6R8tfHQKo1afEJCqos4+6XtgIWNgYNOxcxB4GN9nG4q
	 4WrG6TzOPhJfeHFOOg2bUruDe8h8x6aOz9ZPB71uQi0K+ujCfpRPOTiAewntjRGzjBX1i
	 Vqu9Bqt0NvVnVw5ne6l9Lhia+ezjY+xz1oRhKGuDjNVUPXC0ZhkXsE30mNUSBIDlUARJu
	 TNZhvQIBA9tbB6oe64EVVxPb1tPICsRmKggH2WSLeXc4309eJjYmN22RWrKJ614a5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dD1uNEImTWK9xPyctAdlRX/wQRKl+xCPTYQE/23ZbmI=;
	b=vAjiUeRxAkGLheI4yBzKuEQEMLQtedoi+3xy6hYYJ/7F6Uo726U9qFdXi2JCz6WLuAkt
	 8oAjCXm4sA7BvG/FZ/TPwXtHOUiBTuXimHBgPs9xeu8xzy6v9wN7dNCiUFl9nfWaWxc0N
	 dAalGayizB8o7YKmsPM27IyfDlcx3HNo8ozuMfpZ24BWdqtdRzCWmMoWj3H7o3BzVCkIk
	 cnYx2ipu1jBTp78A5fVJAYzXtzHtXJ/MX8NkW0MYzJerqZdJEDYDS6CDurPsR1rNMG+v0
	 59GIpyvxqFS9aE49eYZ5gQnDRv49kKA/UInlrfxLRLnVMGjx8by0QXWK+bhL5INRFKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLmd32CZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E85606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLmd32CZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 113FC1F000C1;
	Wed,  2 Dec 2026 09:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202911;
	bh=dD1uNEImTWK9xPyctAdlRX/wQRKl+xCPTYQE/23ZbmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fLmd32CZ6EOkj+a3f335epMJG29cJgVzYQ6d+ospAYqlN5qxAz+0CH4uMmY5lSIu8
	 SemRO3VPst/xFt94cOAnr2fuqVP2ra1bs6TvNGS0OpKeK2r6cnm1J1ELQgRE6o7k1E
	 OFo7PZsaHL+tkEVjqGM5ts9LBmZl2Y9qFHtrZ8UDuntNdRAcPBeYha5sU/JO/EHlaz
	 vx0WXTK/aAZLIuxs2sYJZ/jMXtnJ2uZ0fh1U0599umR5GwMlMLQsDWjJz7T7YwuDwl
	 r3eoAt277HzlxXt5ELuke38oYKZ0K/sqmcwYgAJrUuzHNf9mJML/41fLCZswDrz7Pi
	 b12GjGOUQIbxw==
Message-ID: <sashiko-outbox-245259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: sm8750: describe the second
 MDSS block reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202090933.3989092-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-4-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:15:10 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sm8750: unattached INT2 domain reset on
  mdss
--

commit e0caa1c51535fff8fee3740ec6b317a62be81c40
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

arm64: dts: qcom: sm8750: describe the second MDSS block reset

This commit adds DISP_CC_MDSS_CORE_INT2_BCR as a second reset entry on the
SM8750 mdss node.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/q=
com/sm8750.dtsi
> index cf947acc57602..0f3e649787315 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -3359,7 +3359,8 @@ mdss: display-subsystem@ae00000 {
>  				 <&gcc GCC_DISP_HF_AXI_CLK>,
>  				 <&dispcc DISP_CC_MDSS_MDP_CLK>;
> =20
> -			resets =3D <&dispcc DISP_CC_MDSS_CORE_BCR>;
> +			resets =3D <&dispcc DISP_CC_MDSS_CORE_BCR>,
> +				 <&dispcc DISP_CC_MDSS_CORE_INT2_BCR>;

[Severity: Medium]
Should the mdss node assert DISP_CC_MDSS_CORE_INT2_BCR when neither mdss
nor mdss_mdp attaches MDSS_INT2_GDSC or any of the secondary *1_clk
branches?

In drivers/clk/qcom/dispcc-sm8750.c, DISP_CC_MDSS_CORE_INT2_BCR at 0xa000
is the block reset for the secondary 0xa000..0xb000 MDSS_CORE_INT2 clock
and power domain (governed by MDSS_INT2_GDSC at 0xb000 and
disp_cc_mdss_mdp1_clk, disp_cc_mdss_mdp_lut1_clk, disp_cc_mdss_vsync1_clk,
and disp_cc_mdss_ahb1_clk), while mdss only attaches MDSS_GDSC and the
primary 0x8000..0x9000 clocks.  During mdss_probe() -> msm_mdss_init() ->
msm_mdss_reset(), this asserts and deasserts the reset of a separate,
unattached power and clock domain.

In addition, commit "dt-bindings: display: msm: mdss-common: describe
additional block resets" in this series documents the second reset entry in
Documentation/devicetree/bindings/display/msm/mdss-common.yaml as "MDSS
core INT2 interrupt controller reset", which contradicts the domain
description in this commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202090933.3989=
092-1-xiaqinghuan@mail.ustc.edu.cn?part=3D3
