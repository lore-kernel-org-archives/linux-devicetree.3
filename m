Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849066;
	b=ssaVUV9yVcbYdT2LEuZ5Ld4ssnC8DmqztApJjZ3lLzm8XVjbh70uyPFzULwpVLvabblZ
	 At88w7xttQdzskQfwjwSyNGNZ+1RaumagLLEMQUQnBP+6C++A/yeRMiDLqvKvVEKAGf/s
	 roGICmVock/HGAR+EoUUJI175NQ6ZxY25Sm46dO6wVK7P9LHduKSLvo/veIygLYizQ0Zu
	 jtMq2myyV/YCJFKRZjKZFl4I2npcq4hhwb2YYEn5AjzaeDS8AZ3bATI96pGtKtD+/j73c
	 1y8hBWeobI6kApZIoBpGU9IIR3HPKvIudeBfQXzqiIlpMeZaigpBiRy//V4tItINcCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w+rEIImDW11LQGiGWuRfpaDngPbVBH2tKjB5Lj1FQKk=;
	b=seUh2yLBxURF7KRJq1dqvKI6olbqbssDYo8OG+LhMKeRnzFhewuJRYKkIP8cUnd9Sg+2
	 zP5MeEaqocpZzZqfv2IJpnUkItgRwb7aifpvSnAuIkq5612BeIWONMylJndIxKkBXo9hp
	 1cRkmisp/Gm7FKnBfakTEVWddnvA/8j0RQX2J55y11mqwBmMOMEgptNVkR70QFKOwQHT2
	 KZuYHafm8aGu4eeAygUf0rcY7G+o808+RJQA5l3b9ObOoGVBzzl5y4BF1SvWCQz6r9L8S
	 oAHBl7nu5o94+whjdk6FgGFIjGQPFqq56XVJBkjfhwJKC6C9AthgqbjBXOn4pfXah0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMWmRDMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99BF606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMWmRDMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880DD1F000DC;
	Mon, 21 Dec 2026 10:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849065;
	bh=w+rEIImDW11LQGiGWuRfpaDngPbVBH2tKjB5Lj1FQKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cMWmRDMB4vzYplvE6CfUyfQOfA8mw07AEI64k5b8z/XXIJ6UqAqhyVqitXKddrmi0
	 /veSW8Kmvnu7rbK6UOryOdWSDOFZ5X1VvVhO33xtWQJdOQwiExOWZZKulsJzm66RSH
	 gx9dNDWX3HIY9xT/X2UyE6yICE5h0qceMSqKnOKUnVd2rnoNhs9URsIx+bMEwa+Azh
	 Jphd/001MauNDbQgLUBvmS4XMO5ev/sKY4DAne9qTXBlOXImCgwsbJ9Mz9DS90advQ
	 Dn+/nzNbfH0HaN9n02JJ3MGvzt63n20DyavT+30VcjC0x1jse+wByUbHqNQxY0ioVO
	 M2dbxHtxoNQ1Q==
Message-ID: <sashiko-outbox-281479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/11] iio: frequency: admv1355: add driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-admv1355-driver-v2-2-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
 <20261221-admv1355-driver-v2-2-c8e081967204@analog.com>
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
Date: Mon, 21 Dec 2026 10:31:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iio: admv1355: if-hybrid mode exposes unsupported band and
  if_complex label
- [Low] iio: admv1355: gain rounding before bounds check accepts
  out-of-range values
- [Low] iio: admv1355: direct admv1355_lo_clk_work() call in probe races
  with worker
--

commit c430ed91c204086a0c5294285ada5dfb478656fd
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add driver

This commit adds an IIO driver for the Analog Devices ADMV1355 17.7 GHz to
55 GHz wideband microwave upconverter, exposing RF and IF gain, band and
sideband selection, LO filter tracking, and LO nulling over SPI.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> new file mode 100644
> index 0000000000000..81c313f556cb3
> --- /dev/null
> +++ b/drivers/iio/frequency/admv1355.c
> @@ -0,0 +1,1381 @@

[ ... ]

> +/* Attenuation in micro dB, from a gain in dB between -max_db and 0 */
> +static int admv1355_gain_to_atten(int val, int val2, int max_db,
> +				  int *atten_udb)
> +{
> +	/* Reject values far outside of the range before scaling */
> +	if (val > 0 || val < -max_db)
> +		return -EINVAL;
> +
> +	if (val < 0)
> +		*atten_udb =3D -val * (int)MICRO + abs(val2);
> +	else
> +		*atten_udb =3D -val2;
> +
> +	if (*atten_udb < 0)
> +		return -EINVAL;
> +
> +	return 0;
> +}

[ ... ]

> +static int admv1355_write_rf_gain(struct admv1355_state *st, int val,
> +				  int val2)
> +{
> +	unsigned int atten, dsa1;
> +	int ret, atten_udb;
> +
> +	ret =3D admv1355_gain_to_atten(val, val2, ADMV1355_RF_ATTEN_MAX_DB,
> +				     &atten_udb);
> +	if (ret)
> +		return ret;
> +
> +	atten =3D DIV_ROUND_CLOSEST(atten_udb, ADMV1355_DSA_STEP_UDB);
> +	if (atten > ADMV1355_RF_ATTEN_MAX_DB)
> +		return -EINVAL;

[ ... ]

> +static int admv1355_write_if_gain(struct admv1355_state *st,
> +				  const struct iio_chan_spec *chan,
> +				  int val, int val2)
> +{
> +	unsigned int reg, mask, code;
> +	int ret, atten_udb;
> +
> +	ret =3D admv1355_if_gain_field(chan, &reg, &mask);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D admv1355_gain_to_atten(val, val2, 1, &atten_udb);
> +	if (ret)
> +		return ret;
> +
> +	code =3D DIV_ROUND_CLOSEST(atten_udb, ADMV1355_IF_DSA_STEP_UDB);
> +	if (code > field_get(mask, mask))
> +		return -EINVAL;

[Severity: Low]
Can out-of-range negative hardwaregain writes slip past the bounds check?

admv1355_gain_to_atten() only checks val against -max_db, and the callers
round atten_udb before checking the upper bound.  Writes within half a
step below the minimum (for example -30.499999 dB for RF or -1.549999 dB
for IF) round into range instead of returning -EINVAL.

Checking atten_udb against the maximum micro-dB attenuation before
calling DIV_ROUND_CLOSEST() would reject these consistently with values
above 0 dB.

[ ... ]

> +	if (st->lo_clk) {
> +		ret =3D devm_work_autocancel(dev, &st->lo_clk->work,
> +					   admv1355_lo_clk_work);
> +		if (ret)
> +			return ret;
> +
> +		st->lo_clk->nb.notifier_call =3D admv1355_lo_clk_notifier;
> +		ret =3D devm_clk_notifier_register(dev, clk, &st->lo_clk->nb);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to register clock notifier\n");
> +
> +		/* Follow a rate change from before the notifier registration */
> +		admv1355_lo_clk_work(&st->lo_clk->work);
> +	}

[Severity: Low]
Can this direct call to admv1355_lo_clk_work() race with the workqueue
and overwrite st->lo_rate and the LO filters with a stale frequency?

admv1355_lo_clk_work() reads clk_get_rate() before taking st->lock.
Calling it directly after devm_clk_notifier_register() bypasses workqueue
non-reentrancy, so a concurrent clock rate change can interleave:

CPU0 (probe)                   CPU1 (clk)         CPU2 (kworker)
admv1355_lo_clk_work()
  rate =3D clk_get_rate() /*R0*/
                               clk_set_rate(R1)
                               POST_RATE_CHANGE
                                 queue_work()
                                                  admv1355_lo_clk_work()
                                                    rate =3D R1
                                                    lock(&st->lock)
                                                    st->lo_rate =3D R1
                                                    set_lo_filters(R1)
                                                    unlock(&st->lock)
  lock(&st->lock)
  st->lo_rate =3D R0             <-- stale rate overwrites R1
  set_lo_filters(R0)
  unlock(&st->lock)

st->lo_rate and the hardware LO filters then stay out of sync with the
clock until another rate change occurs.  Scheduling lo_clk->work with
queue_work() (and flush_work() if needed) preserves non-reentrancy.

> +	indio_dev->name =3D "admv1355";
> +	indio_dev->info =3D &admv1355_info;
> +	indio_dev->channels =3D admv1355_channels;
> +	/* The baseband input bypasses the IF signal chain */
> +	if (st->input_mode =3D=3D ADMV1355_INPUT_BASEBAND)
> +		indio_dev->num_channels =3D ADMV1355_CHAN_IF_COMPLEX;
> +	else
> +		indio_dev->num_channels =3D ARRAY_SIZE(admv1355_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);

[Severity: Medium]
As reported by Nuno S=C3=A1 on v1 [1], should in_altvoltage1_band and
in_altvoltage1_band_available be omitted when adi,input-mode is
if-hybrid?

Because input_mode is fixed at probe, registering
ADMV1355_CHAN_IF_COMPLEX with admv1355_if_complex_ext_info in if-hybrid
mode exposes in_altvoltage1_band_available as "low high" while reads and
writes of in_altvoltage1_band unconditionally return -EOPNOTSUPP.

In addition, admv1355_read_label() still reports in_altvoltage1_label as
"if_complex" in if-hybrid mode.

[1] https://lore.kernel.org/r/20261214183126.d5b222dc3a747a44@analog.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-admv1355-d=
river-v2-0-c8e081967204@analog.com?part=3D2
