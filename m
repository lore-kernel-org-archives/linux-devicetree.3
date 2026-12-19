Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721197;
	b=z+YD0p832t6eJ004nd1ALnp6VozVxWQjD5sukk0KXGesMND8sFxKZgiJc9iqMb4WbTwY
	 rgQpy5fFsC2FUOUrlvtsQ97h2WFJEsn2CZJQbbQBsXFsXh8n/cKBa1m5wHfuhwMTz8Xrw
	 VNgaG5baAYYp84dRPmYuyZtadoGqF3Sm5gXkbG84SOfI+bisl8Cp+GgaE9LnlUoz7ovUA
	 MbGNWHoBJc5KvLCS6ly0ibJYGevvBHCcJ+pLcakqOVy4+rjuAEC4s+AsKJpa3x2IwfkV7
	 4QMCKzNxe/WpPRc7obHpSUiQUFVqYlhCCjxJhFosj7eefRANmX5xFyDztDASjl+rwvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7me0wTaabTP7bBQYKFjvXLtpDDOYFPJAnmr2dMFumlg=;
	b=rWr7SfegN9vPww4DDEu3b/Bz566LC5N8u1ploUFYEkY2GmPx2+YXB6SoG3PVIJNcczMt
	 fF4IbvOhrR6BiUTpbGCsh9uMtRpMuhqCKMDLuLr3mBFjTNdDEHHWQ0fEcLGZoSovwy1Os
	 5V20wx5x3kSKLoYEfhxqZTYgrhp4Z1fXUqrEJABq6dGB8Wv70YZph3hv/htwEwGbzmfPz
	 NmKNO2jZpo/2D0NA4rezZee6M4KjHSDqa7Nap0NxIIobSadaKWOfp4js2JQZXk7B1UK2j
	 I6m+H16z0MQXLjEJQDblFzv2okrxs2BIvUCDCPMzDZaVsfQ05AEQs/nDZIdiQ8Oi+Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpCUedbG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE39B606A33A
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpCUedbG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8F31F000D9;
	Sat, 19 Dec 2026 22:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721197;
	bh=7me0wTaabTP7bBQYKFjvXLtpDDOYFPJAnmr2dMFumlg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QpCUedbGmd9AcxNNenEcLNHaGav2Xml9C6Di7AzDNv5SegYxgrnCt5obOzHgLz2J+
	 ADPKxpC9FOmMAd7cVm+VQT/eYYY7bN4lflQURIuXxxn5c8qgo5SDh3dQGTp0JjxS94
	 hfrBLVHJ5d1mnrGC0pXm7ddLVClhgKSNb2FonlcXTjO9hMbq9xqBwWcCf40qiYFgAU
	 S27IVBA4zR0joRX+ZbGfwZg8XJmKm/Qfq3NCB5OfrJOzLtupIB/VGi29uZ65GFs0Sp
	 n8TV/UxyWUgeiOP+01T55UYzOh3Op+tWy5bgZ8EB/OXjLD2LeMpg0pSWZfAWvlCvVE
	 Cc9We07CrblsQ==
Message-ID: <sashiko-outbox-279903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-8-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-8-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 22:59:57 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dpll: sit9531x: premature reselect_armed clear and live_top
  init
- [Medium] dpll: sit9531x: stale lane_code after resume signal mode
  change
- [Medium] dpll: sit9531x: stale receiver override flags in
  sit9531x_input_enable()
- [Medium] dpll: sit9531x: multiop_lock held across multi-PLL sleeps
  stalls dpll_lock
- [Low] dpll: sit9531x: duplicate dpll_pin_change_ntf() per shared input
  pin
- [Low] dpll: sit9531x: stale off_pending kept on SELECTABLE pin
  transition
- [Low] dpll: sit9531x: duplicate
  sit9531x_dpll_xo_pin_state_on_dpll_get()
--

commit 13c30a31c9e7b963c51b420837c4fffa7940b3c9
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: implement input pin state on a DPLL

This commit implements input pin state management, priority table writes,
receiver gating, clock-monitor operational state, and periodic source
re-selection for SiT9531x DPLL devices.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 2ff5a927788a1..bbe27afffd62d 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -205,6 +281,99 @@ static void sit9531x_input_get_regs(const struct sit=
9531x_dev *sitdev,
[ ... ]
> +int sit9531x_input_enable(struct sit9531x_dev *sitdev, u8 index)
> +{
> +	unsigned int force_reg, state_reg;
> +	struct sit9531x_ref *ref;
> +	u8 pair, val;
> +	int rc;
> +
> +	lockdep_assert_held(&sitdev->multiop_lock);
> +
> +	if (index >=3D SIT9531X_MAX_INPUTS)
> +		return -EINVAL;
> +
> +	ref =3D &sitdev->ref[index];
> +	pair =3D sit9531x_input_pair(index);
> +	sit9531x_input_get_regs(sitdev, index, &force_reg, &state_reg);
> +	/* Undo a force-off where it was written: the pair mode can change */
> +	if (ref->off_here) {
> +		force_reg =3D ref->off_force_reg;
> +		state_reg =3D ref->off_state_reg;
> +	}

[Severity: Medium]
Can stale ref->off_here redirect sit9531x_input_enable() to the wrong mode's
registers after a signal mode change across suspend?

If sit9531x_input_disable() forced a differential receiver off before suspe=
nd,
ref->off_force_reg and ref->off_state_reg record the DE registers and
ref->off_here stays set.  On resume, sit9531x_resume() updates ref->sig_mode
to SIT9531X_MODE_SE without clearing ref->off_here or ref->forced_on.

If the new SE receiver is forced off in hardware, sit9531x_input_enable()
writes the inactive DE register instead, leaves the active SE receiver off,
and clears ref->off_here so sit9531x_input_off_retry() never retries enabli=
ng
it.

Clearing ref->off_here and ref->forced_on when sig_mode changes on resume (=
and
when sit9531x_input_off_retry() sees ref->enabled already true) would keep =
the
override tracking in sync with the active mode.

[ ... ]

> @@ -363,20 +532,534 @@ static u8 sit9531x_prio_slot_get(u8 val, u8 slot)
[ ... ]
> +	/* A source keeps the lane code the table last listed it by. */
> +	for (i =3D 0; i < SIT9531X_PRIO_MAX_SLOTS; i++) {
> +		if (i >=3D n)
> +			srcs[i] =3D SIT9531X_PRIO_SRC_NONE;
> +		else if (chan->lane_known & BIT(order[i]))
> +			srcs[i] =3D chan->lane_code[order[i]];
> +		else
> +			srcs[i] =3D order[i];
> +	}
> +}

[Severity: Medium]
Can chan->lane_code program the wrong hardware lane after a pair switches f=
rom
differential to single-ended over suspend?

In differential mode, sit9531x_prio_mask_build() canonicalizes an N-lane ta=
ble
entry (7..10) to the P-lane index (0..3) and caches the N-lane code in
chan->lane_code[src_canon].  sit9531x_resume() updates ref->sig_mode to
SIT9531X_MODE_SE without clearing chan->lane_known.

If userspace then sets the P-lane pin to DPLL_PIN_STATE_SELECTABLE,
sit9531x_prio_table_build() writes the cached N-lane code into the table.
sit9531x_input_prio_add() returns 0, claiming the P-lane receiver while
hardware routes the N lane and the P-lane pin stays DISCONNECTED.

Validating that sit9531x_prio_src_canon(sitdev, chan->lane_code[order[i]])
still equals order[i] (or clearing chan->lane_known on mode change) avoids
writing a stale lane code.

[ ... ]

> +	/*
> +	 * A latch starts a new acquisition; see sit9531x_reselect(). If the
> +	 * page-0 update also applies another PLL's partly written table, that
> +	 * PLL keeps forced holdover until the write-back of its table latches.
> +	 */
> +	if (!prg_rc) {
> +		chan->tracked =3D false;
> +		chan->stall_polls =3D 0;
> +		chan->reselect_armed =3D false;
> +	}

[Severity: Medium]
Does clearing chan->reselect_armed under !prg_rc defeat retry after a failed
table write in sit9531x_reselect()?

If an I2C error aborts the slot writes or active-selection update,
sit9531x_prio_table_commit() rolls back and still calls
sit9531x_prio_prg_commit().  When that latch succeeds, chan->reselect_armed=
 is
cleared despite rc !=3D 0, even though sit9531x_reselect() expects a retry.

With reselect_armed false and top =3D=3D chan->live_top, sit9531x_reselect(=
) skips
retrying until the stall timer expires (10 s up to 640 s).  Separately,
sit9531x_reselect_arm() leaves chan->live_top zero-initialized at probe
(0, i.e. IN0P) instead of SIT9531X_PRIO_SRC_NONE.

Gating the reselect_armed and stall_polls reset on !rc and initializing
chan->live_top to SIT9531X_PRIO_SRC_NONE at probe would fix both.

[ ... ]

> @@ -943,15 +2050,21 @@ static void sit9531x_dev_periodic_work(struct kthr=
ead_work *work)
>  		enable_irq(sitdev->irq);
>  		dev_info(sitdev->dev, "IRQ %d enabled again\n", sitdev->irq);
>  	}
> -	sit9531x_dev_ref_states_update(sitdev);
> -	sit9531x_dev_chan_states_update(sitdev);
> +	answered =3D sit9531x_dev_ref_states_update(sitdev);
> +	answered |=3D sit9531x_dev_chan_states_update(sitdev);
>  	mutex_unlock(&sitdev->multiop_lock);

[Severity: Medium]
Does holding sitdev->multiop_lock across sit9531x_dev_chan_states_update()
stall global dpll_lock and the IRQ thread while multiple PLLs commit tables?

sit9531x_prio_table_commit() sleeps 10-12 ms unconditionally plus latch and
holdover-clear retry sleeps (including a trailing sleep after the final fai=
led
holdover-clear attempt).  When all four PLLs re-select on the same tick,
multiop_lock is held across at least 44-56 ms of sleeps.

All read-only DPLL getters acquire multiop_lock while holding the global
dpll_lock, so a concurrent DPLL Netlink get or dump blocks unrelated DPLL
devices for the entire multi-PLL commit, and sit9531x_irq_thread_fn() keeps
INTRB masked while waiting on multiop_lock.

Dropping multiop_lock between PLLs or separating cached snapshot reads from
I2C serialization would avoid stalling global dpll_lock across these sleeps.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 0e1d226776fa0..2fa5c2ffe891b 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -177,14 +308,165 @@ sit9531x_dpll_input_pin_direction_get(const struct=
 dpll_pin *pin,
[ ... ]
> +	case DPLL_PIN_STATE_SELECTABLE:
> +		/*
> +		 * The receiver can be off even when this PLL already lists the
> +		 * input. One just turned on may show no signal yet at the pick,
> +		 * which takes it as any source without signal.
> +		 */
> +		if (!ref->enabled) {
> +			rc =3D sit9531x_input_enable(sitdev, dpin->id);
> +			if (rc)
> +				break;
> +			enabled_here =3D true;
> +		}
> +		rc =3D sit9531x_input_prio_add(sitdev, sitdpll->id, hw_src);
> +		if (rc && !sit9531x_input_prio_present(sitdev, sitdpll->id,
> +						       hw_src)) {
> +			if (enabled_here && !ref->pll_mask)
> +				sit9531x_input_disable(sitdev, dpin->id);
> +			break;
> +		}
> +		rc =3D 0;
> +		ref->pll_mask |=3D pll_bit;
> +		break;

[Severity: Low]
Should this path clear ref->off_pending when claiming the input while
ref->enabled is already true?

If an earlier sit9531x_input_disable() failed on its initial register read,=
 it
set ref->off_pending =3D true while leaving ref->enabled =3D true.  A subse=
quent
DPLL_PIN_STATE_SELECTABLE request then skips sit9531x_input_enable(), sets
ref->pll_mask |=3D pll_bit, and leaves ref->off_pending set.

Until the next non-stale poll clears it, unbinding while any PLL is stale l=
ogs
a false gate-off warning in sit9531x_dev_stop(), and an external force-off
would cause sit9531x_input_off_retry() to re-enable a receiver this driver =
did
not disable.

[ ... ]

> @@ -194,13 +476,21 @@ sit9531x_dpll_xo_pin_state_on_dpll_get(const struct=
 dpll_pin *pin,
>  				       enum dpll_pin_state *state,
>  				       struct netlink_ext_ack *extack)
>  {
> -	*state =3D DPLL_PIN_STATE_CONNECTED;
> +	struct sit9531x_dpll_pin *dpin =3D pin_priv;
> +	struct sit9531x_dpll *sitdpll =3D dpll_priv;
> +	struct sit9531x_dev *sitdev =3D sitdpll->dev;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	sit9531x_dpll_selection_state_get(sitdev, sitdpll, dpin->id, state);
> +	mutex_unlock(&sitdev->multiop_lock);
> +
>  	return 0;
>  }
> =20
>  static const struct dpll_pin_ops sit9531x_dpll_xo_pin_ops =3D {
>  	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,
>  	.state_on_dpll_get	=3D sit9531x_dpll_xo_pin_state_on_dpll_get,
> +	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_ge=
t,
>  };

[Severity: Low]
sit9531x_dpll_xo_pin_state_on_dpll_get() is identical to
sit9531x_dpll_input_pin_state_on_dpll_get() above.  Could
sit9531x_dpll_xo_pin_ops reuse sit9531x_dpll_input_pin_state_on_dpll_get
directly, just like direction_get and operstate_on_dpll_get?

[ ... ]

> @@ -264,24 +559,35 @@ void sit9531x_dpll_changes_check(struct sit9531x_dp=
ll *sitdpll)
[ ... ]
> -		changed =3D pin->seen && state !=3D pin->pin_state;
> +		changed =3D pin->seen && (state !=3D pin->pin_state ||
> +				       operstate !=3D pin->operstate);
>  		pin->pin_state =3D state;
> +		pin->operstate =3D operstate;
>  		pin->seen =3D true;
>  		if (changed) {
>  			dev_dbg(sitdev->dev, "%s state changed\n", pin->label);
>  			dpll_pin_change_ntf(pin->dpll_pin);
>  		}

[Severity: Low]
Does this emit four identical Netlink notifications for every shared input =
pin
transition?

All four DPLLs share one struct dpll_pin per physical input, and
sit9531x_dev_periodic_work() checks each DPLL separately.  When a shared in=
put
changes operstate, all four wrappers call dpll_pin_change_ntf(), even though
dpll_msg_add_pin_dplls() already serializes every parent DPLL in one messag=
e.

Deduplicating changed struct dpll_pin pointers across the four DPLLs in
sit9531x_dev_periodic_work() would avoid the 3x redundant broadcasts and
global dpll_lock acquisitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D7
