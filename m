Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243184;
	b=YN/bw34XOk4KGh1mgjq8TEzlu9XyFkXnrY2FjPagAg6ufckSA6COZ5iuN46jYbO5pGgr
	 0ZtW+sFN3JpdaOGRcKdVVyuAbAVr3m2lS3XONuzGDDrEnAOIKYTYgHJHLbFSENmYuuBOi
	 2hpeILlmSN9yD7DAZY2nRimPOEN3IMUOlp61Fw8z4YJUVr/YJB2c0mNkgmcRm2iY9PcCT
	 9bDuK9nItmEFYAWD79Z/jaRO51zt3MdUUvT69dv10XD/SX6MYN1SPrviybKIOxN0FZ8rH
	 h5ahulRRknHGURby9KOOBYlMpFOXpq45nWtI9AIaBfz0WLtq45GO9MX5wMZ1lwWphsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UALRq/nq9QWRnYujUqGk0Os8+MdCFNc8RHeidR4b9JA=;
	b=ZxpLqGgCm7T8CnscobjaCnd4XJUb53FUwdDcdY/VS0MVoAkOjmV0+iYcgz8zuMWe/490
	 g5ml2XROQRGZPMwCT7FoauQ9q9LVebTr4MJzl+Zv/S+POXt7XinenK3ayLdzucUbVnV0M
	 hXSNNRO5jbWNPnS051qs4kAqW8QDqWQ7hwuqY4YNnQcQw8p5Nxy9cbcP+Ti/6RtzT2uoE
	 x6Oani5g4jO8AeI/CCtkvPfOWpAC+ldl/QYFXP4P1LYL+2cWtQyrXbYlT7ICndYKaXRwR
	 GJyZ/HekcPmhWnlMVR89R9hYtEh5TTDojkWIrklwkv1XQHA6HD7SodKGtKZ9/9IlJtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOQljYu6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A4F606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOQljYu6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7E61F00936;
	Mon, 14 Dec 2026 10:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243184;
	bh=UALRq/nq9QWRnYujUqGk0Os8+MdCFNc8RHeidR4b9JA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SOQljYu612lQda7ulGGg6b0mFRRnbI9v+tnD36BI0okgPLCbTABnZUglcOSK33wxQ
	 6pmQAtQQ8sRuME7SZM2W0g1jIlzSF/iAEtgTAZFKpgl00mRTYYsqkDlyUBQ08Alrwc
	 VTkyuAd37n+/OnUBfUzljr0pIBnLTNQZo6OiubUp6LqDdevB7cJdjNfYkVmpNh9k9N
	 mdQp2TkoLItnrUjMiYDnafAdCekprQwXPncu50F2dNyOPF0lklIPKaVwI/QvGR6+hg
	 hNmq5Xhg46FL3PNk5NfcD9iGt2byWaunEYJS4s1EupP/fOwF8CPR6AEz//lSReZuzZ
	 BlkaRpB223k1A==
Message-ID: <sashiko-outbox-268275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] clocksource/drivers/timer-riscv: Let another driver
 handle the timer interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-sg2042-stimer-v1-4-1b6fd4be939c@iscas.ac.cn>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
 <20261214-b4-sg2042-stimer-v1-4-1b6fd4be939c@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 10:13:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clocksource: riscv_timer_set_interrupt_handler() returns 0
  after init failure
--

commit fcdbbc30b38cd0fe97858b6b7a1917816e0c5165
Author: Han Gao <gaohan@iscas.ac.cn>

clocksource/drivers/timer-riscv: Let another driver handle the timer interr=
upt

This commit adds riscv_timer_set_interrupt_handler() so another clock
event driver can register a per-CPU callback invoked from
riscv_timer_interrupt().

> diff --git a/drivers/clocksource/timer-riscv.c b/drivers/clocksource/time=
r-riscv.c
> index c1e1b38f67c24..1867776c2dd33 100644
> --- a/drivers/clocksource/timer-riscv.c
> +++ b/drivers/clocksource/timer-riscv.c

[ ... ]

> @@ -140,11 +143,39 @@ void riscv_cs_get_mult_shift(u32 *mult, u32 *shift)
>  }
>  EXPORT_SYMBOL_GPL(riscv_cs_get_mult_shift);
> =20
> +/**
> + * riscv_timer_set_interrupt_handler() - Set the supervisor timer interr=
upt handler
> + * @handler: function that handles the supervisor timer interrupt of thi=
s CPU,
> + *	     or NULL to use the clock event device of this driver
> + *
> + * Another driver can provide timer hardware that raises the supervisor =
timer
> + * interrupt. Call this function on the CPU with interrupts disabled. Set
> + * @handler when the clock event device of the other driver starts to us=
e the
> + * interrupt, and set NULL when that device stops.
> + *
> + * Return: 0 on success, or -ENODEV if this driver has no timer interrup=
t.
> + */
> +int riscv_timer_set_interrupt_handler(void (*handler)(void))
> +{
> +	if (!riscv_clock_event_irq)
> +		return -ENODEV;
> +
> +	__this_cpu_write(riscv_timer_handler, handler);
> +	return 0;
> +}

[Severity: Medium]
Can riscv_timer_set_interrupt_handler() return 0 after timer-riscv
initialization fails?

riscv_timer_init_common() assigns riscv_clock_event_irq from
irq_create_mapping() before calling clocksource_register_hz(),
request_percpu_irq(), and cpuhp_setup_state(), and leaves it non-zero
if any of them fail.

Another clock event driver probed afterwards would install its handler
even though riscv_timer_interrupt() was never registered or enabled, so
no timer interrupts would be delivered.  Clearing riscv_clock_event_irq
on error, or only publishing it once init succeeds, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-sg2042-=
stimer-v1-0-1b6fd4be939c@iscas.ac.cn?part=3D4
