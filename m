Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568964;
	b=pdxdFmuK6FAXa1Dnra9uY3kaug0z5gADxNC+wGuSCNSJdTU0AsFzDuSBRy2leGUzeBZs
	 pPhXJjabROr93pGP61uN8d9VvqOEp6n/BEU1qw7J+EdLJaRHVcjcBX4UYvjKx+efkT9XA
	 SsgpzvAoUI4cDuksj2d1wY7sY9+meRsiSwrXx+Rah+xvDTR2nLaQtjsMcHu+vGPIV/agi
	 vSvqAfUtnXYUKo8p8Q6AEffwoVQBeVMh66PvyuphZLNuYBdn3wTLtS1mWP0m053D0SScM
	 nG+Y3rUbYxhwFNNY1r19hNcAAfhLrOHsdU3EUoAfuXmP4cHpXEjhWG32+bYBvSCjm8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3jhqsIKXeLAvE8Oi8N+TWw/59+uG6acfa01tlpf2q90=;
	b=YXAKNOywP4lVk02M5z6Oo6ZfL+2nHfcXt7ovOxlZEueEX9YdJTDZQoLUCtureIW5lyU2
	 A1Zmx8XZ9ua2fJUOrSgrJLfbOE2M1T8y+CauVtSwga/NYjX3nm745fOQGssOOud3Kaf12
	 IAChmfV+Lbn8MHnyQpi1FFp6RmGfTb9Vdkd37Ye9DVeOEmx/aUDpzL2anrmyZViEOlbqQ
	 oVFHBeNrVUzZ9l64HiSpaD4Xw3WHR2N63vgAHfqVyyud0x14suYIyRV8bWopenrEb/Jre
	 gv8qDBF+z44d9jIK+Wz2uxRuwv7IUYts/toVx56Af3cu0i44Zf5EOUCRZL1fxuA9ONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBiRYwIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968ED606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBiRYwIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5F41F000DD;
	Fri, 18 Dec 2026 04:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568964;
	bh=3jhqsIKXeLAvE8Oi8N+TWw/59+uG6acfa01tlpf2q90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lBiRYwIelPcXwP+hChpUJyg6TUNyoorqNOVGgWwXZArykGhGnh8XEfvbXvtHBxnj6
	 lt5ml57zZ4mASKuFYbJ6aW9d/kf+FZiYtj+GLpR+kGc5ibhPI1Riv/4tJJ1Ykd9eRK
	 SFC5GMBF0DYmiWS5LLNJK27TKlfkinAKVJr9z37Oe6TYZgFV8axcbd3a7oRF6Vtln0
	 KvAWDdpFUajHpubrr2+pRUqLlXA64hxKaHPm44C2JKTwTmXFGf+rP2ZSU2wPsU3wPP
	 /OAG6lQs/QxONaEAFNoY+foBCXoDQ21AwC6b/Jj1XHpAgI6t+9I+9Jl/aCnGk/ZeId
	 1Uq5dSh4DWL2w==
Message-ID: <sashiko-outbox-276709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/3] arm64: dts: qcom: sm8750: describe the second
 MDSS block reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218043240.1908744-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261218043240.1908744-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261218043240.1908744-4-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 18 Dec 2026 04:42:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sm8750: two-reset MDSS fix untested after
  dropping RSCC
--

commit ecad759e32b6b855fb68cc5765e65a61249804bf
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

arm64: dts: qcom: sm8750: describe the second MDSS block reset

This commit adds DISP_CC_MDSS_CORE_INT2_BCR to the resets property of the
MDSS display-subsystem node in sm8750.dtsi.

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
> =20
>  			interconnects =3D <&mmss_noc MASTER_MDP QCOM_ICC_TAG_ALWAYS
>  					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,

[Severity: Medium]
Has this two-reset configuration been verified to fix the cold-boot
display failures without DISP_CC_MDSS_RSCC_BCR?

The 15/15 clean-boot test also asserted DISP_CC_MDSS_RSCC_BCR.  The mdss
node only uses MDSS_GDSC and primary domain clocks, not MDSS_INT2_GDSC or
INT2 clocks, while disp_cc_sm8750_critical_cbcrs in dispcc-sm8750.c keeps
the RSCC AHB and VSYNC clocks enabled at boot.

If RSCC rather than INT2 was what prevented the cold-boot command DMA
timeouts and panel init failures, this leaves display bringup
intermittently broken while committing the qcom,sm8750-mdss binding
(minItems: 2) to an unverified reset list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218043240.1908=
744-1-xiaqinghuan@mail.ustc.edu.cn?part=3D3
