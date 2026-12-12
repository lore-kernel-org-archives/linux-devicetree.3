Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115755;
	b=rBK7iszSoj0NkMx8Tm4yqvf3ZM8L3Ue28poLJDoL3NFF7yrRH6gB0dC3Zr6j5QIuZPmp
	 vYH754lV1cVejdGCxdNQDSdk3o4/4Vbk2M2W9NA0/Dpshj3czniGYk+7kR5Zd07Qi+l+V
	 nt9BIhWSckZxxr5lHGveIh23ofZfwJXh3HPecJLzTu/jUZMY9whQzKeH6TNWr8cgM33RP
	 OvdRgle9w6prX6tQ/MAsMh9of/jk9V64OkxnN0Lye96OjFTdEPyhwrc4qnXBt21kLz309
	 yA7nGAd9b76UYbynZwV2LMXfMVNvgf5nom54OS5S2NQlonm2p610EClbIaVPfniWfSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1A3G0ADA2AGanfHRyDYuiyd4wk9YdtTPdi1cDxDYNEQ=;
	b=hkQEj6Jht6/e/4nE0MnqtCBdVdDzRW0lt3FSZAQBW/XkGgQYGq8SAnw/xZgkz2fpK5xG
	 IdMLS3CZSkyNliTsvLeuCfKoTHEO1UTP5ZlQFlY3znzWw71my25YHL0RZyUIsM5er86h6
	 KIHOCbZ/b1mQeDjT70DaRQzXLNzS3GxZOPmvAmQkeJBkPY/kNHgfvthp09ojPaw0DG1Ts
	 8QUY/hpBzIXicWK276tOj2/3xC/g8B6s7jqOq336FG3rqeOwd44dGAmzl/HiiYeKMAaeN
	 O7R8wDWyFSuUW9Rnw2F91swM1VGEanFhLbYvIMvdFTfcK+vwnOG8vAyGi/GDiES/qLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsCDX9ph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D47E606A329
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsCDX9ph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9FD31F01567;
	Sat, 12 Dec 2026 22:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115754;
	bh=1A3G0ADA2AGanfHRyDYuiyd4wk9YdtTPdi1cDxDYNEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fsCDX9phM9ODuT9da52iVEylrHPCa0iE7CMBLLNs+mXwWcpMoUwMOjuLBaUrXe5RT
	 cMlZx3vqMpKSIEQgxb5ux9lui5Lko6LH2UdZSRso0yB7dZ+NKrHQCaCCyUG9hj+K0X
	 tSp7vHOgaJSQQwInnZmJAHnb3ANcSdBf6davFQdfDfXyc5NOVURIXdfFPD8M3RFk/9
	 LRp4t5UxakjXgGPSYFpcFCI1SeE8NtM+trrDiNbbnRMoFToAfMCnnQ0RDTjxRCCAER
	 9wfGGzmf86uKtIMqE1qTVZTyDMXMTKhayVtm5BnTZAeXNYowexwQP9V/iXolGY4zkN
	 QpdvP/QWaVNWg==
Message-ID: <sashiko-outbox-266100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v18 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211224841.8862-8-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-8-arouhi@sitime.com>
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
Date: Sat, 12 Dec 2026 22:49:14 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dpll: sit9531x: sit9531x_prio_table_commit() leaves
  reselect_armed set
- [Medium] dpll: sit9531x: sit9531x_dpll_frozen_status() checks unused
  prio_mask in manual mode
- [Medium] dpll: sit9531x: stale N-lane pin can disable shared DE
  receiver after resume
- [Medium] dpll: sit9531x: sit9531x_input_off_retry() uses stale
  pll_mask in poll
- [Low] dpll: sit9531x: sit9531x_dev_state_fetch() duplicates pll_mask
  rebuild
--

commit 090b45a115a706ec495f8f23bae77691f98d8d63
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: implement input pin state on a DPLL

This commit implements input pin state and operational state reporting,
priority-table updates on state changes, shared receiver power gating, and
periodic holdover re-selection for SiT9531x DPLLs.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index d95e4b5024426..64308e7ded350 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -363,20 +517,521 @@ static u8 sit9531x_prio_slot_get(u8 val, u8 slot)

[ ... ]

> +	if (!rc) {
> +		sit9531x_prio_mask_build(sitdev, pll_idx, srcs);
> +		/* Re-select compares against this table's best live source */
> +		top =3D sit9531x_prio_top_live(sitdev, srcs);
> +		if (top !=3D chan->live_top)
> +			chan->stall_shift =3D 0;
> +		chan->live_top =3D top;
> +		memcpy(chan->seen_srcs, srcs, sizeof(chan->seen_srcs));
> +		chan->seen_valid =3D true;
> +		chan->table_pending =3D false;

[Severity: Medium]
Should sit9531x_prio_table_commit() also clear chan->reselect_armed here?

sit9531x_reselect_arm() sets chan->reselect_armed at probe and resume, and
sit9531x_reselect() returns early without clearing it while chan->prio_mask
is empty (or the PLL is in free-run or inactive).  When userspace later adds
a live source, sit9531x_prio_table_commit() latches the table and starts
acquisition, but leaves chan->reselect_armed set.

On the next poll tick while chan->ho_freeze is still set, sit9531x_reselect=
()
commits the already-latched table a second time, forcing another 10-12 ms
holdover and restarting acquisition.

[ ... ]

> @@ -824,34 +1670,296 @@ static int sit9531x_dev_state_fetch(struct sit953=
1x_dev *sitdev)
>  		return rc;
>  	}
> =20
> +	/* Needs the select registers and samples read above */
> +	mutex_lock(&sitdev->multiop_lock);
> +	sit9531x_manual_claims_add(sitdev);
> +	mutex_unlock(&sitdev->multiop_lock);
> +
>  	return 0;
>  }

[Severity: Low]
Can sit9531x_dev_state_fetch() call sit9531x_ref_pll_mask_rebuild() instead
of sit9531x_ref_pll_mask_fetch() and sit9531x_manual_claims_add()?

sit9531x_chan_state_fetch() has already read every PLL's priority table and
populated chan[i].prio_mask with differential N-lane entries canonicalized =
to
the P lane.  Reusing sit9531x_ref_pll_mask_rebuild() computes the same
ref[].pll_mask from cached state and drops sit9531x_ref_pll_mask_fetch()
along with its 44 redundant I2C reads at probe.

[ ... ]

> -static void sit9531x_dev_chan_states_update(struct sit9531x_dev *sitdev)
> +/*
> + * Retry pending writes, then read each PLL's state; return true if any =
state
> + * read succeeds.
> + */
> +static bool
> +sit9531x_dev_chan_states_update(struct sit9531x_dev *sitdev)
>  {
> +	bool answered =3D false;
>  	int i, rc;
> =20
> +	sit9531x_input_off_retry(sitdev);
>  	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {
> +		sit9531x_table_back_retry(sitdev, i);
> +		sit9531x_ho_release_retry(sitdev, i);
> +		sit9531x_debug_back_retry(sitdev, i);
>  		rc =3D sit9531x_chan_state_fetch(sitdev, i);
>  		if (rc) {
>  			sitdev->chan[i].stale =3D true;
> -			dev_warn(sitdev->dev,
> -				 "Failed to get PLL%c state: %d\n",
> -				 'A' + i, rc);
> +			dev_warn_ratelimited(sitdev->dev,
> +					     "Failed to get PLL%c state: %d\n",
> +					     'A' + i, rc);
> +			continue;
>  		}
> +		answered =3D true;
> +		sit9531x_reselect(sitdev, i);
>  	}
> +
> +	sit9531x_ref_pll_mask_rebuild(sitdev);
> +
> +	return answered;
>  }

[Severity: Medium]
Can sit9531x_input_off_retry() power down a claimed input receiver here
because it runs before sit9531x_ref_pll_mask_rebuild()?

If sit9531x_input_disable() fails over I2C after the last PLL drops an inpu=
t,
ref->off_pending stays set with ref->pll_mask zero.  If the chip then reloa=
ds
its profile across suspend and sit9531x_resume() fails to read a PLL's stat=
e,
ref->pll_mask remains zero until the poll runs.

On that poll, sit9531x_input_off_retry() gates off the receiver before
sit9531x_chan_state_fetch() and sit9531x_ref_pll_mask_rebuild() observe the
reloaded claim, leaving the input powered down until userspace sets it to
DPLL_PIN_STATE_SELECTABLE.  Calling sit9531x_input_off_retry() after
sit9531x_ref_pll_mask_rebuild(), as sit9531x_dev_stop() does, avoids acting
on stale claims.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index e9952e578face..299aab217405d 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c
> @@ -34,10 +34,23 @@ sit9531x_dpll_is_xo_pin(const struct sit9531x_dpll_pi=
n *pin)
>  	       pin->id =3D=3D SIT9531X_MAX_INPUTS;
>  }
> =20
> +/*
> + * A frozen PLL with an empty table is in forced holdover; report holdov=
er only
> + * while its holdover memory is valid.
> + */
> +static enum dpll_lock_status
> +sit9531x_dpll_frozen_status(const struct sit9531x_chan *chan)
> +{
> +	if (!chan->prio_mask && !chan->ho_valid)
> +		return DPLL_LOCK_STATUS_UNLOCKED;
> +
> +	return DPLL_LOCK_STATUS_HOLDOVER;
> +}

[Severity: Medium]
Should sit9531x_dpll_frozen_status() check !chan->manual_input before testi=
ng
!chan->prio_mask?

A manual-select PLL does not use its priority table, and the rest of the
driver ignores chan->prio_mask when chan->manual_input is set.  Without that
check, a manual-select PLL in holdover freeze with !chan->ho_valid reports
DPLL_LOCK_STATUS_UNLOCKED instead of DPLL_LOCK_STATUS_HOLDOVER if its unused
priority table happens to be empty.

[ ... ]

> @@ -168,8 +299,150 @@ sit9531x_dpll_input_pin_direction_get(const struct =
dpll_pin *pin,

[ ... ]

> +static int
> +sit9531x_dpll_input_pin_state_on_dpll_set(const struct dpll_pin *pin,
> +					  void *pin_priv,
> +					  const struct dpll_device *dpll,
> +					  void *dpll_priv,
> +					  enum dpll_pin_state state,
> +					  struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll_pin *dpin =3D pin_priv;
> +	struct sit9531x_dpll *sitdpll =3D dpll_priv;
> +	struct sit9531x_dev *sitdev =3D sitdpll->dev;
> +	struct sit9531x_ref *ref =3D &sitdev->ref[dpin->id];
> +	u8 hw_src =3D sit9531x_input_hw_src(dpin->id);
> +	u8 pll_bit =3D BIT(sitdpll->id);
> +	bool enabled_here =3D false;
> +	int rc;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +
> +	/* Resume can find the PLL on manual select with these callbacks */
> +	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input) {
> +		mutex_unlock(&sitdev->multiop_lock);
> +		return sit9531x_dpll_manual_select_refuse(extack);
> +	}
> +
> +	switch (state) {
> +	case DPLL_PIN_STATE_DISCONNECTED:
> +		if (!sit9531x_input_prio_present(sitdev, sitdpll->id, hw_src) &&
> +		    !ref->off_pending) {
> +			rc =3D 0;
> +			break;
> +		}
> +		rc =3D sit9531x_input_prio_remove(sitdev, sitdpll->id, hw_src);
> +		if (rc && sit9531x_input_prio_present(sitdev, sitdpll->id,
> +						      hw_src))
> +			break;
> +		ref->pll_mask &=3D ~pll_bit;
> +		if (!ref->pll_mask) {
> +			int off_rc =3D sit9531x_input_disable(sitdev, dpin->id);
> +
> +			if (off_rc && !rc)
> +				rc =3D off_rc;
> +		}
> +		break;

[Severity: Medium]
Can operations on a stale N-lane pin power down a shared differential
receiver after suspend/resume?

When an input pair is single-ended at probe, both P-lane and N-lane pins are
registered.  If the pair switches to SIT9531X_MODE_DE across suspend,
sit9531x_resume() updates sig_mode on both lanes while leaving the N-lane p=
in
registered, and sit9531x_ref_pll_mask_rebuild() tracks all claims on the
P-lane entry ref[2k].pll_mask, leaving ref[2k + 1].pll_mask zero.

Setting that N-lane pin to DPLL_PIN_STATE_DISCONNECTED canonicalizes hw_src
to remove the P-lane entry from the target PLL's table, then checks
ref[2k + 1].pll_mask (always zero) and calls sit9531x_input_disable(), which
writes the differential force/state registers and powers off the shared
receiver while other PLLs still use it.

In addition, sit9531x_input_off_retry() will likewise disable the shared
differential receiver when ref[2k + 1].off_pending is set, and
sit9531x_dpll_selection_state_get() tests the uncanonicalized N-lane bit in
chan->prio_mask, disagreeing with state_on_dpll_set().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224841.8862=
-1-arouhi@sitime.com?part=3D7
