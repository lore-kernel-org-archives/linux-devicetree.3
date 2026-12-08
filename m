Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696804;
	b=FXFLbkalhYtKVZo3AyKy7GjwNAFP/h5EPo1xkWABsE6NOFTwVIBLOMEibdzGA5yZAwH9
	 nHANDrpN40OV614PzDg2jAP1v4YvyGtU0b2HtGXbviKJJsVFjvRFHYFOppcabCSZf8MX1
	 i4tgTYL5waDB3hdXjTaiXtyKqohhGeuAAaIxHP0E4yGrxpU81U4JMnt3FZrTU8miUorfm
	 x4SvAMYTwgZOIF4GjBw6/KAaWbA9iHkf1yCFk1rxARaSE4wkBdrBzVMa7Q6W6Dp2oqcg/
	 b4d740INVK6CjoP1r1MJQ3J49UrV/A25s1rN2b2bjcBVZGB/ttsh/qhkcvI6LAGpODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rNOnG99TmcSlI3RkYo9PQN/Rr8JyJmcbEPogZ8J7j0c=;
	b=sGhULlnwxecslLLRtdymP78Yp21yYANeBEtw6cGraKzd5jLV++Kje99a/qVHClYEF42C
	 pdeVgtHDP27uGBjaIY/coNrgF+kAsAehsrhshlPFeuYLD0Do01ISEQnG1O6FRwq/+rhv0
	 I8Vzy8ulV3Ez17URRoEBnEaj3/6xJ6qeTyh9Pt44zdbHxsnmXId7bfYkkmXCB7F319IDv
	 oQMIsF7svNNA63luGZETC20DRs+P2hlCNb6QiEgOnRpaZp+sGnyyc+LReTGE9Di0VgdHa
	 G60A9kcGH555UhdPa2+8AzKi9jZ4E3Tr+4heFYkkTm0uQ98dF6lEPxL19ny7Sz0Ou0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7EM6rmh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3645A606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7EM6rmh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9731F00936;
	Tue,  8 Dec 2026 02:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696803;
	bh=rNOnG99TmcSlI3RkYo9PQN/Rr8JyJmcbEPogZ8J7j0c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F7EM6rmhW9z4eGqBT8wI6SnuLggsboFl0G5UcRlJoq0ZLTLqHAEq0MSOUsSHjQDU0
	 V6BbXMDY8qWXij87K+J0UMUkcpM93X9RBdOGYmfi+DCnFhHaahkFN8bfsHzsybCQ4l
	 bNuFDaeBialUFlLfUVe4m4B1E4SNI8De8G9fWXRKa6hInGtT3Bg1fLG196O6IjedsF
	 +Byt7n0x7FImC+7Wf5gxW9/I5Jk4Pmh/M9iruDFnBaaTRlS8pt1iocPwHjwrdrvPee
	 r6Jum0t5Xvpb0rl3mYjEW8vyF1XjXZPuIseWDIgLnM+ktP5u42fdSLPhuxmck4SJ1y
	 84mwpGbBGbk3A==
Message-ID: <sashiko-outbox-255632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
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
Date: Tue, 08 Dec 2026 02:26:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iio: frequency: admv1355: deadlock from SPI I/O in
  admv1355_lo_clk_notifier()
- [Low] iio: frequency: admv1355: TOCTOU window in admv1355_probe() LO
  clock setup
--

commit ef1aaa9cdcbeac262888880e75212f5be93e9223
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add driver

This commit adds an IIO driver for the Analog Devices ADMV1355 wideband
microwave upconverter, supporting RF and IF gain, band and sideband
selection, LO nulling, and LO tunable filter configuration via a clock
notifier or sysfs.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> new file mode 100644
> index 0000000000000..bd2f4ceeed0dd
> --- /dev/null
> +++ b/drivers/iio/frequency/admv1355.c
> @@ -0,0 +1,1335 @@

[ ... ]

> +static int admv1355_lo_clk_notifier(struct notifier_block *nb,
> +				    unsigned long action, void *data)
> +{
> +	struct admv1355_state *st =3D container_of(nb, struct admv1355_state, n=
b);
> +	struct clk_notifier_data *cnd =3D data;
> +
> +	switch (action) {
> +	case PRE_RATE_CHANGE:
> +		return admv1355_lo_rate_valid(cnd->new_rate) ? NOTIFY_OK :
> +							       NOTIFY_BAD;
> +	case POST_RATE_CHANGE: {
> +		guard(mutex)(&st->lock);
> +
> +		st->lo_rate =3D cnd->new_rate;
> +		return notifier_from_errno(admv1355_set_lo_filters(st,
> +								   cnd->new_rate));
> +	}
> +	default:
> +		return NOTIFY_DONE;
> +	}
> +}

[Severity: High]
Can performing synchronous SPI I/O in admv1355_lo_clk_notifier() cause an
ABBA deadlock on the clock framework prepare_lock?

CPU0                              CPU1
----                              ----
lock(&prepare_lock)
                                  lock(&ctlr->io_mutex)
lock(&ctlr->io_mutex)
                                  lock(&prepare_lock)

 *** DEADLOCK ***

CPU0: clk_set_rate() -> __clk_notify() -> admv1355_lo_clk_notifier() ->
      admv1355_set_lo_filters() -> __spi_transfer_message_noqueue()
CPU1: __spi_transfer_message_noqueue() -> __spi_pump_transfer_message() ->
      pm_runtime_get_sync() -> clk_prepare_enable()

POST_RATE_CHANGE runs with the global prepare_lock held and calls
admv1355_set_lo_filters(), which performs synchronous regmap/SPI transfers
under ctlr->io_mutex.  A concurrent SPI transfer on the same controller
(for example from an admv1355 sysfs read) holds ctlr->io_mutex while
invoking SPI controller callbacks that take prepare_lock, such as
cdns_spi_runtime_resume() calling clk_prepare_enable() via auto_runtime_pm
or sun6i_spi_transfer_one() calling clk_get_rate() and clk_set_rate(),
which hangs all subsequent clock operations system-wide.

Even without a second thread, if __spi_sync() queues the message to
ctlr->kworker and waits for completion, the kworker blocks forever on
prepare_lock because prepare_lock is only reentrant for the owning task.

Deferring the filter update out of the clock notifier to a work item
cancelled on teardown would avoid performing SPI I/O under prepare_lock.

[ ... ]

> +	if (clk) {
> +		/* The LO input rates do not fit in an unsigned long */
> +		if (!IS_ENABLED(CONFIG_64BIT))
> +			return dev_err_probe(dev, -EOPNOTSUPP,
> +					     "LO input clock not supported on 32-bit platforms\n");
> +
> +		rate =3D clk_get_rate(clk);
> +		if (!admv1355_lo_rate_valid(rate))
> +			return dev_err_probe(dev, -EINVAL,
> +					     "LO input rate %lu Hz out of range\n",
> +					     rate);
> +
> +		st->lo_rate =3D rate;
> +		st->lo_clk =3D true;
> +	}
> +
> +	/* Release reset, then wait for the digital logic to settle (t3) */
> +	gpiod_set_value_cansleep(st->reset_gpio, 0);
> +	fsleep(1);
> +
> +	ret =3D admv1355_setup(st);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to set up device\n");
> +
> +	/* The RF circuits are enabled only after the initialization (t16) */
> +	gpiod_set_value_cansleep(st->enable_gpio, 1);
> +
> +	if (clk) {
> +		st->nb.notifier_call =3D admv1355_lo_clk_notifier;
> +		ret =3D devm_clk_notifier_register(dev, clk, &st->nb);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to register clock notifier\n");
> +	}

[Severity: Low]
Can st->lo_rate and the LO filter registers end up out of sync with the
lo-input clock if its rate changes during admv1355_probe()?

clk_get_rate() is sampled before admv1355_setup() runs its soft-reset and
optional NVM reload delays, while the clock notifier is only registered
afterward.  If the clock rate changes in that window, st->lo_rate and the
programmed LO filters stay stale (or an out-of-range rate is missed) until
a subsequent rate change.

Re-checking clk_get_rate() after registering the notifier and updating the
filters if the rate changed would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D2
