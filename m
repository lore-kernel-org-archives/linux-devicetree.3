Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623010;
	b=JUBumvU1HKoaZwbcf4Y+raz3kgErigJtq2TjBlYJM09ULpA3o7WvJfMK2tDrng5JIZL9
	 ZfAzpz4Mne5+Jxuu/ooTH8rwn5D22u7jSS0K0hybdpofDDXxvIcHaJDqWZ124KQmsmq3y
	 czXoIBsrmIcs1SjKV+a+nAJ6xtfIGqXs6Ejb/wNCjq8iEBLUb/g3OBuuRl7m2832z1cud
	 QA3ZnOiwaBcIFTH33Kfkee9k2PfL0Ima/feKNKcwPm+F12btMgFj6nxJqBHXr9rrydR/r
	 qTLfyG4YZEpQx3psoJ7oCkBV+0aOwCOHvw9pk8GA0n01D7A3ncfyUhl8JFz+Qyrzq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dO6VH09jlqNxkLiZKwxh9p/9OLKKssotymjdE4ujlM8=;
	b=24MGpFFaXoV+kDFI1o+nOLdSSYqAHxxmnHEyuzejUH9L+2cBY+LDj3zL00fTRtNZ5HQl
	 C9BSrZVoMFubsCN8G6q6e7PWfa3vbRE7/aYuOz2AND5jMaRQYxinYSaOL1BG/ghZgHLf8
	 qgKmE5PNyRDQgQZvgqvyZNv7DLLsE2FPUFHIid+BWhAxgPdJLiZjTBfvLANgwleLrGMj1
	 LIFc3zUVqxFpRdK0tfm5l8LAAloqtv5EQLIseKFLDTLwbFadWD/omjnUV3Vm9MAfR0KfI
	 ylJjt6xc/LUFF5NvPp55QYcFiVJGr/bI2SWQifk3ZGWOvmQZu3UR6i2QRTcaj0A4ClA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQhn1Ad6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957B9606A687
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQhn1Ad6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D17281F000DA;
	Wed, 30 Dec 2026 09:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623010;
	bh=dO6VH09jlqNxkLiZKwxh9p/9OLKKssotymjdE4ujlM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZQhn1Ad6e6ZnNN7KWVnjkFiR7ADSwWEzXGIgaFbgimgDmR3gpFhq4HJQaRZgKtGzc
	 qjnln4hWU5Fr1wAEsk0Tgd48elFfVHElwSFQn9nZscVriLKOFdC7oTP2nLhxwHyu08
	 O2pi/bvbFTOCatADCuPEaYdtKsufMFO2L8VCnTzX7u7ydHyy16Bgvj1XxZeavIY314
	 rM3Vhh+Od/eJQvdUgBgPvsSbIoIHAVF+nXQboH9w762HWfdbHX0ZgfHVR/x6aKf+iz
	 eZMjvyLaosc+bA8Uwav/O5vWWqHUU+24Bp6eE46tr11q+NJco5gKnBsDp86cvlmNAq
	 sSQhAvZfTfiwg==
Message-ID: <sashiko-outbox-292606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 4/5] powerpc/perf: Add DTS-based MMCR computation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shivani Nittor" <shivani@linux.ibm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230091413.516195-5-shivani@linux.ibm.com>
References: <20261230091413.516195-1-shivani@linux.ibm.com>
 <20261230091413.516195-5-shivani@linux.ibm.com>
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
Date: Wed, 30 Dec 2026 09:30:09 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] powerpc/perf: isa207_compute_mmcr_dts() omits MMCR2 privilege
  exclusion bits
- [High] powerpc/perf: isa207_compute_mmcr_dts() omits SDAR, BHRB IFM
  and gated fields
- [Low] powerpc/perf: silent fallback to bit 0 on malformed DT target
  properties
- [Low] powerpc/perf: missing lower bound on ibm,target-field-shift in
  DT parser
- [Low] powerpc/perf: inaccurate commit message claims and omitted
  MMCR0_C56RUN
--

commit 800e5bd50e8594cd45b6e571f9c669bf4764cc13
Author: Shivani Nittor <shivani@linux.ibm.com>

powerpc/perf: Add DTS-based MMCR computation

This commit parses the event-code-format device tree node to build MMCR
field mappings and adds isa207_compute_mmcr_dts() to compute MMCR values
from those mappings for the DTS PMU.

> DTS PMU Integration:
> - Adds dts_compute_mmcr() as the compute_mmcr callback for
>   the DTS-based PMU.
> - Enables ISA207 helper callbacks for memory data source,
>   memory weight and PMC disabling.
> - Configures the DTS PMU with the required Power10 PMU flags
>   and extended register capabilities.
> - Exposes the thresh_cmp format attribute through the PMU sysfs
>   interface.

[Severity: Low]
Is this section of the commit message accurate?

The ISA207 helper callbacks, Power10 PMU flags, extended register
capabilities, and thresh_cmp format attribute were already added in commit
"powerpc/perf: Register a DTS-based PMU with the perf subsystem and expose
events"; only .compute_mmcr changes in dts_pmu here.

Conversely, dts_compute_mmcr() unconditionally sets MMCR0_C56RUN in
mmcr->mmcr0, which changes PMC5/PMC6 counting behavior when CTRL[RUN] is 0
and is not mentioned in the commit message.

> diff --git a/arch/powerpc/perf/dts_pmu.c b/arch/powerpc/perf/dts_pmu.c
> index 7595baffbcae9..4389325ad0572 100644
> --- a/arch/powerpc/perf/dts_pmu.c
> +++ b/arch/powerpc/perf/dts_pmu.c
[ ... ]
> @@ -280,6 +296,137 @@ static int parse_ctrl_regs(struct device_node *pmu_=
np)
>  	return 0;
>  }
> =20
> +static int parse_event_code_format(struct device_node *pmu_np)
> +{
[ ... ]
> +		has_base =3D !of_property_read_u32(field_np, "ibm,target-field-base",
> +						 &f->target_field_base);
> +		has_pgm =3D !of_property_read_u32_array(field_np, "ibm,target-fields",
> +						      pgm, 2);
> +
> +		if (f->mmcr !=3D 4 && has_base) {

[Severity: Low]
Can a malformed ibm,target-fields or ibm,target-field-base property silently
fall back to programming bit 0 of the target MMCR?

of_property_read_u32() and of_property_read_u32_array() return -ENODATA for
an empty property and -EOVERFLOW for a truncated one (for example, a
single-cell ibm,target-fields), rather than -EINVAL for absence.  Collapsing
the return codes into booleans leaves both has_base and has_pgm false, so
execution falls through with f->pgm_start left at 0 instead of warning and
skipping the field.

Also, when f->mmcr !=3D 4 and both ibm,target-field-base and ibm,target-fie=
lds
are present, this branch silently ignores ibm,target-fields without warning,
unlike the MMCR4 branch.

> +			/* per-PMC field: shift =3D base - pmc * shift */
> +			if (of_property_read_u32(field_np, "ibm,target-field-shift",
> +						 &f->target_field_shift)) {
> +				pr_warn("%s: missing ibm,target-field-shift, skipped\n",
> +					f->name);
> +				continue;
> +			}
> +
> +			/* Only PMC1 to PMC4 are programmed through the event code */
> +			hi =3D (s64)f->target_field_base - f->target_field_shift;
> +			lo =3D (s64)f->target_field_base -
> +			     4 * (s64)f->target_field_shift;
> +			if (lo < 0 || hi + width > 64) {
> +				pr_warn("%s: target position out of range, skipped\n",
> +					f->name);
> +				continue;
> +			}

[Severity: Low]
Should this also reject target_field_shift =3D=3D 0 or target_field_shift <=
 width?

When ibm,target-field-shift is 0 (which violates the binding minimum of 1)
or smaller than width, hi and lo still pass the range check, causing
isa207_compute_mmcr_dts() to OR PMC1..PMC4 values into identical or
overlapping bit ranges of the target MMCR.

> diff --git a/arch/powerpc/perf/isa207-common.c b/arch/powerpc/perf/isa207=
-common.c
> index 2b3547fdba4a1..04a0792f24732 100644
> --- a/arch/powerpc/perf/isa207-common.c
> +++ b/arch/powerpc/perf/isa207-common.c
[ ... ]
> @@ -742,6 +743,132 @@ int isa207_compute_mmcr(u64 event[], int n_ev,
>  	return 0;
>  }
[ ... ]
> +	for (ev =3D 0; ev < n_ev; ev++) {
> +		pmc =3D pmc_arr[ev];
> +		hwc[ev] =3D pmc - 1;
> +
> +		for (i =3D 0; i < dts_field_count; i++) {
> +			struct dts_field_map *f =3D &dts_field_maps[i];
> +			u64 val;
> +			s64 shift;
> +
> +			val =3D extract_bits(event[ev], f->bits_start,
> +					   f->bits_end);
> +			if (f->is_pmc)
> +				continue;
> +
> +			if (pmc =3D=3D 5 || pmc =3D=3D 6)
> +				continue;
> +
> +			if (f->use_target_field_shift)
> +				shift =3D (s64)f->target_field_base -
> +					(s64)pmc * f->target_field_shift;
> +			else
> +				shift =3D f->pgm_start;
> +
> +			/* positions are validated at parse time; stay safe */
> +			if (shift < 0 || shift > 63)
> +				continue;
> +
> +			mmcr_val[f->mmcr] |=3D (val << shift);
> +		}
[ ... ]
> +		if (cpu_has_feature(CPU_FTR_ARCH_31) &&
> +		    ((pevents && pevents[ev] && has_branch_stack(pevents[ev])) ||
> +		     (event[ev] & EVENT_WANTS_BHRB)))
> +			mmcr_val[4] &=3D ~MMCRA_BHRB_DISABLE;
> +	}

[Severity: High]
Does switching dts_pmu.compute_mmcr to isa207_compute_mmcr_dts() regress
MMCRA[SDAR_MODE], EBB BHRB IFM, and conditionally gated MMCR fields?

First, mmcra_sdar_mode() is omitted.  Normal unmarked events with zero
sdar_mode (including PMC5/PMC6, which skip the field loop) leave
MMCRA[SDAR_MODE] at 0b00 instead of defaulting to MMCRA_SDAR_MODE_DCACHE on
POWER9+, and co-scheduling a marked event fails to clear MMCRA[SDAR_MODE] to
MMCRA_SDAR_MODE_NO_UPDATES.

Second, for EBB events with EVENT_WANTS_BHRB, MMCRA_BHRB_DISABLE is cleared
but EVENT_IFM is never copied to MMCRA_IFM_SHIFT.  power_pmu_enable() only
calls config_bhrb() when cpuhw->bhrb_users > 0, so EBB+BHRB events always
run with MMCRA[IFM] =3D 0b00.

Third, the field loop unconditionally ORs every non-PMC DT field without
unit =3D=3D 6 gating for POWER10 MMCR2[L2L3_SEL] or is_event_marked() gatin=
g for
MMCRA[SAMP_MODE/SAMP_ELIG].  Omitting L2L3_SEL from DT leaves unit-6 L2/L3
events unprogrammed, while defining either field ORs unconstrained bits from
non-unit-6 or unmarked events into MMCR2 or MMCRA.

[ ... ]
> +	mmcr->mmcr1 =3D mmcr_val[1];
> +	mmcr->mmcra =3D mmcr_val[4];
> +	mmcr->mmcr2 =3D mmcr_val[2];
> +	mmcr->mmcr3 =3D mmcr_val[3];

[Severity: High]
Does isa207_compute_mmcr_dts() omit the MMCR2 privilege and idle exclusion
bits (MMCR2_FCP, MMCR2_FCH, MMCR2_FCS, MMCR2_FCWAIT)?

Because dts_pmu sets PPMU_ARCH_207S, power_pmu_enable() skips setting MMCR0
privilege-exclusion freeze bits and relies on compute_mmcr() to populate
cpuhw->mmcr.mmcr2 from pevents[ev]->attr.exclude_*.

With those bits left zero, an unprivileged user under default
perf_event_paranoid =3D 2 who opens an event with exclude_kernel =3D 1 and
exclude_hv =3D 1 passes perf_allow_kernel(), yet PMCs continue counting and
sampling in kernel and hypervisor mode.

Commit "powerpc/perf: Add DTS-based event constraints" later in this series
restores MMCR2 exclusion programming, so this is a bisect-breaking
regression on this commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091413.5161=
95-1-shivani@linux.ibm.com?part=3D4
