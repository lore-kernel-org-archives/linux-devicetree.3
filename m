Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234888;
	b=UKR5cefLi1co0z+FnMCbZmtB+oaMdnkmAApgX0U48pBBBEw+SXAgtF7dZmjOg5ynnEkR
	 k3+4OvlPuZq22xLYhngN2FwATdpyJwXhdDvba5OTxGI5XHuUy7phn/MovKF3PDA3fNtPH
	 YFktu8uMAeOPWWQhDVMnkLZd99LJz1v5RCnLLxu0Jyz1zLhRbBbN2JDAO9byIIv3QrWgM
	 jasWdHf3xXh4WOeoNDCkrfe9MKPHHTo0cZj8WWpKLlTRsdYYPpe1EDsOF3rlnZnH7o6SH
	 oWIkJl78nZZAiBtMk9ITD0r3mKiOQo9mgLGaDf0q1yQQJGXRts2RnGRn8sas8j88WWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HquqALOw7VNSIc4Hgqvv+TfwZt6wNmhJsRwmwYL4BBA=;
	b=kO+y5wv0nlqCRZ8nPVUKnwzhFmtjjdJGnDBgikko2WwNOi1fhsvBL+VL0p8LSi6vOmX9
	 UFT7rG5ql4XFDQ+P58ebb+BD9kxOcmu7Gem3h8cZmBRZvUkEjgeXaDoZ6cpnPj6y0WCMF
	 d5h/jfiTpSJb2qRcmquAfHYv+KRHvnzUeIpT7C8SNIk3LyFGoAozxD1WOvo0gisEKEKji
	 Kxh3nZQeeArbcpT5CuNQR7cWnko7JZjDDcbfZUF6T/A0GtHTnH286E/OpPz4eFALer60o
	 hYaqfr7Uhqtp3v4k2fF5/3ktEpzq7n4QTKpAXzB2CsomUYHpDtHAvnuTWVwJMvB827g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbxUNhce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17953606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbxUNhce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8658C1F00936;
	Mon, 14 Dec 2026 07:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234887;
	bh=HquqALOw7VNSIc4Hgqvv+TfwZt6wNmhJsRwmwYL4BBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SbxUNhcetNE0/1A/3RGHYw0rPV4i4YWGFSqYmyB0dwZLWSYFVRshJAw2nErjb22b3
	 7axz9zA35sbCI1+tI0o3G0Ib4DQKoh/Hui2aJFfQSE35h7cqf28mMqw1dXV7c98U5+
	 1oVen6eKGBFpo9PHoYjSRRd1GlJq+iqST4m6dJ0Ycnbd5Gd9Ih8yuQCOlhRE4reW0t
	 NZvCJ/ttAv9bXpa9or2zQS+yFiEBWSHOlhThdQcp1fTvRPCNnGFP4chqAs/WCQFLvU
	 UZL/QqQY+eRIht03JPp1zMkI+9R2GQqVy32RxKGBfwN32z9W7IQFnyElHQt+IUeRz8
	 p9F9/sZEtNgeA==
Message-ID: <sashiko-outbox-268039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] EDAC/riscv-reri: Add RISC-V RERI error bank
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214073629.3042-3-lianfeng.ouyang@starfivetech.com>
References: <20261214073629.3042-1-lianfeng.ouyang@starfivetech.com>
 <20261214073629.3042-3-lianfeng.ouyang@starfivetech.com>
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
Date: Mon, 14 Dec 2026 07:54:47 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] edac/riscv-reri: non-atomic 64-bit MMIO tearing on 32-bit
  platforms
- [Medium] EDAC/riscv-reri: riscv_reri_probe() ignores DT clocks and
  resets
- [Low] edac/riscv-reri: riscv_reri_check_record() returns false after
  clearing CECO
- [Low] edac/riscv-reri: unused write-only bank_name field in
  riscv_reri_device
- [Low] edac/riscv-reri: stale record->injected flag when injection is
  cancelled
- [Low] EDAC/riscv-reri: race in riscv_reri_check_record() can lose CECO
  overflow
- [Low] EDAC/riscv-reri: riscv_reri_check_record() double-counts CE
  after max reads
--

commit df762c981c5edd1d31a88aaf424137dccec8d5be
Author: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

EDAC/riscv-reri: Add RISC-V RERI error bank driver

This commit adds an EDAC driver for RISC-V RAS Error-record Register
Interface (RERI) error banks, exposing each error record as an EDAC device
block and reporting corrected and uncorrected errors via interrupts and
polling.

> diff --git a/drivers/edac/riscv_reri_edac.c b/drivers/edac/riscv_reri_eda=
c.c
> new file mode 100644
> index 0000000000000..c736fab24225d
> --- /dev/null
> +++ b/drivers/edac/riscv_reri_edac.c

[ ... ]

> +struct riscv_reri_device {
> +	void __iomem *base;
> +	const char *bank_name;
> +	const char **record_name;

[Severity: Low]
Is bank_name in struct riscv_reri_device still needed?  riscv_reri_probe()
assigns it, but nothing in the driver ever reads it.

[ ... ]

> +	/* cec keeps counting no matter what the record holds, it wraps around =
*/
> +	cec =3D FIELD_GET(RERI_STATUS_CEC, status);
> +	ce_count =3D (u16)(cec - record->last_cec);
> +
> +	if (!(status & RERI_STATUS_CECO)) {
> +		record->ceco_counted =3D false;
> +	} else {
> +		/*
> +		 * The counter wrapped around. Unless it ended up below its
> +		 * last value, the difference does not show the wrap.
> +		 */
> +		if (!record->ceco_counted && cec >=3D record->last_cec)
> +			ce_count +=3D RERI_CEC_OVERFLOW;

[Severity: Medium]
Can readq() and writeq() tear on 32-bit RISC-V here?

EDAC_RISCV_RERI depends on RISCV || COMPILE_TEST without requiring 64BIT,
so on 32-bit RISC-V readq() falls back to lo_hi_readq(), which reads the
low 32-bit word (containing RERI_STATUS_CECO) before the high 32-bit word
(containing RERI_STATUS_CEC).  If CEC wraps from 0xFFFF to 0x0000 between
the two reads, this sees CECO clear with CEC equal to 0x0000, leaves
ceco_counted false, and updates last_cec to 0; the next check then sees
CECO set with cec >=3D last_cec and reports 65,536 phantom corrected errors.

The same lo_hi_readq() tear in riscv_reri_init_records() can initialize
last_cec to 0 with ceco_counted false while CECO is set in hardware.  In
riscv_reri_inject(), lo_hi_writeq() writes RERI_CONTROL_ELSE in the low
word before RERI_CONTROL_EID in the high word, re-enabling hardware logging
before arming the injection countdown.

> +		/*
> +		 * ceco is cleared by writing the status register. Hardware
> +		 * only accepts the write while the record is invalid, so a
> +		 * corrected error that is logged in between makes hardware
> +		 * drop the write instead of losing the new count.
> +		 */
> +		if (!(status & RERI_STATUS_V))
> +			writeq(status & ~RERI_STATUS_CECO, status_reg);

[Severity: Low]
Can riscv_reri_irq_handler() return IRQ_NONE after clearing RERI_STATUS_CECO
here?

riscv_reri_init_records() initializes ceco_counted from hardware without
clearing a pre-existing CECO bit.  Once riscv_reri_enable_signals() enables
the low-priority signal, a record with CECO set and V clear asserts the lp
interrupt, and riscv_reri_check_record() clears CECO via writeq() while
skipping the V loop with ce_count equal to 0, returning false.  Setting
handled =3D true when CECO is cleared would avoid the spurious IRQ_NONE.

> +		record->ceco_counted =3D !!(readq(status_reg) & RERI_STATUS_CECO);
> +	}
> +
> +	record->last_cec =3D cec;

[Severity: Low]
Can re-reading status_reg here lose a fresh CE counter overflow?

If status has V clear, CECO set, and CEC equal to 0xFFFF, the writeq()
clears CECO while CEC remains 0xFFFF.  If a corrected error arrives before
the readq(status_reg), hardware wraps CEC to 0x0000 and sets a new CECO,
causing this code to mark ceco_counted true while saving the pre-wrap
0xFFFF in record->last_cec.  If 65,535 more CEs arrive before the next
check, ce_count is 0 and ceco_counted suppresses RERI_CEC_OVERFLOW, losing
65,536 corrected errors.

> +	/* A logged CE that was not counted, e.g. an injected one */
> +	if (ce_logged && !ce_count)
> +		ce_count =3D 1;
> +
> +	if (ce_count) {
> +		handled =3D true;
> +		edac_device_handle_ce_count(edac_dev, ce_count, 0, idx, ce_msg);
> +	}

[Severity: Low]
Can this fallback double-count a hardware CE when the RERI_MAX_READS loop
exits with RERI_STATUS_V still set?

If a new CE updates the record on the last iteration, the loop exits while
the record stays valid in hardware, but status already holds the
incremented CEC so this call counts it and advances record->last_cec.  On
the next check, draining that still-valid record sets ce_logged with
ce_count equal to 0 if no further CEs occurred, and this fallback reports
the same CE a second time.

[ ... ]

> +	/*
> +	 * Keep hardware from logging into the record while it is written,
> +	 * and stop an injection that is still counting down.
> +	 */
> +	control =3D readq(control_reg) & ~RERI_CONTROL_EID;
> +	writeq(control & ~RERI_CONTROL_ELSE, control_reg);
> +
> +	status =3D readq(status_reg);
> +	if (status & RERI_STATUS_V) {
> +		writeq(control, control_reg);
> +		return -EBUSY;
> +	}

[Severity: Low]
Does returning -EBUSY here leave reri->records[idx].injected set after
cancelling a pending injection?

If a prior injection is still counting down and a real hardware error sets
RERI_STATUS_V before RERI_CONTROL_ELSE is cleared, clearing
RERI_CONTROL_EID cancels the countdown while injected remains true, so a
real error with vendor custom code 0x40 or 0x42 will be misdecoded as a
manually injected error.  The same happens in riscv_reri_check_record()
when a real error sets RERI_STATUS_V during an active countdown, since
masking RERI_CONTROL_EID cancels the injection without clearing
record->injected.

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
Can ignoring the DT clocks and resets here allow clk_disable_unused() to
gate the bank clock while the driver is bound, or cause MMIO faults during
probe?

Because riscv_reri_probe() never enables the optional clock described by
the riscv,reri binding, clk_disable_unused() will disable any clock with
enable_count =3D=3D 0 unless the clock provider sets CLK_IGNORE_UNUSED or
CLK_IS_CRITICAL, halting error recording or breaking riscv_reri_check().
Platforms where firmware leaves the clock gated or reset asserted, or where
probe runs before the clock or reset provider, would also hit uninitialized
MMIO in riscv_reri_count_records().

Calling devm_clk_get_optional_enabled() and deasserting any optional reset
without re-asserting it on unbind avoids both issues while still letting a
CLK_IS_CRITICAL clock stay enabled across unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214073629.3042=
-1-lianfeng.ouyang@starfivetech.com?part=3D2
