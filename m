Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255767;
	b=Gka0E0Vr1klztr1B+zFPsljw3lSaERRMYsHqeev4eubakuRMgONmE+Sks7qpLJK1xmha
	 f358WT62m50n5FJ519IAvgjburujn/JTzLWSOJmOnDXgPL11ICuB+SjKsyd7hp+r1l85W
	 4iKpKstg5VieEen76uvYuTBdTlff74UQiiuV9rskCjebQG7xpbNjFCP03dwPA3GWgh9s3
	 rZGQBEd9k6I7G9uSJ+HFZkCwLGit2AQ4M544ZXjFvWcMlwvTvAPVUliiYRo0w3Pos7GSh
	 IohqOMGzcVSR5eRVC0y0QoUQA/XE15eTQovxNy08EeO6X4fOX1F354c90cjM0Gzk4FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a9CIuBu1vIrg43iwaH83or8A9YXdT1YlnY39R1qUGNI=;
	b=T5a/3/KwcAFouF8wVOvcZWSA7htQmS7/Z2OjfRQ3YU6DNjdUL34on+m1nq7ZGfMu523A
	 w4xUUrpvu+GCUL94Q5F6OFAN2Ahy6VnhzhvVnplBD+BWdFQk8bBdynd1PVduvdMHdAOYL
	 LB/DUy26w0TsCOiq7Ik8tzPvjsqKKzR9g+6dhbpnHSDBQo7v4446vcw1k5gG9LweuNSdO
	 1BmefzpvCkcMEQ3J+u3w5km5b/1d2MuFST1RGokrCp3iCPWY0+Flapdnty8xe/IoLwkXQ
	 +VsflYqenhIdlMzziSY6y5Bk1G0meTbFekGU65G7/mONthJbfP5RzeDYWRkeXZ/NEaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdaT5mgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096CA606A31A;
	Sat, 26 Dec 2026 03:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdaT5mgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46AA51F000D9;
	Sat, 26 Dec 2026 03:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798255766;
	bh=a9CIuBu1vIrg43iwaH83or8A9YXdT1YlnY39R1qUGNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IdaT5mgr7LMFeT+/pZmoUl8tKb4iBZOw6dZHqelMQhgUVKGBd/Z/Rfde63cLpf4QT
	 uZx9tM53KPVj85kh3cAf+xPAtGfbNtvvn/lnc9VTNq81lCpioQr52UY3iMhMUvDJTO
	 t13q98ftUYK4KLPrmpRWM99UOdiWEE2igh1rj3JaQeR36sZGsUQhzJoBiWOAVfkGh9
	 9tDenosbTpc307fAifqNa3O0k1LZtNbxoWa2cv7EVWZWzCLL81SHO686vlOO3p4NAw
	 Ih0gY2BdvAucvZ+f3G2dHVHgLPVTCmMQHGxVTUZnkBL/AZM4mdGUu/sAHl3q4n8tRq
	 E7mPqOwsmXYWg==
Message-ID: <sashiko-outbox-288626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/3] arm64: dts: qcom: sm8750: describe the second
 MDSS block reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226032022.2058653-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261226032022.2058653-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261226032022.2058653-4-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Sat, 26 Dec 2026 03:29:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: sm8750: untested two-reset MDSS fix after
  dropping RSCC
- [Low] arm64: dts: qcom: sm8750: missing Fixes trailer for MDSS
  cold-boot fix
--

commit f7d9a265d77ecec440bf1452d5bcd25cebf55687
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

> arm64: dts: qcom: sm8750: describe the second MDSS block reset
>
> The SM8750 display clock controller provides two block resets for the
> MDSS core area: DISP_CC_MDSS_CORE_BCR and DISP_CC_MDSS_CORE_INT2_BCR,
> at 0x8000 and 0xa000.  The second one belongs to a domain that dispcc
> describes with its own GDSC (mdss_int2_gdsc) and its own clock family
> (disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).  The RSCC is not
> part of the MDSS node reset list: it is not described as an MDSS child
> upstream, and dispcc keeps its AHB and VSYNC clocks enabled at boot
> through disp_cc_sm8750_critical_cbcrs.
>
> Bootloaders hand over with the display hardware still running, so the
> MDSS reset should return the whole group to a known state before any
> display hardware is programmed.  Describe both resets so that the
> array-API change in the previous patch asserts and releases the group
> together.  On this board, resetting only DISP_CC_MDSS_CORE_BCR leaves
> the display intermittently broken at cold boot (command DMA timeouts
> followed by a panel init failure, 5 of 9 cold PORs), while asserting
> the group gave 15 clean boots out of 15.  That measurement used the
> three-reset shape that also included RSCC; the two-reset shape is
> untested and the second reset was not isolated as a single variable.
> Resetting the group correlates with a working display at cold boot.
>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

[Severity: Low]
This fixes intermittent cold-boot display failures after bootloader
handover.  Should it include:

  Fixes: 818ae2b389bc ("arm64: dts: qcom: sm8750: Add display (MDSS) with D=
isplay CC")

> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/q=
com/sm8750.dtsi
> index 798936179cbf4..b68015814a7b7 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -3562,7 +3562,8 @@ mdss: display-subsystem@ae00000 {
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

The 15-of-15 clean-boot test also asserted DISP_CC_MDSS_RSCC_BCR, and
DISP_CC_MDSS_CORE_INT2_BCR was not isolated.  The mdss node only
attaches MDSS_GDSC and primary clocks, not mdss_int2_gdsc or INT2
clocks, while RSCC clocks stay enabled via disp_cc_sm8750_critical_cbcrs.

If RSCC rather than the unattached INT2 domain cleared the handover
state, cold-boot display bringup stays intermittently broken while
asserting a reset in an unattached domain and locking the
qcom,sm8750-mdss binding (minItems: 2) to an untested reset list.

Testing this two-reset subset on hardware would confirm which reset is
actually needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226032022.2058=
653-1-xiaqinghuan@mail.ustc.edu.cn?part=3D3
