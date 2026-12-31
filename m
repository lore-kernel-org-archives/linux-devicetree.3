Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707265;
	b=ujaSzhebmPxhZRxEZtaITiFaaZBYRNLSqslo4Xj9eZwg+rmq5nXhltXH3LUWT/2Ckhia
	 Li8DvQj9RWVHm0qbnTe9TjWQ8IyFO4Fpvsl0qW4QoXoy72OXDaRr/HxrPbVyvv0ejI7rl
	 3/iwCMFaI4UiXVXX8DJgYc4P27tZ2yMHJ6YV6fbk5/Ep0887s8Wz9MyoT+ChDQM2kPx8k
	 Mh0X6AxdAzEm6VaPCzUZuo9gGx6zIxcKuDrKpqiIhYjqKMrOZo/9YHQQo8KMskRCDotIx
	 uCShhsKLoF74yE5M1y662ziOpSuwS946mPT7em8vtp2gziRrnf65m7vuPCSBvFSaqhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VhMvxEDJ+A3fTNERWhwFrt+Go3y+HOprcBC6A+4A/30=;
	b=vlWLomZBu+39gdVgf40/L+Mi8LWHrK/H5cRmLFYaLjKxg4NStoc3bbOEXBnGzQeT9yOH
	 Ckw/FBpkTyPOqsqXFXdnZgk8j9/LI50LaqJr3LzHo7kmFFwOWaTQ2yuOnWD3hU+7e6KQz
	 yflMm5765r0wFOHV8nqR4qherCIwQyD56myHoLiNXJy4oFyMvX87wJrPGDRnRWPopxyCH
	 uX/1/rA5o6liHlJdg9Sw7L1f2s3OalcV7gBx8NwhHgc1q7V7o/CAh4z9JyD2ZjVgkGiDl
	 PWurlMv+wl4h7btaG5OpTIQLdjMYgkxt4aFlltW+Kei98xyrxMu0g56y6rcmlpMdmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLmHjlZv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBF6606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLmHjlZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F641F000E7;
	Thu, 31 Dec 2026 08:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707264;
	bh=VhMvxEDJ+A3fTNERWhwFrt+Go3y+HOprcBC6A+4A/30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CLmHjlZv41PkDVE6z0vl8uNjuwDtlABNQuSC2SWQVyLHLpF0LONDpyE36XJA4kr7j
	 B9dSPMq4UcZcnuVZjlDqwqi9hHeF8sCdNfRwE8vqbec6cUvHwwTkAJ8kbahhzOj/OC
	 0tllUJOfD4Dkrdud7TNthQ6S9KQwyaNlMFmBTIeILeARmvvve9WeLOjZcqTRvC+syM
	 rDoNWjRNBj16/L+dnU51Grf9CFe9Tj9SrA2M14ZZximM9yHEOWgKC1cEx+pvAvczBD
	 C6SfiNXJpUkDkcWXSTsFRiEVpVD7Hp6el/kHPU0NNK7tWkcgKsp/oVNlYTmHiS08pR
	 KFFNRbXB1m5/g==
Message-ID: <sashiko-outbox-293762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 2/2] soc: renesas: rcar-mfis: Serialize protected
 V4H doorbells
Reply-To: sashiko-reviews@lists.linux.dev
To: "Duc Viet Le" <levietduc0712@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261231084155.39401-3-levietduc0712@gmail.com>
References: <20261231084155.39401-1-levietduc0712@gmail.com>
 <20261231084155.39401-3-levietduc0712@gmail.com>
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
Date: Thu, 31 Dec 2026 08:54:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] soc: renesas: rcar-mfis: missing final retry in mfis_doorbell()
  loop
- [Medium] soc: renesas: rcar-mfis: TOCTOU in
  mfis_mb_send_sync_sleepable()
- [Low] soc: renesas: rcar-mfis: 1 ms poll floor in
  mfis_mb_send_sync_sleepable()
--

commit cb12470c1c152ac786f59dbe11f36eb0d5659415
Author: Duc Viet Le <levietduc0712@gmail.com>

soc: renesas: rcar-mfis: Serialize protected V4H doorbells

This commit adds a protected doorbell mode for R-Car V4H MFIS channel 0
that serializes register accesses with a shared hardware lock and uses a
sleepable synchronous TX path.

> diff --git a/drivers/soc/renesas/rcar-mfis.c b/drivers/soc/renesas/rcar-m=
fis.c
> index 821032d141d1b..f8af9324ae7d8 100644
> --- a/drivers/soc/renesas/rcar-mfis.c
> +++ b/drivers/soc/renesas/rcar-mfis.c

[ ... ]

> @@ -135,12 +152,172 @@ static const struct hwspinlock_ops rcar_mfis_hwsp_=
ops =3D {

[ ... ]

> +static int mfis_doorbell(struct mfis_priv *priv, struct mfis_chan_priv *=
cp, u32 value)
> +{
> +	ktime_t deadline;
> +	int ret;
> +
> +	guard(mutex)(&priv->writer);
> +	deadline =3D ktime_add_ms(ktime_get(), MFIS_V4H_LOCK_TIMEOUT_MS);
> +	do {
> +		ret =3D mfis_try_doorbell(priv, cp->reg, value);
> +		if (ret !=3D -EAGAIN)
> +			break;
> +		usleep_range(10, 20);
> +	} while (ktime_compare(ktime_get(), deadline) < 0);
> +
> +	if (ret =3D=3D -EAGAIN) {
> +		/* TX posted nothing. RX still owes the peer an ACK. */
> +		if (value)
> +			return -ETIMEDOUT;
> +		ret =3D -ETIMEDOUT;
> +	}
> +
> +	if (ret) {
> +		WRITE_ONCE(priv->failed, true);
> +		dev_err(priv->dev, "MFIS protected write failed at %#x (%d)\n",
> +			cp->reg, ret);
> +	}
> +	return ret;
> +}

[Severity: High]
Can this loop return a spurious -ETIMEDOUT after a single contention
probe?

If the first mfis_try_doorbell() hits contention and scheduling delays
wakeup from usleep_range(10, 20) past the 2 ms deadline, the loop exits
without retrying.  On RX, that latches priv->failed and masks the IRQ via
disable_irq_nosync(), wedging the mailbox until reload or reboot.

Checking deadline expiry before calling mfis_try_doorbell(), as
poll_timeout_us() does, guarantees a final attempt after waking and avoids
sleeping past the deadline.

[ ... ]

> +static int mfis_mb_send_sync_sleepable(struct mbox_chan *chan, void *dat=
a)
> +{

[ ... ]

> +		ret =3D read_poll_timeout(mfis_read, val,
> +					!(val & BIT(0)) || !mfis_writer_ready(priv),
> +					1000, MFIS_V4H_TX_TIMEOUT_US, false,
> +					&priv->mbox_reg, cp->reg);

[Severity: Low]
Does passing a 1000 us sleep interval here force a 251-1000 us floor on
nearly every TX doorbell?

The peer cannot acquire priv->wp_lock to clear IIR until AP releases it
just before this poll, so the first read almost always misses.
poll_timeout_us() then sleeps for 251-1000 us while holding priv->tx_lock,
limiting throughput even when the peer clears IIR in tens of microseconds.

A shorter initial interval or progressive backoff would avoid this latency
floor.

> +		if (!mfis_writer_ready(priv))
> +			return -EIO;
> +
> +		return ret ? -ETIME : 0;

[Severity: Medium]
Could mfis_mb_send_sync_sleepable() return 0 here while IIR bit 0 is still
set?

mfis_writer_ready() reads MFISWPCNTR live without latching priv->failed.
If MFISWPCNTR bit 0 transiently reads as 1 during read_poll_timeout()
while val & BIT(0) is still set, the poll exits with ret =3D=3D 0, and if it
clears before this re-check, the caller gets 0 on an unacknowledged TX.

Checking (!ret && (val & BIT(0))) alongside !mfis_writer_ready(priv)
closes this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231084155.3940=
1-1-levietduc0712@gmail.com?part=3D2
