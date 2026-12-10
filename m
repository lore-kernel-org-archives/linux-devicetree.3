Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899224;
	b=j4p3IfYhllHNcjfRIiys5PxUyn/KgWCVfukRMwGJqm7Szd0JJtnSn5usihnZpFMdPYlm
	 h6kRy+5sLuDcBXYF90LFlAKDFJ+EwGIObmkfVwjFUpwkYjuFSOzRHtFr9iT7bqU21MIdv
	 xefROqOPQgs3a9rQ9YWxjCD7RA9L5Zcl8/na5/BkmwOeonxM8IC9B8TqN1jFKNX2MBXR2
	 aMUltCe/yE4EEuFosNRCGWwMimFRFhy66Cq1utt8JGGWwt/jeGE/XHFgnIIIyzkolqEuR
	 RC2hCZXmKEGXAJOYv8FZe3X5qmFw/2XPbyoHdXVBIarubmW+2+TUxE6JqpD1D+M3ufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZsRxuCxlUTBacP+uCxTOz4BoZ9/f9TGq+I712pchgQ8=;
	b=dbqGbPeCwX4xjsp1cLOxQw4HXAgUm21xYOM0OBP4fIG81AidzIKIPthoqdHAm77AbSk6
	 Gw4wHXne/sOYe0TPjCTIdIsHGlvmrqjiOvjjvWPy4YvwMBFGyVycwqVDZRqg8Q/Cv2fbv
	 xamUQcHsWDJI85wBGeWXFEG7rcxywKWRJkQQYKENNJLLFyQhOV0Q+xUFMC5bFnX2+K3Zt
	 GG6n2AWK7SMUFlLP94PVH4k0TPfPLqrLzeoXUv7Ra7rz9Q09q96AKg3/8pf8waOcDC60d
	 kaT1cjnWoaHTsrjLsMxodRQkF8e1U4P7NFThUYfeK5p97NhYWZcaTrNCtv7bltB3yHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQ2zrKJu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55418606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQ2zrKJu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F123A1F0092B;
	Thu, 10 Dec 2026 10:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899224;
	bh=ZsRxuCxlUTBacP+uCxTOz4BoZ9/f9TGq+I712pchgQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hQ2zrKJui/bH4CaBpMAoo960dyEPKL5mZXVGQuifdxEU7Pk4R11v0F/lm62SFRQ3g
	 wC7JSHRjHqdmFmaqHHOg7XJ9nIr9MddrnJN153uHcXtpX1j3vF9VOZbsQ7isuo1jTr
	 ptFivWwHOONXSkn3/nUSepDU+KVIb1J5sBKVdHj53wpx952t99Z4gGD3g1FrxK0qNJ
	 mhE4f10BfSv7xFx+nz/H2as5DZtrykAjy0ub+5VTxehoA77hljSXOzZhB8oxUyLI6k
	 g1ygZEbq3njw34V9gzSD2E/cHwtcn6azBHHcDGDCyfT25gT9oK4ULGFD4d9jy2g5z3
	 OZsIPC5J9TL7g==
Message-ID: <sashiko-outbox-260827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v12 2/3] net: cortina: Add CS7542 CPU network
 datapath
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com>
References: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
 <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com>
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
Date: Thu, 10 Dec 2026 10:40:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: cortina: global rx_lock contention and MMIO loop in RX
  NAPI path
- [Medium] net: cortina: stale wr after tail udelay flushes GRO in
  cs_ne_rx_poll()
- [Medium] net: cortina: 64-buffer budget and jiffy delay throttle
  cs_ne_rx_kick()
- [Low] net: cortina: cs_ne_ni_init() programs RX coalescing without
  NI_INT_COLSC_EN
--

commit 3d87434e1202d826205f1a5f4a07a9303f3dc505
Author: Fil Dunsky <filipp.dunsky@gmail.com>

net: cortina: Add CS7542 CPU network datapath

This commit adds the Cortina CS7542 three-GMAC network engine driver with
phylink support, per-port NAPI RX, and a shared coherent TX ring.

Link: https://lore.kernel.org/all/sashiko-outbox-251080@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-257300@kernel.org/

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ether=
net/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..1e829e4769caf
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c

[ ... ]

> +	for (i =3D 0; i < CS_NE_PORTS; i++) {
> +		ni_wr(ne, NI_CPUXRAM_INT_COLSC_CFG(i),
> +		      NI_INT_COLSC_FIRST_EN | FIELD_PREP(NI_INT_COLSC_PKT, 4));
> +		ni_wr(ne, NI_CPUXRAM_RXPKT_INTENABLE(i), 0);
> +		ni_wr(ne, NI_CPUXRAM_RXPKT_INTERRUPT(i), 1);
> +	}

[Severity: Low]
Should cs_ne_ni_init() set NI_INT_COLSC_EN and a non-zero
NI_INT_COLSC_DLY_TIME here, or leave coalescing unconfigured?

Both macros are defined above but never used.  If NI_INT_COLSC_EN gates
hardware coalescing, the 4-packet threshold has no effect and intermittent
traffic wakes more single-packet polls that pay the tail udelay() in
cs_ne_rx_poll().

If coalescing is intentionally disabled for NAPI, writing
NI_INT_COLSC_FIRST_EN and NI_INT_COLSC_PKT is dead configuration.

[ ... ]

> +static void cs_ne_rx_kick(struct cs_ne *ne)
> +{
> +	unsigned int budget =3D CS_NE_RX_REFILL_BUDGET;
> +
> +	spin_lock_bh(&ne->rx_lock);
> +	if (ne->rx_stopping)
> +		goto unlock;
> +	while (budget-- && ne->rx_pending_pools) {
> +		struct cs_ne_rx_buf *buf;
> +		unsigned int pool;
> +
> +		pool =3D find_next_bit(&ne->rx_pending_pools, CS_NE_PORTS,
> +				     ne->rx_next_pool);
> +		if (pool =3D=3D CS_NE_PORTS)
> +			pool =3D __ffs(ne->rx_pending_pools);
> +
> +		buf =3D list_first_entry(&ne->rx_pending[pool], struct cs_ne_rx_buf,
> +				       pending);
> +		if (!cs_ne_qm_push_buffer(ne, buf))
> +			break;
> +		if (list_empty(&ne->rx_pending[pool]))
> +			ne->rx_pending_pools &=3D ~BIT(pool);
> +		ne->rx_next_pool =3D (pool + 1) % CS_NE_PORTS;
> +	}
> +	/* Serialized with the stop flag so cancellation cannot miss a requeue.=
 */
> +	if (ne->rx_pending_pools)
> +		schedule_delayed_work(&ne->rx_retry, msecs_to_jiffies(1));
> +unlock:
> +	spin_unlock_bh(&ne->rx_lock);
> +}

[Severity: Medium]
Does the 64-buffer budget and 1-jiffy retry delay throttle RX pool refills
even when the QM FIFO still has room?

cs_ne_probe() calls cs_ne_rx_kick() once after registering all netdevs, so
only 64 of the 2304 initial RX buffers are published immediately.  The
remaining 2240 buffers trickle in through ne->rx_retry at 64 buffers per
jiffy, which takes 350 to 700 ms at HZ=3D100 while ports are already openab=
le.

At runtime, the same msecs_to_jiffies(1) throttle caps autonomous refill
recovery across all three ports, risking avoidable RX drops under bursts.
Draining the initial pools at probe and rescheduling immediately when
stopped by budget rather than FIFO backpressure would avoid this.

[ ... ]

> +	spin_lock_bh(&ne->rx_lock);
> +	for (i =3D 0; i < count; i++) {
> +		buf =3D bufs[i];
> +		bufs[i] =3D NULL;
> +		if (!buf || buf->dma !=3D dma[i] || buf->pool !=3D port->id ||
> +		    buf->state !=3D CS_NE_RX_HW) {
> +			valid =3D false;
> +			continue;
> +		}
> +		buf->state =3D CS_NE_RX_CPU;
> +		buf->sync_off =3D 0;
> +		buf->sync_len =3D 0;
> +		bufs[i] =3D buf;
> +	}
> +	spin_unlock_bh(&ne->rx_lock);

[Severity: Medium]
Can cs_ne_rx_claim() avoid taking the device-global ne->rx_lock on every
received packet?

Each cs_ne_rx_buf is permanently bound to one port and claimed only by that
port's NAPI instance after hardware publication, so an atomic or
acquire/release state transition would avoid 64 global lock cycles per full
NAPI poll across active ports.

A few related issues compound contention on ne->rx_lock:

- cs_ne_rx_publish() drops ne->rx_lock after splicing recycled buffers and
  immediately re-acquires it in cs_ne_rx_kick(), and still takes it on empty
  polls (80 global lock acquisitions per 64-packet poll).

- cs_ne_rx_kick() holds ne->rx_lock across up to 64 cs_ne_qm_push_buffer()
  calls, issuing an uncached QM_CPU_PATH_STATUS_0 MMIO read per buffer
  instead of computing available FIFO slots (28 - wr_cnt) per status read.

- In struct cs_ne, the read-mostly rx_buffers xarray sits right next to
  rx_pending, rx_pending_pools, rx_next_pool, and rx_lock, causing cacheline
  false sharing with xa_load() in cs_ne_rx_claim().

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
> +			/* Keep the vendor's DDR-arrival guard at the current tail. */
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

[Severity: Medium]
Does advancing rd =3D next without refreshing wr after the 16-microsecond
udelay(CS_NE_RX_TAIL_SETTLE_US) cause premature GRO flushes and NAPI
thrashing?

Because next =3D=3D wr held before the spin, the loop condition rd !=3D wr =
is
guaranteed false against the stale wr snapshot even when new line-rate
frames arrived during the 16-microsecond wait and packet copy.

cs_ne_rx_poll() then calls napi_complete_done(), flushing TCP GRO, only for
cs_ne_rx_rearm() to re-read cs_ne_rx_wr(port), see the new frames, and
immediately reschedule NAPI into another tail udelay().  Refreshing wr
before exiting the loop when rd =3D=3D wr would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-cs7542-=
ethernet-v12-0-388c22942101@gmail.com?part=3D2
