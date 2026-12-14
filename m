Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245815;
	b=KHxuhoiezveOtS3yEZ5nWvA73AJAD65152116BccKnMW+Ba0l+WM3u0XVzigb2dKpnsW
	 t2VTiMrZFOGFRuSz4Eqhnodg3QqmV58WutcgNPCN/PYgYm/z0cfTx8Cvynxk1jWlHGOd/
	 QZqxR5r6kJDXZWNJcNshWKuQmkyLK6thssmwzesFxNTgB7lr4MzUdU6KNSAbHvrsvxO4a
	 kqkU7p9TpQqWdntggv5Ids0Zmng9ZMqY6bIblAovvgydoPPcER1e81eyRv3IGtT9SKbPK
	 OIx3oPdUbB2DeAec7uJZxc5P4+nQD5wPFlkWRLcuflT+mho4UDwMmUgsjaBnTJLiKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4s4DQIw0mKcqJPOyFHKdUbIw+7fFSZ2IRCRhd2xGymk=;
	b=lpVaBaiaBBkZyCXGhgkGRfFAmpcmzzXuCcEq93eC0KcVFtDRC2gQiWDc+qMChc//9AFk
	 ivwI+imzAN8FoHq1T1UOFOrdduL2odXOjTL5aCtHkVTxOV6cOk9bE+cibpG8Te0LBx8HH
	 Q/rjnaO4Fnp+gvG2UDOowBaPssKraLviQjwjFBwsqew2a1oLanDFWJj3AIJH1g+zFu+Bx
	 TJgRyogcVlYyDlx+XZBwfMMXADQ75DC3q/7qh4KUe4PRKLzzkIZf9qG9gKQRZ/mPGaD7h
	 NgMXHYTelCdtBJs6sw/wVQOR4N3xKUbfLux4NCkLO+R+LhEg/PA+weSYDvygMyao+mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5+OrgEd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6C8606A339
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5+OrgEd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C0DD1F01811;
	Mon, 14 Dec 2026 10:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245814;
	bh=4s4DQIw0mKcqJPOyFHKdUbIw+7fFSZ2IRCRhd2xGymk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d5+OrgEd5+65NNW8Tajwk328D8HtlvNDm0dQ5zuxJtEVFrmvk/h7eagOGp4THP3I2
	 n1u3DvSxFA0kWdO7JcadaZpjp+sGrh465mf2Iv/Liw3CdDT3h7nW0NWa2EpyjicTcF
	 SuMCzCf6R1QL8nYLAaeJLn1/6RJOAn6360NcC0Hi3LFNsp9FfRn2+fLHXtq0Jlos/E
	 V5YGs0BVoQl5Sxrvfk9hTCau9zQw/yS9Mdsk2JhNHUyf+tK02vGPohpeSDZM2LPi9/
	 X8SlQhDbjzDnWiMB7hGejKnVqFKTIQ5Io3+WD4tIFhBcDxQZvEb7gkWUh/2HJXIUpI
	 ODu204pg7Wt4A==
Message-ID: <sashiko-outbox-268352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] i2c: mux: Add NXP PCA9641 I2C bus master arbiter
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214103954.6091-3-shivprakash.gupta@nxp.com>
References: <20261214103954.6091-1-shivprakash.gupta@nxp.com>
 <20261214103954.6091-3-shivprakash.gupta@nxp.com>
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
Date: Mon, 14 Dec 2026 10:56:54 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] i2c: mux: missing IRQ_DISABLE_UNLAZY causes level-IRQ storm in
  pca9641
- [Medium] i2c: mux-pca9641: stopping IRQ before masking allows stale
  edge resend
- [Medium] i2c: mux: unbounded 100 ms pca9641_recovery_work() starves
  parent I2C bus
- [Medium] i2c: mux: redundant IRQ masking and eager IRQ arming in
  pca9641_select_chan()
- [Low] i2c: mux-pca9641: pca9641_irq_usable() accesses private genirq
  internals
--

commit f9e4227f5839fa59db54c4c32fabf7409b5bfef2
Author: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>

i2c: mux: Add NXP PCA9641 I2C bus master arbiter driver

This commit adds a driver for the NXP PCA9641 2-to-1 I2C bus master arbiter,
supporting both polling and interrupt-assisted lock/grant arbitration.

> diff --git a/drivers/i2c/muxes/i2c-mux-pca9641.c b/drivers/i2c/muxes/i2c-=
mux-pca9641.c
> new file mode 100644
> index 0000000000000..150444421dadd
> --- /dev/null
> +++ b/drivers/i2c/muxes/i2c-mux-pca9641.c

[ ... ]

> +/* Retry failed cleanup even if no transfer follows; a peer may be waiti=
ng. */
> +static void pca9641_schedule_recovery(struct pca9641 *data)
> +{
> +	if (data->release_pending || data->irq_cleanup_pending)
> +		queue_delayed_work(system_freezable_wq, &data->recovery_work,
> +				   msecs_to_jiffies(PCA9641_RECOVERY_MS));
> +}
> +
> +static void pca9641_recovery_work(struct work_struct *work)
> +{
> +	struct pca9641 *data =3D container_of(to_delayed_work(work),
> +					   struct pca9641, recovery_work);
> +	struct i2c_client *client =3D data->client;
> +	int ret;
> +
> +	i2c_lock_bus(client->adapter, I2C_LOCK_SEGMENT);
> +	if (data->irq_cleanup_pending) {
> +		ret =3D pca9641_mask_irqs(data);
> +		if (ret)
> +			dev_err_ratelimited(&client->dev,
> +					    "Failed to mask/clear IRQ: %d\n", ret);
> +	}
> +	if (data->release_pending)
> +		pca9641_release_bus(data);
> +	pca9641_schedule_recovery(data);
> +	i2c_unlock_bus(client->adapter, I2C_LOCK_SEGMENT);
> +}

[Severity: Medium]
Can pca9641_recovery_work() starve sibling devices on the parent I2C bus if
the arbiter hits a persistent bus fault?

Whenever pca9641_mask_irqs() or pca9641_release_bus() fails, recovery_work
reschedules itself every 100 ms with no backoff or retry limit.  This also
happens in polling mode because pca9641_select_chan() unconditionally calls
pca9641_mask_irqs().

Each run holds the parent bus segment lock across up to four failing SMBus
writes.  Under timeout-based failures, the parent bus stays locked for
several seconds with only 100 ms gaps indefinitely, starving sibling devices
on the same bus; even on immediate NACKs it wakes the CPU at 10 Hz forever.

Adding exponential backoff or a retry limit would avoid starving the bus on
permanent errors.

> +
> +/* No I2C access here (waiter holds the lock); disable the level IRQ fir=
st. */
> +static irqreturn_t pca9641_irq_handler(int irq, void *dev_id)
> +{
> +	struct pca9641 *data =3D dev_id;
> +
> +	if (!atomic_xchg(&data->irq_fired, 1))
> +		disable_irq_nosync(irq);
> +	complete(&data->grant);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: High]
Will disable_irq_nosync() actually mask an active-low level interrupt here
when IRQ_DISABLE_UNLAZY is not set on the line?

Because pca9641_probe() does not set IRQ_DISABLE_UNLAZY, disable_irq_nosync=
()
only does a lazy disable on irqchips without an irq_disable callback and
leaves the hardware line unmasked.  Since pca9641_irq_handler() cannot clear
PCA9641_INT_STATUS over I2C, the level-low line stays asserted.

On irqchips accepted by pca9641_irq_usable() that lack irq_disable and use
handle_simple_irq() (such as mt7621-gpio), re-entry returns without masking
the line, causing a hard-IRQ storm that livelocks the CPU.  On
handle_fasteoi_irq() controllers, each grant also fires a spurious second I=
RQ.

Setting IRQ_DISABLE_UNLAZY via irq_set_status_flags() in pca9641_probe()
would ensure disable_irq_nosync() masks the line immediately.

> +
> +/* Slow-bus irqchips may sleep or do I2C in bus-lock callbacks; poll ins=
tead. */
> +static bool pca9641_irq_usable(unsigned int irq)
> +{
> +	unsigned int type =3D irq_get_trigger_type(irq);
> +	struct irq_data *d =3D irq_get_irq_data(irq);
> +	struct irq_chip *chip;
> +
> +	if (!d || (type !=3D IRQ_TYPE_LEVEL_LOW && type !=3D IRQ_TYPE_EDGE_FALL=
ING))
> +		return false;
> +
> +	while (d) {
> +		chip =3D irq_data_get_irq_chip(d);
> +		if (!chip || chip->irq_bus_lock || chip->irq_bus_sync_unlock)
> +			return false;
> +#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
> +		d =3D d->parent_data;
> +#else
> +		break;
> +#endif
> +	}
> +
> +	return true;
> +}

[Severity: Low]
Should a consumer driver walk d->parent_data and inspect chip->irq_bus_lock
and chip->irq_bus_sync_unlock directly?

These fields are genirq internals and are read here without irq_desc->lock.

The check is also overly broad: chip_bus_lock() only invokes irq_bus_lock on
the leaf desc->irq_data.chip, so walking parent_data rejects hierarchical
SoC interrupts with runtime-PM ancestors (such as irq-imx-irqsteer), and it
forces leaf runtime-PM controllers (such as gpio-omap) back to polling.

[ ... ]

> +	ret =3D pca9641_mask_irqs(data);
> +	if (ret) {
> +		pca9641_schedule_recovery(data);
> +		return ret;
> +	}
> +
> +	/* RT=3D0 disables the reserve timer; release explicitly after STOP. */
> +	ret =3D pca9641_reg_write(client, PCA9641_RT, 0);
> +	if (ret)
> +		return ret;
> +
> +	if (data->irq > 0) {
> +		pca9641_irq_start(data);
> +		irq_armed =3D true;
> +		/* Arm before requesting ownership; BUS_LOST remains masked. */
> +		data->irq_cleanup_pending =3D true;
> +		ret =3D pca9641_reg_write(client, PCA9641_INT_MSK,
> +					PCA9641_MSK_GRANT_ONLY);
> +	}

[Severity: Medium]
Does eager IRQ arming and unconditional masking here make IRQ mode slower
than polling on every uncontended transfer?

pca9641_mask_irqs() issues two SMBus writes on every transfer even when
irq_cleanup_pending is false, including in polling mode where IRQs are never
unmasked after probe.

When data->irq > 0, arming the IRQ before writing PCA9641_CTL_LOCK_REQ fires
a hard IRQ and runs disable_irq()/synchronize_irq() plus two more masking
writes even when LOCK_GRANT is already set on the first PCA9641_CONTR read.

Gating the initial pca9641_mask_irqs() on data->irq_cleanup_pending and
reading PCA9641_CONTR once after asserting LOCK_REQ before arming the IRQ
would avoid this overhead on the uncontended path.

[ ... ]

> +	if (irq_armed) {
> +		pca9641_irq_stop(data);
> +		cleanup_ret =3D pca9641_mask_irqs(data);
> +		if (cleanup_ret) {
> +			dev_err_ratelimited(&client->dev,
> +					    "Failed to mask/clear IRQ: %d\n", cleanup_ret);
> +			if (!ret)
> +				ret =3D cleanup_ret;
> +		}
> +	}

[Severity: Medium]
Could stopping the Linux IRQ before masking PCA9641_INT_MSK cause a stale
edge interrupt to be replayed on the next transfer?

For IRQ_TYPE_EDGE_FALLING, a late LOCK_GRANT falling edge arriving between
pca9641_irq_stop() and pca9641_mask_irqs() (or before LOCK_REQ is cleared on
timeout) hits handle_edge_irq() while disabled and sets IRQS_PENDING.

On the next transfer, pca9641_irq_start() clears irq_fired and calls
enable_irq(), which runs check_irq_resend() and fires pca9641_irq_handler()
before LOCK_REQ is written.  With irq_fired already 1, pca9641_wait_grant()
skips wait_for_completion_timeout() and falls back to 1 ms polling.

Calling pca9641_mask_irqs() before pca9641_irq_stop() would quiesce the chip
while the Linux IRQ can still consume any in-flight edge.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103954.6091=
-1-shivprakash.gupta@nxp.com?part=3D2
