Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429447;
	b=Ce0PP5BvBCvSua5ek0yIxP4pU1gUZG2bp7gZhds3erWWi/vwkUWkwKLJ60S7psS+KOBq
	 97j5lcJ7w19fOlkFLw1Bm8875SS8zfdfe67mwM23Te95uWwLtVvn4QdY4UOTMmaGXtxv7
	 B9riNMV3Thsjc/KOb2IbzNcGvshSElaZc5lAuAXNFmgbNyQob7vX/sFRXTQwnIKkyNSOJ
	 payTHR1USxfQhm3pkYpVZ2QzNutQ03NwYH012odab2dOm7nAaUavioa1AkUTYIjr9VvTk
	 0pg0kmekq3T07EMd0ejw3QlwsrnqIj4NML80GXPY9rnttRm51SyuliZuAOZNypT99bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VcJVkf4/z3MEXaX5tifP0mqo9UYA35JnEnASOxCkJyY=;
	b=hdBjZonDrWvxkA4BfA9JfP0mbXatGFqTwiHHhupxT3fQoTkAA2en3XgDEo06oGFdHCdO
	 IQKMofkzRjn5njJGI4NTwNRnaXd8nRoTavEs9E2au4m1EBiZ/SqKHyie6COOuMKTwc10l
	 RrEpXyF4zK91g/KjtMj2gcxcMsUC10arF54gz2E1ZByP5I9Di7DoFmx1Cro47IB6TbB4y
	 klq4+1k33ahtYzwuhuEvPopRugUUzbGbpywe/XQTwOn8QsoWuDL2QrhNeX/C2xi68tWsE
	 yO4MqTXE0J8ANqxuNzCTqeGr79u5Zy7T+fLZHhKyDuHJzo1pwpEiJMYYzAJQ1X+Z9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RO5nvN8z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45AD606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RO5nvN8z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E7D1F01562;
	Wed, 16 Dec 2026 13:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429446;
	bh=VcJVkf4/z3MEXaX5tifP0mqo9UYA35JnEnASOxCkJyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RO5nvN8zydpaVq1nZwHukSH9SJKtTy2t5Dqf2NxVcZTnb8ang0wFHFNk8gla9NYte
	 9LxAqzBzE8YOrbJQmgW5l+d15lbRYLCw7pnMqJ66+lisy1l6monxYnqQ9uA0ky25hy
	 tVLVedw3396BoLj3k1fUK8nZM9RjLobH9aZHfI+ZbyqBKC7wJidJ2tP4/ipIY10asG
	 hDNaDegMX+3oAvM747v62b4DV6xK9jGAUpxUfuEV0YiUJoO0ytxkIixlyKb3eToAxo
	 nFHvkKDAnahPbcQCazKo0/YWX6lkm9ktSCTRfSFPIKOIMoikfPATHRFI3XHGzmEeYd
	 Bb60wFNJ24SSQ==
Message-ID: <sashiko-outbox-273125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 4/5] net: ethernet: add HPE GXP UMAC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Gorlas" <michal.gorlas@9elements.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-umac-v3-4-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-4-8197af91cffb@9elements.com>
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
Date: Wed, 16 Dec 2026 13:57:26 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net: hpe: missing memory barriers on lockless TX ring indices
- [Medium] net: hpe: raw netif_stop_queue() on full TX ring in
  umac_start_xmit()
- [Medium] net: hpe: missing synchronize_irq() after umac_irq_disable()
- [Low] net: hpe: missing direct linux/iopoll.h include in gxp_umac.c
- [Low] net: hpe: NC-SI net_device registered with carrier initially on
- [Low] net: hpe: cancel_work() in umac_stop() races with stale
  tx_timeout_task
--

commit e545d6356431b5b6ab66b2a7cfbb33e867155cee
Author: Michal Gorlas <michal.gorlas@9elements.com>

net: ethernet: add HPE GXP UMAC driver

This commit adds an Ethernet MAC driver for the HPE GXP BMC SoC,
supporting both an external PHY via phylink/SGMII PCS and NC-SI
sideband management.

> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/h=
pe/gxp_umac.c
> new file mode 100644
> index 0000000000000..c9bcdfb9c7a9f
> --- /dev/null
> +++ b/drivers/net/ethernet/hpe/gxp_umac.c
> @@ -0,0 +1,1407 @@

[ ... ]

> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/mdio.h>

[Severity: Low]
Should this file directly include linux/iopoll.h?

umac_mdio_op() and umac_wait_idle() call readl_poll_timeout(), and
umac_pcs_enable() and umac_pcs_link_up() call read_poll_timeout().  This
currently compiles only via a transitive include from linux/phy.h.

[ ... ]

> +static netdev_tx_t umac_start_xmit(struct sk_buff *skb, struct net_devic=
e *ndev)
> +{
> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
> +	struct umac_priv *umac =3D netdev_priv(ndev);
> +	struct device *dev =3D &umac->pdev->dev;
> +	struct umac_tx_desc_entry *ptxdesc;
> +	unsigned int cur =3D umac->tx_cur;
> +	unsigned int idx;
> +	dma_addr_t dma;
> +
> +	if (unlikely(cur - READ_ONCE(umac->tx_done) >=3D
> +		     UMAC_MAX_TX_DESC_ENTRIES)) {
> +		netif_stop_queue(ndev);
> +		netdev_warn_once(ndev, "Tx Ring full when queue awake!\n");
> +		return NETDEV_TX_BUSY;
> +	}

[Severity: Medium]
Can calling bare netif_stop_queue() here lose a TX wakeup and stall the
queue?

The driver pairs netif_txq_maybe_stop() with netif_txq_completed_wake(),
which can produce false wakeups when the ring is full.  Unlike
netif_txq_try_stop(), netif_stop_queue() has no memory barrier or space
recheck:

CPU0                              CPU1
umac_start_xmit()
  cur - tx_done >=3D 256 (full)
                                  umac_tx_done()
                                    reaps all 256 descriptors
                                    netif_txq_completed_wake()
                                      queue not stopped, skips wake
  netif_stop_queue(ndev)          <-- queue stopped with empty ring

With no in-flight descriptors left to trigger another completion
interrupt, TX stays stalled until the TX timeout resets the MAC.  Using
netif_txq_try_stop() and returning NETDEV_TX_BUSY only if the queue
remains stopped avoids this race.

[ ... ]

> +	dma_wmb();
> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
> +
> +	WRITE_ONCE(umac->tx_cur, cur + 1);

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
Can missing memory barriers on umac->tx_cur and umac->tx_done cause
premature TX skb freeing or slot corruption on SMP?

In umac_start_xmit(), nothing orders the store to ptxdesc->status before
WRITE_ONCE(umac->tx_cur, cur + 1), and umac_tx_done() reads umac->tx_cur
and ptxdesc->status with plain READ_ONCE():

CPU0                              CPU1
umac_start_xmit()
  WRITE_ONCE(tx_cur, cur + 1)
                                  umac_tx_done()
                                    cur =3D READ_ONCE(tx_cur)
                                    reads stale status (HW_OWN =3D=3D 0)
                                    dma_unmap_single()
                                    napi_consume_skb()  <-- use-after-free
  WRITE_ONCE(ptxdesc->status, HW_OWN)

In the reverse direction, umac_tx_done() clears umac->tx_skb[idx] and
publishes umac->tx_done with WRITE_ONCE(), while umac_start_xmit() reads
umac->tx_done with READ_ONCE() before reusing the slot.  Reordering can
clobber a newly queued skb pointer and cause a NULL pointer dereference.

Pairing smp_store_release() and smp_load_acquire() on both tx_cur and
tx_done closes both races.

[ ... ]

> +static int umac_stop(struct net_device *ndev)
> +{
> +	struct umac_priv *umac =3D netdev_priv(ndev);

[ ... ]

> +	cancel_work(&umac->tx_timeout_task);

[Severity: Low]
Can a stale umac_tx_timeout_task() run against a newly opened interface
after umac_stop()?

Because umac_tx_timeout_task() takes rtnl_lock(), umac_stop() uses
cancel_work(), which does not cancel an already-running worker blocked on
rtnl_lock():

CPU0                              kworker
umac_stop() (holds rtnl_lock)
                                  umac_tx_timeout_task()
                                    rtnl_lock()  (blocks)
  cancel_work(&tx_timeout_task)
  rtnl_unlock()
umac_open() (rtnl_lock/unlock)
                                    acquires rtnl_lock
                                    netif_running() is true
                                    resets healthy MAC  <-- spurious reset

Tracking an open generation counter or a pending-recovery flag cleared in
umac_stop() under rtnl_lock() would let umac_tx_timeout_task() ignore
stale timeouts from a closed session.

[ ... ]

> +static void umac_tx_timeout_task(struct work_struct *work)
> +{
> +	struct net_device *ndev;
> +	struct umac_priv *umac;
> +
> +	umac =3D container_of(work, struct umac_priv, tx_timeout_task);
> +	ndev =3D umac->ndev;
> +
> +	rtnl_lock();
> +
> +	if (!netif_running(ndev) || !netif_device_present(ndev))
> +		goto unlock;
> +
> +	mutex_lock(&umac->cfg_lock);
> +
> +	netdev_err(ndev, "restarting after TX timeout\n");
> +	napi_disable(&umac->napi);
> +	netif_tx_disable(ndev);
> +	umac_irq_disable(umac);
> +	umac_channel_disable(umac);
> +	if (umac_drop_tx(umac))
> +		goto fail;

[ ... ]

> +fail:
> +	netif_device_detach(ndev);
> +	napi_enable(&umac->napi);
> +	mutex_unlock(&umac->cfg_lock);

[Severity: Medium]
Can an in-flight umac_interrupt() access MMIO during reset or re-enable
IRQs on a detached device here?

umac_tx_timeout_task() does not call synchronize_irq(ndev->irq) after
umac_irq_disable(umac).  An already-entered umac_interrupt() (on another
CPU or as a forced-threaded IRQ) can resume while umac_drop_tx() holds the
MAC in reset across its 10-20 ms sleep:

kworker                           <irq>
                                  umac_interrupt()
                                    readl(UMAC_INTERRUPT) (pending)
umac_tx_timeout_task()
  umac_irq_disable(umac)
  umac_drop_tx(umac)
    reset_control_assert(rst)
                                    umac_irq_disable()  <-- MMIO in reset
                                    napi_schedule()

If recovery fails and jumps to fail:, calling napi_enable(&umac->napi)
also lets that delayed napi_schedule() run umac_poll() and re-enable IRQs
on the detached device.

umac_mac_link_up() similarly calls umac_irq_disable(umac) without
synchronize_irq(ndev->irq) before umac_set_link() waits for idle and gates
clocks.  Calling synchronize_irq(ndev->irq) right after umac_irq_disable()
in both paths closes these races.

[ ... ]

> +static int umac_setup_phy(struct net_device *ndev)
> +{
> +	struct umac_priv *umac =3D netdev_priv(ndev);
> +	struct device_node *pcs_np;
> +	struct device_node *np;
> +	int err;
> +
> +	np =3D umac->pdev->dev.of_node;
> +
> +	if (umac->use_ncsi) {
> +		umac->speed =3D SPEED_100;
> +		umac->duplex =3D DUPLEX_FULL;
> +		umac->link =3D true;
> +		return 0;
> +	}

[Severity: Low]
Should this NC-SI path call netif_carrier_off(ndev) before registration?

devm_alloc_etherdev() leaves carrier on by default and ncsi_register_dev()
does not clear it.  Unlike PHY-mode instances (where phylink_create()
clears carrier), an NC-SI interface will report link up while
administratively down until umac_stop() turns carrier off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-umac-v3-0-=
8197af91cffb@9elements.com?part=3D4
