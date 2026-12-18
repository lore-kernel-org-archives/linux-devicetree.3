Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614693;
	b=tIA+5lLH55ur1Cd7FskPyGV6fvvXcLUZsbo1YZ0W2P9UKRhhAMIvrBque9meQqj08beZ
	 It1lC4CdsD5lpUVGdGr81Fa4eh3w4sv0WfFkUlyi6c6Y1T0ffXYB0qxL1G+YbXYwTsLww
	 69TR4H2b/z4kKZXlHCQizjSZ+1VVqfhcsX4LubsRjHzJMEObQJyuTmBreGo/lj8JWDiqy
	 ERFOFVkK9DWY4isgHiIErsV1Poh/uk9O4Ef1FHYwC318LJu+O7nT/SkuCumIzKvE3ZLON
	 78TnqAboME50PYrdx/bY5nEGHMKYzKo8q9/uZBSJCvUho5EuVQw0i4j0wLYfrMiA2HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JfWKjYZiEtl9NPIniN+TA30jAJ15xfeoF6FMasZdDis=;
	b=evzt3MmNfkjcFOGw81zAq66Gk/RGs4lKWtNmre79H7Kpk5HlYRiZXifgwRRt/t+vaXFB
	 ZfYaDQSM2plpf/E1m1AD6nQq6EKFHZrrnkj0n9Y7YlAiZq6sQtlTMVaLMZEpIRqw9DOTD
	 ttZg8uGwPtKGc6Z2YT0N6PXmezn51OJ2im1qaj9RDeYpzlT/Y5xxPV1TY0YvQUfYhC7OM
	 3uHCdWOAq5a/T/7w9oKBKJt5hm59/+gtIQN0/FHb68iwArF+1SbnTpknTKam1foMhDlKm
	 LlwVEYc7Jc3bfnh1KevgN7nfjv2I24TuEhTpwartUK2QlIt1SjWhmorXzjFYV1s9nPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPhEMJxv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE30606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPhEMJxv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BB31F000D9;
	Fri, 18 Dec 2026 17:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614693;
	bh=JfWKjYZiEtl9NPIniN+TA30jAJ15xfeoF6FMasZdDis=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LPhEMJxvF241nV3XWIbM1S9ISvMA15CWb8PYc0xEI0/KHnOa7xrwls3OnexIjQapH
	 +bUWPr4fUAwFe8FTn5ZOGFc+KdY3BCGyS1sh9G9B78jiHn4cN5TF4K0FDh1X5HqnJX
	 ORE7Ggqv5zojylMch/IA0bXqWvX33n2IyIT7XmzdzTSeTiTkICkrEzszDQe0kdPjW9
	 GVpTtbC4Fi7csJelPEABGbpyBxeavslrF6N3BiX3lWJuTsHxqucJ2UX2vTy16qEKTt
	 MmxdBbtRLIs7qVpme33KDYpXFzClN6lZck0pjIWfVJq6Z289RDoe93ZQSystO8ttGv
	 cGqCSOY000Eqg==
Message-ID: <sashiko-outbox-278301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Gorlas" <michal.gorlas@9elements.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-umac-v4-5-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-5-5b09ed224277@9elements.com>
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
Date: Fri, 18 Dec 2026 17:24:52 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: hpe: umac_open() starts NC-SI before phylink enables MAC
  and qdisc
- [Medium] net: hpe: umac_poll() fails to clear W1C IRQ status before
  ring drain
- [Medium] net: hpe: missing memory barriers on lockless TX ring indices
- [Medium] net: hpe: bare netif_stop_queue() loses TX wakeup in
  umac_start_xmit()
- [Medium] net: hpe: missing synchronize_irq() in umac_tx_timeout_task()
- [Low] net: hpe: cancel_work() in umac_stop() races with stale
  tx_timeout_task
--

commit 77ed9242fd45f50bad07755693b17d29777868d3
Author: Michal Gorlas <michal.gorlas@9elements.com>

net: ethernet: add HPE GXP UMAC driver

This commit adds the HPE GXP UMAC Ethernet MAC driver with SGMII PCS
support, NC-SI sideband management, and a page_pool-based NAPI RX path.

> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/h=
pe/gxp_umac.c
> new file mode 100644
> index 0000000000000..40cb5de17981c
> --- /dev/null
> +++ b/drivers/net/ethernet/hpe/gxp_umac.c

[ ... ]

> +static netdev_tx_t umac_start_xmit(struct sk_buff *skb, struct net_devic=
e *ndev)
> +{

[ ... ]

> +	if (unlikely(cur - READ_ONCE(umac->tx_done) >=3D
> +		     UMAC_MAX_TX_DESC_ENTRIES)) {
> +		netif_stop_queue(ndev);
> +		netdev_warn_once(ndev, "Tx Ring full when queue awake!\n");
> +		return NETDEV_TX_BUSY;
> +	}

[Severity: Medium]
Can this bare netif_stop_queue() lose a TX wakeup and stall the queue?

umac_tx_done() uses netif_txq_completed_wake(), which does not prevent false
wakeups on a full ring.  If umac_start_xmit() enters on a false wakeup and
umac_tx_done() drains the ring before netif_stop_queue() runs (on SMP, or
via forced IRQ threading / threaded NAPI on single-core CONFIG_PREEMPT_RT),
the wakeup is missed:

umac_start_xmit()                 umac_tx_done()
cur - tx_done >=3D 256
                                  reaps all 256 descriptors
                                  netif_txq_completed_wake()
                                    queue not stopped -> no wake
netif_stop_queue(ndev)            <-- queue stuck stopped, ring empty
return NETDEV_TX_BUSY

With no in-flight descriptors left to raise a TX interrupt, transmission
stalls until the TX watchdog resets the MAC.  Using netif_txq_try_stop(txq,
umac_tx_avail(umac), UMAC_MAX_TX_DESC_ENTRIES / 4) here adds the barrier and
recheck needed to close the race.

[ ... ]

> +	dma_wmb();
> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
> +
> +	WRITE_ONCE(umac->tx_cur, cur + 1);
> +	netif_txq_maybe_stop(txq, umac_tx_avail(umac), 1,
> +			     UMAC_MAX_TX_DESC_ENTRIES / 4);

[ ... ]

> +static void umac_tx_done(struct net_device *ndev, int budget)
> +{
> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
> +	struct umac_priv *umac =3D netdev_priv(ndev);
> +	unsigned int cur =3D READ_ONCE(umac->tx_cur);
> +	struct umac_tx_desc_entry *ptxdesc;
> +	unsigned int done =3D umac->tx_done;
> +	unsigned int pkts =3D 0, bytes =3D 0;
> +	struct sk_buff *skb;
> +	unsigned int idx;
> +
> +	while (done !=3D cur) {
> +		idx =3D done % UMAC_MAX_TX_DESC_ENTRIES;
> +		ptxdesc =3D &umac->tx_descs->entrylist[idx];
> +
> +		if (le16_to_cpu(READ_ONCE(ptxdesc->status)) &
> +		    UMAC_RING_ENTRY_HW_OWN)
> +			break;
> +
> +		dma_rmb();
> +		skb =3D umac->tx_skb[idx];
> +		dma_unmap_single(&umac->pdev->dev, umac->tx_dma[idx], skb->len,
> +				 DMA_TO_DEVICE);
> +		pkts++;
> +		bytes +=3D skb->len;
> +		napi_consume_skb(skb, budget);
> +		umac->tx_skb[idx] =3D NULL;
> +		done++;
> +	}
> +
> +	if (!pkts)
> +		return;
> +
> +	WRITE_ONCE(umac->tx_done, done);

[Severity: Medium]
Are release/acquire barriers missing on umac->tx_cur and umac->tx_done?

umac_start_xmit() writes ptxdesc->status and publishes umac->tx_cur with
plain WRITE_ONCE(), while umac_tx_done() reads umac->tx_cur and then
ptxdesc->status with plain READ_ONCE().  On weakly-ordered SMP CPUs,
umac_tx_done() can observe the new tx_cur alongside a stale HW_OWN =3D=3D 0=
 and
prematurely unmap and free an in-flight skb, causing DMA use-after-free.

In the other direction, umac_tx_done() clears umac->tx_skb[idx] =3D NULL as=
 a
plain store before WRITE_ONCE(umac->tx_done, done) without a release or
compiler barrier, and umac_start_xmit() reads umac->tx_done with plain
READ_ONCE().  On SMP, or even on single-core CONFIG_PREEMPT_RT where the
compiler can reorder the NULL store past the tx_done store and
umac_start_xmit() can preempt umac_tx_done(), the NULL store can clobber a
reused slot, leaking the new skb and triggering a NULL pointer dereference
on the next completion.

Pairing smp_store_release() and smp_load_acquire() on umac->tx_cur and
umac->tx_done orders both SMP and compiler accesses.

[ ... ]

> +static int umac_poll(struct napi_struct *napi, int budget)
> +{
> +	struct umac_priv *umac =3D container_of(napi, struct umac_priv, napi);
> +	struct net_device *ndev =3D umac->ndev;
> +	int rx_done;
> +
> +	umac_tx_done(ndev, budget);
> +
> +	rx_done =3D umac_rx(ndev, budget);
> +
> +	if (rx_done < budget && napi_complete_done(napi, rx_done))
> +		umac_irq_enable(umac);
> +
> +	return rx_done;
> +}

[Severity: Medium]
Does umac_poll() trigger a spurious interrupt after draining a burst?

UMAC_RX_INT and UMAC_TX_INT are write-1-to-clear status bits that are only
cleared in umac_interrupt() via umac_irq_disable(), while umac_irq_enable()
preserves latched status bits when unmasking interrupts.  Any frame arriving
or completing between umac_interrupt() and the end of umac_poll() latches
those bits again even though umac_poll() reaps the descriptor, so
umac_irq_enable() immediately fires an extra hardirq and an empty NAPI poll.

Clearing UMAC_RX_INT | UMAC_TX_INT (with interrupts kept masked) before
draining the rings in umac_poll() avoids the redundant interrupt without
risking missed events.

[ ... ]

> +static int umac_open(struct net_device *ndev)
> +{

[ ... ]

> +	phylink_start(umac->phylink);
> +
> +	if (umac->use_ncsi) {
> +		err =3D ncsi_start_dev(umac->ncsidev);
> +		if (err) {
> +			netdev_err(ndev, "failed to start ncsi\n");
> +			phylink_stop(umac->phylink);
> +			goto cleanup;
> +		}
> +	}

[Severity: High]
Does calling ncsi_start_dev() right after phylink_start() drop initial
NC-SI commands in noop_qdisc?

phylink_start() calls netif_carrier_off() and defers umac_mac_link_up()
(which enables TXEN/RXEN) and netif_carrier_on() to asynchronous resolve
work.  When umac_open() returns to __dev_open(), dev_activate() sees carrier
is off and leaves txq->qdisc as noop_qdisc.

Meanwhile, ncsi_start_dev() starts sending NC-SI commands immediately,
queuing ncsi_dev_work() on first open or calling ncsi_xmit_cmd()
synchronously via ncsi_reset_dev() on re-open.  noop_enqueue() drops each
frame and returns NET_XMIT_CN (> 0), which ncsi_xmit_cmd() treats as success
because it only checks ret < 0.

On first open this stalls package probing until the 1-second request
timeout.  On re-open, NCSI_PKT_CMD_SP is dropped while the state machine
advances to ncsi_dev_state_config_cis without resending it, leaving the
package unselected and breaking NC-SI channel bringup.

[ ... ]

> +static int umac_stop(struct net_device *ndev)
> +{

[ ... ]

> +	phylink_stop(umac->phylink);
> +	phylink_disconnect_phy(umac->phylink);
> +
> +	cancel_work(&umac->tx_timeout_task);

[Severity: Low]
Can a stale umac_tx_timeout_task() reset a freshly reopened interface?

Because umac_tx_timeout_task() takes rtnl_lock(), umac_stop() uses
non-waiting cancel_work(), which does not stop a worker that is already
dequeued and blocked on rtnl_lock():

CPU0                              kworker
dev_close() [holds rtnl_lock]
  umac_stop()
                                  umac_tx_timeout_task()
                                    rtnl_lock() [blocks]
    cancel_work(&tx_timeout_task)
  rtnl_unlock()
dev_open() [holds rtnl_lock]
  umac_open()
  rtnl_unlock()
                                  rtnl_lock() [acquires]
                                  netif_running() =3D=3D true
                                  umac_drop_tx()  <-- resets healthy MAC

After a quick down/up, netif_running(ndev) is true again, so the stale
worker performs a full MAC reset and drops live TX skbs on the reopened
interface.

Also, if ncsi_start_dev() fails in umac_open() after phylink_start(),
umac_mac_link_up() could have scheduled tx_timeout_task on a umac_set_link()
error, and the cleanup path does not cancel it.  Tracking an open generation
counter or pending flag cleared under rtnl_lock() in umac_stop() and
umac_open()'s cleanup path would prevent stale resets across sessions.

[ ... ]

> +static void umac_tx_timeout_task(struct work_struct *work)
> +{

[ ... ]

> +	netdev_err(ndev, "restarting after TX timeout\n");
> +	napi_disable(&umac->napi);
> +	netif_tx_disable(ndev);
> +	umac_irq_disable(umac);
> +	umac_channel_disable(umac);
> +	if (umac_drop_tx(umac))
> +		goto fail;

[Severity: Medium]
Is synchronize_irq(ndev->irq) missing after umac_irq_disable() here?

umac_open() requests the IRQ without IRQF_NO_THREAD, so umac_interrupt()
runs as a forced IRQ thread under CONFIG_PREEMPT_RT and concurrently on SMP.
Without synchronize_irq(ndev->irq), an in-flight umac_interrupt() that
already passed its initial status read can execute readl()/writel() on
UMAC_INTERRUPT while umac_drop_tx() holds the UMAC block in hardware reset
for 10-20 ms without holding umac->reset_lock.

On the fail path, umac_tx_timeout_task() also calls netif_device_detach()
and napi_enable(), so a delayed umac_interrupt() can still schedule NAPI and
re-enable hardware interrupts via umac_poll() on the detached device.  Addi=
ng
synchronize_irq(ndev->irq) after umac_irq_disable() is safe here because
umac_interrupt() does not take rtnl_lock() or umac->cfg_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-umac-v4-0-=
5b09ed224277@9elements.com?part=3D5
