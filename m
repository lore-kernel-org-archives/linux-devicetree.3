Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860555;
	b=OcBZK0x2m48+hQUOnI9MWCkax+8r67jLnoUu2bWEJv9kzpYigyvU6tHxPgrOiT8uJLc+
	 Z18HNgB9lYrw6JErD3VOvDpdAYZWEAB/sKx2RTsxI/A6r4AGCtxpog39I7yNroXFFPk8x
	 bRoMNc7uxZpw9ED9fAyfMwVrt12jmA2oDcmS3Z5v94zm0koX+RNyuo2wuIngX5ub/L1YM
	 bI3WImePqwOKB+sX9rocWFtQKgEKm2CleBQUcA4OWuJcOdRVTB+YQbv/9wkDPFQYG7vCB
	 kRvubNGH3IVz7AttxncmCgtTTnZSQ+8XgPhDbKuSfdlfWtVotDGOQ4PQw4JloE0hoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ujaKaX70tJngB83Ij4izWRxLQRXsqjUVhG0jwAkR+OU=;
	b=h8jr3UDFVK5WEpWvRGa8F11D5oKsHEWBs2xCMYZd05NWXCc22D2u+ZKJqxwBL8k2XvtL
	 UbEzy6NKkmOxxlEv6GKHg+aUcBcYESy7rqFhFWL/RtF5L8emqhlX7BKfgdsEoLfH746qh
	 GDCxK+fbiLJfaMODV83gV0jsNgHcTg0FJQj9VV3ceG7MIjRF5HP9XRx3tuMu1+7kO3DSx
	 YaAxoMc3YMq8cNNo30E7iN0TxRfsotyqb/wo87eI3XcTRD3q7Yd4KdnxJlQswQZjVnP9R
	 m5pz5apUWzRPsx01wlaSq1yjBRy+7b+Hb/GBHReur3qlEL11KW2pHZ741H8mTb14vyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHGr30cR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F16A606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 23:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHGr30cR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA501F0092B;
	Wed,  9 Dec 2026 23:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796860555;
	bh=ujaKaX70tJngB83Ij4izWRxLQRXsqjUVhG0jwAkR+OU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OHGr30cRtBAXivpqj6Wk0/L0bwkRcQf9sSVCI/fU80oFUrVFXQoIdZJqgs3vSfY9S
	 M2KaMYp0pRhug4ndkGSyr8PiHGYTk0AEbt12J+yby3sGuWQyuIkeP4WwuqhU/9Os8+
	 knRJ8eXfFslZKo1SY/oO9zAewEndqV9h2rZmHTjT1ajNOklZ+vhhz95P8gFAW5ZF5y
	 1bB3JzGbhOkAi6/2PsLTkhLhuaGnbgRlS/1dciTgu38OEcbnxzhImPTR8iIncojrLV
	 sbM852M/oLl0UPMCsJ/nUlDgJihhVhGfSu6zOw0NzNt3LI7Lhq6KtdPlk/CIC64Sxh
	 PACdiRmUUxh+g==
Message-ID: <sashiko-outbox-259873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: sm8750: add cpu OPP table with DDR
 and LLCC bandwidths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-sm8750-ddr-bw-scaling-v2-1-809197124146@gmail.com>
References: <20261209-sm8750-ddr-bw-scaling-v2-1-809197124146@gmail.com>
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
Date: Wed, 09 Dec 2026 23:55:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: sm8750: swapped LLCC and DDR frequencies in
  opp-peak-kBps
- [High] arm64: dts: qcom: sm8750: CPU interconnects break
  scmi_cpufreq_probe() defer
- [High] arm64: dts: qcom: sm8750: missing cpufreq-dt-platdev blocklist
  entry
- [Medium] arm64: dts: qcom: sm8750: scmi-cpufreq ignores DT OPP
  bandwidth scaling
--

commit 4265a1d6c145a60e988ef7305357773f2d5a0882
Author: Aaron Kling <webgeek1234@gmail.com>

arm64: dts: qcom: sm8750: add cpu OPP table with DDR and LLCC bandwidths

This commit adds OPP tables with LLCC and DDR peak bandwidth entries and
CPU interconnect paths for the SM8750 CPU clusters.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/q=
com/sm8750.dtsi
> index ee2f4659be2f4..4da52b055594c 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -45,6 +45,11 @@ cpu0: cpu@0 {
>  			next-level-cache =3D <&l2_0>;
>  			power-domains =3D <&cpu_pd0>, <&scmi_dvfs 0>;
>  			power-domain-names =3D "psci", "perf";
> +			operating-points-v2 =3D <&cpu0_opp_table>;
> +			interconnects =3D <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
> +					 &gem_noc SLAVE_LLCC QCOM_ICC_TAG_ACTIVE_ONLY>,
> +					<&mc_virt MASTER_LLCC QCOM_ICC_TAG_ACTIVE_ONLY
> +					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ACTIVE_ONLY>;
>  			#cooling-cells =3D <2>;

[Severity: High]
Does adding operating-points-v2 to cpu0 cause cpufreq-dt to probe on
SM8750?

cpufreq_dt_platdev_init() instantiates a cpufreq-dt platform device
whenever cpu0 has operating-points-v2 and the machine compatible is not in
blocklist[] in drivers/cpufreq/cpufreq-dt-platdev.c.  "qcom,sm8750" is not
in that blocklist.

On arm64 defconfig (CONFIG_CPUFREQ_DT=3Dy), dt_cpufreq_probe() will now run
alongside scmi_cpufreq_probe().  Even though dt_cpufreq_probe() eventually
fails because SM8750 CPUs have no clocks property, it temporarily attaches
static DT OPPs and claims the cpufreq driver slot, which can race with
scmi-cpufreq:

CPU0                                CPU1
dt_cpufreq_probe()
  dev_pm_opp_of_cpumask_add_table()
                                    scmi_cpufreq_init()
                                      dev_pm_opp_get_opp_count() > 0
                                      /* skips device_opps_add() */
  cpufreq_register_driver() -> err
  dt_cpufreq_release()
    dev_pm_opp_of_cpumask_remove_table()  <-- removes OPPs in use

This can cause scmi_cpufreq_probe() to fail permanently with -EEXIST or
skip firmware OPP and Energy Model registration.  Should "qcom,sm8750" be
added to blocklist[] in drivers/cpufreq/cpufreq-dt-platdev.c first?

[Severity: High]
Can adding interconnects and opp-peak-kBps break CPUFreq permanently if
the interconnect drivers probe after scmi-cpufreq?

With operating-points-v2 and interconnects present, _allocate_opp_table()
calls dev_pm_opp_of_find_icc_paths() during scmi_cpufreq_init() ->
perf_ops->device_opps_add() -> dev_pm_opp_add_dynamic().  If gem_noc or
mc_virt has not probed yet (for example when CONFIG_INTERCONNECT_QCOM_SM8750
is built as a module), dev_pm_opp_of_find_icc_paths() returns -EPROBE_DEFER.

Unlike qcom_cpufreq_hw_driver_probe(), scmi_cpufreq_probe() does not
pre-check dev_pm_opp_of_find_icc_paths() before calling
cpufreq_register_driver().  When every scmi_cpufreq_init() call fails with
-EPROBE_DEFER, cpufreq_register_driver() sees an empty policy list and
returns -ENODEV, so scmi_cpufreq_probe() aborts permanently without retry
and CPU frequency scaling never comes up.

[Severity: Medium]
Does scmi-cpufreq actually use these DT OPP bandwidth tables to scale LLCC
and DDR?

Unlike SM8550 and SM8650, SM8750 CPUs use scmi_dvfs (scmi-cpufreq) rather
than qcom-cpufreq-hw.  scmi_cpufreq_init() populates OPPs dynamically from
firmware via perf_ops->device_opps_add() -> dev_pm_opp_add_dynamic() and
never calls dev_pm_opp_of_add_table(), so the DT opp-peak-kBps entries are
not parsed.

On frequency changes, scmi_cpufreq_set_target() and
scmi_cpufreq_fast_switch() only call perf_ops->freq_set() and never call
dev_pm_opp_set_opp().  As a result, no LLCC or DDR bandwidth voting occurs
while _allocate_opp_table() holds unused icc_path handles for each cluster.

[ ... ]

> @@ -257,6 +297,166 @@ memory@a0000000 {
>  		reg =3D <0x0 0xa0000000 0x0 0x0>;
>  	};
> =20
> +	cpu0_opp_table: opp-table-cpu0 {
> +		compatible =3D "operating-points-v2";
> +		opp-shared;
> +
> +		opp-384000000 {
> +			opp-hz =3D /bits/ 64 <384000000>;
> +			opp-peak-kBps =3D <(547000 * 16) (350000 * 4)>;
> +		};

[Severity: High]
Are the LLCC and DDR frequencies swapped in opp-peak-kBps across both
cpu0_opp_table and cpu6_opp_table?

In interconnects, path 0 is SLAVE_LLCC (qns_llcc, buswidth 16) and path 1
is SLAVE_EBI1 (ebi, buswidth 4).  The existing cpu_bwmon_opp_table on
SLAVE_EBI1 confirms that 547000..4224000 kHz are the DDR frequencies, while
350000..1066000 kHz are the LLCC frequencies.

Every entry in cpu0_opp_table and cpu6_opp_table places the DDR frequency
in slot 0 and the LLCC frequency in slot 1 (for example, <(547000 * 16)
(350000 * 4)> here and <(4224000 * 16) (1066000 * 4)> in opp-4089600000,
instead of <(350000 * 16) (547000 * 4)> and <(1066000 * 16) (4224000 * 4)>).
When OPP bandwidth voting is active, this pins LLCC to its maximum clock
starting at low CPU frequencies while under-voting DDR by up to ~4x at peak
CPU frequencies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-sm8750-ddr=
-bw-scaling-v2-1-809197124146@gmail.com?part=3D1
