Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725386;
	b=FqzQdJ8YhtLzfUEstT0kYnMiQELfKNudL9HSzB+yc6pKyst4jA+N0M4uYvLQm/8jjO2y
	 TFPF50GCDSOsHwET+B2RnAbLOqIq57VaavJIHJUMFauSaEdZ2YYOLv2HwXB9nXu0T4Cod
	 aaREmfiFgegdzwbY2PDYOH/6rQYlQpy5ldgPqqfD0zoAq4/6LH7sGprWqNV4B19brc65y
	 Ro94dbboVLJJhjXK5EUJom+wXQTKIPsPaCtyzre+vn9u20GrT2xRVxciLiMPlUaUOx+JH
	 qU7mYFaszVEAmCnx5yJA5vX29BHAPz0chQQqCf/zCvCng9siFQr39iZSQowlnmsLSiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=74SGXwnT3owzLPw/wOR6tEXlssMaAxS8408l/PgulV0=;
	b=eTIjspufJYIxk6rAeGdrr+zD09UiXt6fxLia/PPFYAhvpLyd5jRSOkhIDWU8lazpvIxs
	 WR/w1QdJ7cFHpvp3fkPtQq21YcON/Tijgv1sb9wL4/gQvm18AgXzr95wGrLwB6WawRkRv
	 rs6ye3eiL9qhLRsUltJTSnd5shaMjKIA9junKTb3IftT9KqBM29uevJ7lNOVkFfPlVAGQ
	 +C8aJHuNeZraPYgnkXbBzbYeyYjgbBhi/ygN4Scf31scyjC13ocdMMD2hsGoqAIjEkonv
	 9lWdDvrm415xQYC1cTolgRh9MLpcPrzh41szEE6GqdQCeGxXtIaTkbFmTMvlNzmVGqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zdlm1KKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41389606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zdlm1KKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A39E01F0092B;
	Tue,  8 Dec 2026 10:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725385;
	bh=74SGXwnT3owzLPw/wOR6tEXlssMaAxS8408l/PgulV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zdlm1KKJxyX65qXWfX6dmV1EFVarrIq0YZSEcino0ozOZZF098SQ543cNtf9LBolk
	 L/o4ZnjvS3VeeS/Ozmr1qcSTFlY65Y4sCPnIq1mFPICgTjZvwR2uEZcca4vahioGtP
	 BwKIW2s3pGguTA3qxPfgKDAQWA1QsqLyIL64TXU6BOvTJ7e/JNJPVMo1TbPpgwLef9
	 IE5QZK0bGIoTSZgsfv9hB+R+xygcCwOdyFSxqcfmMciypIQhB3mdiT0Be2sVaMxAPH
	 yNNDUg5yagHrNPoQ+7cWT9ci+yb/L/C9HvM1s+Qc0asLoQ3G3HlVMKA/ulUkuufWcQ
	 LDjqF1to79siA==
Message-ID: <sashiko-outbox-256180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] arm64: dts: qcom: hamoa: Add CoreSight nodes for
 APSS debug block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-1-4e3f42b072e4@oss.qualcomm.com>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-1-4e3f42b072e4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 10:23:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: CoreSight nodes on cluster_pdN block
  sync_state() and idle
- [High] arm64: dts: qcom: cluster_pdN CoreSight suspend corrupts
  psci_domain_state
- [Medium] arm64: dts: qcom: genpd_sync_power_on() marks cluster_pdN ON
  without CPU wake
- [Low] arm64: dts: qcom: hamoa: possible context loss on cluster
  dynamic replicators
--

commit 5a19734448914ac3b96e6b9e7d765f93a2adda57
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: hamoa: Add CoreSight nodes for APSS debug block

This commit adds CoreSight ETM, funnel, replicator, and TMC ETF device tree
nodes for the APSS debug block on Hamoa (removing the cluster 2 nodes on
Purwa), and attaches the cluster-powered nodes to cluster_pd0/1/2.

> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 7d540e8394522..087969965827b 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi

[ ... ]

> @@ -8644,6 +8856,678 @@ ddr_funnel1_out: endpoint {

[ ... ]

> +		funnel@13401000 {
> +			compatible =3D "arm,coresight-dynamic-funnel", "arm,primecell";
> +			reg =3D <0x0 0x13401000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster_pd0>;

[Severity: High]
Can adding enabled CoreSight nodes referencing cluster_pd0/1/2 permanently
block CPU cluster and system deep idle states when CoreSight drivers are not
bound?

In OSI mode, psci_pd_init() initializes cluster_pd0/1/2 with
GENPD_FLAG_POWER_UNKNOWN and is_off =3D true, leaving genpd->stay_on =3D tr=
ue
until genpd_provider_sync_state() runs.  While stay_on is true,
genpd_power_off() returns immediately without powering off the domain.

Because power-domains creates managed fw_devlink consumer links for all 21
enabled AMBA CoreSight nodes and fw_devlink_sync_state defaults to strict
(CONFIG_FW_DEVLINK_SYNC_STATE_TIMEOUT is unset in arm64 defconfig), any
unbound CoreSight device -- such as when CONFIG_CORESIGHT_LINKS_AND_SINKS is
disabled, as in arm64 defconfig -- holds sync_state() pending indefinitely.

As a result, cluster_pd0/1/2 never enter cluster_cl4 or cluster_cl5, and
parent system_pd->sd_count remains positive so domain_ss3 is also blocked
during runtime idle.

[ ... ]

> +		replicator@13490000 {
> +			compatible =3D "arm,coresight-dynamic-replicator", "arm,primecell";
> +			reg =3D <0x0 0x13490000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster_pd0>;

[Severity: Low]
Does powering off cluster_pd0/1/2 reset REPLICATOR_IDFILTER0 and
REPLICATOR_IDFILTER1 to 0x0 on the 12 cluster-powered dynamic replicators,
or are those registers retained across cluster power-off?  This rests on a
hardware detail that could not be confirmed from the kernel source.

If the registers reset to 0x0, replicator_reset() only runs once during
probe and replicator_runtime_resume() only re-enables clocks without
restoring them.  Without qcom,replicator-loses-context,
drvdata->check_idfilter_val remains false.

On a subsequent trace session, dynamic_replicator_enable() then skips
coresight_claim_device_unlocked() and leaves unconnected output port 1
unfiltered at 0x0, and dynamic_replicator_disable() never sees both filters
at 0xff so it never calls coresight_disclaim_device_unlocked().

[ ... ]

> +		funnel@13901000 {
> +			compatible =3D "arm,coresight-dynamic-funnel", "arm,primecell";
> +			reg =3D <0x0 0x13901000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster_pd1>;

[Severity: High]
Can runtime-suspending a CoreSight device attached to cluster_pdN from a CPU
in another cluster corrupt that CPU's per-CPU psci_domain_state?

In OSI mode, psci_pd_power_off() unconditionally calls
psci_set_domain_state(), which writes pd, state_idx, and the cluster idle
parameter into this_cpu_ptr(&psci_domain_state) without checking that the
executing CPU belongs to pd or is entering cpuidle:

CPU0 (cluster_pd0)                CPU4..7 (cluster_pd1)
                                  enter idle (cluster_pd1 stays ON
                                    due to active CoreSight device)
genpd_runtime_suspend(funnel)
  genpd_power_off(cluster_pd1)
    psci_pd_power_off(...)
      psci_set_domain_state()     <-- writes to CPU0 psci_domain_state
__psci_enter_domain_idle_state()
  psci_cpu_suspend_enter()        <-- uses stale cluster_cl4/cl5 state

If CPU0 next enters __psci_enter_domain_idle_state() and cpu_pd0 does not
call psci_pd_power_off(), CPU0 passes the stale cluster_cl4/cluster_cl5
parameter to PSCI even while sibling CPUs in cluster_pd0 are active, and on
rejection calls pm_genpd_inc_rejected() against cluster_pd1.  In addition,
genpd_power_off() marks cluster_pd1 as GENPD_STATE_OFF and decrements
system_pd->sd_count even though no CPU in cluster_pd1 ever requested cluster
collapse in PSCI.

[Severity: Medium]
Can system resume mark a powered-off cluster_pdN as GENPD_STATE_ON without
waking a cluster CPU, causing later CoreSight MMIO accesses to hit a
powered-off cluster?

Commit 9e8dff8e0978 ("pmdomain: core: Allow a non-CPU device in a CPU PM
domain to do power on") added genpd_need_alive_cpu() and genpd_wakeup_cpu()
to genpd_power_on(), but genpd_finish_resume() calls genpd_sync_power_on(),
which omits that wakeup and unconditionally sets genpd->status =3D
GENPD_STATE_ON (psci_pd_init() sets no power_on callback).

If s2idle_enter() aborts on pm_wakeup_pending() (skipping
wake_up_all_idle_cpus()) while all CPUs in cluster_pd1 are in cluster_cl5,
dpm_resume_noirq() -> genpd_resume_noirq() marks cluster_pd1 as
GENPD_STATE_ON while its hardware remains powered off.  A subsequent
pm_runtime_resume_and_get() on a cluster_pd1 CoreSight device before a
cluster 1 CPU wakes up then sees the domain as ON, skips genpd_wakeup_cpu(),
and accesses MMIO registers in a powered-off cluster.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-add-etm-de=
vices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com?part=
=3D1
