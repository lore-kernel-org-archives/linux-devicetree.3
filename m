Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721200;
	b=qT7X2Pi/cu5wpqL+vhqVWq1WFB5ROXgbktPkZlRlEgs5BYIuFo9O/FezMv6IsBA1NxO5
	 2hADC7rK5C5PHVwrPpyAhUAmJQmA8BoPTw9cLUbB+I9k2whA+ndlBMLBwu/iGNod9mKjr
	 9vpLltraazYD6zXpxRvYwDyFTtpm7OnARcLGZ69ZYmhu7Gqdz7GLYCdvtqg3nzuEYbEoK
	 H2bdF9TmW4tnsqDqXL4Dfr9jDpVrFCBev1bwneSPrWf4w0FOKHhb7FfM9EUDvRnAIjOkA
	 A/he4r0ENU1/tAYFbFAUNhYotXstCxSh5mlA3zwpBGyos5mnC61GnbOdUZ/4TNsPbVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EyWYwypHgCDIJTUoOGvdQcbLISY/Id2MA5rJQ3px65Y=;
	b=NXiYmwf016z1DIuL8NfCIIZOp3AGbb/8AtlMu4vquEq3y2p+NyiqMquI36j5GjMFJtIA
	 e43XjfuwPU6BlQAp1YPifZ/IK/59jfs0p+HMDx3sy9xGb/AzlYsQVcIvQx25gbPb2j6A8
	 Lb80B3V1tC6F/xcAbPcbR8EE2ycxyUuAoAo4FDevE8HGMJRd6GpK34dd2jitWkTqVo/Fy
	 QlT+lVXeWXbFJNziNcBO2aOF/7uMR6jm7kWgWGqFQpz4a56FYlu6WwQoL1wskmosPGJO1
	 ExLCiF/NFKSiZ/mSGya88MNCOp8nK2V3y6PdbqKr6OQAycg4ak2HZUC8qAOaR3sNa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jR6jd/ih";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE58606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 23:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jR6jd/ih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD3C1F000E7;
	Sat, 19 Dec 2026 22:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721200;
	bh=EyWYwypHgCDIJTUoOGvdQcbLISY/Id2MA5rJQ3px65Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jR6jd/ih3LRMefJq6twXJbLha5hb4a9aCsCO9sJi30mIx3ncuu3x0b7IF9VIG4bxF
	 HKihr1O5LwD9HborRFLHAyqY0Rg0Qu4I2sANQ1O/MF6D6rPaYNXBDi9/MtZQq7tUmm
	 i7aVoUqRpLbXgDyMtF4wjhyyOVHGOFY8liINZCZOhx/vpXeQdckcRGM3eROJuaceQA
	 7m4kaI72u7X4UBEjYpVYLsNED8tW4i48oGgeIM8H/zRS0k8lsOfRNexTQmbAMcx1ET
	 dDmZsQLoBi3Yi5LGmkw+tkW8e58RrcoAWu4kVvFr6tCNcxhYZ0glHTosQS22UHhrPn
	 ruYfys+zH5DgQ==
Message-ID: <sashiko-outbox-279907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 11/13] dpll: sit9531x: add support to
 adjust output phase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-12-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-12-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 22:59:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dpll: sit9531x: sit9531x_output_freq_set() rollback can
  corrupt divo_old
- [Medium] dpll: sit9531x: sit9531x_dev_stop() skips pending flushes
  before flush undo
- [Low] dpll: sit9531x: whole-Hz rounding underestimates output
  phase_range
--

commit 3986d10f43d528707d16163449a1bfd2e2124203
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: add support to adjust output phase

This commit adds output phase-adjust support to the sit9531x DPLL driver,
encoding delays into coarse VCO cycles and fine 30 ps steps, re-timing dela=
ys
across frequency changes, and retrying pending flushes and rollbacks from t=
he
poll worker and teardown paths.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 679a55138c87e..a143ecd49f26f 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -2077,26 +2542,103 @@ int sit9531x_output_freq_set(struct sit9531x_dev=
 *sitdev, u8 out_idx,
>  		return rc;
> =20
>  	rc =3D sit9531x_output_divo_write(sitdev, out_idx, divo, &back);
> -	/* NVM update and loop lock */
> -	ret =3D sit9531x_prg_commit(sitdev);
> -	if (!rc)
> +	landed =3D !back && !out->divo_torn;
> +	divo_in =3D !rc;
> +	if (!rc && retime) {
> +		rc =3D sit9531x_output_phase_bytes_write(sitdev, out_idx,
> +						       new_bytes, old_bytes,
> +						       &bytes_back);
> +		if (rc) {
> +			divo_back =3D bytes_back &&
> +				!sit9531x_output_divo_write(sitdev, out_idx,
> +							    old_divo, &back);
> +			landed =3D !divo_back;
> +		} else {
> +			bytes_in =3D true;
> +		}
> +	}
> +	/* Leave PRG_CMD; the bank update only for a divider that changed */
> +	ret =3D landed ? sit9531x_prg_commit(sitdev) :
> +		       sit9531x_prg_relock(sitdev);
> +	if (landed && divo_in)
>  		sit9531x_output_divo_unapplied(sitdev, out_idx, old_divo);

[Severity: Medium]
Can this rollback corrupt out->divo_old with the rejected new divider?

The first sit9531x_output_divo_write() overwrites the hardware divider
registers with the new unapplied divo and clears out->divo_torn.  When
sit9531x_output_phase_bytes_write() fails and rolls back cleanly, the second
sit9531x_output_divo_write() for old_divo reads old_bytes from hardware,
which now holds the new divo rather than old_divo.

If writing old_divo fails partway and its rollback also fails,
sit9531x_output_divo_write() sees !out->divo_torn, stores old_bytes (the
rejected new divo) into out->divo_old, and sets out->divo_torn.  If the
following sit9531x_prg_commit() also fails, sit9531x_output_divo_unapplied()
returns early because out->divo_torn is already set.

As a result, sit9531x_output_freq_get() reports the rejected frequency as
active and a later sit9531x_prg_retry() commits the rejected divider instead
of restoring old_divo.

[ ... ]

> @@ -3433,8 +4194,37 @@ static void sit9531x_dev_stop(struct sit9531x_dev =
*sitdev)
>  		if (sitdev->loops_open)
>  			dev_warn(sitdev->dev,
>  				 "output loops left unlocked at removal\n");
> -	} else if (sitdev->outsys_key_pending) {
> +	}
> +	for (i =3D 0; i < sitdev->info->num_outputs; i++) {
> +		if (!sitdev->loops_open && !sitdev->bank_pending)
> +			sit9531x_retime_retry(sitdev, i);
> +		if (sitdev->out[i].retime_pending)
> +			dev_warn(sitdev->dev,
> +				 "out%u: pending delay not applied at removal\n",
> +				 i);
> +	}
> +	/* Last: a re-time opens the debug key again */
> +	if (sitdev->outsys_key_pending)
>  		sit9531x_outsys_debug_close(sitdev);
> +	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {
> +		if (!sitdev->loops_open && !sitdev->bank_pending &&
> +		    !sitdev->flush_ctrl_pending && !sitdev->flush_arm_pending)
> +			sit9531x_flush_retry(sitdev, i);
> +		if (sitdev->chan[i].flush_pending)
> +			dev_warn(sitdev->dev,
> +				 "PLL%c: output dividers left unaligned\n",
> +				 'A' + i);
> +	}
> +	sit9531x_phase_flush_undo_retry(sitdev);

[Severity: Medium]
Should sit9531x_phase_flush_undo_retry() also run before this loop, as it
does in sit9531x_dev_chan_states_update()?

When an earlier sit9531x_output_phase_flush() failed both to fire and to
undo, flush_pending stays set alongside flush_ctrl_pending or
flush_arm_pending.  Because this loop gates sit9531x_flush_retry() on both
undo flags being clear, teardown skips every pending flush and leaves the
output dividers unaligned even when the bus has recovered.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/prop.c b/drivers/dpll/sit9531x/prop.c
> index bae64abaea937..9540cc45932c5 100644
> --- a/drivers/dpll/sit9531x/prop.c
> +++ b/drivers/dpll/sit9531x/prop.c

[ ... ]

> @@ -355,6 +374,21 @@ sit9531x_pin_props_get(struct sit9531x_dev *sitdev,
>  		ranges[j++] =3D f;
>  	}
> =20
> +	/* An unknown running rate leaves a delay read unfolded: no bound */
> +	if (j > 0 && dir =3D=3D DPLL_PIN_DIRECTION_OUTPUT && !xo &&
> +	    index < sitdev->info->num_outputs && sitdev->out[index].freq) {
> +		u64 lo =3D sitdev->out[index].freq, max_ps;
> +
> +		for (i =3D 0; i < j; i++)
> +			lo =3D min(lo, ranges[i].min);
> +		/* A delay read at any of these rates is within its period */
> +		max_ps =3D div64_u64(1000000000000ULL, lo) - 1;
> +		if (max_ps < SIT9531X_OUT_PHASE_ADJ_MAX_PS) {
> +			props->dpll_props.phase_range.min =3D -(s32)max_ps;
> +			props->dpll_props.phase_range.max =3D max_ps;
> +		}
> +	}

[Severity: Low]
Can rounding sitdev->out[index].freq to whole hertz underestimate
phase_range here?

sit9531x_output_freq_get() rounds out->freq to the nearest integer Hz, so a
fractional running rate (for example 500.5 Hz, rounded up to 501 Hz) yields
a smaller max_ps than the true divider period whenever out->freq is below
the listed ranges[i].min.

Because dpll_pin_phase_adj_set() enforces pin->prop.phase_range before
calling ops->phase_adjust_set(), valid in-period requests near the period
boundary are rejected with -EINVAL even though
__sit9531x_output_phase_adjust_set() validates against the exact period
derived from divo and fvco.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D11
