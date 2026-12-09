Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816359;
	b=BzTP4MD4RVSgbApayMAUvRXtWCmJ9FTo+xdnLZjsX2U5NGa03hYIVR6g4q2S3fyf4V8p
	 WkPlIO0Bmbh5nSCPWlfyMDpB3GOS8s4eOcYC3uXEMSMUSnsiTxQu+P5TX0tuNAEhgGZ7X
	 KeBsr63gsINKlAx2TNA5Li0hyTuzpouT2/3HX4DGEDe2vqSwh3Fea2ne/TZqkMug4ivJH
	 dLqpLObpqnaYdVnBP21IkUszL9+Mste/8E/YAZZOWoLhKqAhvqRmFCcK+09cVkOO3oLTk
	 xhfDz7bvdVfHZoF5Mqe0Hp3X4t4fG/owAkj/LUiZX2oezWWTotL4yZL/zdzEJ/r2u3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RmQ3Km4Bosp3Ehz4BbZfqb3ue26QMMnfFWeDIIgbLC8=;
	b=U7Pmwk8y96a7VaAj3mT1izRWJxfl9wG/S+LyIV8GdbxrgXea4Veu7IgnkWiD2OtuiCXN
	 DW5X6Yu0M1VQ2cYq54plDh6w1UF+/uJOGk869dvxguXF4p8+skvGLhhAIqIYf9irl9dZF
	 I/SSl/7fbGkhS9V1tb0g90cNw+Oy7rD1MZh2ZbFEoje5k4y9TYwcO+dHnMVemygOi6I6p
	 YH7DRXOyvaTunzSIC/2xZneZ7zG8Mpp9anR4F+rrPl3mOSIKqwXQ1/2AJrcPIYxTZOvRu
	 UszCa4XiuoGF9bmZzJs42idNLgNCshXUu20btz/4R0YWd4mE61LClQTfP2NEjf7XNFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHowYvXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E7E606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHowYvXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36E21F00A04;
	Wed,  9 Dec 2026 11:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816359;
	bh=RmQ3Km4Bosp3Ehz4BbZfqb3ue26QMMnfFWeDIIgbLC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DHowYvXk5RDfEcDjFE02M2Vf3Jj/CaNhIMUSqXgxrynUvHRD/wKrXQm/Qv8yIHeab
	 /K3zmo0Yl89oOLl0o9ewGfVIU/c3/hwu7X+5ur9FqgOKBrIepVqS8TqyHFygtHlqR4
	 702xLgmkrzDQR7xj70M3wPqJKGGTSems1xIKXxm7B82zcinUSsg2i86FRjQNuUNyg5
	 qA+6S9NaLCNeJru8HOvcfmviEOupuZwiyz4ZsEFbcyxSNVbh9FCIL8PJYhmELuS/sW
	 +ddC2YRtvijPBM7T+vBVSBeybG7Z9Hsy6LA9D1nU8l3jZ4FZC97KBX4ZGv9Yor4n9g
	 iJMynVZzMpJFw==
Message-ID: <sashiko-outbox-258604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] phy: qcom: qmp-pcie: Add qref and refgen
 regulator vote for QCS8300 and SA8775p PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiang Yu" <qiang.yu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-2-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-2-5ec36ece6dc6@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 11:39:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: qcom: misapplied hunk alters
  sc8280xp_qmp_gen3x1_pciephy_cfg supplies
- [Low] phy: qcom: overloading sm8550_qmp_phy_vreg_l warns on
  SM8550/SM8650/SA8775p
--

commit 80726841f766fd811efc9423642e052bd850519c
Author: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

phy: qcom: qmp-pcie: Add qref and refgen regulator vote for QCS8300 and SA8=
775p PHY

This commit adds vdda-refgen0p9, vdda-refgen1p2, and refgen to
sm8550_qmp_phy_vreg_l and switches several QMP PCIe PHY configurations
from qmp_phy_vreg_l to sm8550_qmp_phy_vreg_l.

> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualc=
omm/phy-qcom-qmp-pcie.c
> index 85c04c5067439..6c65834c7ec23 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> @@ -4103,7 +4103,7 @@ static const char * const ipq9650_qmp_phy_vreg_l[] =
=3D {
>  };
> =20
>  static const char * const sm8550_qmp_phy_vreg_l[] =3D {
> -	"vdda-phy", "vdda-pll", "vdda-qref",
> +	"vdda-phy", "vdda-pll", "vdda-qref", "vdda-refgen0p9", "vdda-refgen1p2"=
, "refgen",
>  };

[Severity: Low]
Will adding these three supplies to sm8550_qmp_phy_vreg_l cause boot-time
dummy-regulator warnings on SM8550, SM8650, and SA8775p?

qmp_pcie_vreg_init() acquires every entry via non-optional
devm_regulator_bulk_get(), so SM8550 and SM8650 will log three dev_warn()
messages for vdda-refgen0p9, vdda-refgen1p2, and refgen, and SA8775p will
log one for refgen (which is QCS8300-specific in the binding).

Commit 031b46b4729b ("phy: qcom: qmp-pcie: drop bogus x1e80100 qref
supplies") previously split supply lists to avoid these warnings.  Using
dedicated per-platform supply lists instead of overloading
sm8550_qmp_phy_vreg_l would keep those platforms quiet.

[ ... ]

> @@ -4877,8 +4877,8 @@ static const struct qmp_phy_cfg sc8280xp_qmp_gen3x1=
_pciephy_cfg =3D {
> =20
>  	.reset_list		=3D sdm845_pciephy_reset_l,
>  	.num_resets		=3D ARRAY_SIZE(sdm845_pciephy_reset_l),
> -	.vreg_list		=3D qmp_phy_vreg_l,
> -	.num_vregs		=3D ARRAY_SIZE(qmp_phy_vreg_l),
> +	.vreg_list		=3D sm8550_qmp_phy_vreg_l,
> +	.num_vregs		=3D ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
>  	.regs			=3D pciephy_v5_regs_layout,
> =20
>  	.pwrdn_ctrl		=3D SW_PWRDN | REFCLK_DRV_DSBL,

[Severity: Medium]
Was this hunk misapplied onto sc8280xp_qmp_gen3x1_pciephy_cfg instead of the
QCS8300 configuration from the unmerged dependency patch?

sc8280xp_qmp_gen3x1_pciephy_cfg is only used by SC8280XP and SA8295P, whose
pcie4_phy DT nodes only define vdda-phy and vdda-pll.  Switching it causes
qmp_pcie_vreg_init() to log four spurious dummy-regulator warnings at boot
and leaves the intended QCS8300 target unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-8300_8775_=
refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com?part=3D2
