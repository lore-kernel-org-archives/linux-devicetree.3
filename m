Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115756;
	b=1A2NEiv8F10M0mvJGe9EC6EcqXXzh1xfckQp1k2NAypDp/Lg/+G6s8oBn9hQNQ/jb9fc
	 OzpfrEUsefQKXSrd/y3eVTmYPcjhjSttdbFRtasPACzbgep2CMj1EzKll+CK8YEai752v
	 VwNQen8GerydsZmrBQYpo3Q+ZeDMfVxwA/aQ2HJD8Q+Kfk56mM8YOuNQM9Mhg2FwJtJCv
	 mmdEJ7UHQPPYaumYRR9tkvHFo1dSbJuIcaon9MH5Kxn3gvcbgQPKB9SL+Z0yU3YGaHaEE
	 4tm02064fAaqfok2dEmUAVpSdVZyKOPdU+KiFxmpgbk6R1kVAg4Wj9C1xYoX8PrMUeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3NQhq2OTDS0qOxu01FysIM40PxFO7MYcLg7zthKvaHo=;
	b=1duTI7EDfcwaoBaqzKooTVQrUUML84E0CyWuHIR70K9VmptHXjxOE3Nb7BfTrcuYt9TI
	 XpNXv3QcuViuXGRtZySOHQLpvfS3sKoMHautA1uTruMo6/n2vrq3wrIGQ6+09Wt/A3Ko4
	 GCajHBYrSv1PF2N5WMsDqDybCc+wRCPrPyauv8BlQN98eNXXhqqwr2grWaa1hNAoKDBug
	 4cSgVeP9Nkks0t0X6MnCAtrAEH95SnRN8chhy+tulJ+ebHPs/22yugH/s6YHH1qcmtdIl
	 eEkcXmfPy1WaZJR7KROGFRHp3dwtlczkiyGAN/6p9WbIoDw06mMCmclrOl/FgYtKDpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVNzzCjT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903D8606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVNzzCjT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03A041F01564;
	Sat, 12 Dec 2026 22:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115756;
	bh=3NQhq2OTDS0qOxu01FysIM40PxFO7MYcLg7zthKvaHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LVNzzCjT9VY8frTbmO9+3r4UWGmi359LSJ9fODDQqvduXYJPQOhH5P1lw7/JKbUSH
	 8KUhbRsVIZ0vQj3vdUyJ/fTSLufbSdJJpzdUxgU3O8IIW5e6yGSCsiBeInmk8EAiO6
	 9mDS9u2ZZYjf6uUCmlscyHEARRZrGSqNvMKAQH2IHRceZk0VgA4yiJHLNRAINuVAyW
	 V3njAHzL+TqrchIHzJbrZDLTCXHLXPKtsrb+Lntv4ft+daMk8wLF/+YCG1BFy6X+Yv
	 /Nqu3JUyYZuHWPbxgv9N+kwXeBUKnWUD6xx1fU1Ntx09xUdB1uLt2I2eI6nw/wbR/v
	 z3JLwYkLzEaFg==
Message-ID: <sashiko-outbox-266102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v18 09/13] dpll: sit9531x: add support to get
 and set frequency on pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211224841.8862-10-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-10-arouhi@sitime.com>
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
Date: Sat, 12 Dec 2026 22:49:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dpll: sit9531x: sit9531x_output_freq_set() commits torn DIVO
  to NVM bank
- [Medium] dpll: sit9531x: sit9531x_output_freq_get() does 18 uncached
  I2C ops per get
- [Low] dpll: sit9531x: sit9531x_output_divo_calc() accepts set when
  DIVO reads 0
--

commit d2f5ae568cb11b9e55fed639966bf05b1b70ae3b
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: add support to get and set frequency on pins

This patch adds frequency_get and frequency_set callbacks for SiT9531x
input and output pins, computing output rates from Fvco / DIVO and
updating the output divider in the programming state followed by a phase
flush.

> output up to 250 MHz. An output whose divider chain does not resolve or
> reads 0, or whose Fref * DIVN is outside the VCO band, reports 0 Hz and
> takes no rate: an error would fail the pin dump, and the core reads the
> old rate before a set.

[Severity: Low]
Does sit9531x_output_divo_calc() reject a rate change when the output's
DIVO register reads 0?

sit9531x_output_divo_read() treats DIVO =3D=3D 0 as -ENODATA on get (which
reports 0 Hz), but sit9531x_output_divo_calc() never reads the current
DIVO.  A routed output on a PLL with an in-band Fvco whose DIVO reads 0
therefore reports 0 Hz on get while still accepting a new Fvco / N rate
on set, which contradicts the commit message.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 2e7134bd749fc..b6206cc5523ed 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -1228,6 +1375,525 @@ int sit9531x_input_prio_add(struct sit9531x_dev *=
sitdev, u8 pll_idx,

[ ... ]

> +rollback:
> +	/* The byte whose write failed may have reached the part */
> +	*back =3D true;
> +	for (j =3D 0; j <=3D written && j < 5; j++) {
> +		rb_rc =3D sit9531x_write_u8(sitdev,
> +					  SIT9531X_REG(page, base_reg - j),
> +					  old_bytes[j]);
> +		if (rb_rc) {
> +			*back =3D false;
> +			dev_err(sitdev->dev,
> +				"out%u: DIVO rollback failed (%d), the divider is part old and part =
new\n",
> +				out_idx, rb_rc);
> +			if (!rc)
> +				rc =3D rb_rc;
> +		}
> +	}
> +
> +	return rc;
> +}

[ ... ]

> +int sit9531x_output_freq_set(struct sit9531x_dev *sitdev, u8 out_idx,
> +			     u8 pll_idx, u64 frequency)
> +{
> +	u64 fvco, divo;
> +	int rc, ret;
> +	bool back;
> +
> +	lockdep_assert_held(&sitdev->multiop_lock);
> +
> +	rc =3D sit9531x_output_divo_calc(sitdev, out_idx, pll_idx, frequency,
> +				       &fvco, &divo);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D sit9531x_prg_enter(sitdev);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D sit9531x_output_divo_write(sitdev, out_idx, divo, &back);
> +	/* NVM update and loop lock */
> +	ret =3D sit9531x_prg_commit(sitdev);
> +	if (ret && !rc)
> +		rc =3D ret;
> +	if (rc)
> +		return rc;

[Severity: Medium]
As reported by Jakub Kicinski on v15 [1], can sit9531x_output_freq_set()
commit a torn 34-bit DIVO into the active NVM bank when a partial write
and its rollback both fail?

Here sit9531x_output_freq_set() ignores both rc and back and always calls
sit9531x_prg_commit().  Even after commit "dpll: sit9531x: add support to
adjust output phase" skips the commit when back is true, a failed rollback
still leaves *back false, so the mixed divider bytes are still committed.

If SIT9531X_UPDATE_NVM_BANK also fails, sit9531x_prg_commit() sets
bank_pending so sit9531x_prg_retry() commits the torn divider once I2C
recovers.  A torn divisor can drive an output past its 250 MHz LVCMOS
limit or to 0; skipping the bank update on any write error avoids this.

Separately, "if (!rc) rc =3D rb_rc;" in the rollback loop of
sit9531x_output_divo_write() is unreachable because rollback is only
entered when rc is non-zero.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index abc263914de87..23e3033c15a3c 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -577,8 +619,88 @@ sit9531x_dpll_output_pin_direction_get(const struct =
dpll_pin *pin,

[ ... ]

> +static int
> +sit9531x_dpll_output_pin_frequency_get(const struct dpll_pin *pin,
> +				       void *pin_priv,
> +				       const struct dpll_device *dpll,
> +				       void *dpll_priv, u64 *frequency,
> +				       struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll_pin *dpin =3D pin_priv;
> +	struct sit9531x_dpll *sitdpll =3D dpll_priv;
> +	struct sit9531x_dev *sitdev =3D sitdpll->dev;
> +	int rc;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	rc =3D sit9531x_output_freq_get(sitdev, dpin->id, frequency);
> +	if (rc =3D=3D -ENODATA)
> +		*frequency =3D 0;
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	return rc =3D=3D -ENODATA ? 0 : rc;
> +}

[ ... ]

> +	was =3D sitdev->out[dpin->id].freq;
> +	rc =3D sit9531x_output_freq_set(sitdev, dpin->id, actual_pll,
> +				      frequency);
> +	if (rc) {
> +		if (!sit9531x_output_freq_get(sitdev, dpin->id, &hz))
> +			moved |=3D hz !=3D was;
> +	}
> +	mutex_unlock(&sitdev->multiop_lock);

[Severity: Medium]
Does sit9531x_dpll_output_pin_frequency_get() need to perform 18 uncached
I2C transfers on every get while holding dpll_lock?

Each call to sit9531x_output_freq_get() switches across three pages with
REGCACHE_NONE to read DIVN, the XO doubler, and DIVO.  A DPLL_CMD_PIN_GET
dump on a 12-output part runs 216 synchronous I2C transfers under global
dpll_lock and multiop_lock, stalling other DPLLs and IRQ/poll work.

sit9531x_dpll_output_pin_frequency_set() also runs 18 transfers on any
error, even when sit9531x_output_divo_calc() rejected the rate before
touching hardware.  Returning cached sitdev->out[out_idx].freq (refreshed
on set, failed write, or resume) would avoid bus I/O under dpll_lock.

[1] https://lore.kernel.org/r/20261117021818.2220307-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224841.8862=
-1-arouhi@sitime.com?part=3D9
