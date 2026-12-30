Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622800;
	b=yCztH+1+AQJyajyi4f9hfCxFzpPSsVc/N8/079J7lpoousmjb9USxnhQsijylan3B3jr
	 XYLNoaLeA6ltWHdcJ8ond5oJAbhXKxTjG+LAg/tszdoJm8TNPwURI8wLukxS3WLOJQ4U3
	 RXHUf6c5xfQ0GmVJ/uFGauczePSWr6k3/v7NVX/qTIZyPAX7Sa+9p2FCCY6WF7hX95s9I
	 b3z3ufqjMUdQruVJuTsyM2nr8Q4YMIHMHdadi31JfvhydCv963Qdq1405lQss0O4Hai00
	 2BjZC1y/6WSS3CbVThYeHbNlQ1owgpJ9vQIASoWChC5+Ex7iUAVecjRZBiFaTflFiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c4LmC1HvHypS7wOqe3+sqaw1805M5y1U2p1uT6RzhCA=;
	b=JSMEkDA98hD94DVG4K6exzL4n+4Lc7Ru3EsP2vj+za+lI8UPozRDPWw2qMsIn56aYyiG
	 rXNQpCR220beTBvaxVO6xOFxCiqOowLkK1wzYwwwkp2eNV8e9t9P0+YYZKKqehuUQfmm2
	 wDhtUbw//7EwtTC/7K1BUpR1hFiA9K5rZD81COMnzBG3VSCJ4NPhC3J2z6iVp6EB8ycNI
	 B3Y4QEwaUttsb2AFi0Ol64FdrVu5pqMundBeWseqePWu5pLEUOQS7H+ul83sbox0+WtKN
	 lipgTlCBQT1iwBkB/j8cHaz4yfn9u/YMue5f+639GW3DcII8ZHBPHVWZ7/ZRTqCCBsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I8ucOx/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A695B606A68A
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8ucOx/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3271F000DE;
	Wed, 30 Dec 2026 09:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622800;
	bh=c4LmC1HvHypS7wOqe3+sqaw1805M5y1U2p1uT6RzhCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I8ucOx/4ckECeCHgDQ2M0qQvfSg8tX/42B2Je+P1l863VLFGeiqMhmHqEZ7NNtB+I
	 hqzNBcomt8qxydDArhfzDngpHgrkJ3zE8LHn6392Rm6DmkRPz47Gr6FZaxOuk7khMv
	 du5CGCN959fGqgEw+Smc8qPqJBSMZUGtIRR4flGYeEgQNi13eVa0YGed5Up2+WsYla
	 3aNVv6zjtcigEcn3oHRWQ3IKlp4FbAYsH30/ub6IjPMijWSkpzLXpf+HNuYiu+xXbt
	 yl9oN54+ryiYXDRrkzWhYdS0hF+8Ry7IsBJALi8hr7SKlKafnJZCCEu9wpKzXDQ11R
	 a2TuwpuM4Tjhw==
Message-ID: <sashiko-outbox-292590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/5] powerpc/perf: Register a DTS-based PMU with
 the perf subsystem and expose events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shivani Nittor" <shivani@linux.ibm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230091413.516195-4-shivani@linux.ibm.com>
References: <20261230091413.516195-1-shivani@linux.ibm.com>
 <20261230091413.516195-4-shivani@linux.ibm.com>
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
Date: Wed, 30 Dec 2026 09:26:39 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] powerpc/perf: init_dts_pmu() omits PPC_FEATURE2_EBB
  advertisement
- [Medium] powerpc/perf: init_dts_pmu() ignores status =3D "disabled" on
  PMU nodes
- [Medium] powerpc/perf: dts_pmu hardcodes ISA 3.1 format attrs and
  60-bit validation
- [Medium] powerpc/perf: init_dts_pmu() drops POWER10 DD1 and POWER9
  DD2.x errata
- [Low] powerpc/perf: undocumented debug sysfs attribute dt/nr_pmc in
  dts_pmu
- [Low] powerpc/perf: inaccurate pmu-name comment and unused ctrl-regs
  SPR values
--

commit 0e5dd0cffef533bb9c28035afb874b151d42b967
Author: Shivani Nittor <shivani@linux.ibm.com>

powerpc/perf: Register a DTS-based PMU with the perf subsystem and expose e=
vents

This commit adds a device-tree-driven PMU driver for 64-bit Book3S PowerPC
that parses counters, control registers, and events from /pmus/pmu and
registers the PMU ahead of the built-in drivers.

> diff --git a/arch/powerpc/perf/dts_pmu.c b/arch/powerpc/perf/dts_pmu.c
> new file mode 100644
> index 0000000000000..7595baffbcae9
> --- /dev/null
> +++ b/arch/powerpc/perf/dts_pmu.c

[ ... ]

> +PMU_FORMAT_ATTR(event, "config:0-59");
> +PMU_FORMAT_ATTR(thresh_cmp, "config1:0-17");
> +
> +static struct attribute *pmu_dts_format_attrs[] =3D {
> +	&format_attr_event.attr,
> +	&format_attr_thresh_cmp.attr,
> +	NULL,
> +};

[Severity: Medium]
Does pmu_dts_format_attrs drop the standard PowerPC format qualifiers and
hardcode ISA 3.1 bit ranges?

Built-in POWER9/10/12 drivers expose qualifiers such as pmcxsel, mark,
combine, unit, pmc, cache_sel, thresh_sel, thresh_start, thresh_stop, and
sdar_mode under /sys/bus/event_source/devices/cpu/format/.  Userspace perf
event strings using those qualifiers break when dts_pmu replaces them.

On POWER9 (!CPU_FTR_ARCH_31), init_dts_pmu() also removes thresh_cmp
instead of exposing config:40-49, and leaves format/event as config:0-59
rather than config:0-51.

Likewise, parse_events() checks code >> 60 on POWER9, so DT events with
bits 52-59 set are exposed in sysfs even though is_event_valid() in
isa207-common.c rejects them with -EINVAL against p9_EVENT_VALID_MASK.

[ ... ]

> +static ssize_t nr_pmc_show(struct device *dev,
> +			   struct device_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%u\n", pmu_dts_nr_pmc);
> +}
> +
> +static DEVICE_ATTR_RO(nr_pmc);
> +
> +static struct attribute *pmu_dts_dt_attrs[] =3D {
> +	&dev_attr_nr_pmc.attr,
> +	NULL,
> +};
> +
> +static struct attribute_group pmu_dts_dt_group =3D {
> +	.name =3D "dt",
> +	.attrs =3D pmu_dts_dt_attrs,
> +};

[Severity: Low]
Should dt/nr_pmc be exposed as a sysfs attribute without ABI documentation?

The commit message describes nr_pmc as a debug attribute, but adding it to
pmu_dts_attr_groups creates a permanent sysfs ABI at
/sys/bus/event_source/devices/cpu/dt/nr_pmc without an entry under
Documentation/ABI/testing/.  If it is only for debugging, debugfs would be
more appropriate.

[ ... ]

> +	/*
> +	 * register_power_pmu() always registers the PMU with perf as "cpu";
> +	 * pmu-name is only used to identify this PMU in the kernel log.
> +	 */
> +	if (!of_property_read_string(np, "pmu-name", &str))
> +		strscpy(pmu_dts_name, str, sizeof(pmu_dts_name));

[Severity: Low]
Is this comment accurate about pmu-name only being used in the kernel log?

Because dts_pmu sets PPMU_ARCH_207S, register_power_pmu() attaches
pmu_caps_groups, and pmu_name_show() in arch/powerpc/perf/core-book3s.c
exposes ppmu->name to userspace at
/sys/bus/event_source/devices/cpu/caps/pmu_name.

Also, parse_ctrl_regs() stores parsed SPR numbers into mmcr_regs_sprs[]
and tracks mmcr_count, but those SPR numbers are never used to program any
MMCR SPRs and mmcr_count is never read outside parse_ctrl_regs().

[ ... ]

> +	np =3D of_find_node_by_path("/pmus/pmu");
> +	if (!np) {
> +		pr_debug("no /pmus/pmu node\n");
> +		return -ENODEV;
> +	}
> +
> +	if (!of_device_is_compatible(np, "ibm,power-pmu") ||
> +	    !cpu_has_feature(CPU_FTR_ARCH_300)) {
> +		of_node_put(np);
> +		return -ENODEV;
> +	}

[Severity: Medium]
Should init_dts_pmu() check of_device_is_available(np) before binding?

Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml allows
status =3D "disabled" on /pmus/pmu.  Because init_ppc64_pmu() calls
init_dts_pmu() before the built-in PMU drivers, ignoring a disabled status
prevents falling back to the built-in drivers.

The child lookup loop below in init_dts_pmu() also uses
for_each_child_of_node() without checking of_device_is_available(child),
unlike parse_events().

[ ... ]

> +	/* POWER9: no ISA 3.1 registers and no config1 */
> +	if (!cpu_has_feature(CPU_FTR_ARCH_31)) {
> +		dts_pmu.flags &=3D ~(PPMU_ARCH_31 | PPMU_P10 |
> +				   PPMU_HAS_ATTR_CONFIG1);
> +		pmu_dts_format_attrs[1] =3D NULL;
> +	}

[Severity: Medium]
Does init_dts_pmu() drop the POWER10 DD1 and POWER9 DD2.x silicon errata
workarounds when it preempts the built-in PMU drivers?

On POWER10 DD1, init_power10_pmu() sets PPMU_P10_DD1 so siar_valid() in
core-book3s.c does not require SIER_SIAR_VALID.  Without it,
record_and_restart() silently drops marked samples requesting
PERF_SAMPLE_IP.

On POWER9 Nimbus DD2.1 and DD2.2, init_power9_pmu() also installs
p9_dd21_bl_ev or p9_dd22_bl_ev into blacklist_ev, whereas dts_pmu leaves
blacklist_ev unset and allows broken errata events.

[ ... ]

> +	ret =3D register_power_pmu(&dts_pmu);
> +	if (ret) {
> +		pmu_dts_free_events();
> +		return ret;
> +	}
> +
> +	PERF_REG_EXTENDED_MASK =3D cpu_has_feature(CPU_FTR_ARCH_31) ?
> +		PERF_REG_PMU_MASK_31 : PERF_REG_PMU_MASK_300;
> +
> +	return 0;
> +}

[Severity: High]
Does init_dts_pmu() omit setting PPC_FEATURE2_EBB in
cur_cpu_spec->cpu_user_features2?

On Book3S 64-bit PowerPC, feat_enable_ebb() in
arch/powerpc/kernel/dt_cpu_ftrs.c leaves PPC_FEATURE2_EBB to the PMU init
code, and every built-in ISA 2.07+ driver sets it after
register_power_pmu() succeeds.  Because init_ppc64_pmu() returns early on
init_dts_pmu() success, userspace probing AT_HWCAP2 will treat EBB as
unsupported whenever /pmus/pmu is used.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091413.5161=
95-1-shivani@linux.ibm.com?part=3D3
