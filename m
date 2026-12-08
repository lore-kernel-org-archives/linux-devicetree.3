Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725470;
	b=RqE+XKprjQ9StG8SKMJ0avQhrvA/yZF3tBbd6gwVDGbo09H+QIC3YWhHYBOSH1PIcvfS
	 Lm6KNI0IPN3vP2qF4O6Anu38nmD6Bv8N+0J0WND6OP8JXoY555D2fjGjMrkeQtp9cW5Kf
	 y/tXrM4rSCh9lFBbF1T1nVS2jcr/uhG2lgy+3zbVYWua++djqGaS3MZwe5K5pXtLomZA/
	 Fswd/7BQE163Z8Qe8TaTuZrhukJiyo8hk08LrL6k03RfeO1F2dM/fjuu38wc55+SWsK/j
	 NnrjxVb829yoFDjYZC1jIgIFixl+jFFqTp6BAFgyhVB6UeJMRakIZrXz6D22Hj2CKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cPuseUWGzCg22g/17+JomvVmA+z94OKjUcxJajWQA1k=;
	b=oxlTSpgZfbDi1yPi++MoiAAXM/pTUDi/UgVud6YiBEI3AEBp9mHepOQU8/p08nKc0FA9
	 dNoMgWVOatdNcikXlcmxRdC2E+Y8wwEGkgqkxHtdDSpwENSk7aVchbenDYzfqd49GxLCZ
	 +4Wh3aKgToYYRIeFYtpsCjBWjePxwWRSHkGI3VDK2sl4zQS5x8GTbtTE5LFROBZQNFw9J
	 Xx9YSoKoyXgDqfGSca6V2lgRZRPeuBxZKd1diI7qiL2SoPwHIRigx1f4oxjZ7caprvfCk
	 SB7xQLQ9hCHZLuostC8lGe5EwJdRrpRXD1tooFM8oguUIXtRwwuoOjL9I+XZpwuQVZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5l4VT4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55B2606A336
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5l4VT4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AAD51F00A10;
	Tue,  8 Dec 2026 10:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725470;
	bh=cPuseUWGzCg22g/17+JomvVmA+z94OKjUcxJajWQA1k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c5l4VT4xELNR+PPvDf1I5Sfb6NrXpShDkI/b/fHej0FolSDdPvZfMaAOEBrlJdteQ
	 0mdWmOz/iILkmBSiZLwSrajrh352RtusAAo1t3vBzotTQTtAcM6jOiL+vEKRM2ImzQ
	 63sxNjd0xc0vd8d9FUJNhk29Cvl4DOnSiue1KB36B/W6WOh/9K9RQmFJ9hrJeBnggR
	 CpomHGgvM8TOIKqDQvf1HSwPsZYuJ1ZbI5fhs51gHHXDScFBXph4k9apmz9h9eAkJx
	 CWgot8TG3ZnQTbxTumnARc51EDH5VMmvoj+wkq/wHxQX2aXzG57pikvVq0uQlPgZ3l
	 e01fRcHr+TaAQ==
Message-ID: <sashiko-outbox-256184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dts: qcom: sm8750: Add CoreSight nodes
 for APSS debug block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-2-4e3f42b072e4@oss.qualcomm.com>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-2-4e3f42b072e4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 10:24:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: sm8750: cross-cluster genpd_power_off()
  corrupts PSCI state
- [High] arm64: dts: qcom: sm8750: unbound CoreSight nodes block CPU
  cluster idle
- [Low] arm64: dts: qcom: sm8750: cluster replicators omit context-loss
  property
--

commit 19e7d837415debc58b59a48fbda34653bd34faef
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: sm8750: Add CoreSight nodes for APSS debug block

This commit adds CoreSight ETM, funnel, replicator, and TMC ETF device
tree nodes for the APSS debug block on SM8750, attaching the cluster
CoreSight devices to cluster0_pd and cluster1_pd.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/q=
com/sm8750.dtsi
> index ee2f4659be2f4..6ea3810040fce 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi

[ ... ]

> @@ -5573,6 +5717,461 @@ tpdm_swao_out: endpoint {

[ ... ]

> +		funnel@13401000 {
> +			compatible =3D "arm,coresight-dynamic-funnel", "arm,primecell";
> +			reg =3D <0x0 0x13401000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster0_pd>;

[Severity: High]
Can attaching these 14 enabled-by-default CoreSight AMBA nodes to
cluster0_pd and cluster1_pd permanently block CPU cluster idle whenever
the CoreSight drivers are not bound?

On arm64, ARM_AMBA is always selected, so all 14 AMBA devices are created
and fw_devlink adds managed supplier links from cluster0_pd and
cluster1_pd regardless of CONFIG_CORESIGHT.  In PSCI OSI mode,
psci_pd_init() leaves genpd->stay_on set until genpd_provider_sync_state()
runs.

In arch/arm64/configs/defconfig, CONFIG_CORESIGHT_LINKS_AND_SINKS is
unset, so coresight-funnel, coresight-replicator, and coresight-tmc are
not built.  Under the default strict sync_state policy, any unbound
consumer keeps cluster0_pd->stay_on and cluster1_pd->stay_on true
permanently, preventing genpd_power_off() from ever entering cluster_cl5
or system_pd domain_ss3.

[ ... ]

> +		replicator@13490000 {
> +			compatible =3D "arm,coresight-dynamic-replicator", "arm,primecell";
> +			reg =3D <0x0 0x13490000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster0_pd>;

[Severity: Low]
Does powering off cluster0_pd or cluster1_pd on SM8750 cause these eight
APSS dynamic replicators (replicator@13490000..134e0000 and
replicator@13d90000..13da0000) to lose register context and reset
REPLICATOR_IDFILTER0 and REPLICATOR_IDFILTER1 to 0x0?

This rests on a hardware detail that cannot be confirmed from the kernel
source.  If context is lost, omitting qcom,replicator-loses-context causes
dynamic_replicator_enable() to skip coresight_claim_device_unlocked() and
leave the unconnected output port 1 unfiltered (IDFILTER1 =3D 0x0).

That can break ETM trace routing or cause ATB backpressure stalls, and on
disable port 1 remains unfiltered so coresight_disclaim_device_unlocked()
is never reached.

[ ... ]

> +		funnel@13d01000 {
> +			compatible =3D "arm,coresight-dynamic-funnel", "arm,primecell";
> +			reg =3D <0x0 0x13d01000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster1_pd>;

[Severity: High]
Can suspending or detaching a CoreSight device attached to cluster1_pd
from a CPU in cluster0 (or vice versa) corrupt the calling CPU's per-CPU
PSCI idle state and desynchronize genpd from firmware?

Unlike genpd_power_on(), genpd_power_off() has no GENPD_FLAG_CPU_DOMAIN or
cpumask check before calling psci_pd_power_off(), which writes to
this_cpu_ptr(&psci_domain_state):

CPU0 (cluster0)                     CPU6/CPU7 (cluster1)
                                    enter idle (cluster1_pd dev active)
                                      cpu_pd6, cpu_pd7 power off
                                      cluster1_pd->sd_count -> 0
                                      PSCI CPU_SUSPEND (cluster1_c4)
genpd_runtime_suspend()
  genpd_power_off(cluster1_pd)
    psci_pd_power_off(cluster1_pd)
      psci_set_domain_state()       <-- writes cluster_cl5 to CPU0 state
    cluster1_pd->status =3D OFF
    system_pd->sd_count--
__psci_enter_domain_idle_state()
  reads leaked cluster_cl5
  psci_cpu_suspend_enter()          <-- collapses cluster0 while ON

Because cpu_pd0..7 use arm,idle-state (leaving state->data NULL),
psci_pd_power_off(cpu_pd0) returns early without clearing the leaked
state.  On CPU0's next idle entry when cluster0_pd does not power off,
CPU0 passes cluster_cl5 to firmware while genpd considers cluster0_pd ON.

Meanwhile cluster1_pd is marked GENPD_STATE_OFF and system_pd->sd_count is
decremented even though cluster1 never entered cluster_cl5, which can
trigger system_pd power-off prematurely.  Cross-cluster non-CPU devices
need support in genpd_power_off() before using cluster0_pd/cluster1_pd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-add-etm-de=
vices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com?part=
=3D2
