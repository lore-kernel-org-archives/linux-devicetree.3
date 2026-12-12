Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115757;
	b=cF3ijVZiSieWLyQPKXK8ueiYx7VMj8jwSKAv/LyT/3fk4aVsPwHrOraW5y8x7/kRKJb/
	 HQ02xAMYtjvTmqJ3MK9Fz57tzS/bCkSiqiQTXIHw8tvWWjAq0RDCwZy/wmvib3fO1UxuE
	 uXY4VDpO7qONM00hbZsPQVXwMAKa6IM3Cre1U2W2JtAEmap21+NOT+D95xRHmw2+sW0Je
	 i43y+7fvtgv872rg1axA9Kmyrgv4mdHPWd0vNhPRLV/qa+i9erjIUJ5Ta+J91OcSVQth2
	 r96Qo62AtuSsV+j63sRMyh6slKHfEfNrIwYUnqy/sOq8n2D1ONajY67kUX+vpqmC/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EzyojFJE/96wXLhWVToMgbzMCbpSA0H3yYqUmHhHwEc=;
	b=yfM+I2iz+mShNTtHxA1izGHAmUbCJwsmS/xFLYu+Zxm5wV4zMBAACxvOJ0kwhj7kxcml
	 z9eKnBrp1+2rrprpezOEU0Q4c62ksVrf3D95+BQs5tETwAG8KL0/dcgQ6hDIuvYtSQpP7
	 p7b97Za69OiO0na8C+NCAaXcTnGJDB86pdE884y15NOg99IjVbYYevRmwkGtg2tpCHjTb
	 7M7QL51swnRS8PSHhObk81U3ED92jtSfddOo4pBBZhKKhKKHpMH4gyEFtefmqmmZSpJrn
	 2/1K/8rVVb11smkdgvKljkNtwV0Rlh5dDi1q7sUnM8wqQT+2YJfJFSC3NohklStMBgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSou30KY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3233C606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSou30KY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7781F01565;
	Sat, 12 Dec 2026 22:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115756;
	bh=EzyojFJE/96wXLhWVToMgbzMCbpSA0H3yYqUmHhHwEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DSou30KYaa27Hmpcd1wDfLtcRinzrlOc9XkenJMmbS4ytZAIrwWNiRDc/270WZugX
	 iGvu+uQxHRvlzF87LiEYBbONt0JVWCRUqjE6JpLKqPhrH7uu4ZFP5QbM9DRnO/Fx7u
	 1KxLr+F0zynCfa+Jz5nbwgxNE+5krW9D8JbvrqY6PxlZCZ5USm4EYQjRgqsADv7f+G
	 Ctwl1LIqPD7pU++sjfOuWuL8BaTiD4VIyZgsUc1Sgae41IpxZ6XN7SVIlcr/Np0yW+
	 Ifb0JfAvyRTlfaIO6AmsVAgOuzCyWWxBKySkJLuXg4Vw68RlDtFzo+74Qq8YIejscS
	 pmUYaYyCUMDcg==
Message-ID: <sashiko-outbox-266103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v18 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211224841.8862-11-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-11-arouhi@sitime.com>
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
Date: Sat, 12 Dec 2026 22:49:16 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dpll: sit9531x: output state helpers ignore out->routed after
  resume
- [Medium] dpll: sit9531x: sit9531x_dpll_output_pin_frequency_set()
  spuriously notifies
- [Medium] dpll: sit9531x: sit9531x_output_freq_get() holds dpll_lock
  across 18 I2C ops
- [Low] dpll: sit9531x: duplicate code in output enable/disable and
  refresh helpers
- [Low] dpll: sit9531x: resume overwrites Hi-Z config for part-muted
  CMOS outputs
--

commit ef6ef5c33db609d613ce7f2d1b6452fc88c9b574
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: implement output pin state on a DPLL

This commit implements get and set callbacks for output pin state by
controlling the per-slot Hi-Z override registers and starts registering
routed output pins with the DPLL core. It also consolidates the
programming-state exit path and adds retry handling for closing the
output-system debug key.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index b6206cc5523ed..d0654c1fbf605 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> +/* Re-read an output's mute state. Caller must hold sitdev->multiop_lock=
. */
> +int sit9531x_output_state_refresh(struct sit9531x_dev *sitdev, u8 out_id=
x)
> +{
> +	bool muted, part;
> +	int rc;
> +
> +	lockdep_assert_held(&sitdev->multiop_lock);
> +
> +	rc =3D sit9531x_output_forced_hiz(sitdev, out_idx, &muted, &part);
> +	if (rc)
> +		return rc;
> +
> +	sitdev->out[out_idx].enabled =3D !muted;
> +	sitdev->out[out_idx].part_muted =3D part;
> +	sitdev->out[out_idx].state_stale =3D false;
> +
> +	return 0;
> +}

[Severity: Medium]
Should sit9531x_output_state_refresh(), sit9531x_output_disable(), and
sit9531x_output_enable() check out->routed before updating out->enabled or
writing Hi-Z registers?

When an output becomes unrouted across suspend/resume,
sit9531x_out_state_fetch() clears out->routed and out->enabled while the
pin remains registered on its original DPLL.  If the slot's Hi-Z force
bits are clear, a subsequent state_on_dpll_set() (or state_on_dpll_get()
while state_stale is set) calls sit9531x_output_state_refresh(), flips
out->enabled back to true, allows Hi-Z writes on an unrouted slot, and
reports the unrouted pin as DPLL_PIN_STATE_CONNECTED.

[ ... ]

> +/* Caller must hold sitdev->multiop_lock. */
> +int sit9531x_output_disable(struct sit9531x_dev *sitdev, u8 index)
> +{
> +	const struct sit9531x_chip_info *info =3D sitdev->info;
> +	int rc, state_rc;
> +	bool muted, part;
> +	u8 slot;
> +
> +	lockdep_assert_held(&sitdev->multiop_lock);
> +
> +	if (index >=3D info->num_outputs)
> +		return -EINVAL;
> +
> +	slot =3D info->clkout_map[index];
> +	rc =3D sit9531x_outsys_debug_open(sitdev);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D sit9531x_output_hiz_write(sitdev, slot, true, &sitdev->out[index=
]);
> +	sit9531x_outsys_debug_close(sitdev);
> +
> +	/* Read back the Hi-Z state */
> +	state_rc =3D sit9531x_output_forced_hiz(sitdev, index, &muted, &part);
> +	if (!state_rc) {
> +		sitdev->out[index].enabled =3D !muted;
> +		sitdev->out[index].part_muted =3D part;
> +		sitdev->out[index].state_stale =3D false;
> +	} else {
> +		sitdev->out[index].state_stale =3D true;
> +		if (!rc)
> +			rc =3D state_rc;
> +	}
> +
> +	return rc;
> +}
> +
> +/* Caller must hold sitdev->multiop_lock. */
> +int sit9531x_output_enable(struct sit9531x_dev *sitdev, u8 index)
> +{
> +	const struct sit9531x_chip_info *info =3D sitdev->info;
> +	int rc, state_rc;
> +	bool muted, part;
> +	u8 slot;
> +
> +	lockdep_assert_held(&sitdev->multiop_lock);
> +
> +	if (index >=3D info->num_outputs)
> +		return -EINVAL;
> +
> +	slot =3D info->clkout_map[index];
> +	rc =3D sit9531x_outsys_debug_open(sitdev);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D sit9531x_output_hiz_write(sitdev, slot, false,
> +				       &sitdev->out[index]);
> +	sit9531x_outsys_debug_close(sitdev);
> +
> +	state_rc =3D sit9531x_output_forced_hiz(sitdev, index, &muted, &part);
> +	if (!state_rc) {
> +		sitdev->out[index].enabled =3D !muted;
> +		sitdev->out[index].part_muted =3D part;
> +		sitdev->out[index].state_stale =3D false;
> +	} else {
> +		sitdev->out[index].state_stale =3D true;
> +		if (!rc)
> +			rc =3D state_rc;
> +	}
> +
> +	return rc;
> +}

[Severity: Low]
Could sit9531x_output_disable() and sit9531x_output_enable() be combined
into a single helper taking a boolean parameter and calling
sit9531x_output_state_refresh()?

The two functions differ only in the mute flag passed to
sit9531x_output_hiz_write(), both open-code the readback already in
sit9531x_output_state_refresh(), and their only caller in
sit9531x_dpll_output_pin_state_on_dpll_set() already has a bool enable.

[ ... ]

> @@ -3218,20 +3425,33 @@ static void sit9531x_dpll_pins_unregister(struct =
sit9531x_dpll *sitdpll)
>  	}
>  }
> =20
> -/* Check if the pin class has a state callback, which the DPLL core requ=
ires */
> +/*
> + * An output is registered when routed to this DPLL, whether or not it is
> + * driving.
> + */
>  static bool sit9531x_dpll_pin_is_registrable(struct sit9531x_dpll *sitdp=
ll,
>  					     enum dpll_pin_direction dir,
>  					     u8 index)
>  {
>  	struct sit9531x_dev *sitdev =3D sitdpll->dev;
> =20
> -	if (dir !=3D DPLL_PIN_DIRECTION_INPUT)
> +	if (dir =3D=3D DPLL_PIN_DIRECTION_INPUT) {
> +		if (index =3D=3D SIT9531X_MAX_INPUTS)
> +			return true;
> +		if (index =3D=3D SIT9531X_INTSYNC_PIN_ID)
> +			return false;
> +
> +		return sit9531x_input_pin_is_registrable(sitdev, index);
> +	}
> +
> +	if (index =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID)
>  		return false;
> =20
> -	if (index =3D=3D SIT9531X_MAX_INPUTS)
> -		return true;
> +	if (index >=3D sitdev->info->num_outputs)
> +		return false;
> =20
> -	return sit9531x_input_pin_is_registrable(sitdev, index);
> +	return sitdev->out[index].pll_idx =3D=3D sitdpll->id &&
> +	       sitdev->out[index].routed;
>  }

[Severity: Medium]
Now that up to 12 output pins are registered per chip, can
sit9531x_dpll_output_pin_frequency_get() stall the global dpll_lock across
hundreds of synchronous I2C transfers during DPLL_CMD_PIN_GET dumps?

dpll_nl_pin_get_dumpit() holds dpll_lock across every pin and calls
sit9531x_dpll_output_pin_frequency_get() -> sit9531x_output_freq_get().
With REGCACHE_NONE, each call switches pages three times and reads 15
registers (18 I2C transfers per output pin, up to 216 per SiT95316 chip),
stalling every DPLL device in the system as well as the driver's own
periodic work and IRQ thread.

Since struct sit9531x_out already caches freq, serving out->freq unless a
stale flag is set (like state_stale in
sit9531x_dpll_output_pin_state_on_dpll_get()) would avoid bus I/O under
dpll_lock.

[ ... ]

> @@ -3883,17 +4103,26 @@ static int sit9531x_resume(struct device *dev)
>  	sit9531x_ref_pll_mask_rebuild(sitdev);
>  	for (i =3D 0; i < sitdev->info->num_outputs; i++) {
>  		struct sit9531x_out *out =3D &sitdev->out[i];
> +		u8 hiz_mask =3D out->hiz_mask, hiz_state =3D out->hiz_state;
> +		bool enabled =3D out->enabled;
>  		bool routed =3D out->routed;
>  		u8 pll_idx =3D out->pll_idx;
> =20
>  		rc =3D sit9531x_out_state_fetch(sitdev, i);
> -		if (rc)
> +		/* A muted output keeps the Hi-Z record taken before the mute */
> +		if (rc || (!enabled && !out->enabled)) {
> +			out->hiz_mask =3D hiz_mask;
> +			out->hiz_state =3D hiz_state;
> +		}
> +		if (rc) {
>  			dev_warn(sitdev->dev,
>  				 "out%u: state not read on resume: %d\n",
>  				 i, rc);
> +			out->state_stale =3D true;
> +		}
>  		if (out->routed !=3D routed || out->pll_idx !=3D pll_idx)
>  			dev_warn(sitdev->dev,
> -				 "out%u: routing changed over suspend\n",
> +				 "out%u: routing changed over suspend; its pin stays on the DPLL it =
was registered on\n",
>  				 i);
>  	}
>  	mutex_unlock(&sitdev->multiop_lock);

[Severity: Low]
Does this guard lose the saved hiz_mask and hiz_state record if a dual-pad
CMOS output was part_muted before suspend?

If a failed Hi-Z write and rollback leave one CMOS pad forced
(out->enabled =3D=3D true, out->part_muted =3D=3D true) and the system susp=
ends
and resumes without chip power loss, sit9531x_out_state_fetch() sees
muted =3D=3D false, records that forced pad into out->hiz_mask, and clears
out->part_muted.  Because both enabled and out->enabled are true, the
saved Hi-Z record is not restored, leaving that pad stuck in Hi-Z across
later CONNECTED and mute/unmute requests until rebind.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 23e3033c15a3c..895c4e067eeab 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -679,7 +680,9 @@ sit9531x_dpll_output_pin_frequency_set(const struct d=
pll_pin *pin,
>  	rc =3D sit9531x_output_freq_set(sitdev, dpin->id, actual_pll,
>  				      frequency);
>  	if (rc) {
> -		if (!sit9531x_output_freq_get(sitdev, dpin->id, &hz))
> +		if (sit9531x_output_freq_get(sitdev, dpin->id, &hz))
> +			moved =3D true;
> +		else
>  			moved |=3D hz !=3D was;
>  	}
>  	mutex_unlock(&sitdev->multiop_lock);
> @@ -690,8 +693,115 @@ sit9531x_dpll_output_pin_frequency_set(const struct=
 dpll_pin *pin,
>  		NL_SET_ERR_MSG(extack, "Output frequency set failed");
>  		/* The core notifies only a request that succeeded */
>  		dpll_pin =3D READ_ONCE(dpin->dpll_pin);
> -		if (moved && dpll_pin)
> -			__dpll_pin_change_ntf(dpll_pin);
> +		if (moved && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {
> +			mutex_lock(&sitdev->multiop_lock);
> +			sitdev->out[dpin->id].ntf_pending =3D true;
> +			mutex_unlock(&sitdev->multiop_lock);
> +		}
> +	}

[Severity: Medium]
Can treating -ENODATA from sit9531x_output_freq_get() as moved =3D true emit
a spurious DPLL_CMD_PIN_CHANGE_NTF notification?

For an output pin whose divider or PLL VCO is unresolved (which probe
permits, leaving out->freq =3D=3D 0), a rejected frequency set fails before
touching hardware and sit9531x_output_freq_get() returns -ENODATA.
Treating -ENODATA as hz =3D 0 (matching sit9531x_dpll_output_pin_frequency_=
get())
instead of an I2C failure would avoid notifying when the reported
frequency stayed at 0 Hz.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224841.8862=
-1-arouhi@sitime.com?part=3D10
