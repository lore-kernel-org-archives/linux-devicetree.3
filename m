Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721197;
	b=cHyddBpMyEsnSBK7sIBB3vHTemKohiVLzFq9Bx5eZ26Tj5A4nCXCrLpD6bQ0juv/Aiwg
	 VrR8qfcBF3Lywyeu4U1Rt/Ntyje+rdbLMVvBu6C3sSvvehWeiBzkVdtHhxtMS1Qofz5nN
	 U9KvDacAO1jF56NELDenGxLpKlWaU1Af4B7T7fz8NFp401hSrq8oWZqIUbxuFgqfdMNpl
	 w1ybPKkdG2wS0oAqJQdfXYAJuXaZmefjnofDD0yJpB/5MwQgtdIzdC53HDon6ezUeXNG7
	 jbkNwpaGPLzjRF7PXR9Azju4reOlD541gfo92jzR9bi1aLJUUvsSx+FcBRhbi5lNtow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VTJkoMVQ1SzgR8e43sBnKvILeM1wCzD0tEvAbK2/Lcs=;
	b=kkWV+Hw1BjM6nZUlTEIR+xNbV3O8rvphthl9dtZFkMN2+QMvCSeoj7ELmyb6pH426Rmt
	 aEdkNEZGUbUwK6uaWvVTr51UR066N3uo46StSger48kn+LYiZYu/tQXa2zk/dlbwQTIsG
	 U/y2e1X5uI6/Zybg/eG5y/K5+0gnb6aHy9cX4Y+ES2mlQTbPEIJTYtnCIDtz24Rmr7gaa
	 zgCvgy0PyIWFhMuTEEY2CiGrD4RiK9xwpemkEApeWKjRyXy0wc6CA4zBcmwIZNeooCB9R
	 eGkL2BBvim5zjk0Dkje06DJeoZAsbyaEIkr5MtxFTNZD1RdIo7xbqVgz+/DeTgzDvIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McxoI9ab;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42998606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McxoI9ab
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80C91F000DA;
	Sat, 19 Dec 2026 22:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721196;
	bh=VTJkoMVQ1SzgR8e43sBnKvILeM1wCzD0tEvAbK2/Lcs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=McxoI9abvExsGJ7TemXhGx4AGTeQKtTA83eAeFq0zFvp4Jb0vMv+XMjuLmmJZWbBd
	 caKfVWHD54CHi25sImious/Y73EgM3n5CqlIv1wT2DBzM/nT0RqKEVWdXev/S35J7H
	 Mr5WkliNvxDYsLIWFhOUQ4ElAB2d8zIxWZVb87gRAYlMSRBMcguZTSBrcyWDTL/j37
	 3wwI5sCQJVfCP8/Zr1Cxsj/nBMInLLFF51pHeBD1N9BfbD3ubrkT3HRq17p6m3WwjV
	 +AvQfvASKPJtiwrAlpmiWx5HK9f6zcRjcFBpJ4YU9byztdRJq6RIvbZOUKvaQW+B/j
	 iweujtV2POJIA==
Message-ID: <sashiko-outbox-279902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 06/13] dpll: sit9531x: register DPLL
 devices and pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-7-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-7-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 22:59:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dpll: sit9531x: multiop_lock held across I2C bursts stalls
  global dpll_lock
- [Medium] dpll: sit9531x: unbalanced disable_irq_nosync() in
  sit9531x_irq_thread_fn()
- [Low] dpll: sit9531x: redundant I2C reads and page switches in poll,
  probe, and resume
--

commit ddafb4311c37bd43d4c9b2ea915d675f39358fd2
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: register DPLL devices and pins

This commit registers each on-chip PLL as a DPLL device with lock status
and mode callbacks, registers the XO (or another PLL via OCXO_SEL) as an
input pin, and adds a periodic kthread poll, threaded INTRB handler, and
sleep PM callbacks.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 5d19d9746ac46..2ff5a927788a1 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> +static int sit9531x_chan_state_fetch(struct sit9531x_dev *sitdev, u8 pll=
_idx)
> +{

[ ... ]

> +	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_OUTER_LOL_STATUS,
> +			      &outer_lol);
> +	if (rc)
> +		return rc;

[ ... ]

> +	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_PLL_INNER_LOL_STATUS,
> +			      &inner_lol);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_HO_FREEZE_STATUS,
> +			      &ho_freeze);
> +	if (rc)
> +		return rc;

[Severity: Low]
As reported by Jakub Kicinski on v15 [1], can the three chip-wide page 0
status registers be read once per poll tick instead of once per PLL?

sit9531x_chan_state_fetch() is called four times per 500 ms tick from
sit9531x_dev_chan_states_update(), so reading outer LOL, inner LOL, and
holdover freeze inside the per-PLL helper repeats nine reads and adds
extra page switches back to each PLL page on every tick.

sit9531x_dev_ref_states_update() similarly calls sit9531x_ref_state_fetch()
eight times per tick (16 page 0x02 reads) for force/state bitmask registers
that pack all four input pairs into at most six distinct bytes.  During
probe and sit9531x_resume(), sit9531x_out_state_fetch() also re-reads all
four PLL output-enable maps inside the per-output loop, issuing 144 I2C
transfers on SiT95316 for the same 8 bytes.

On a 100 kHz I2C bus this adds avoidable bus occupancy and multiop_lock
hold time on every poll tick, probe, and resume.

[ ... ]

> +static void sit9531x_dev_periodic_work(struct kthread_work *work)
> +{
> +	struct sit9531x_dev *sitdev =3D container_of(work, struct sit9531x_dev,
> +						   work.work);
> +	struct sit9531x_dpll *sitdpll;
> +	bool latched;
> +	int rc;
> +
> +	/*
> +	 * Release multiop_lock before the change checks: their notifications
> +	 * take DPLL-subsystem locks, which nest outside it.
> +	 */
> +	mutex_lock(&sitdev->multiop_lock);

[ ... ]

> +	sit9531x_dev_ref_states_update(sitdev);
> +	sit9531x_dev_chan_states_update(sitdev);
> +	mutex_unlock(&sitdev->multiop_lock);

[Severity: Medium]
Can holding sitdev->multiop_lock across I2C polling bursts stall the
global dpll_lock?

sit9531x_dpll_lock_status_get(), sit9531x_dpll_mode_get(), and
sit9531x_dpll_supported_modes_get() are invoked under global dpll_lock
(for example from dpll_nl_device_get_dumpit() and dpll_device_change_ntf()),
and each acquires sitdev->multiop_lock solely to read cached chan fields.

Meanwhile sit9531x_dev_periodic_work() holds multiop_lock across the full
~105-transfer I2C poll burst every 500 ms without aborting early on bus
errors.  sit9531x_irq_thread_fn() also holds it across up to four W1C
clear passes, and sit9531x_resume() holds it across ~300+ I2C transfers.
Any netlink query or notification overlapping those transfers stalls all
other DPLL devices and queries across the kernel.

Reading into local snapshots under multiop_lock and publishing the cached
state under a separate lightweight lock never held across I2C transfers
would decouple dpll_lock from bus latency.

[ ... ]

> +static irqreturn_t sit9531x_irq_thread_fn(int irq, void *data)
> +{

[ ... ]

> +	if (rc) {
> +		dev_warn_ratelimited(sitdev->dev,
> +				     "IRQ: failed to clear notifications: %d\n",
> +				     rc);
> +		if (++sitdev->irq_ack_fails < SIT9531X_IRQ_ACK_TRIES)
> +			return IRQ_NONE;
> +
> +		dev_err(sitdev->dev,
> +			"IRQ %d disabled: notifications cannot be cleared, polling until they=
 can\n",
> +			irq);
> +		mutex_lock(&sitdev->multiop_lock);
> +		sitdev->irq_off =3D true;
> +		disable_irq_nosync(irq);
> +		mutex_unlock(&sitdev->multiop_lock);
> +		return IRQ_NONE;
> +	}
> +
> +	sitdev->irq_ack_fails =3D 0;

[Severity: Medium]
Can sit9531x_irq_thread_fn() call disable_irq_nosync() twice and leave
INTRB permanently disabled?

devm_request_threaded_irq() inherits the firmware trigger type.  On
edge-triggered lines (handle_edge_irq()) or IRQCHIP_ONESHOT_SAFE
controllers (where __setup_irq() strips IRQF_ONESHOT), the line is not
masked while the thread sleeps on I2C:

irq thread                        <hardirq>
sit9531x_irq_thread_fn()
  /* 8th I2C fail */
                                  irq_default_primary_handler()
                                    set IRQTF_RUNTHREAD
  sitdev->irq_off =3D true
  disable_irq_nosync(irq)
    /* desc->depth: 0 -> 1 */
  return IRQ_NONE
irq_wait_for_interrupt()
  /* IRQTF_RUNTHREAD set */
sit9531x_irq_thread_fn()
  /* 9th I2C fail */
  sitdev->irq_off =3D true
  disable_irq_nosync(irq)         <-- desc->depth: 1 -> 2

When I2C later recovers, sit9531x_dev_periodic_work() clears
sitdev->irq_off and calls enable_irq() once, leaving desc->depth at 1 so
INTRB remains disabled even though the driver logs that it was re-enabled.

sitdev->irq_ack_fails is also updated outside multiop_lock here while
sit9531x_dev_periodic_work() resets it under multiop_lock, creating a
data race.  Updating both irq_ack_fails and irq_off under multiop_lock
and guarding disable_irq_nosync(irq) with if (!sitdev->irq_off &&
sitdev->irq) avoids both issues.

[1] https://lore.kernel.org/r/20261117021814.2220156-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D6
