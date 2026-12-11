Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987158;
	b=4wltp5+Ph1encubdHZJQXDQaYyS7iFXcB5OsN/FVHPVsSjj20RLAwoXgvY8duau1DtVZ
	 tPKxJEfDPyIjCs/pxsL5UQXDMqi1T7RQgIQ1kbwraTnwRW2VspvhU7epf7r54r7t254rz
	 IcsMD29oKaMgTCM0AH/ZGROQ48Pt5nP+lgdtIow4/RIcc6dHPjmu7FLybvzIdPbFK9QaI
	 tiRtVFsPhToDl5WldouguVAVkMgqFmHjizaLMuLycYOXJlx1AN/GNmOjc7BZQCPTEknsd
	 eSg/EgkK9/D3OgXVFPklupWNH5VwYf7llIoNMUUdxGnAudfdA2pnQV+RJ0Nq7aTRefw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WlddST2Ze1KEC954KefTytyH9bqPt24gGxhAKnsV4So=;
	b=xzFwnR4OGeM3bLUX9IubPBRjQKXWysqTP8/wU9Bd/DYxw0J3LFHiPJbZFbiNDdVfHMAV
	 WEcF3+GQFyvWe16noh9YR0Bb/H9LE61sq1DroFXbNtRuXJaVtfUz5o8J6QfNpD0ptg6cm
	 3NB+BQLD12KiDKRExnMG4DfmYZgtFSJxPJ0A2+kxcyQrDYLolI84VcamDuLknPfneET8S
	 AVisAZm/9D0q/XqyR0ehQpSqd4/98JiL7IOzsMEpMqhQ2QkFP7m2Q0vLKLtEE4+Nz3w/b
	 q4aX1qszlHV7G+3ACYnsGOPoYnMhg4B1FTop1DKT5gbXxPQ+QtMbMi0oOBxNqfmNGiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdA8iov8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5609E606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdA8iov8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00111F00A06;
	Fri, 11 Dec 2026 11:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987157;
	bh=WlddST2Ze1KEC954KefTytyH9bqPt24gGxhAKnsV4So=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JdA8iov8MGdQqn0E/RZEVJIMQWcabAZaBZWo7P9j/2kCN2V4uk0amV8cdMf47S4sp
	 u7AFEKa9x7Agj4J2DK3GL1dMeJm2OaDGDq2JQ3WvqShgEJQF65+0WODvHq4GI9ginO
	 cxNpxGnxAIglr1dWQSLika7AKXEJfk1tn4lHw71jZxJxk6A/RMdpfhjCQJNCvjge0T
	 uWLRUN8RxE2LX8fHp6nbRemiZOdWm2MPjX/k71Mus8cTXQfCemjcD6o7NMVoDGFLi+
	 u0mZ3lYGJexRqN3GHoUocP10lzPdE+osUArk9jJtg/jMpnqasosxTBRqXSk+2cPruD
	 25R4YMBE4/rWw==
Message-ID: <sashiko-outbox-263218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v13 2/3] net: cortina: Add CS7542 CPU network
 datapath
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-b4-cs7542-ethernet-v13-2-025bff965171@gmail.com>
References: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
 <20261210-b4-cs7542-ethernet-v13-2-025bff965171@gmail.com>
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
Date: Fri, 11 Dec 2026 11:05:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: cortina: per-packet global rx_lock contention in
  cs_ne_rx_claim()
- [Medium] net: cortina: immediate refill retry ignored in
  cs_ne_rx_kick_locked()
- [Medium] net: cortina: cs_ne_rx_poll() chains up to 64 udelay(16)
  spins in softirq
--

commit c41971ceed58e835b59004d5b546dd32e1469a98
Author: Fil Dunsky <filipp.dunsky@gmail.com>

net: cortina: Add CS7542 CPU network datapath

This commit adds the Cortina CS7542 three-GMAC network engine driver with
phylink support, per-port RX NAPI polling, and a shared coherent TX ring.

Link: https://patch.msgid.link/179689732872.3148.17122942525698617707@kerne=
l.org
Link: https://patch.msgid.link/sashiko-outbox-260827@kernel.org

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ether=
net/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..6b2163fce8a23
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c
> @@ -0,0 +1,2097 @@

[ ... ]

> +static void cs_ne_rx_kick_locked(struct cs_ne *ne)
> +{
> +	const unsigned int fifo_limit =3D 28;
> +	unsigned int budget =3D CS_NE_RX_REFILL_BUDGET;
> +	unsigned int slots =3D 0;
> +	unsigned long retry_delay =3D 0;

[ ... ]

> +			/* The FIFO has one software producer under rx_lock. */
> +			if (used >=3D fifo_limit) {
> +				retry_delay =3D msecs_to_jiffies(1);
> +				break;
> +			}

[ ... ]

> +	/* Serialized with the stop flag so cancellation cannot miss a requeue.=
 */
> +	if (ne->rx_pending_pools)
> +		queue_delayed_work(system_percpu_wq, &ne->rx_retry, retry_delay);
> +}

[Severity: Medium]
Does queue_delayed_work() with retry_delay =3D=3D 0 actually trigger an imm=
ediate
retry if ne->rx_retry is already pending from earlier FIFO backpressure?

queue_delayed_work() is a no-op when WORK_STRUCT_PENDING_BIT is already set,
so if FIFO backpressure queued ne->rx_retry for 1 jiffy and a later
cs_ne_rx_publish() exhausts its 64-buffer budget with buffers still pending,
the existing 1-jiffy timer stays unmodified.  That stalls remaining RX pool
replenishment for up to 10 ms at HZ=3D100, risking RX buffer starvation und=
er
traffic bursts and contradicting the commit message's immediate retry on
budget exhaustion.

Using mod_delayed_work(system_percpu_wq, &ne->rx_retry, 0) when !retry_delay
would shorten a pending backpressure timer without postponing it on repeated
backpressure.

[ ... ]

> +static bool cs_ne_rx_claim(struct cs_ne_port *port, const dma_addr_t *dm=
a,
> +			   struct cs_ne_rx_buf **bufs, unsigned int count)
> +{
> +	struct cs_ne *ne =3D port->ne;
> +	struct cs_ne_rx_buf *buf;
> +	unsigned int i, j;
> +
> +	if (!count || count > CS_NE_RX_MAX_BUFS)
> +		return false;
> +	/* Remove stops NAPI before erasing the probe-time buffer mappings. */
> +	for (i =3D 0; i < count; i++)
> +		bufs[i] =3D xa_load(&ne->rx_buffers, dma[i] >> CS_NE_RX_DMA_SHIFT);
> +
> +	guard(spinlock_bh)(&ne->rx_lock);
> +	for (i =3D 0; i < count; i++) {
> +		buf =3D bufs[i];
> +		if (!buf || buf->dma !=3D dma[i] || buf->pool !=3D port->id ||
> +		    buf->state !=3D CS_NE_RX_HW)
> +			return false;
> +		for (j =3D 0; j < i; j++)
> +			if (buf =3D=3D bufs[j])
> +				return false;
> +	}
> +	for (i =3D 0; i < count; i++) {
> +		buf =3D bufs[i];
> +		buf->state =3D CS_NE_RX_CPU;
> +		buf->sync_off =3D 0;
> +		buf->sync_len =3D 0;
> +	}
> +	return true;
> +}

[Severity: Medium]
Does cs_ne_rx_claim() need to take the device-wide ne->rx_lock on every
received packet?

cs_ne_rx_kick_locked() holds the same ne->rx_lock across up to 64 QM MMIO
writes, FIFO status reads, and delayed work queueing during cs_ne_rx_publis=
h()
and cs_ne_rx_retry().  Contending on that global lock on every packet across
all three ports adds softirq latency and degrades multi-port RX throughput.

Because buf->dma and buf->pool are immutable after probe and each buffer
belongs to a single port's serialized NAPI poll once cs_ne_qm_push_buffer()
hands it to hardware, pairing smp_store_release() before qm_wr() with
smp_load_acquire() here (or using per-port synchronization) would avoid
taking the global FIFO lock per packet.

[ ... ]

> +			/* Retain the vendor's delay for the final DDR payload. */
> +			if (next =3D=3D wr)
> +				udelay(CS_NE_RX_TAIL_SETTLE_US);
> +		}
> +		units =3D (next > rd ? next : port->rx_end) - rd;
> +		if (!cs_ne_rx_packet(port, desc, w1, units * 8, &recycled)) {
> +			fault =3D true;
> +			break;
> +		}
> +		rd =3D next;
> +		done++;
> +
> +		if (rd =3D=3D wr && done < budget) {
> +			/* More frames may have arrived during the settle and copy. */
> +			wr =3D cs_ne_rx_wr(port);
> +			fault =3D !cs_ne_rx_in_ring(port, wr);
> +		}

[Severity: Medium]
Can this udelay(CS_NE_RX_TAIL_SETTLE_US) chain up to 64 consecutive 16 us
busy-waits in a single cs_ne_rx_poll() call?

With hardware RX interrupt coalescing disabled in cs_ne_ni_init(), a single
arriving frame enters cs_ne_rx_poll() with next =3D=3D wr and spins for 16 =
us.
Because the loop re-reads wr via cs_ne_rx_wr() whenever rd =3D=3D wr && don=
e <
budget, sustained traffic around 40-62 kpps advances wr by one frame during
each settle and copy, chaining up to 64 spins (over 1 ms) in one poll.

During that time, cs_ne_tx_reap() is not re-run, cs_ne_tx_timer cannot fire
in HRTIMER_SOFTIRQ on that CPU, and net_rx_action() cannot check its time
budget or service other ports.  Dropping the in-loop wr re-read alone would
still spin per packet via cs_ne_rx_rearm() rescheduling NAPI, so enabling RX
interrupt coalescing or deferring unsettled tail frames without a synchrono=
us
udelay() per packet would avoid this softirq stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-cs7542-=
ethernet-v13-0-025bff965171@gmail.com?part=3D2
