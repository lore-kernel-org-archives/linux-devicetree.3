Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943613;
	b=hCBDcowPkmrnzNV5JCKID4p35XofFOpN5vcjsVVmBbIf5WBn0Ub53nPKvBA19EAgN8Q1
	 hgJd5d8VD8fPX85VE/VnLde8+OE8q4mDEmpwqOk/K9buoW7h3fmAOe6eFppA49He12L7W
	 GS9+GszZ3OUrXpU9Ia0tdfEpumn6nPAMiureDum1VNOhVSa8yIZ+S45QnZ6Fl5/mIA0Rd
	 tlHfWP8NWCJrHY9tz7Fl034wdmWCSLACdnUU/QvPm4Elyztngy+5IUUjstTCv5+JQhze4
	 NFtAvVRWJYtCEKd+K6Y2kHIzMIVV8bAhlKuyftiVkzvkBwWJNP9WE0zF1dtceXDwEoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jLAIn/E/HN69boWbr3Up4f4pR2XESSr3HU1A4hBw49o=;
	b=K5BGgwTJdDCt5FQCYguLkpLOUAZhCk7I91lYrgiE4kp04kkyRJeTW4Q1IG9dhmF/wzCn
	 wF+rYH8h1P0c8jOxmZtGu7zwrKLLaDcWk0ATL7mJXfAQoOJVxhT6gwOLwcxryaTCOgpjP
	 orxVnmrhk4KQ8rutn0z10qx40Q5KH96ovSE2xJEaptJzIBs8tmim3qBn/NGuQeSCiQniu
	 JUvpatQAr4zSq1Yotqv+4L5ZG6Iu2lJlBBtUV86NG+6HcqNNvt7ASiLi+Q9kCemrI9gtT
	 AYGCt34P9t0ERTrmpcefEiIy1/30jXhOrdqh7rm0dYSi1u8HfIz/8UO2BIlxAiFHqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nklwhCzm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D5F606A337
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nklwhCzm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38281F000D9;
	Tue, 22 Dec 2026 12:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943612;
	bh=jLAIn/E/HN69boWbr3Up4f4pR2XESSr3HU1A4hBw49o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nklwhCzmbAWvrIkTQyZWZZnY07zlbDwZyeUYleQh/aqdaYpgnHB2ThCnbk5C/s9Yv
	 WyxlHI1Z2Ra4a9XaTpT1n0xBW7hOqZim+JmRYOSORp/AUpNDeJYU7zlyQ5x22+f8uU
	 Hwv5ZWzP39nCCyTXL0+HAbXi4MaZ/sDp2gWjjSgJwbisUsT2AGwBI4gVC2+VXLb7Xj
	 nV0D00d00MyayrovKSWJX/EtZQStjsNykoNvaiAFLS6V/iRZEJqn3fNc4M713UmJfM
	 rA1kCl6mQact0u9Y6vm7eP4mrLecNeFk2ztELjSVTOMtfiTnmCnZXQ9xPZgKEToicG
	 Zz0oO6OD/p40A==
Message-ID: <sashiko-outbox-284300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] EDAC/riscv-reri: Add RISC-V RERI error bank
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222122507.3572-3-lianfeng.ouyang@starfivetech.com>
References: <20261222122507.3572-1-lianfeng.ouyang@starfivetech.com>
 <20261222122507.3572-3-lianfeng.ouyang@starfivetech.com>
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
Date: Tue, 22 Dec 2026 12:46:51 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] edac/riscv-reri: dropped or undercounted CEs in
  riscv_reri_check_record()
- [Medium] edac/riscv-reri: torn status read on retry limit in
  riscv_reri_read_status()
- [Medium] EDAC/riscv-reri: writeq() to RERI_RECORD_STATUS clobbers
  hardware CEC
- [Medium] edac/riscv-reri: riscv_reri_probe() ignores DT clocks and
  resets
- [Low] edac/riscv-reri: stale injected flag on retry in
  riscv_reri_check_record()
- [Low] edac/riscv-reri: split writeq() enables ELSE before EID in
  riscv_reri_inject()
- [Low] edac/riscv-reri: premature injected flag clear in
  riscv_reri_inject()
- [Low] EDAC/riscv-reri: prolonged IRQ-off lock in
  riscv_reri_check_records()
- [Low] EDAC/riscv-reri: unverified EID write in riscv_reri_inject()
--

commit 99d6a5628e8c11c82eb71189a5c9700dcc695be4
Author: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

EDAC/riscv-reri: Add RISC-V RERI error bank driver

This commit adds an EDAC driver for RISC-V RAS Error-record Register
Interface (RERI) v1.0 error banks, exposing one EDAC block per error
record and optional debugfs error injection.

> diff --git a/drivers/edac/riscv_reri_edac.c b/drivers/edac/riscv_reri_eda=
c.c
> new file mode 100644
> index 0000000000000..13cb7d5da8b9f
> --- /dev/null
> +++ b/drivers/edac/riscv_reri_edac.c

[ ... ]

> +static u64 riscv_reri_read_status(struct riscv_reri_device *reri,
> +				  unsigned int idx)
> +{
> +	void __iomem *reg =3D reri->base + RERI_RECORD_STATUS(idx);
> +	u32 lo, hi, prev;
> +	unsigned int i;
> +
> +	hi =3D readl(reg + 4);
> +	for (i =3D 0; i < RERI_MAX_READS; i++) {
> +		prev =3D hi;
> +		lo =3D readl(reg);
> +		hi =3D readl(reg + 4);
> +		if (hi =3D=3D prev)
> +			break;
> +	}
> +
> +	return (u64)hi << 32 | lo;
> +}

[Severity: Medium]
Can riscv_reri_read_status() return a torn status value when CEC keeps
incrementing across all RERI_MAX_READS iterations?

If hi !=3D prev on the final iteration and CEC wrapped from 0xffff to 0x0000
between reading lo and hi, the returned value pairs post-wrap cec =3D=3D 0
with pre-wrap ceco =3D=3D 0.

In riscv_reri_check_record(), (u16)(cec - record->last_cec) already counts
that wrap while leaving CECO set in hardware and record->ceco_counted
false.  The next check then sees CECO set with cec >=3D 0 and adds
RERI_CEC_OVERFLOW (65536) phantom corrected errors.

[ ... ]

> +		/* Updated while it was read, read the new error instead */
> +		status =3D riscv_reri_read_status(reri, idx);
> +		if (!(status & RERI_STATUS_RDIP))
> +			continue;

[Severity: Low]
Should this retry path clear record->injected when hardware clears
RERI_STATUS_RDIP?

If a real hardware error overwrites an injected error while it is being
read, continuing leaves record->injected set to true.  When the
overwriting error is later decoded by riscv_reri_error_encoding(), a
vendor custom error code matching 0x40 or 0x42 will be misreported as a
manually injected error.

[ ... ]

> +		if (!(status & RERI_STATUS_V))
> +			writeq(status & ~RERI_STATUS_CECO, status_reg);
> +
> +		/*
> +		 * ceco is still set if hardware dropped the write. It is also
> +		 * set if cec wrapped around again since status was read, that
> +		 * overflow is not accounted for yet.
> +		 */
> +		recheck =3D riscv_reri_read_status(reri, idx);
> +		record->ceco_counted =3D (recheck & RERI_STATUS_CECO) &&
> +				       FIELD_GET(RERI_STATUS_CEC, recheck) >=3D cec;

[Severity: Medium]
Can clearing RERI_STATUS_CECO with writeq() clobber concurrent hardware
increments to RERI_STATUS_CEC?

RERI_STATUS_CEC lives in the upper 32 bits of status_reg while
RERI_STATUS_CECO and all logged error fields are in the lower 32 bits.
Because hardware can increment CEC while status.v is 0, writing back the
full 64-bit status overwrites any CEs counted since status was read.

If writeq() is split low-then-high and CEC wraps from 0xffff to 0x0000
between the two 32-bit writes, the high write rolls CEC back to 0xffff
while CECO stays set.  The recheck then sees CEC >=3D 0xffff with CECO set
and marks ceco_counted true, permanently losing that 65536-CE overflow.

riscv_reri_inject() has the same issue when writing status_reg while
RERI_CONTROL_ELSE is cleared and RERI_CONTROL_CECE stays enabled.  Using
writel(lower_32_bits(...), status_reg) at both sites avoids touching CEC.

[ ... ]

> +	/* A logged CE that cec did not count, e.g. an injected one */
> +	if (ce_logged && !ce_count && !record->logged_ce_counted)
> +		ce_count =3D 1;
> +
> +	/*
> +	 * The record is still valid if hardware kept updating it while it was
> +	 * read. Its error is reported by the next check, but a CE is already
> +	 * counted from cec now.
> +	 */
> +	record->logged_ce_counted =3D !!(status & RERI_STATUS_V);

[Severity: Medium]
Can setting record->logged_ce_counted unconditionally when RERI_STATUS_V
remains set silently drop a pending CE?

On a bank where CEC does not count logged CEs (for example, when optional
CECE is unimplemented), a burst that keeps RERI_STATUS_V set through all
RERI_MAX_READS iterations leaves ce_count =3D=3D 0 yet still sets
record->logged_ce_counted =3D true.  When the next check drains that pending
CE, !record->logged_ce_counted is false and the CE is dropped.

Also, tracking drained CEs with a boolean ce_logged (and ignoring
RERI_STATUS_MO) collapses multiple uncounted CE records drained in a
single check into a count of 1.

[ ... ]

> +static bool riscv_reri_check_records(struct riscv_reri_device *reri)
> +{
> +	bool handled =3D false;
> +	unsigned int i;
> +
> +	guard(spinlock_irqsave)(&reri->lock);
> +
> +	for (i =3D 0; i < reri->total_record; i++)
> +		handled |=3D riscv_reri_check_record(reri, i);
> +
> +	return handled;
> +}

[Severity: Low]
Does holding reri->lock with local IRQs disabled across all records in
riscv_reri_check_records() introduce unnecessary polling overhead and
latency?

A bank can have up to 63 records, and on every 1 Hz poll
riscv_reri_check_record() unconditionally runs readq(control_reg) for
every healthy record even though control is only used when RERI_STATUS_V
is set.  During multi-record error bursts, riscv_reri_log_error_info()
and edac_device_handle_*_count() also emit console messages while IRQs
remain disabled for the whole bank.

Moving readq(control_reg) under the RERI_STATUS_V check, locking per
record, and logging diagnostics outside the spinlock would avoid the
wasted MMIO reads and bound IRQ-off latency.

[ ... ]

> +	control =3D readq(control_reg);
> +	if (control & RERI_CONTROL_EID)
> +		reri->records[idx].injected =3D false;
> +	control &=3D ~RERI_CONTROL_EID;
> +	writeq(control & ~RERI_CONTROL_ELSE, control_reg);
> +
> +	status =3D riscv_reri_read_status(reri, idx);
> +	if (status & RERI_STATUS_V) {
> +		writeq(control, control_reg);
> +		return -EBUSY;
> +	}

[Severity: Low]
Can clearing reri->records[idx].injected before stopping EID and checking
RERI_STATUS_V misdecode a prior injection on the -EBUSY path?

If the earlier injection's EID countdown expires between readq(control_reg)
and writeq(control & ~RERI_CONTROL_ELSE, control_reg), hardware sets
RERI_STATUS_V and this function returns -EBUSY with injected already
cleared.  The subsequent check then reports the completed injected error
as "Unspecified custom error".

[ ... ]

> +	reri->records[idx].injected =3D true;
> +
> +	/*
> +	 * The record becomes valid once eid has counted down to zero. An UE
> +	 * is then signalled, a CE is picked up by the next poll.
> +	 */
> +	control |=3D FIELD_PREP(RERI_CONTROL_EID, RERI_EID_MAX);
> +	writeq(control, control_reg);

[Severity: Low]
On 32-bit builds or split 32-bit buses, can writeq(control, control_reg)
re-enable RERI_CONTROL_ELSE before arming RERI_CONTROL_EID?

Because the driver includes io-64-nonatomic-lo-hi.h, RV32 expands writeq()
to lo_hi_writeq(), which writes the low word (RERI_CONTROL_ELSE) before
the high word (RERI_CONTROL_EID).  A real hardware error arriving between
the two writes can overwrite the prepared status_reg and set
RERI_STATUS_V, leaving EID at 0 while record->injected stays true.

Writing the upper 32-bit word (EID) before the lower 32-bit word (ELSE)
closes that window.

> +
> +	return 0;
> +}

[Severity: Low]
Should riscv_reri_inject() read back control_reg and status_reg to verify
that hardware supports optional RERI_CONTROL_EID?

On a generic riscv,reri bank where EID is hardwired to 0, the write is
ignored, debugfs silently returns 0, and record->injected stays true
indefinitely.  When a real hardware error later sets RERI_STATUS_V with
EID =3D=3D 0, riscv_reri_check_record() does not clear record->injected and
misdecodes vendor custom error codes 0x40 or 0x42 as manual injections.

If neither RERI_CONTROL_EID nor RERI_STATUS_V is set on readback, clearing
record->injected and returning -EOPNOTSUPP would handle unsupported banks.

[ ... ]

> +	base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	ret =3D of_property_read_string(dev->of_node, "label", &bank_name);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to read label\n");
> +
> +	count =3D riscv_reri_count_records(dev, base);

[Severity: Medium]
Can riscv_reri_probe() fault on unclocked or reset-held registers, or have
clk_disable_unused() gate the bank clock out from under the polling driver?

Documentation/devicetree/bindings/edac/riscv,reri.yaml defines optional
clocks and resets for riscv,reri (and requires both for
starfive,jhb100-reri) without requiring the clock provider to set
CLK_IS_CRITICAL or CLK_IGNORE_UNUSED.  Because riscv_reri_probe() never
enables the clock or deasserts the reset, a platform where firmware leaves
them off will fault in riscv_reri_count_records(), and on any platform
without CLK_IS_CRITICAL or CLK_IGNORE_UNUSED, late_initcall_sync
clk_disable_unused() will gate the clock while riscv_reri_check() keeps
polling MMIO.

Acquiring and enabling optional clocks and deasserting optional resets in
probe (without asserting the reset or disabling them on unbind) avoids
both failures while still letting the bank record errors when unbound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122507.3572=
-1-lianfeng.ouyang@starfivetech.com?part=3D2
