Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836014;
	b=yKg2yRzCPq10ZGEktk4aoJMpHu2y9lXkuGSGSYy/Mc+cZpg/YVP71vX9iWXuAD+eZdkq
	 57Qh8280xeHxjpqchmYAmaeBpUY6s4YYiEu2ottjU7+biA9CiqgEinwZ3sTMJEBaFsX0t
	 f12W7TCfCpieY0eDrxoeSIGdV62Fyr7Dm/HjvT5IpnjwX/ZQ5bzYIdX5sQn1QOEvyrIGX
	 cxD/B38TBr41alo3vqEZdH8s8f4twZeYxciPCu8K2NPMUf7RqbToPTrGSgT4CF9i2LfoD
	 HBV2kYrC51c+ZvLkTCJBuwx5WjDJvp1BaZR45JBThpRjANoD4tB4yzjhiDq8yGeXcJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BKBrSgLbYFmJ4Z4OMrRR+nAvqxqnWEux29XZzMpMnTM=;
	b=KPjTDW22LKEP35zZUb3jUZVdEY6CXtSaz9wRQuQg7qMTrnN5pKJgFLI5Omw5i4EfO6zG
	 xxdrZiOGoA7pW/mV9+Bij7+NGyWaIGxBBeezPp+pdm92NNdohQ6XYLgI5glUOi4xMYrp7
	 jHUj0DBBgkQd/2NK4CXyed19Ap61K9aJ1kO6y+fDCysPBHF5olaaI/mv293LaxYBPcc7D
	 5AuBa5nFKbn7KGhcTBRRWGKjdL9r5HszOLKvHgSWm8qMwVn3q5JkmeCoFfPsOurl2LjwQ
	 DezDp+CaRfSrOsCYv6y/Uat+SajeElo/O+izlxagoX3kyL8U8NCWW50FFgbOG4BoHUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WH30m+O1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798E1606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WH30m+O1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C2D91F00936;
	Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836014;
	bh=BKBrSgLbYFmJ4Z4OMrRR+nAvqxqnWEux29XZzMpMnTM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WH30m+O17C9i+hb7+FbAwPnkevPCRTOmvDtI7YafWLBJmNEKzYWCpsT3tk2MhPSQC
	 JjpewQobmySFnG3AoEogEPbwjlxoqzGwccETBNP0XZYjjeLwMd+rZnzlQeJHdP9tLJ
	 Y/7oVpfxl2cPSAq4030j6tT/SPH7EiU+LUGx0IYvvkA+rpmSP0YZiyirudTycBtv9a
	 vogUKw777FfR36KoYXXRF50TNnxjrCt/zj8J8iDSOk+xKs9b1yiEmqk9zKXESNky9B
	 7KjJ5bDjhFnavxpakADGJ2WylRmXq7UK2Bbyqm5ZJCdhJsoKFI6glfEYTJrysaYcqw
	 YWDE3+oXRhEyw==
Message-ID: <sashiko-outbox-259238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iio: pressure: add driver for InvenSense ICP-20100
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciDFoHRldGlhcg==?= <ynezz@true.cz>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209165318.3819642-3-ynezz@true.cz>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261209165318.3819642-3-ynezz@true.cz>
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
Date: Wed, 09 Dec 2026 17:06:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: pressure: icp20100_init() aborts probe on -EIO from
  wake-up NACK
- [Medium] iio: pressure: icp20100_measure() flushes FIFO before
  MODE_SYNC_STATUS
--

commit 7d887dc2b9711acec30283e6671440d12b968378
Author: Petr =C5=A0tetiar <petr.stetiar@prplfoundation.org>

iio: pressure: add driver for InvenSense ICP-20100

This commit adds an I2C IIO driver for the InvenSense ICP-20100 barometric
pressure and temperature sensor, supporting direct single-shot reads via
forced Mode 4 conversions.

> diff --git a/drivers/iio/pressure/icp20100.c b/drivers/iio/pressure/icp20=
100.c
> new file mode 100644
> index 0000000000000..39fd3262fb28b
> --- /dev/null
> +++ b/drivers/iio/pressure/icp20100.c
> @@ -0,0 +1,503 @@

[ ... ]

> +static int icp20100_init(struct regmap *map)
> +{
> +	unsigned int value;
> +	int ret;
> +
> +	/*
> +	 * DS-000416 section 5.4: clock the I2C interface awake. It may
> +	 * still be unable to acknowledge the first address after reset.
> +	 */
> +	ret =3D regmap_write(map, ICP20100_REG_MASTER_LOCK, 0);
> +	if (ret && ret !=3D -ENXIO && ret !=3D -EREMOTEIO)
> +		return ret;
> +
> +	ret =3D regmap_write(map, ICP20100_REG_MASTER_LOCK, 0);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can this abort probe when the I2C controller reports a wake-up NACK as
-EIO?

Several in-tree I2C controller drivers (for example i2c-imx-lpi2c and
i2c-ocores) return -EIO on NACK rather than -ENXIO or -EREMOTEIO, causing
icp20100_init() to fail without attempting the second write.  Tolerating
-EIO or relying on the second regmap_write() avoids these probe failures.

[ ... ]

> +static int icp20100_measure(struct icp20100_state *st, u8 *sample)
> +{
> +	struct regmap *map =3D st->map;
> +	int ret;
> +
> +	if (!st->settled) {
> +		/*
> +		 * Stop any prior measurement before flushing stale data on
> +		 * rebind or after an interrupted transfer (section 6.3).
> +		 */
> +		ret =3D icp20100_set_mode(map, FIELD_PREP(ICP20100_MEAS_CONFIG,
> +							ICP20100_MEAS_MODE4));
> +		if (ret)
> +			return ret;
> +
> +		fsleep(10);
> +		ret =3D regmap_write(map, ICP20100_REG_FIFO_FILL, ICP20100_FIFO_FLUSH);
> +		if (ret)
> +			return ret;
> +
> +		/*
> +		 * DS-000416 section 6.3: with FIR off, discard the first pair
> +		 * after changing MEAS_CONFIG. Keep Mode 4 between triggers.
> +		 */
> +		ret =3D icp20100_convert(map, sample);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D icp20100_convert(map, sample);
> +	st->settled =3D !ret;
> +
> +	return ret;
> +}

[Severity: Medium]
Can ICP20100_FIFO_FLUSH run before the standby mode write has synchronized?

icp20100_set_mode() polls ICP20100_MODE_SYNC_STATUS before writing
ICP20100_REG_MODE_SELECT and returns without waiting for the new mode to
sync.  If a prior measurement is still in flight on rebind or after a
timed-out read, it can push a stale sample into the FIFO after this flush.

The discard icp20100_convert() then sees a non-zero ICP20100_FIFO_LEVEL
and consumes the stale sample while its own conversion is still running.
The second icp20100_convert() reads that unsettled sample and sets
st->settled, leaving subsequent reads permanently lagged by one sample.

Polling ICP20100_MODE_SYNC_STATUS after the standby icp20100_set_mode()
and before writing ICP20100_FIFO_FLUSH would ensure the prior measurement
has stopped first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209165318.3819=
642-1-ynezz@true.cz?part=3D2
