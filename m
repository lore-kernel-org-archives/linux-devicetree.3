Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922748;
	b=IGJgHaYhQXpT8EyRQE19nmmDdyMi3MMViwV5hzSOzJk6X+QxJAYDehIkFj1uuIKKNLFr
	 hV82qHcBV2YzJKYVw385F1Ezjq2iJ7PgxFRwF3zU3JalbWp19gtGH+XIb58PDB5L2YRrP
	 RByGdnBtJsx9Hx/Mb/l6cYP/GCVdsMc1fK1LtGXtmSQc9L5tPtUEfDNCSo1N2w2TaYxPi
	 GfSZrmjdTOJn3Hf4uYGWSx8jPTyVMbSYCkn8SVLahJVxqswr10+qRLYAbfxJJvrfXQUrR
	 gmSudFGGSVu+rcN8OoPRVub3giJas4x+xiOORQBesU4B7cME4MhGjsQemJPAq6ZELTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a/javRuVo5r0zvwCrNrIAnBCXi0yCNSHfyejxp1MnSY=;
	b=LwmiFvn7eaHwiC3FwIurGUCEiRsDVg6RLD0ADiPwkvcaMRPJzbqzqMtRiZqXHjTWzdOm
	 V47RR4SqdzPQqlyGWZW5NkslF0ebQen/s0P660iCLEdQc1JQgo1wfRD9t2WPELph2EFPZ
	 90vDJ5YRAEibj7pvYZvTSe7N0lri5np66HZG4AR3XlyHfl7dzm5yAnS8WfXGuOmjinKuQ
	 IHV9JJVIJ6IKhAB59JmKm+K2hIdOEAWfIKfD3wEWeZhFcSfMa8ivroY1/mjg80/o5R9y9
	 zxMp7VYBEVvM+SkiyQKIfmHl/lSU4ZRCTy2M5cd9J2cQd4SrZqTUaAJGIEFpzS+oEeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jN0anurr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2F3606A687;
	Tue, 22 Dec 2026 06:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jN0anurr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADBEE1F000D9;
	Tue, 22 Dec 2026 06:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922748;
	bh=a/javRuVo5r0zvwCrNrIAnBCXi0yCNSHfyejxp1MnSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jN0anurrklUxU8iH/SPJXdYZOpPudU76KA5aHSnFaQ71cQx4MJJgOT3wdptG+uOWL
	 nSrmo+f8S24MdRqmO85OgZD1FmrwR87cPweQmrPe9fYXdrBIFRL0v5v1FbKw5Vyn2u
	 8FPV9/g4DzDvLHAeKL9e5nlEUhWNKapjYt93jx6F6u4gdCvAhdJbD5+Lw/FLj0FNfe
	 LEnV9ux34AL+bvApsf6EjHpFtBmMdQCPwl9MH9X/d6Wxj+wR5pFTT0WNkN+FA0URVS
	 6PyLvuhjQPLgG+1fIAytcbs8YHbkbGkQ4S8P2ghizM85JwGkCQCF8w39zcyoXhX3Yv
	 hkaKiXgxvE3CA==
Message-ID: <sashiko-outbox-283904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: msm8937: add Venus video codec
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-b4-msm8937-venus-v1-3-269c86b48b28@proton.me>
References: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
 <20261222-b4-msm8937-venus-v1-3-269c86b48b28@proton.me>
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
Date: Tue, 22 Dec 2026 06:59:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: msm8937 venus_opp_table VDDCX required-opps
  unwired
--

commit 3ae16bc069c2fdecb4cd86d4647e526d70decfe1
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: msm8937: add Venus video codec node

This commit adds the disabled Venus video codec node and its OPP table
to msm8937.dtsi and switches the Venus IOMMU context bank from
qcom,msm-iommu-v1-ns to qcom,msm-iommu-v1-sec.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/=
qcom/msm8937.dtsi
> index 7de6447de48fe..a933baaf54b44 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
> @@ -1363,6 +1363,53 @@ adreno_smmu: iommu@1c40000 {
>  			power-domains =3D <&gcc MSM8937_OXILI_CX_GDSC>;
>  		};
> =20
> +		venus: video-codec@1d00000 {
> +			compatible =3D "qcom,msm8937-venus";

[ ... ]

> +			power-domains =3D <&gcc VENUS_GDSC>,
> +					<&gcc VENUS_CORE0_GDSC>;
> +			power-domain-names =3D "venus", "vcodec0";
> +			iommus =3D <&apps_iommu 0x16>;
> +			memory-region =3D <&venus_mem>;
> +			operating-points-v2 =3D <&venus_opp_table>;
> +			status =3D "disabled";
> +
> +			venus_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				opp-166150000 {
> +					opp-hz =3D /bits/ 64 <166150000>;
> +					required-opps =3D <&rpmpd_opp_min_svs>;
> +				};

[ ... ]

> +				opp-360000000 {
> +					opp-hz =3D /bits/ 64 <360000000>;
> +					required-opps =3D <&rpmpd_opp_turbo>;
> +				};
> +			};
> +		};

[Severity: Medium]
Can the required-opps entries in venus_opp_table actually take effect
without an rpmpd power domain?

This node lists only VENUS_GDSC and VENUS_CORE0_GDSC in power-domains,
omitting <&rpmpd RPMPD_VDDCX> ("cx"), and the qcom,msm8937-venus binding
caps power-domains at two entries.  Without the rpmpd power domain,
_set_required_opps() cannot vote on VDDCX.

On the driver side, msm8937_res uses pm_ops_v3, whose core_get_v1() never
calls devm_pm_opp_of_add_table() or attaches an opp_pmdomain.  As a
result, load_scale_v1() -> core_clks_set_rate() -> dev_pm_opp_set_rate()
hits the empty OPP table fast path and only scales the clock.

Scaling GCC_VENUS0_VCODEC0_CLK up to 360 MHz without voting on VDDCX
risks undervolting when no other consumer holds VDDCX high enough, and
merging this node as-is leaves the DT ABI missing the rpmpd domain.

Should <&rpmpd RPMPD_VDDCX> ("cx") be added here and in the binding,
along with OPP table handling in the venus v3 PM path?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-msm8937=
-venus-v1-0-269c86b48b28@proton.me?part=3D3
