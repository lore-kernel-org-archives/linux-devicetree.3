Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720189;
	b=PVldoA7+wMnLQGGhIWwRabiTPFNZIeeKQbwsDoa3B/VSWMe78viRZ0nb6fXOpqU4eWPx
	 PwBmUHwAyToUoYtv7JxF+ElKQPj7LHdtc6gq4P4/OQP2lUl2zlkV4bIqBVLfkQcKqUdi5
	 Zon1LWdkDgwpn2qle7qOfNbt0ApWiV1wvPMoPsRnzmmI5h5htZL8ChW9Xu/rL5ClOozow
	 V5XHaQFVX1oc10jKL/ReScATxx1b6JrJ5+F9RiN66+lB3rcLtgpjK5ME0wonsMFl/hjIC
	 iaccXST5Fxv7RN94xq9RFBphSABnjI2Ekb2J5j/p1e+Qo5mt4k8+rJZz+cJKcD5lMxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BuWCtrRYiX1BjoEXx5rRr0jto/U02HTlOeFQCdChYtE=;
	b=LXLRMAA+Yqz1qUBlqwKby4a/kWF3V7N85b/bzDYkDDP9FVrG1l9W9iFHaJmHT5nx/aZx
	 Src9hXzDifJkjtlKADI33jOYvVYGv1NvnE56DmKW0RVqwlxEU/qm2p4+zNTMqDtX5xjbM
	 NE3w77e+Rrjnx5tRD+NqJ+F1CE546dgP0Uu0myGbV77fRuqyif9nGOZ3N2lrMiE6GYMwT
	 wughEqLsO//49sevbUYqOCGNXGCyNUL6sGYxPf/A+9R0X3jdpQ4IW4u9VXjNLL/S6JwEo
	 1Qo1EeCUj7CFkDkpQPXVQM0i7yMuTuRyc867wGhkmKIIVEHNbktkk5ImKn+9UENKjPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqkbg4JL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6778606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 08:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqkbg4JL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CBE1F00A07;
	Tue,  8 Dec 2026 08:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720188;
	bh=BuWCtrRYiX1BjoEXx5rRr0jto/U02HTlOeFQCdChYtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cqkbg4JLcxPHdkWVMixuHDX+n/bYe82Qtsb6Nfz2vlGrHE4zLn9oQOuPsrTT2pR0V
	 tj3HZwxXA92n0RKhvBOREv7dCtrRnB6hu7WWYtwSdeQNH9JZv+WX9nvbsJ4hnCH/1D
	 UCIAC9XMIUxSgU5UGW72/Cz00TJxUNSh48c+aPX1WPk/UzRJfJb7rNO84YAQ5UZHzP
	 kekoBJ8ajHLQqDf9SByp6G0pGrM9E623tmvAIRN668FmW0Guzz7qAjfUA3RYnYqcac
	 lFf7fSsrb0ooJU3kQrvnRv7mlY0S0srntsW5WG7iSO/vv0h1sZv2q6MfZypovgcGpp
	 FA7pCIp3ySMhQ==
Message-ID: <sashiko-outbox-256027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] EDAC/starfive-reri: Add JHB100 RERI driver
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208083558.2658-3-lianfeng.ouyang@starfivetech.com>
References: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
 <20261208083558.2658-3-lianfeng.ouyang@starfivetech.com>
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
Date: Tue, 08 Dec 2026 08:56:28 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] EDAC/starfive-reri: invalid kfree and double free of reri via
  pvt_info
- [Medium] EDAC/starfive-reri: CE overflow drops 65536 errors when cec
  exceeds last_cec
- [Medium] EDAC/starfive-reri: invalidated error lost if new error
  arrives before readq
- [Medium] EDAC/starfive-reri: rebind re-reports previously counted CE
  errors
- [Low] EDAC/starfive-reri: undercounted UE when UEC and UED are both
  set
- [Low] EDAC/starfive-reri: stale RERI_CONTROL_EID writeback races error
  injection
--

commit 8c5d2bc6e0134d14debca2c679a61c182d863c8a
Author: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

EDAC/starfive-reri: Add JHB100 RERI driver

This patch adds an EDAC device driver for the StarFive JHB100 SoC's
RISC-V RERI error banks, reporting SRAM ECC and datapath parity errors
with optional debugfs error injection.

> diff --git a/drivers/edac/starfive_reri_edac.c b/drivers/edac/starfive_re=
ri_edac.c
> new file mode 100644
> index 0000000000000..308e307e8121b
> --- /dev/null
> +++ b/drivers/edac/starfive_reri_edac.c
> @@ -0,0 +1,654 @@

[ ... ]

> +		/*
> +		 * Flag the read as being in progress. Hardware clears rdip
> +		 * again when it overwrites the record with a new error.
> +		 */
> +		writeq(control | RERI_CONTROL_SRDP, control_reg);
> +		starfive_reri_read_error(reri, idx, &err);
> +
> +		/* The record is only invalidated while rdip is still set */
> +		writeq(control | RERI_CONTROL_SINV, control_reg);
> +		status =3D readq(status_reg);
> +
> +		/* Overwritten while it was read, read the new error instead */
> +		if ((status & RERI_STATUS_V) && !(status & RERI_STATUS_RDIP))
> +			continue;

[Severity: Medium]
Can this loop drop an already-invalidated error if a new error arrives
between the SINV write and the status read?

If the record was not overwritten during starfive_reri_read_error(),
writing RERI_CONTROL_SINV invalidates the logged error (for example an
uncorrectable error) in hardware.  If a new error then arrives before
readq(status_reg), status has RERI_STATUS_V set and RERI_STATUS_RDIP
clear, so the continue discards err even though hardware already cleared
it.

Checking RERI_STATUS_RDIP after starfive_reri_read_error() and before
writing RERI_CONTROL_SINV distinguishes an overwrite during the read from
a new error logged after invalidation.

[ ... ]

> +		/* ec describes the most severe error class that is logged */
> +		msg =3D starfive_reri_error_encoding(FIELD_GET(RERI_STATUS_EC,
> +							     err.status));
> +		if (err.status & (RERI_STATUS_UEC | RERI_STATUS_UED)) {
> +			/* mo: at least one more error of this class occurred */
> +			ue_count =3D err.status & RERI_STATUS_MO ? 2 : 1;
> +			edac_device_handle_ue_count(edac_dev, ue_count, 0, idx,
> +						    msg);
> +		} else if (err.status & RERI_STATUS_CE) {

[Severity: Low]
Does ue_count undercount when both RERI_STATUS_UEC and RERI_STATUS_UED
are set in err.status?

Since UEDS is left disabled in starfive_reri_enable_signals(), a deferred
uncorrected error can sit in a record until a higher-priority UEC arrives
before the next poll.  In that case both bits are set while
RERI_STATUS_MO stays clear, so ue_count is reported as 1 instead of 2
(or 2 instead of 3 when RERI_STATUS_MO is also set).

[ ... ]

> +	/* cec keeps counting no matter what the record holds, it wraps around =
*/
> +	cec =3D FIELD_GET(RERI_STATUS_CEC, status);
> +	ce_count =3D (u16)(cec - record->last_cec);
> +	record->last_cec =3D cec;
> +
> +	if (!(status & RERI_STATUS_CECO)) {
> +		record->ceco_counted =3D false;
> +	} else {
> +		/* The counter went all the way around */
> +		if (!ce_count && !record->ceco_counted)
> +			ce_count =3D RERI_CEC_OVERFLOW;

[Severity: Medium]
Will this drop 65,536 corrected errors when the CE counter overflows and
advances past record->last_cec before the record is checked?

On the first overflow after probe (when record->last_cec is 0), if even
one more CE occurs before status_reg is read, cec is 1 and ce_count is 1.
Because !ce_count is false, RERI_CEC_OVERFLOW is not added and
RERI_STATUS_CECO is cleared below, permanently losing 65,536 errors.

Adding RERI_CEC_OVERFLOW whenever !record->ceco_counted and
cec >=3D old_last_cec accounts for both exact wraparound and wraparound
past the previous count.

[ ... ]

> +	/* Keep hardware from logging into the record while it is written */
> +	control =3D readq(control_reg);
> +	writeq(control & ~RERI_CONTROL_ELSE, control_reg);
> +
> +	status =3D readq(status_reg);
> +	if (status & RERI_STATUS_V) {
> +		writeq(control, control_reg);
> +		return -EBUSY;
> +	}

[Severity: Low]
Can writing back an unmasked RERI_CONTROL_EID field here and in
starfive_reri_check_record() race with an active error injection
countdown?

In starfive_reri_inject(), clearing RERI_CONTROL_ELSE without masking
RERI_CONTROL_EID leaves an in-flight countdown running, so it can expire
before status_reg is written and cause hardware to drop the new status
write (and the -EBUSY path writes back the stale EID).  Similarly,
starfive_reri_check_record() caches control without masking
RERI_CONTROL_EID, so its SRDP and SINV writes can reload or re-arm an
expired countdown and inject a second error.

[ ... ]

> +/* Errors are still logged and are reported when the driver is bound aga=
in */
> +static void starfive_reri_disable_signals(void *data)
> +{
> +	struct starfive_reri_device *reri =3D data;
> +	unsigned int i;
> +	u64 control;
> +
> +	guard(spinlock_irqsave)(&reri->lock);
> +
> +	for (i =3D 0; i < reri->total_record; i++) {
> +		control =3D readq(reri->base + RERI_RECORD_CONTROL(i));
> +		control &=3D ~(RERI_CONTROL_UECS | RERI_CONTROL_UEDS |
> +			     RERI_CONTROL_CES | RERI_CONTROL_EID);
> +		writeq(control, reri->base + RERI_RECORD_CONTROL(i));
> +	}
> +}

[Severity: Medium]
Does unbinding and rebinding the driver re-report all previously counted
corrected errors?

starfive_reri_check_record() tracks CE deltas using software
record->last_cec without clearing hardware RERI_STATUS_CEC, and
starfive_reri_disable_signals() leaves the hardware counter intact while
devres frees reri->records.  When the driver is bound again,
starfive_reri_parse_dt() zero-initializes record->last_cec, so the first
check reports the entire pre-unbind hardware CEC count again as fresh
errors.

[ ... ]

> +	reri =3D devm_kzalloc(dev, sizeof(*reri), GFP_KERNEL);
> +	if (!reri)
> +		return -ENOMEM;

[ ... ]

> +	/* Everything the interrupt handlers use must be set up from here on */
> +	reri->edac_dev =3D edac_dev;
> +	edac_dev->pvt_info =3D reri;

[Severity: High]
Does assigning the devm_kzalloc() pointer to edac_dev->pvt_info cause an
invalid kfree() and double free on unbind or late probe failure?

devm_kzalloc() returns an interior pointer (dr->data inside struct
devres) and registers it for devres cleanup, while
starfive_reri_free_ctl_info() -> edac_device_free_ctl_info() frees
ci->pvt_info directly:

drivers/edac/edac_device.h:__edac_device_free_ctl_info() {
	if (ci) {
		kfree(ci->pvt_info);
		kfree(ci->blocks);
		kfree(ci->instances);
		kfree(ci);
	}
}

Passing dr->data to kfree() corrupts the slab and devres_release_all()
then frees the enclosing struct devres a second time.  Allocating reri
through edac_device_alloc_ctl_info(sizeof(*reri), ...) or clearing
edac_dev->pvt_info in starfive_reri_free_ctl_info() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208083558.2658=
-1-lianfeng.ouyang@starfivetech.com?part=3D2
