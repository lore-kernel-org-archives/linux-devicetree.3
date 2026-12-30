Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622989;
	b=l8rI/LCzon2bem/YsrExgpXVbXNkS6S8OX/l4/UXfX4JTuc/m3xJpvouLe4tBTqj0FVB
	 ecMW97rC/i524VqgFyhUv9mE9iE15T+BFjgNpMwdK78xHePRDYTfWV0/3HDZIHFJAeepu
	 WFP0hzkYu49yEUrvu6MUNxmoXpT2ypNoKkAMajJzhomWYGxFUZ6Gzs0fN1lLEadM6Thp+
	 NdxrEJBuXjkRmYAEUaU823FgVzRitZcBiRhiEn5gdsP4uH3fPqj1yX3ATyV+k89BK5roS
	 m/LANtyOBc8231IYyfRIJeLQQLobSm8q/YXzll8Plm+aZFpeh4lSeN1U/iXx3f9ufNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9JytRHbtjPPTmiMv9KN6LBxXhajghdS1moG7sC/Bszg=;
	b=N4VV1HtuuVTmLueSp65XPt7g8gRL6E9Cs9gsokaqz7kdRudMEHL7ZQty4hUqu5oRufG9
	 EBkfLvDWdMgvcV5MwjBLRMGfBBbPXfhjBVlI2diN+NLwW4ir8KWywr7l3iD94d1wgrF6n
	 A0ertFMlQAHxy9ylOtmP6l2y32gFryoU5Uo2w0/UPKcbLs54xBWXZpwQ5NKL4VUAw+dI1
	 K/dSQiNQWzhfKuoeJH7FBaw7eSUavX/Qp9XuOOTnrhmuYL072jOLgYVGHFvgI3jzWfZ+g
	 1zC4I0Dsq4sdkS8p3ldWe5PWNikP250uTvREvqTYCNgiz90sg2eGixqruVlZqI5D19A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+gUQUe8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9DC606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+gUQUe8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 193D11F000DB;
	Wed, 30 Dec 2026 09:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622989;
	bh=9JytRHbtjPPTmiMv9KN6LBxXhajghdS1moG7sC/Bszg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m+gUQUe8PuFrDN3LOOJibHXm9lp9mBhjDPcRckVYIX0eyYAuseeyPqsXlswMdIg/c
	 bQJMIC+H5IneJFhPUbQRBz7vLSgS9+zeZK4iCFlEDMRLu18yp4E4YSt5vW9s0fwVv4
	 r5wibfj9KP9E2SiLYoJd+xSG7Qoo3zPGu5U6n4Xahr1tKhrSzjaXX+xGI8rdn4LlrH
	 gJ++WFWoNSHbQgCsJhQ8UY8vLjwVBcZhRchf8VClraDLZY02xEsg8emncAuy3hpbe/
	 wBnF0T8hljGYRfpKjCHkINPYfkIOrnZ/5ydabEgd9reLO3ZuUIlnbnzQp4rwNwvWiq
	 YDKD7R5eGgU8w==
Message-ID: <sashiko-outbox-292605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 5/5] powerpc/perf: Add DTS-based event
 constraints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shivani Nittor" <shivani@linux.ibm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230091413.516195-6-shivani@linux.ibm.com>
References: <20261230091413.516195-1-shivani@linux.ibm.com>
 <20261230091413.516195-6-shivani@linux.ibm.com>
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
Date: Wed, 30 Dec 2026 09:29:48 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] powerpc/perf: init_dts_pmu() fails to set PPC_FEATURE2_EBB in
  HWCAP2
- [High] powerpc/perf: omitted DT constraint nodes disable EBB/BHRB and
  conflict checks
- [Medium] powerpc/perf: stale group_constraint_mask/val in dts_pmu and
  pmu_dts_setup()
- [Medium] powerpc/perf: dts_check_attr_config() rejects exclude_hv on
  non-LPAR hosts
- [Medium] powerpc/perf: dts_check_attr_config() misses POWER9 reserved
  sample 0xC
- [Medium] powerpc/perf: PMC-less events ignore max_counter below 4 in
  DTS PMU
- [Medium] powerpc/perf: non-threshold events accept config1 and corrupt
  MMCRA
- [Low] powerpc/perf: missing mask overlap and thresh-cmp width checks
  in DT parser
--

commit 9a5ddcc3edf98dcc85ba0c6f5deabd6f62ea314a
Author: Shivani Nittor <shivani@linux.ibm.com>

powerpc/perf: Add DTS-based event constraints

This commit parses PMU event constraint descriptions from the device tree
and wires them into dts_pmu via isa207_get_constraint_dts(),
dts_check_attr_config(), dts_get_alternatives(), and MMCR2 privilege
filtering in isa207_compute_mmcr_dts().

> diff --git a/arch/powerpc/perf/dts_pmu.c b/arch/powerpc/perf/dts_pmu.c
> index 4389325ad0572..dea84abe8a08a 100644
> --- a/arch/powerpc/perf/dts_pmu.c
> +++ b/arch/powerpc/perf/dts_pmu.c

[ ... ]

> @@ -177,6 +182,79 @@ static int dts_compute_mmcr(u64 event[], int n_ev, u=
nsigned int hwc[],
>  	return ret;
>  }
> =20
> +/*
> + * Reject events the PMU cannot honour instead of silently counting
> + * something else: config1 bits beyond thresh_cmp, and exclude_* modes t=
hat
> + * the device tree does not list as supported.
> + */
> +static int dts_check_attr_config(struct perf_event *ev)
> +{
> +	const struct dts_privilege_constraints *priv =3D &dts_constraints.privi=
lege;
> +	u64 thr_cmp =3D 0;
> +
> +	/* config1 is only used from ISA 3.1 */
> +	if (cpu_has_feature(CPU_FTR_ARCH_31))
> +		thr_cmp =3D (u64)p10_EVENT_THR_CMP_MASK << p10_EVENT_THR_CMP_SHIFT;
> +
> +	if (ev->attr.config1 & ~thr_cmp)
> +		return -EINVAL;

[Severity: Medium]
Can a non-threshold event on ISA 3.1 pass non-zero attr.config1 bits here
and corrupt MMCRA?

isa207_get_constraint_dts() only validates and constrains thresh_cmp when
event_is_threshold() is true, whereas isa207_compute_mmcr_dts()
unconditionally ORs thresh_cmp_val() from attr.config1 into MMCRA for any
PMC1..4 event.  Co-scheduling a non-threshold event with non-zero config1
alongside a threshold event bypasses conflict detection and corrupts the
shared MMCRA threshold compare field, and also programs it when
dts_constraints.threshold.supported is false.

> +
> +	if ((ev->attr.exclude_user && !priv->user) ||
> +	    (ev->attr.exclude_kernel && !priv->kernel) ||
> +	    (ev->attr.exclude_hv && !priv->hv))
> +		return -EINVAL;

[Severity: Medium]
Will this reject exclude_hv on non-LPAR hosts when the device tree
privilege node omits hv?

power_pmu_event_init() calls ppmu->check_attr_config() before clearing
event->attr.exclude_hv when !firmware_has_feature(FW_FEATURE_LPAR).  On a
bare-metal system without an hv privilege node, standard perf events with
:u or :k modifiers that set exclude_hv will fail with -EINVAL unless this
check is gated on FW_FEATURE_LPAR.

> +
> +	/* Sample value 0x10 is reserved on P10/P11 */
> +	if (cpu_has_feature(CPU_FTR_ARCH_31)) {
> +		u64 val =3D (ev->attr.config >> EVENT_SAMPLE_SHIFT) &
> +			  EVENT_SAMPLE_MASK;
> +
> +		if (val =3D=3D 0x10)
> +			return -EINVAL;
> +	}
> +
> +	if (cpu_has_feature(CPU_FTR_ARCH_300))
> +		return isa3XX_check_attr_config(ev);

[Severity: Medium]
Does this miss the POWER9 reserved sample value 0xC?

power9_check_attr_config() rejects sample value 0xC because
isa3XX_check_attr_config() does not cover it.  On POWER9
(CPU_FTR_ARCH_300 without CPU_FTR_ARCH_31), a raw event with sample value
0xC will be accepted and programmed into MMCRA instead of returning
-EINVAL.

[ ... ]

> +	/* Shifts must be valid and the field must fit inside its mask */
> +	if (field->event_shift > 63 || field->constraint_shift > 63 ||
> +	    ((field->event_mask << field->constraint_shift) >>
> +	     field->constraint_shift) !=3D field->event_mask ||
> +	    ((field->event_mask << field->constraint_shift) &
> +	     ~field->constraint_mask)) {
> +		pr_err("%pOFn: invalid constraint field\n", np);
> +		bad_constraint =3D true;
> +	}

[Severity: Low]
Should parse_constraint_field() also reject masks that overlap reserved
adder bits 0..15 or previously parsed constraint fields?

dts_pmu fixes .add_fields and .test_adder to the ISA 2.07 layout, so a DT
constraint_mask overlapping bits 0..15 or another field silently corrupts
scheduling constraints instead of failing parse_constraints().

Similarly, on ISA 3.1, isa207_get_constraint_dts() writes an 11-bit value
from p10_thresh_cmp_val() masked with cmp->constraint_mask, so validating
thresh-cmp only against the 10-bit event_mask allows a narrower
constraint_mask to silently drop bit 10 of the encoded threshold compare
value.

[ ... ]

> +	child =3D of_get_child_by_name(np, "pmc-constraints");
> +	if (child) {
> +		if (of_property_read_u32(child, "max-counter",
> +					 &dts_constraints.max_counter))
> +			pr_warn("no max-counter, using %u\n",
> +				dts_constraints.max_counter);
> +
> +		if (dts_constraints.max_counter >
> +		    min_t(u32, dts_pmu.n_counter, DTS_MAX_PMC)) {
> +			dts_constraints.max_counter =3D
> +				min_t(u32, dts_pmu.n_counter, DTS_MAX_PMC);
> +			pr_warn("max-counter too large, using %u\n",
> +				dts_constraints.max_counter);
> +		}

[Severity: Medium]
Can PMC-less events bypass max-counter when the device tree sets it below
4 (or to 0)?

isa207_get_constraint_dts() always passes pmc =3D=3D 0 through the
max_counter check and tests the NC adder against the hardcoded 4-counter
ISA207_TEST_ADDER, and isa207_compute_mmcr_dts() loops pmc from 1 to 4
without checking dts_constraints.max_counter.  Scheduling more than
max_counter PMC-less events will therefore program counters above the DT
limit.

Rejecting max_counter =3D=3D 0, adjusting the NC bias in dts_pmu.test_adder
for min(max_counter, 4), and capping the dynamic PMC loop in
isa207_compute_mmcr_dts() to min(4U, dts_constraints.max_counter) would
enforce the limit.

[ ... ]

> +	child =3D of_get_child_by_name(np, "ebb");
> +	if (child) {
> +		parse_constraint_field(child, &dts_constraints.ebb);
> +		dts_constraints.require_pmc_for_ebb =3D
> +			of_property_read_bool(child, "require-pmc");
> +		of_node_put(child);
> +	}
> +
> +	child =3D of_get_child_by_name(np, "bhrb");
> +	if (child) {
> +		parse_constraint_field(child, &dts_constraints.bhrb);
> +		dts_constraints.bhrb_requires_ebb =3D
> +			of_property_read_bool(child, "requires-ebb");
> +		of_node_put(child);
> +	}

[Severity: High]
Does omitting optional constraint nodes in the device tree silently
disable EBB, BHRB, and shared-register conflict checks?

The binding in Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
only requires pmc-constraints, and its Power10 example omits ebb, bhrb,
cache, l1-qualifier, and radix-scope.  Leaving those fields zeroed and
booleans false when absent breaks several invariants while dts_pmu and
isa207_compute_mmcr_dts() still accept and program the corresponding
event bits:

- Without ebb, CNST_EBB_MASK and require_pmc_for_ebb are disabled.
  Because group_can_go_on() only checks the task context's own active
  list, a task-pinned exclusive EBB event can be co-scheduled with a
  CPU-wide non-EBB event, breaking core-book3s.c's EBB exclusivity
  invariant (is_ebb_event(cpuhw->event[0])), and EBB events with pmc =3D=3D=
 0
  are no longer rejected.

- Without bhrb, bhrb_requires_ebb is false, so an unprivileged user can
  open a non-EBB, non-branch-stack raw event with EVENT_WANTS_BHRB set.
  isa207_compute_mmcr_dts() clears MMCRA_BHRB_DISABLE on ISA 3.1 without
  incrementing cpuhw->bhrb_users, so power_pmu_sched_task() never issues
  PPC_CLRBHRB on context switch.

- Without cache, l1-qualifier, radix-scope, sample, or thresh-cmp,
  apply_constraint() ORs zero masks, allowing conflicting shared-register
  fields to be silently bitwise-ORed together in isa207_compute_mmcr_dts().

[ ... ]

> @@ -553,6 +878,17 @@ static int pmu_dts_setup(struct device_node *np)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D parse_constraints(np);
> +	if (ret)
> +		return ret;

[Severity: High]
Does init_dts_pmu() forget to set PPC_FEATURE2_EBB in
cur_cpu_spec->cpu_user_features2 after register_power_pmu()?

feat_enable_ebb() in dt_cpu_ftrs.c leaves PPC_FEATURE2_EBB unset for PMU
init code to advertise, and init_ppc64_pmu() skips all built-in PMU
drivers once init_dts_pmu() succeeds.  Without setting PPC_FEATURE2_EBB,
userspace loses the EBB bit in AT_HWCAP2 on systems booting with a
/pmus/pmu node, breaking EBB users and selftests that probe HWCAP2.

> +
> +	if (dts_constraints.cache_pmc4.constraint_mask) {
> +		dts_pmu.group_constraint_mask =3D
> +			dts_constraints.cache_pmc4.constraint_mask;
> +		dts_pmu.group_constraint_val =3D
> +			dts_constraints.cache_pmc4.constraint_mask;
> +	}

[Severity: Medium]
Can stale group_constraint_mask and group_constraint_val bits remain
armed when cache-pmc4 is absent or on ISA 3.1?

dts_pmu statically sets both fields to CNST_CACHE_PMC4_MASK /
CNST_CACHE_PMC4_VAL (bit 54), while isa207_get_constraint_dts() never
applies cache_pmc4 on CPU_FTR_ARCH_31 and applies 0 when it is omitted.
If a device tree reuses bit 54 for another constraint field,
power_check_constraints() masks that bit out of per-event conflict checks
and rejects valid events whose value in bit 54 is 0.

Clearing group_constraint_mask and group_constraint_val unless
!cpu_has_feature(CPU_FTR_ARCH_31) and cache_pmc4.constraint_mask is
non-zero would keep them in sync with isa207_get_constraint_dts().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091413.5161=
95-1-shivani@linux.ibm.com?part=3D5
