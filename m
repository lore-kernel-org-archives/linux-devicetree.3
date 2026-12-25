Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183638;
	b=Jompts2thak2xBCJq/Yr31WJbCurNOI8KgmrHUiloFW+6RgiYOqh7fHRADUboATGsmCT
	 HaKoifrbLVVOwCzgOaqbovIYALopQS21EF/6Oy1wsQ83g3J39mhbyS33XwOi6Hqk5WjPB
	 QUnpH4xuAM1QnOuMNfegdq84kjlBbnqV38ExcyPdMyG3GTm4PKp/D2AETTzoYLoQdZS5i
	 bmE3EDqRakI2AsgF25tbU18kLYNixvuIL81KYBsRaL64IWKiolR3qSg9ftY/aJgwXoTJ7
	 Rgsuh6P83uNItXP0PRbiZ7/oCPwV84c7Nmxj0HeXmLi6phEX7T9mCwLb92Qfv1PRwfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zy5YGjaXm1fhVkUdcVIQBNVJi5DSOUOxa/mxTTWdC/U=;
	b=jEkPCu/NVrQQ6LkxhfJrlDtWFnXlyStvV/Lk2jfReops7790fiFPK6lvBDyLNBeyt+Nn
	 Fzn595POKjCTHFcNw78PA9aL/Cwz9X5In2dxkzSWDwQ0tVfsLIon089WL7YuwwE+TojdF
	 W6BO7qNWGrOyXiWGnzCNv1n7k/ADQtNCzG+A2z07TRj7lHEflD3ZznysNfjLlsE38bfTi
	 Y+ZCT1sVgZ5ZJ5w8yy7Y4L2dDOd7SMax/hNiRiw5sagGi31+2SrhSSmPbuLye+Z0isbRP
	 BuSO+cd/Y4PMlVVLYe26+qn0eeFfA8bGXIHv9lpxccOgf7IIKlG3oLu+yI57HRaMLoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXrdSneZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB04C606A31A;
	Fri, 25 Dec 2026 07:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXrdSneZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57D151F000D9;
	Fri, 25 Dec 2026 07:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183637;
	bh=zy5YGjaXm1fhVkUdcVIQBNVJi5DSOUOxa/mxTTWdC/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YXrdSneZp9VqkjMwoa8VjZXatH6phVC0n6UYZwm4+p1xsfNxmeq5x4YfX6SHUsFYw
	 /mtxM7zhCFZEPNrLyVZUwJ2Zmn2AJaIRW9nJgOBrQ+MxQfzm0ySwU4juMfSVFbkSbD
	 kwYGi3pYbiPDj2c3MWCqdp4XnsZ0pcMwGEYHLaeEUe1lK/7RORb68wGjJo5j9rJyj+
	 G45jDfuBaD4eHiMcQ2f6ozfxW79j3OgdXSzTqI5VX+pJhgWoFPmz9OdbEcdcLbgrof
	 azld1marF28c6RFUPgUy0BFMWEYCnvqJmjPOkrksJwR4wGHCVrRL7iEo/9TQrGGkNB
	 Ee5EiCkxa3rgw==
Message-ID: <sashiko-outbox-287977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 3/3] arm64: dts: qcom: nord-rrd: Enable eDP0/1
 display output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225070901.1302584-4-shengchao.guo@oss.qualcomm.com>
References: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
 <20261225070901.1302584-4-shengchao.guo@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 07:27:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: nord: missing mdss0_dp1 pixel2/3 assigned
  clock parents
- [Low] arm64: dts: qcom: nord: truncated MMIO reg sizes on
  mdss0_dp1_phy
--

commit b2384f4728fb710d417e6bae4b274150860066fb
Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

arm64: dts: qcom: nord-rrd: Enable eDP0/1 display output

This commit enables MDSS0, DP0/1 controllers, and eDP0/1 PHYs on the Nord
RRD board, and adds the eDP0/1 connector nodes with 4 data lanes and
supported link frequencies.

> diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/=
qcom/nord-rrd.dts
> index 8606e8d17647c..b532e0e6ff141 100644
> --- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
> +++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts

[ ... ]

> @@ -633,6 +657,44 @@ rtc@32 {
>  	};
>  };

[ ... ]

> +&mdss0_dp1 {
> +	status =3D "okay";
> +};

[Severity: Medium]
Will DisplayPort MST streams 2 and 3 fail to generate valid pixel clocks
on eDP1?

In arch/arm64/boot/dts/qcom/nord-embedded.dtsi (commit "arm64: dts: qcom:
nord: Add display subsystem nodes"), mdss0_dp1 declares all four pixel
clocks, but assigned-clocks omits MDSS_DISP_CC_MDSS_DPTX1_PIXEL2_CLK_SRC
and MDSS_DISP_CC_MDSS_DPTX1_PIXEL3_CLK_SRC (as does mdss1_dp1).

msm_dp_ctrl_clk_init() acquires all four pixel clocks, and
msm_dp_ctrl_on_pixel_clk() calls clk_set_rate() without reparenting while
clk_dp_ops keeps the reset parent.  With 3 or 4 MST streams on eDP1,
stream_2_pixel and stream_3_pixel stay on bi_tcxo instead of mdss0_dp1_phy.

[ ... ]

> +&mdss0_dp1_phy {
> +	vdda-phy-supply =3D <&vreg_l2h_1p2>;
> +	vdda-pll-supply =3D <&vreg_l1h_0p9>;
> +
> +	status =3D "okay";
> +};

[Severity: Low]
Are the reg sizes for mdss0_dp1_phy in nord-embedded.dtsi truncated below
the QSERDES v6 PLL status registers?

In arch/arm64/boot/dts/qcom/nord-embedded.dtsi, mdss0_dp0_phy declares
reg sizes 0x1d0, 0x128, 0x128, and 0x200, while mdss0_dp1_phy uses 0x200,
0xd0, 0xd0, and 0x1c8 despite sharing the same qcom,nord-dp-phy compatible
(mdss1_dp1_phy has the same mismatch against mdss1_dp0_phy).

phy-qcom-edp.c accesses QSERDES_V6_COM_CMN_STATUS (0x1d0) and
QSERDES_V6_COM_C_READY_STATUS (0x1f8) in the PLL region, both past the
0x1c8-byte window.  That causes out-of-bounds MMIO accesses past the DT
resource and inaccurate /proc/iomem entries, masked by 4 KiB ioremap().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225070901.1302=
584-1-shengchao.guo@oss.qualcomm.com?part=3D3
