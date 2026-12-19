Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721199;
	b=FD4K9amN0VwYYEj66QiOPyVH0sFlXM+zfpYXBv56rUgR3we5XnACAYYrlc/u5ER3AuV7
	 Na3KuEwsOsJNylyxVtrZjrYVWVLdoH2O2+994+TD0DTeJmuiVLaPOnncugZEqIjUkR4hZ
	 Fz6XWP4Dv4zGGjdoWGKpKM9e4jMgeiaZZ0pHaVi/kSxZvky2Q2VOUBvVVUSxbZXBm12oL
	 wi7a1LhC7YEIGZZfOjFrQl9htja/nQlpZ4bB2fokqwiRmAigOToDcHhleaaTZWnYrMH4n
	 AzmloxiRM+Ptd46qxTzvj11hvV7zuD7rBFk5mwjF7+RRMjX8W3n3Mjl/8zsL9BG6OUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8QKYaYVq2tA4lQMXnj4v66uXATlZSylQAwsyGHkSBhE=;
	b=u0Lt2eU19tAOaww8U3vIYeexRzg8TcmSE3/3AqY4wo6lJR/e8L2JJNrrgor+q8OH8ldF
	 EaafXs+XWbExw3US47q5HW/S5FLHdfcaLM04qd36xXjTDOePNv7XqmzJKaap1qMJiS3Zi
	 PlrVq6GyrNWnJCAUMtENtQuxsZP33cwaWXraG57IxyePYhkL/7U0aY1oxCgZgLHv7HUjU
	 b2ihPyV4mwSFCq/D8SmLIKWiNb2Y/eGlq1qhqj7ewMNLWBVoEfrq0/Y7WtjaP3HM16egK
	 WA2blPkD3SmIL30m9jBg7rgrPnBp6OTA+nUVn/ivmTSj4o2KOtmXWatI6fMiSQw0wzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FVrhYU/s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C642606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVrhYU/s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30C71F000D9;
	Sat, 19 Dec 2026 22:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721198;
	bh=8QKYaYVq2tA4lQMXnj4v66uXATlZSylQAwsyGHkSBhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FVrhYU/s2E3yuwsB2C4426sDW2lBpgQpMIrSu4AQY2qoaltm66nxNc/25j6VfQ1z8
	 GkrIyd9W+2i/nnUs+hz/I0zBtbWuJz5fBYErrM6bNRvyiyDjSt1WrZ1ayMTmhlOhYO
	 cj4FSGMZgkrCxfZrh0lU4yvnbpiexFduDk76pYg1nCwDTZ6daBnGPfMRvnVsk7Dimu
	 iaFAEZ3/NFQaLrXiL2GZyT9NVMGzLDt//XlvUDRoPYJ3r4zbIjhL9zQawtPKRceULb
	 Rslw0i1g/IgXoy0RfrboFsrlYfK1Ins+OB5BfvTYikDJrcsZ9Ko/sZNkt0kwQc4D0n
	 wEqwYLgZ2iFLg==
Message-ID: <sashiko-outbox-279905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 09/13] dpll: sit9531x: add support to get
 and set frequency on pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-10-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-10-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 22:59:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dpll: sit9531x: external phase-flush trigger restored before
  PLL disarm/unpark
- [Medium] dpll: sit9531x: synchronous I2C timeout fan-out under global
  dpll_lock
- [Low] dpll: sit9531x: unbounded 500 ms poll retry of 100 ms prg relock
  sleep
--

commit cad4c2c9da049717b175707a7eefaafc17760d9a
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: add support to get and set frequency on pins

This commit adds frequency get support for input and output pins and output
frequency programming via the output divider registers, with phase flush
and retry handling for failed bank updates or loop re-locks.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 92617543098da..47983962b33d2 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -1270,6 +1452,551 @@ int sit9531x_input_prio_add(struct sit9531x_dev *=
sitdev, u8 pll_idx,
>  					 chan->prio_mask | BIT(input_idx));
>  }

[ ... ]

> +static int sit9531x_output_phase_flush(struct sit9531x_dev *sitdev, u8 p=
ll_idx)

[ ... ]

> +	/*
> +	 * No delay between set and clear; one I2C transfer is longer than the
> +	 * minimum pulse width.
> +	 */
> +	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1,
> +			       ctrl | SIT9531X_DIVO_PHASE_TRIG);
> +	if (rc)
> +		goto restore;
> +
> +	/*
> +	 * Clear the trigger with the register trigger still selected, as
> +	 * Dely_program_output.py does; the select goes back after it.
> +	 */
> +	rc =3D sit9531x_write_close(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1, ctrl);
> +
> +restore:
> +	ret =3D sit9531x_write_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1, orig);
> +	if (ret && !rc)
> +		rc =3D ret;
> +
> +disarm:
> +	/*
> +	 * Restore the profile's flush enable; an armed flush re-flushes every
> +	 * output divider of this PLL on the next trigger.
> +	 */
> +	if (!(armed_mask & BIT(pll_idx))) {
> +		ret =3D sit9531x_update_pll_u8(sitdev, pll_idx,
> +					     SIT9531X_PLL_REG_PHFL_CTRL,
> +					     SIT9531X_PLL_PHFL_ON_DEMAND_EN, 0);
> +		if (!ret)
> +			ret =3D sit9531x_pll_small_update(sitdev, pll_idx);
> +		if (ret && !rc)
> +			rc =3D ret;
> +	}
> +
> +unpark:
> +	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {
> +		if (!(parked & BIT(i)))
> +			continue;

[Severity: Medium]
Should sit9531x_output_phase_flush() disarm pll_idx and unpark the other
PLLs before restoring SIT9531X_REG_GPIO_FUNC_CTRL1 to orig?

On boards using an external trigger (SIT9531X_DIVO_PHASE_SEL_REG clear in
orig), writing orig first reconnects the external trigger pin while pll_idx
is still armed and parked PLLs are still disarmed.  An external pulse during
those I2C transfers spuriously flushes pll_idx and misses the parked PLLs.

Keeping SIT9531X_DIVO_PHASE_SEL_REG set until disarm: and unpark: settle
would avoid that window.  Also, if asserting SIT9531X_DIVO_PHASE_TRIG fails
after reaching the chip, jumping straight to restore: skips clearing
SIT9531X_DIVO_PHASE_TRIG while SIT9531X_DIVO_PHASE_SEL_REG is still set.

[ ... ]

> @@ -2132,9 +2859,17 @@ static void sit9531x_reselect(struct sit9531x_dev =
*sitdev, u8 pll_idx)
>  static bool
>  sit9531x_dev_chan_states_update(struct sit9531x_dev *sitdev)
>  {
> -	bool answered =3D false;
> +	bool answered =3D false, bank;
>  	int i, rc;
> =20
> +	/* Retry pending writes first so the reads below see their result */
> +	if (sitdev->bank_pending || sitdev->loops_open) {
> +		bank =3D sitdev->bank_pending;
> +		sit9531x_prg_retry(sitdev);
> +		if (bank && !sitdev->bank_pending)
> +			dev_info(sitdev->dev, "output divider bank updated\n");
> +	}

[Severity: Low]
Can sit9531x_prg_retry() here repeatedly hold sitdev->multiop_lock across
the 100 ms msleep() in sit9531x_prg_relock() on every 500 ms poll tick?

If a flaky I2C bus lets OUTSYS_DEBUG, SIT9531X_LOOP_LOCK, and at least one
state read succeed while divo_old writeback or SIT9531X_UPDATE_NVM_BANK
keeps failing, bank_pending stays set and sit9531x_dev_periodic_work()
resets poll_fails to 0.

Without its own backoff or retry cap, each 500 ms tick then stalls
sit9531x_irq_thread_fn() and any concurrent DPLL netlink getter (which
holds global dpll_lock) for 100 ms.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index be6b4a3a49acb..fd7fce94d5e59 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -629,8 +685,92 @@ sit9531x_dpll_output_pin_direction_get(const struct =
dpll_pin *pin,
>  	return 0;
>  }
> =20
> +/*
> + * Report the cached Fvco / DIVO, or 0 Hz when the divider chain does not
> + * resolve or cannot be read: an error fails the whole pin dump, and 0 Hz
> + * matches no request, so the core takes none as already applied. A rate
> + * outside the advertised ranges is reported as found.
> + */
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
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	if (sitdev->out[dpin->id].freq_stale)
> +		sit9531x_output_freq_get(sitdev, dpin->id, frequency);
> +	*frequency =3D sitdev->out[dpin->id].freq_stale ? 0 :
> +		     sitdev->out[dpin->id].freq;
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	return 0;
> +}

[Severity: Medium]
Does calling sit9531x_output_freq_get() here multiply I2C timeouts across
all output pins while global dpll_lock is held?

When the I2C bus is timing out (for example after a failed resume),
sit9531x_output_freq_get() leaves freq_stale set and this callback still
returns 0.  dpll_nl_pin_get_dumpit() then loops through all up to 12 output
pins under dpll_lock, stalling all DPLL netlink operations on every dump.

Returning 0 Hz immediately when freq_stale is set and letting the periodic
poll worker refresh stale output rates under multiop_lock only would keep
bus timeouts off dpll_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D9
