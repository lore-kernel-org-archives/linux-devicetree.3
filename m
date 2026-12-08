Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725450;
	b=RBmxZyjpCq3bZlkDU9ZieLWH+6ab2YpoCmb0QPeUcwMtEHFf6ng/oNbfTWw07c2gTEWC
	 hh8Bj/NTPa7Kr/KbRwsFGzwILuFYnOxN+ZhVEFN0KFAqTFguFi2KMMrqHd8PYod+dsd9f
	 BqSHDQW0v1y7ECRK7pzKnQ297Xmo02/Mm19AkxLXNvCWzaPz2QgQjcujgqL1KTkMaRfun
	 nGBodE0HMIy8Zls37bBAp2FsEFXQFbsLfq/GovrrdfUL0R/qwBQGMp4C080SxcP6N/jqt
	 7kL+YAnOyGdCb1iqEseMr5EbNucM0WuOk0Lsz4iD+R6yogN+0mPwH4S6VPrVL299Z4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YUre/q9JiNI1uOFJySBppluqqb45W/HcSSzw9/TCZso=;
	b=TOorlxtGOd1LwidXDXRX6hoC+gJlh4CSV8CXGVvzvUqbhry+Qe/Yda2GcpQMYOBnyBpF
	 DLvoZLp779VRusI1u7tkb4YN+6KQSQHrp75hPDF5+6bhv82AeTdX+KrSPItzRBUUVHcDE
	 4GPL9zkIcCXRBLr8YOTYAmENxFkiM3l2byXm2lyeOntA0I0Jl+qReVxHbmSZi6KkK/Yzp
	 tkGrhcsPZ9r0s91BehLm4BMCQHsBQDCdSofS1mRExFl7orX816tkghiA4ISpp/NUQKOfO
	 e/j7YzucYYqq+5RdNCsUxrSQo9Ec73/Hqm+IRL/1uS+gBDfek2VZ6UjVO6bQyh6GY4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azueXmCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF0D606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azueXmCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BCCE1F0092B;
	Tue,  8 Dec 2026 10:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725450;
	bh=YUre/q9JiNI1uOFJySBppluqqb45W/HcSSzw9/TCZso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=azueXmCkvWbnflLwatCw8xlXuzsvapXY0t9dZ+QUHwohvEYJUzKSvbnO3xnfbfMug
	 zfMD8qQ7xYCtDKdvnSHmzc5vJRIb/n2qSd+O9aQ4H2SeJ9FJI70lWXq9g+2GwWPGvy
	 9jdR3rwR71SdyYS30drR0hbupm+in4Wqq/UPz92zwD38DuBuHX9uv9oxa7gGh/bgFD
	 dEjQECkSkuFDRT6ICSUSx8Bxkni2W55c24vjQ279K5z+fT3VwE1IgEcuWewaS9N0XW
	 3ISfDzR7BtK/MZCAPsy+wf/MEjzgOWV2QPx91EPA/LSRMYVpkMTZy51oMYH3U4N4wT
	 XxDtWSWTVqqUg==
Message-ID: <sashiko-outbox-256182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: qcom: kaanapali: Add CoreSight nodes
 for APSS debug block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-3-4e3f42b072e4@oss.qualcomm.com>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-3-4e3f42b072e4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 10:24:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: cross-cluster genpd_power_off() corrupts
  psci_domain_state
- [High] arm64: dts: qcom: CoreSight cluster PD links block sync_state()
  and CPU idle
- [Low] arm64: dts: qcom: commit message references removed cluster_pd
  domain
- [Low] arm64: dts: qcom: kaanapali: cluster replicators may lose filter
  context
--

commit 0d0a5db79a840bac9489d34959546b2933b5b94f
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: kaanapali: Add CoreSight nodes for APSS debug block

This commit adds CoreSight ETE, replicator, funnel, and TMC ETF nodes for
the APSS debug block on Kaanapali and attaches the cluster-powered
replicator, funnel, and TMC nodes to the CPU cluster power domains.

> Add a power-domains property referencing the cluster_pd domain to
> each of these nodes, so their power state is tied to the CPU cluster
> domain and the runtime PM core can power the domain on before the
> devices are accessed and let it be powered off otherwise.

[Severity: Low]
The commit message references cluster_pd, whereas the diff attaches these
nodes to cluster0_pd and cluster1_pd, and cluster_pd does not exist in
kaanapali.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dt=
s/qcom/kaanapali.dtsi
> index 9717660c465ca..917e42e059f69 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi

[ ... ]

> @@ -7188,6 +7337,424 @@ rpmhpd_opp_super_turbo_no_cpr: opp-480 {
>  			};
>  		};
> =20
> +		funnel@1d021000 {
> +			compatible =3D "arm,coresight-dynamic-funnel", "arm,primecell";
> +			reg =3D <0x0 0x1d021000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster0_pd>;

[Severity: High]
Does attaching these always-enabled CoreSight AMBA nodes to cluster0_pd
and cluster1_pd permanently block cluster and SoC deep idle whenever the
CoreSight drivers are disabled or not loaded?

On arm64, of_amba_device_create() instantiates all 14 nodes regardless of
CONFIG_CORESIGHT and creates managed fw_devlink consumer links to
cluster0_pd and cluster1_pd.  In PSCI OSI mode, psci_pd_init() sets
GENPD_FLAG_POWER_UNKNOWN, leaving genpd->stay_on set until sync_state().

With CONFIG_FW_DEVLINK_SYNC_STATE_TIMEOUT unset in defconfig, any unbound
CoreSight consumer blocks fw_devlink_dev_sync_state() from running
sync_state().  genpd_power_off() then returns early on genpd->stay_on,
disabling cluster_cl5 and domain_ss3 deep idle for the system's uptime.

[ ... ]

> +		replicator@1d090000 {
> +			compatible =3D "arm,coresight-dynamic-replicator", "arm,primecell";
> +			reg =3D <0x0 0x1d090000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster0_pd>;

[Severity: Low]
This question rests on a hardware detail that could not be confirmed from
the kernel source: when cluster0_pd or cluster1_pd powers off via
cluster_cl5, do these eight dynamic replicators lose register context and
reset REPLICATOR_IDFILTER0 and REPLICATOR_IDFILTER1 to 0x0?

If so, replicator_runtime_resume() does not reset the filters, and
dynamic_replicator_enable() only recovers from 0x0/0x0 when
qcom,replicator-loses-context is set.  Without it, port 1 stays unmasked,
which can route ATB traffic to an unused branch and stall ETE tracing.

If the replicators lose context across cluster power-off, adding
qcom,replicator-loses-context to these nodes would let the driver restore
the filter registers.

[ ... ]

> +		funnel@1d121000 {
> +			compatible =3D "arm,coresight-dynamic-funnel", "arm,primecell";
> +			reg =3D <0x0 0x1d121000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster1_pd>;

[Severity: High]
Can attaching non-CPU CoreSight AMBA devices directly to cluster0_pd and
cluster1_pd allow a CPU in one cluster to run genpd_power_off() on the
other cluster's PSCI domain and corrupt its own per-CPU psci_domain_state?

When all CPUs in cluster 1 are idle in CPU retention while a cluster 1
CoreSight device is active, CPU0 can runtime-suspend that device via
genpd_runtime_suspend() -> genpd_power_off().  genpd_power_off() does not
verify that smp_processor_id() belongs to genpd->cpus.

As a result, psci_pd_power_off() runs on CPU0 and writes cluster_cl5 into
CPU0's per-CPU psci_domain_state, while falsely marking cluster1_pd off
and decrementing system_pd->sd_count.  Because CPU0 is not inside
__psci_enter_domain_idle_state(), psci_clear_domain_state() does not run.

On CPU0's next idle entry, psci_pd_power_off(cpu_pd0) returns early since
state->data is NULL, leaving the stale state intact.  If cluster0_pd stays
on, __psci_enter_domain_idle_state() submits cluster_cl5 to
psci_cpu_suspend_enter(), risking cluster power-down during active MMIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-add-etm-de=
vices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com?part=
=3D3
