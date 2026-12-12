Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081173;
	b=JY0jSFvnYQU8GoAC4SAPJ1LUqipYvBEdcCTJNiIFgSg4+Vb2f61iPOcsMtNN9WL2Y7xA
	 S/EvXJn+LQ4xyGxSbvxQFvLT2L4z+RF8RaCK512EA/lfS9OFYRAmqBLwdzJA9YCbUs4gf
	 QoffyncTPYRim96KXc45PqdbCZHvl27iiYtqxaLWacuL1m+GdCd1s2inlV4nI3BKqVxH4
	 l362EhLzKv4QFwxnkaF3NQefEJIjdlXfJblRy6mTBwryDkJ04cwPcCIR/HLurAmmeN27U
	 iI1rFxYcj77s2oqz5CkBgWvOShawxcy++sL88K9/Jc4ffVRDTGCvHeSvNhVX9zvZNHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CX/c9iaYTtmHvJkO2TwG2+tgIulCU5bpUvvgDEtvB8k=;
	b=JcxGU6WIdRcAaVNbcPxVL4PQ+vY/0ge/VeUO46B84A3+vBxIoYEPOzR2RZwkHIu1GorS
	 GQDPRSXOgkY2Owl9uwDroU2vgwFPWkMPnUdV/rDcA5jetZYMthEj1hqCCXmC17pQnUTxg
	 eMdd2i6Inu62P34/q0g8eW2venj1wCM86TlOBvSQ03iX7ODTXW68nX2ckRj+VPG33jSmM
	 tYXPlguU+mbBY0z5FBf9/i8tfClmWyMoe0+NkPoFzj/UM2duZowgOzGGEa2dKPqKEH3r6
	 3K7qIq+hg/vkjozq5P1EdfxO+Ou0uHymrlee+2GPUgiT7+CqiPFvOCPH88YcdOwvk1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aabLaCdl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D19606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 13:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aabLaCdl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148381F00936;
	Sat, 12 Dec 2026 13:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797081173;
	bh=CX/c9iaYTtmHvJkO2TwG2+tgIulCU5bpUvvgDEtvB8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aabLaCdl8YJoulXu/o6JDPdecAzCuHIv4IuXSvkuyvporfNRmcf1ge7qpMbX9ExZM
	 e/j2jyDL3q8bek9V/44lpb/ERO0pa6o520jI/ZCzi+4MFlgQAKXK0bCiY5EVTb+fWv
	 Wl0Ho+wcGS1KiuX+w5B35ZtqDRQIK76Gq04BhHLfTyJmI+LUbdW6s20khfPeJDIpom
	 ANcUoaIJRQDAVSC65zevJwTt2gYsugwhDaRx+LDMUkD0JzJCfRSzPy7aBYSe6kIXFl
	 efGXjxs/uYcFqWyJ/vZUcVad01s/VOm/N/Z8MGHx7W2eCR2OIkYWiBstBCO99Ngn0a
	 bi6CUIa3MIzjg==
Message-ID: <sashiko-outbox-265579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 2/3] net: cortina: Add CS7542 CPU network
 datapath
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-cs7542-ethernet-v14-2-2952383cd640@gmail.com>
References: <20261211-b4-cs7542-ethernet-v14-0-2952383cd640@gmail.com>
 <20261211-b4-cs7542-ethernet-v14-2-2952383cd640@gmail.com>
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
Date: Sat, 12 Dec 2026 13:12:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: cortina: per-packet global rx_lock contention in
  cs_ne_rx_claim()
- [Medium] net: cortina: per-tail udelay(16) and fake budget return in
  cs_ne_rx_poll()
--

commit 4825e4c52f8add98d8da64406d25b9ca375c800c
Author: Fil Dunsky <filipp.dunsky@gmail.com>

net: cortina: Add CS7542 CPU network datapath

This commit adds the Cortina CS7542 network engine driver with phylink,
per-port RX NAPI polling, and a shared coherent TX ring, along with
forwarding engine, scheduler, and traffic manager initialization.

Link: https://patch.msgid.link/179689732872.3148.17122942525698617707@kerne=
l.org
Link: https://patch.msgid.link/sashiko-outbox-260827@kernel.org
Link: https://lore.kernel.org/netdev/c6ff9d655a384d2d8d0a1932fbf45306656f4f=
8f.camel@pengutronix.de/

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ether=
net/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..b7856dd174b5d
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c
> @@ -0,0 +1,2109 @@

[ ... ]

> +/* Claim every buffer before copying or recycling any part of the packet=
. */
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

The same lock is held by cs_ne_rx_kick_locked() across up to 64 QM MMIO
writes and delayed-work scheduling.  Taking it per packet stalls concurrent
RX NAPI polls on other ports behind QM refills, hurting multi-port throughp=
ut
and softirq latency, and spinlock_bh adds unneeded BH toggling inside NAPI.

Each buffer's dma and pool fields are immutable after probe, and only that
port's NAPI poll claims a buffer after cs_ne_qm_push_buffer() hands it to
hardware.  Release/acquire ordering on buf->state or per-port synchronizati=
on
would avoid contending on the global QM FIFO lock for every packet.

[ ... ]

> +static int cs_ne_rx_poll(struct napi_struct *napi, int budget)
> +{

[ ... ]

> +		if (next =3D=3D wr || cs_ne_rx_distance(port, rd, next) >
> +		    cs_ne_rx_distance(port, rd, wr)) {
> +			wr =3D cs_ne_rx_wr(port);
> +			if (!cs_ne_rx_in_ring(port, wr) ||
> +			    cs_ne_rx_distance(port, rd, next) > cs_ne_rx_distance(port, rd, w=
r)) {
> +				fault =3D true;
> +				break;
> +			}
> +			if (next =3D=3D wr) {
> +				/* Let NAPI repoll before waiting on another tail. */
> +				if (settled) {
> +					retry =3D true;
> +					break;
> +				}
> +				/* Retain the vendor delay before reading the payload. */
> +				udelay(CS_NE_RX_TAIL_SETTLE_US);
> +				settled =3D true;
> +			}
> +		}

[ ... ]

> +	if (retry)
> +		return budget;
> +	if (done < budget) {
> +		/* ndo_stop waits for the IRQ rearm after releasing NAPI ownership. */
> +		rcu_read_lock();
> +		if (napi_complete_done(napi, done))
> +			cs_ne_rx_rearm(port, seq, rd, defer);
> +		rcu_read_unlock();
> +	}
> +	return done;
> +}

[Severity: Medium]
Can the per-tail udelay(CS_NE_RX_TAIL_SETTLE_US) and fake budget return in
cs_ne_rx_poll() cause softirq starvation and break GRO under steady RX load?

With hardware RX interrupt coalescing disabled in cs_ne_ni_init(), single
arriving frames enter cs_ne_rx_poll() at next =3D=3D wr and busy-wait 16 us=
 in
softirq.  When a second tail frame arrives in the same poll, settled breaks
early and returns full budget (64) for 1 or 2 packets.

Returning budget makes __napi_poll() flush all GRO flows on HZ < 1000
kernels, burns netdev_budget after a handful of packets (triggering
time_squeeze), and inflates busy-poll packet counts, while settled resets on
the immediate repoll so the next frame still spins in udelay().

If a frame instead arrives during cs_ne_rx_publish() or napi_complete_done(=
),
cs_ne_rx_rearm() reschedules NAPI while returning 1.  net_rx_action() then
loops without leaving softirq, chaining up to netdev_budget (300) 16 us spi=
ns
(4.8 ms) and starving the cs_ne_tx_timer() hrtimer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-cs7542-=
ethernet-v14-0-2952383cd640@gmail.com?part=3D2
