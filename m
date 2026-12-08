Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725296;
	b=nvt6dIPpguI6JpPGiVFavqIOG0JJUACx5AsBmxJtZW3tMwNSpd3DcXYDqzBNDY48oi/T
	 074VUM//0VCGEnWXjzOGmNr9jDu9CeohfXRP9tDACAK2hybwzqlsr2n7HAd97B5ahfNz+
	 f2qludYFk+9KF43WgcSD7/s4jF+7d7xvB12tuLVteBXx3JXp6uXwcY3KtZQif/gIRL3X6
	 2/jX9hh+YQV57hVxdY/kHRdOCNi9VgQ6SMVdBNCA5nM3qgjVbQAv7vri9Gs7y9yPYM7d/
	 PyPVvppMbpfEVDYXef6tOjjGaZVuNg2PjVsaiZunuxuA2+MQlogiCbeizIGE6Qw2KBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+m1PgFjqVFJRrTb/ih+NGTcD38Wcp3I7qFzfMJ8eoHo=;
	b=w/HbUIVFq6OuaZMVZT1NsZMnutu44SPD6HdpCWgylhK5FDQt0gBmux+v4seMKFEDmE4t
	 TGt/hxfFcZ6hZzbiMscNuJK4iop9GUXDPq7XcnLbnmI8Gs2uIs9KFWFMV5/Ves+o9NYjB
	 1k8DcLT1ddfuKMU6grw6krq4Phw4Kbpyy0z5JNDTrS28oBifUKOUocgOA20AFLaNravwM
	 InW2Ugl72fHKfqrdT+k7GmrlyYLJpt8zyU+l8x+Oq7At56qX890cjGJaf0z/7GUAtiq/p
	 eHDRcIA0xujIrv4XMjbsNnEJYvZ2bUbqTCfN4Ow+mKiYvYAo/40igfEcCn9SXjw8gXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJaZ3VPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15558606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJaZ3VPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BA1B1F0092B;
	Tue,  8 Dec 2026 10:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725295;
	bh=+m1PgFjqVFJRrTb/ih+NGTcD38Wcp3I7qFzfMJ8eoHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FJaZ3VPsoSgCKpt4gkv4oBIrzbSr67ZnYCxGhmZGfppnTV99GN9xL4Zh1J1pvcYX5
	 z/Acwk6uyJJ57nNiq8UQ6v6CkyaI+c6Dwt2wOX+uFUm7H758tQVhe/qYqIswJH2LxR
	 YIZdk7mBje1nSdRi3XzjVNc5kZ5o6sYAbE+jVXiUrHPR8eAWL8xfu4xBRKfMctBoQp
	 3zNdlS+YDKWKNR3JIj3RkhEV+ANFikjXcY5X080YgRzdyWWrG/ey9Jsspo6joSZBBV
	 O1/Nc4aa5HizUBcoHNAXKn3v/xnx+yTLc2KW4+fjrx2V2Biganxf+qZMVvGgRSotHn
	 tTUstlfti6oPA==
Message-ID: <sashiko-outbox-256164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] arm64: dts: qcom: glymur: Add CoreSight nodes
 for APSS debug block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-4-4e3f42b072e4@oss.qualcomm.com>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-4-4e3f42b072e4@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 10:21:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: unbound CoreSight AMBA consumers block
  cluster CPU idle
- [High] arm64: dts: qcom: glymur: cluster_pd nodes trigger remote
  psci_pd_power_off()
- [Low] arm64: dts: qcom: glymur: verify replicator-loses-context on
  cluster nodes
--

commit 5831b56e2851828bae0612f57dbd26bbf9fe660e
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: glymur: Add CoreSight nodes for APSS debug block

This commit adds CoreSight ETM, funnel, replicator, and TMC ETF nodes
for the APSS debug block on Glymur, attaches the cluster-powered nodes
to cluster0_pd, cluster1_pd, and cluster2_pd, and deletes the absent
cluster nodes on Mahua and Kalambo.

> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/q=
com/glymur.dtsi
> index 2e347c7e8f432..b71ca107b80e1 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi

[ ... ]

> @@ -8613,6 +8972,831 @@ rpmhpd_opp_turbo_l1: opp-416 {
>  			};
>  		};
> =20
> +		cluster0_funnel_l2: funnel@1d021000 {
> +			compatible =3D "arm,coresight-dynamic-funnel", "arm,primecell";
> +			reg =3D <0x0 0x1d021000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster0_pd>;

[Severity: High]
Will attaching these 27 CoreSight arm,primecell nodes to cluster0_pd,
cluster1_pd, and cluster2_pd permanently block cluster and system CPU
idle whenever CoreSight drivers are not loaded?

ARM_AMBA is unconditionally selected on arm64, so
of_amba_device_create() registers all 27 devices even with
CONFIG_CORESIGHT=3Dn or when CoreSight modules (as in arm64 defconfig) are
not loaded.  fw_devlink creates managed links from clusterN_pd to each.

In PSCI OSI mode, psci_pd_init() sets GENPD_FLAG_POWER_UNKNOWN and
leaves genpd->stay_on set until genpd_provider_sync_state() runs.  Under
the default strict sync_state policy, any unbound CoreSight consumer
blocks sync_state(), preventing cluster_cl5 and domain_ss3 idle entry.

[Severity: High]
Can runtime-PM suspend of these cluster CoreSight devices invoke
psci_pd_power_off() from a foreign CPU and corrupt that CPU's PSCI idle
state?

Suppose cpu0..cpu5 are idle in cpu_c4 while a cluster0 CoreSight device
holds cluster0_pd on.  When CPU 6 in cluster1 suspends that device (for
example via coresight_simple_show32() -> pm_runtime_put_sync()),
genpd_runtime_suspend() calls genpd_power_off(cluster0_pd, ...) on CPU 6.

Unlike genpd_power_on(), genpd_power_off() does not check that the
calling CPU is in genpd->cpus.  psci_pd_power_off() writes cluster_cl5
(0x01000054) into CPU 6's per-CPU psci_domain_state, marks cluster0_pd
GENPD_STATE_OFF, and decrements system_pd->sd_count.

On Glymur, cpu_pd6 has no domain-idle-state (state->data is NULL), so
psci_pd_power_off(cpu_pd6) never overwrites psci_domain_state.  When
CPU 6 next enters __psci_enter_domain_idle_state() while cluster1_pd
stays on, it passes the stale cluster_cl5 state to PSCI.

That either fails CPU 6's idle entry (charging rejections to
cluster0_pd) or collapses cluster1 in firmware while genpd still tracks
cluster1_pd as on.  Meanwhile, system_pd can attempt domain_ss3 while
cluster0 is only in cpu_c4.

Before attaching non-CPU runtime-PM devices to per-cluster PSCI domains,
genpd_power_off() needs to avoid invoking CPU-domain power_off from
non-CPU devices or foreign CPUs.

[ ... ]

> +		cluster0_rep_0_0: replicator@1d090000 {
> +			compatible =3D "arm,coresight-dynamic-replicator", "arm,primecell";
> +			reg =3D <0x0 0x1d090000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +			power-domains =3D <&cluster0_pd>;

[Severity: Low]
Do the 18 cluster-powered dynamic replicators lose register context and
reset REPLICATOR_IDFILTER0 and REPLICATOR_IDFILTER1 to 0x00 when their
cluster power domain powers off in cluster_cl5?  This rests on a
hardware detail that could not be confirmed from the kernel source.

replicator_probe() calls replicator_reset() once at probe time to write
0xff to both filters, and dynamic_replicator_probe() immediately calls
pm_runtime_put().  replicator_runtime_resume() only re-enables clocks
without re-running replicator_reset().

If both filters reset to 0x00 on cluster power collapse, omitting
qcom,replicator-loses-context causes dynamic_replicator_enable() to skip
coresight_claim_device_unlocked() and leave unused output port 1
unfiltered at 0x00 (risking ATB backpressure stalls).

Subsequent dynamic_replicator_disable() on port 0 then leaves
REPLICATOR_IDFILTER1 at 0x00 and never calls
coresight_disclaim_device_unlocked().  If these replicators lose context
across cluster_cl5, qcom,replicator-loses-context should be added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-add-etm-de=
vices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com?part=
=3D4
