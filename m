Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463220;
	b=p0kXR4Sn0VGPhaIdJ62gr5xViY6gSjC1/+UTfG2zsA8ui/A/cifK6WDvQbtkZpdginhc
	 TyYHqGYPXiuZB1z2n+Imay0+/g53nSTQQBCRKJUTxT12TwaF2kVSZrcNuc3IsQFMZmWik
	 q4vwRmdoP5+rzKzhIPbIte/cUcdTFlH5IB9uN3FEXORsjSbXNoFjyeWcBzsdZFzn/ha1R
	 GCd4ltS80ud4jqzvKT929UEHoub0dGlSRhkSxrhujwGx1zbziaiLxIX0wxI4W206QsNQL
	 PEEs0lfSY2yMSp2p07PrWBeadDskEXc13Kw089d1ntCJlMFP/z78jXBEnmIzmfZGl5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0oYsCpfQDvHfViMkIjPKiJcMHmndzI162vL3PFFMQfI=;
	b=10XArmIdr7r8k1tjFPiEKHkwMFZp+wdzoK4u7Ba7GTMeRjZZ5rOLBXUSn74B6/t0S/Dq
	 x33X6OfmJEERVHgN77/gawNx9xih1SFmts+C5RYvUOvUYx26aUGATn9FDXBRkbZZ/zN76
	 bCcKFh7eXaevsDhaTX6iFysHoZFWHaQRZ6i7ql2G6Zcon38v3KcddYirhlzWo65TgEfYz
	 UFWFkona0qXf9ZUDNQgUaBADTIZy4XxobrlRhkPQuae3IM0+lAXmJ4jz5lLQPVgkXBE4f
	 JH2hLNWyOfADy/lng8f52aJ3SOwUHk09ex3QrLoAt7I4+S5/y1/H7b3fjIgnev7btCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYsqa1OA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84812606A682;
	Mon, 28 Dec 2026 13:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYsqa1OA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4C851F000DB;
	Mon, 28 Dec 2026 13:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463220;
	bh=0oYsCpfQDvHfViMkIjPKiJcMHmndzI162vL3PFFMQfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FYsqa1OArKARft+95dxq0r4CrsAUkiuC7bWNoxTc2iqcvHWUusA0hp3RTwfBSb9Tb
	 mSDWjc6wz3jbeMDIyE8LwOTdpFxGer7CHFOn2sZYzbkZuini69rogPUmeYnOYBKnnw
	 IC9FrZZaB1VzjPaNj3fkGWkxurZtvCAHW2fxKksuJPzlBpFenbuHDhfDSMR93/nFMb
	 9Jg4hmkFr4onGqTRjWCETNfCCI3oJufdBk5UvjrLxqeP9/nQJL+mATA+CHjRdS1Z8H
	 CKZP3d+81EhUNNU9ggaI7L8jDD4CUAsCoq0abEx1zHimqey0pMZUpTXZARohVz29FJ
	 LqZxcpcF8DSCA==
Message-ID: <sashiko-outbox-290423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and
 OPPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228125528.482525-7-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
 <20261228125528.482525-7-robimarko@gmail.com>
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
Date: Mon, 28 Dec 2026 13:06:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: ipq8074: cpu_opp_table breaks cpufreq on
  pre-CPRv4 kernels
--

commit 89d155dc51b63dff5454361297fa5b3a4375843f
Author: Robert Marko <robimarko@gmail.com>

arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

This commit adds the APSS CPRv4 power-controller node and CPU/CPR OPP
tables to ipq8074.dtsi, and wires the four Cortex-A53 CPUs to the APSS
clock, CPR power domain, and cpu_opp_table.

> diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/=
qcom/ipq8074.dtsi
> index 1771130f9d5ec..83c3b33d4337a 100644
> --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi

[ ... ]

> @@ -45,6 +46,11 @@ cpu0: cpu@0 {
>  			reg =3D <0x0>;
>  			next-level-cache =3D <&l2_0>;
>  			enable-method =3D "psci";
> +			clocks =3D <&apcs_glb APCS_ALIAS0_CORE_CLK>;
> +			clock-names =3D "cpu";
> +			operating-points-v2 =3D <&cpu_opp_table>;
> +			power-domains =3D <&apc_cpr>;
> +			power-domain-names =3D "cpr";
>  		};

[ ... ]

> +	/* HK and AC speed grades share corners; the SoC ID selects OPPs. */
> +	cpu_opp_table: opp-table-cpu {
> +		compatible =3D "operating-points-v2-kryo-cpu";
> +		nvmem-cells =3D <&cpr_efuse_speedbin>;
> +		opp-shared;
> +
> +		opp-1017600000 {
> +			opp-hz =3D /bits/ 64 <1017600000>;
> +			required-opps =3D <&cpr_opp1>;
> +			opp-supported-hw =3D <0xf>;
> +			clock-latency-ns =3D <200000>;
> +		};

[Severity: Medium]
Does attaching cpu_opp_table to cpu0..cpu3 in ipq8074.dtsi break cpufreq
when this DTB is booted on pre-CPRv4 kernels?

Since commit 0b9cd949136f ("cpufreq: qcom-nvmem: add support for IPQ8074"),
match_data_ipq8074 in drivers/cpufreq/qcom-cpufreq-nvmem.c has no pd_names
or CPR guard, so qcom_cpufreq_probe() registers cpufreq-dt as soon as
cpu_opp_table is present, even without a CPRv4 driver or enabled apc_cpr.

Because cpr_opp_table is never registered on those kernels,
_opp_table_alloc_required_tables() leaves lazy linking pending on
cpu_opp_table, causing _set_required_opps() to fail every transition with
-EBUSY and spam OPP and cpufreq errors.

On scale-down transitions, _set_opp() lowers the CPU clock via
config_clks() before _set_required_opps() fails, while scaling back up to
or above the boot OPP fails before changing the clock.  That traps AC
variants at 1.0176 GHz and keeps HK variants from returning to their boot
or maximum frequency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.4825=
25-1-robimarko@gmail.com?part=3D6
