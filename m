Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043718;
	b=MfPKLonNFjuJAMpQOyAkOKN826l9O1WKUuTX6ASXENGMwEXVtcUq4ix/zVBrEkCi20jd
	 1JsY6/TqErdsSY+D1r3adDRnOYNSOuafqwZ9LvZIHEE6N+hPxCOemShnMkYFi95JtT/Z9
	 YsPw/QPp852Blw6XiPn97Wy4FPD5rP6kpvY06ajtwMlEYVF5LWcmuG7Vi8tux751TaxA9
	 SOMxcdScm8mACO0kagag6/wjSdWiANyMMv2Qy6rQiie/WMdtzaKle7BMlER2os3UNlKp1
	 deyUA1V3fcQMUng012sGEZ6s1QH9hsaZKSk9NQSbq3GJNbW0hsMu26/PA0qRGkZiwHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=662eNdrUgyMbqadP1jc0KlHn+07lDpiyS0rslVb+Hnw=;
	b=gLD6sQsrJTHBVybvKJHD/o5z0bZRATuNJXsR+iIrlgl86nj/hgKU5/Vt5Gl/M3IfKSgv
	 fnX/LcUgFxfmm0Ng+Ky4yA0R+65DI2wVcB9DMIbQJsJqqV0oSRbtbZrMkN/Iv/8Klz0Db
	 RmD8vYMppt8rgoOb0wd7ftr1QQnEu34yQodi2zxmXWxz1qbkDKLJ3fCOM2cJWa6X5AEry
	 2os2ew4mg9U3q8x1ViD49z9UCGqjr6G+kwcRkoBP3wVU5oLNB6UrhFsb/pbj4/PpjfB65
	 0I/Za+orBcdyIINZfPrJPO5HLAKZ61mkkOFdpbn9leX7vvMIvzaZscD7gQnq9hfZfrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOyYf8If;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA48E606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOyYf8If
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 961F31F01565;
	Sat, 12 Dec 2026 02:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043717;
	bh=662eNdrUgyMbqadP1jc0KlHn+07lDpiyS0rslVb+Hnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FOyYf8IfTN2rVI4hZFhFuonHdYQ2Mc/NosQOIvpTTv7prYyKiYXTnd+oItzZIf5qF
	 tTbnRCpPTG77QVjObCkwIluFzQ1c9OcpLkkjrgnsZ8avipR1xzaP0o0U0IlJdO9Hje
	 4ES2EUeDJOnZ+6NP1gwRGQPzA9V5fahqYS0xYd6wuJirj4sAx52lyuIUR/HsyC9UsO
	 LMaFLHBfpPuarIgrQQxPjZcxHqOPC6W6fftyVayXkL3MmW1EiWKJDVZ0WvzVuO7u2j
	 81iO7E5QQ627ZhivIg37c0266tDe9hdOIriBemEIG61e6PQbWN51MQ0hK9CPd0nOZw
	 oy+ovjqKFcOXQ==
Message-ID: <sashiko-outbox-264910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 10/11] net: dsa: microchip: update IBA driver
 to handle turning off conduit
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-11-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-11-Tristram.Ha@microchip.com>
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
Date: Sat, 12 Dec 2026 02:48:37 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] net: dsa: microchip: missing cancel_work_sync() on check_queue
  in ksz_iba_remove()
- [High] net: dsa: microchip: race between ksz_iba_stop_transfers() and
  check_queue_work()
- [High] net: dsa: microchip: ksz_iba_stop_transfers() cancels mib_read
  before stopping IBA
- [High] net: dsa: ksz: ksz_iba_exit() stops IBA before remove, leaking
  ACL memory
- [High] net: dsa: ksz: ksz_iba_request() OOB write, tailroom bug, and
  slab leak
- [High] net: dsa: ksz: unlocked and unauthenticated
  iba->first/tail_tagging writes
- [Medium] net: dsa: microchip: check_queue_work() ignores
  poll_timeout_us() timeout
- [Medium] net: dsa: microchip: ksz_iba_start_transfers() clears
  iba->stopping prematurely
- [Medium] net: dsa: microchip: check_queue_work() races on
  dev->suspending with PM suspend
- [Medium] net: dsa: microchip: ksz_iba_netdevice_notifier runs after
  dsa_user_nb on GOING_DOWN
- [Medium] net: dsa: ksz: ksz_iba_init() triggers spurious NETDEV_UP
  resume replay
- [Medium] net: dsa: ksz: custom netdev notifier breaks DSA GOING_DOWN
  quiesce order
- [Medium] net: dsa: ksz: undisclosed NETDEV_REGISTER driver_attach()
  breaks unbind
- [Medium] net: dsa: ksz: O(P+N) bus/net_class scan under rtnl_lock on
  NETDEV_REGISTER
- [Medium] net: dsa: ksz: ksz_iba_probe() misses NETDEV_GOING_DOWN
  before list publish
--

commit 7b1c7bd397fb88d1b2673e468074e79d42e5092e
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: update IBA driver to handle turning off conduit

This commit registers a netdevice notifier for the KSZ IBA driver to stop
and restart IBA transfers across conduit down/up transitions, schedules a
work item to wait for the transmit queue on bring-up, and triggers a
platform driver reprobe when a matching conduit registers.

> diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microc=
hip/ksz_iba.c
> index 8a7d7a14dd61f..7292a0bac0709 100644
> --- a/drivers/net/dsa/microchip/ksz_iba.c
> +++ b/drivers/net/dsa/microchip/ksz_iba.c
> @@ -113,6 +113,7 @@ struct ksz_iba {
>  	bool registered;
>  	bool packet_type_registered;
>  	bool conduit_opened;
> +	struct work_struct check_queue;
>  };

[Severity: High]
In ksz_iba_request() (introduced earlier in this series), can the tail tag
writes overflow the allocated skb or write out of bounds past skb->tail?

drivers/net/dsa/microchip/ksz_iba.c:ksz_iba_request() {
    ...
	skb =3D alloc_skb(LL_RESERVED_SPACE(iba->conduit) +
			KSZ_IBA_FRAME_LENGTH + KSZ_IBA_TAIL_TAG_LENGTH,
			GFP_KERNEL);
    ...
		if (iba->first) {
			if (tag_len =3D=3D 2)
				tag_len =3D 3;
		}
		if (iba->ptp_running)
			put_unaligned_be32(0, skb_put(skb, 4));
		put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
				   skb_put(skb, tag_len));
    ...
}

On KSZ9563 and KSZ8563, ksz_iba_register_switch() sets iba->tag_len to 1,
so put_unaligned_be16() writes 2 bytes into the 1-byte region returned by
skb_put(skb, 1), performing a 1-byte out-of-bounds write past skb->tail.

When iba->ptp_running is set, the extra 4-byte PTP field plus the tail tag
exceeds the 2 bytes of tailroom requested in alloc_skb() (which also omits
iba->conduit->needed_tailroom), which can trigger skb_over_panic().  On
KSZ9897-family switches during the first request, skb_put(skb, 3) followed
by a 2-byte put_unaligned_be16() also leaves one uninitialized slab byte
in the transmitted Ethernet frame.

[Severity: High]
In ksz_iba_receive() and ksz_iba_response_matches() (from commit
"net: dsa: microchip: update IBA driver to handle the very first request"),
can iba->first and iba->tail_tagging be corrupted by a data race or an
unmatched frame?

CPU0 (ksz_iba_transfer)           CPU1 (<softirq> ksz_iba_receive)
                                  spin_lock_irqsave(&iba->response_lock)
                                  ...
                                  spin_unlock_irqrestore(&iba->response_loc=
k)
                                  complete(&iba->response_done)
wait_for_completion_timeout()
mutex_unlock(&iba->transfer_lock)
/* next transfer starts */
read iba->first / tail_tagging    if (iba->first) {
                                    iba->tail_tagging =3D true;  <-- data r=
ace
                                    iba->first =3D false;
                                  }

ksz_iba_receive() updates iba->tail_tagging and iba->first outside
iba->response_lock, after waking the waiter via complete(), and even when
complete_response is false.  In addition, ksz_iba_response_matches() clears
*init whenever frame_len !=3D 61 before verifying expected_len, MAC
addresses, sequence number, or command, so any stray EtherType 0x40fe
frame of another length can prematurely clear iba->first.

[ ... ]

> @@ -872,6 +873,33 @@ bool ksz_iba_supplier_unbinding(enum dl_dev_state st=
ate)
>  }
>  EXPORT_SYMBOL_IF_KUNIT(ksz_iba_supplier_unbinding);
> =20
> +static void check_queue_work(struct work_struct *work)
> +{
> +	struct ksz_iba *iba =3D container_of(work, struct ksz_iba, check_queue);
> +	struct ksz_device *dev =3D iba->swdev;
> +	struct dsa_switch *ds =3D dev->ds;
> +
> +	/* For USB MAC driver like LAN78XX using old PHY model there is no wait
> +	 * to get transmit queue ready, but for new driver using phylink model
> +	 * the wait can be up to 400 ms.  That is why a task is used to check
> +	 * the transmit queue is ready rather than indicating IBA is ready
> +	 * directly in ksz_iba_start_transfers().  With a fix to that driver
> +	 * the wait can be lower to 40 ms.
> +	 */
> +	poll_timeout_us(int ready =3D netif_carrier_ok(iba->conduit) &&
> +			!qdisc_tx_is_noop(iba->conduit), ready, 1000, 400000,
> +			false);
> +	dev->iba_off =3D false;

[Severity: Medium]
Should check_queue_work() check the return value of poll_timeout_us()
before clearing dev->iba_off and resuming the switch?

When carrier or qdisc activation takes longer than 400 ms (or the link is
unplugged), poll_timeout_us() returns -ETIMEDOUT, which is discarded here.
Re-enabling IBA and restarting periodic dev->mib_read polling while the
conduit still has no carrier or noop_qdisc attached causes dropped
management frames and repeated IBA transfer timeouts.

> +	/* Use this indication to avoid waiting again if a real suspend/resume
> +	 * was executed when the conduit is down.
> +	 */
> +	dev->suspending =3D true;
> +	if (ds->ops->resume)
> +		ds->ops->resume(ds);
> +	dev->suspending =3D false;
> +}

[Severity: Medium]
Can check_queue_work() corrupt dev->suspending and re-arm dev->mib_read
during system PM suspend?

ksz_iba_pm_ops calls ksz_switch_suspend() directly without cancelling
iba->check_queue, and check_queue_work() runs on the non-freezable
system_percpu_wq without PM synchronization.  If system suspend runs while
check_queue_work() is polling, check_queue_work() can finish during
suspend, clear dev->iba_off and dev->suspending, and call
ds->ops->resume(ds) after dsa_switch_suspend() cancelled dev->mib_read.

Conversely, if system suspend and resume run while the conduit is manually
down (dev->iba_off is true), ksz_switch_resume() unconditionally clears
priv->suspending, allowing ksz_phylink_mac_link_down() to re-arm
dev->mib_read while IBA is off.

[ ... ]

> @@ -894,6 +922,12 @@ static void ksz_iba_stop_transfers(struct ksz_iba *i=
ba)
>  	mutex_unlock(&iba->transfer_lock);
>  }
> =20
> +static void ksz_iba_start_transfers(struct ksz_iba *iba)
> +{
> +	WRITE_ONCE(iba->stopping, false);
> +	schedule_work(&iba->check_queue);
> +}

[Severity: Medium]
Does clearing iba->stopping here defeat the transmit-queue readiness wait?

ksz_iba_transfer() gates silent -ESHUTDOWN suppression on
READ_ONCE(iba->stopping), not dev->iba_off.  Because iba->stopping is
cleared immediately on NETDEV_UP while the conduit still has noop_qdisc
attached, any unguarded regmap access enters ksz_iba_transfer() and calls
dev_queue_xmit().

noop_enqueue() drops the skb and returns NET_XMIT_CN, which
net_xmit_eval() maps to 0, so ksz_iba_transfer() sleeps in
wait_for_completion_timeout() for 800 ms per attempt (up to 2.4 s on a
read) and logs -ETIMEDOUT errors.  Leaving iba->stopping true until
check_queue_work() confirms the queue is ready would avoid this.

[Severity: High]
Can ksz_iba_stop_transfers() race with check_queue_work() and leave IBA
and MIB polling enabled on a down conduit?

CPU0 (NETDEV_GOING_DOWN / UP)     CPU1 (kworker: check_queue_work)
ksz_iba_stop_transfers()
  dev->iba_off =3D true
  iba->stopping =3D true
ksz_iba_start_transfers()
  iba->stopping =3D false
  schedule_work(&iba->check_queue)
                                  poll_timeout_us(...) /* sleeping */
ksz_iba_stop_transfers()
  if (dev->iba_off)
    return;  /* skips stop */
                                  /* returns -ETIMEDOUT */
                                  dev->iba_off =3D false;  <-- re-enables I=
BA
                                  ds->ops->resume(ds);   <-- restarts mib_r=
ead

Because ksz_iba_start_transfers() clears iba->stopping immediately while
dev->iba_off stays true during the 400 ms poll, a second NETDEV_GOING_DOWN
returns early without cancelling iba->check_queue, setting iba->stopping,
or draining iba->transfer_lock.  Even if dev->iba_off was already false,
ksz_iba_stop_transfers() never cancels iba->check_queue and
check_queue_work() holds no lock, so a concurrently finishing work item
can still overwrite dev->iba_off and dev->suspending and restart
dev->mib_read on the down conduit.

[ ... ]

> @@ -956,6 +990,7 @@ static int ksz_iba_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto err_register_switch;
> =20
> +	INIT_WORK(&iba->check_queue, check_queue_work);
>  	platform_set_drvdata(pdev, iba->swdev);
> =20
>  	mutex_lock(&ksz_iba_instances_lock);

[Severity: High]
Is iba->check_queue ever cancelled in ksz_iba_remove()?

CPU0 (unbind / rmmod)             CPU1 (kworker: check_queue_work)
                                  poll_timeout_us(iba->conduit...)
ksz_iba_remove()
  list_del_init(&iba->list)
  ksz_switch_remove(iba->swdev)
  put_device(&iba->conduit->dev)
  /* devres frees iba, swdev, ds */
                                  dev->iba_off =3D false;  <-- use-after-fr=
ee
                                  ds->ops->resume(ds);

Neither ksz_iba_remove() nor ksz_iba_stop_transfers() calls
cancel_work_sync(&iba->check_queue), and ksz_iba_exit() only cancels
ksz_iba_reprobe_work.  Because register_netdevice_notifier() replays
NETDEV_UP for already-up conduits, even a plain module load followed by
rmmod or USB conduit unplug within the 400 ms poll window can trigger this
use-after-free or execute unloaded module text.

Calling cancel_work_sync(&iba->check_queue) in ksz_iba_remove() after
removing iba from ksz_iba_instances and before ksz_switch_remove() and
put_device() would close this window.

[Severity: Medium]
Can ksz_iba_probe() miss a NETDEV_GOING_DOWN event before adding iba to
ksz_iba_instances?

ksz_iba_ensure_conduit_running() drops rtnl_lock() before
ksz_iba_register_switch() runs.  If the conduit goes down after switch
registration finishes and before ksz_iba_probe() takes
ksz_iba_instances_lock, ksz_iba_netdevice_event() does not find iba on the
list, leaving the switch active with dev->mib_read running against a down
conduit.

[ ... ]

> @@ -1024,14 +1059,109 @@ static struct platform_driver ksz_iba_driver =3D=
 {
>  	},
>  };
> =20
> +static void ksz_iba_reprobe(struct work_struct *work);
> +static DECLARE_WORK(ksz_iba_reprobe_work, ksz_iba_reprobe);
> +
> +struct ksz_iba_conduit_match {
> +	struct net_device *netdev;
> +	bool found;
> +};
> +
> +static int ksz_iba_match_conduit(struct device *dev, void *data)
> +{
> +	struct ksz_iba_conduit_match *match =3D data;
> +	struct device_node *conduit_np;
> +	struct net_device *conduit;
> +	u32 cpu_port;
> +	int ret;
> +
> +	if (!dev->of_node || !of_match_node(ksz_iba_dt_ids, dev->of_node))
> +		return 0;
> +
> +	ret =3D ksz_iba_find_conduit(dev->of_node, &conduit_np, &cpu_port);
> +	if (ret)
> +		return 0;
> +	conduit =3D of_find_net_device_by_node(conduit_np);
> +	of_node_put(conduit_np);
> +	if (!conduit)
> +		return 0;
> +
> +	match->found =3D conduit =3D=3D match->netdev;
> +	put_device(&conduit->dev);
> +	return match->found;
> +}
> +
> +static int ksz_iba_netdevice_event(struct notifier_block *unused,
> +				   unsigned long event, void *ptr)
> +{
> +	struct net_device *netdev =3D netdev_notifier_info_to_dev(ptr);
> +	struct ksz_iba_conduit_match match =3D { .netdev =3D netdev };
> +	struct ksz_iba *iba;
> +
> +	if (event =3D=3D NETDEV_GOING_DOWN || event =3D=3D NETDEV_UP) {
> +		/* The supplier can hold the platform device lock while
> +		 * unregistering the conduit.  Track live instances separately
> +		 * so GOING_DOWN can always quiesce IBA before DSA teardown
> +		 * issues transactions.
> +		 */

[Severity: Medium]
Could this implement ds->ops->conduit_state_change() instead of adding a
separate netdevice notifier and 400 ms poll loop?

DSA core already tracks conduit readiness across NETDEV_UP, NETDEV_CHANGE,
and NETDEV_GOING_DOWN in dsa_user_netdevice_event() and invokes
ds->ops->conduit_state_change() before closing user ports via
netif_close_many().  This custom priority-0 notifier runs after
dsa_user_nb in modular builds (breaking the quiescing order stated in the
comment), misses carrier-loss NETDEV_CHANGE events while admin-UP, and
breaks if carrier or qdisc activation takes more than 400 ms.

> +		mutex_lock(&ksz_iba_instances_lock);
> +		list_for_each_entry(iba, &ksz_iba_instances, list) {
> +			if (iba->conduit !=3D netdev)
> +				continue;
> +			if (event =3D=3D NETDEV_GOING_DOWN)
> +				ksz_iba_stop_transfers(iba);

[Severity: High]
Can calling ksz_iba_stop_transfers() here stall global rtnl_lock() for
tens of seconds when the conduit is unresponsive or hot-unplugged?

ksz_iba_stop_transfers() invokes ds->ops->suspend(ds) ->
cancel_delayed_work_sync(&dev->mib_read) before setting iba->stopping and
calling complete_all(&iba->response_done).  During NETDEV_GOING_DOWN,
netif_running(iba->conduit) is still true, so an active
ksz_mib_read_work() sweep continues issuing unguarded ksz9477_r_mib_cnt()
transactions that each time out (800 ms per write, 2.4 s per read across
all remaining counters and ports) while rtnl_lock() and
ksz_iba_instances_lock are held.

Setting iba->stopping and completing response_done before calling
ds->ops->suspend(ds) would let in-flight MIB reads abort with -ESHUTDOWN
immediately.

> +			else
> +				ksz_iba_start_transfers(iba);
> +		}
> +		mutex_unlock(&ksz_iba_instances_lock);
> +		return NOTIFY_DONE;
> +	}
> +
> +	if (event =3D=3D NETDEV_REGISTER) {
> +		bus_for_each_dev(&platform_bus_type, NULL, &match,
> +				 ksz_iba_match_conduit);
> +		if (match.found)
> +			schedule_work(&ksz_iba_reprobe_work);
> +	}

[Severity: Medium]
Can this NETDEV_REGISTER handler cause O(N * (P + N)) scanning under
global rtnl_lock() when network interfaces are created?

Every NETDEV_REGISTER across all network namespaces (including veth,
bridge, or VLAN creation) walks all P platform devices, taking
devtree_lock in of_match_node() for each DT device, and then calls
of_find_net_device_by_node() which linearly scans all N devices in
net_class.  Filtering out netdevs without an OF node and comparing
conduit_np directly against netdev's device node or parent chain would
avoid the net_class scan.

> +
> +	return NOTIFY_DONE;
> +}
> +
> +static struct notifier_block ksz_iba_netdevice_notifier =3D {
> +	.notifier_call =3D ksz_iba_netdevice_event,
> +};

[Severity: Medium]
Does leaving .priority at 0 cause ksz_iba_netdevice_notifier to run after
dsa_user_nb on NETDEV_GOING_DOWN?

notifier_chain_register() appends equal-priority notifiers after earlier
registrations, and dsa_core registers dsa_user_nb (also priority 0) before
ksz_iba_init() in modular builds.  On NETDEV_GOING_DOWN,
dsa_user_netdevice_event() therefore closes all user ports and issues
switch register transactions before ksz_iba_stop_transfers() runs,
stalling on IBA timeouts under rtnl_lock() if the conduit is failing.

> +
> +static void ksz_iba_reprobe(struct work_struct *work)
> +{
> +	int ret;
> +
> +	ret =3D driver_attach(&ksz_iba_driver.driver);
> +	if (ret)
> +		pr_err_ratelimited("ksz-iba: conduit reprobe failed: %d\n", ret);
> +}

[Severity: Medium]
Is this asynchronous NETDEV_REGISTER reprobing intended to be part of this
patch, and can calling driver_attach() override an explicit sysfs unbind?

The commit message does not mention adding NETDEV_REGISTER reprobing.
Also, ksz_iba_match_conduit() does not check dev->driver, so
NETDEV_REGISTER replay or netns moves spuriously schedule
ksz_iba_reprobe_work, and driver_attach() walks all platform devices and
forcibly re-binds any matching device an administrator explicitly unbound
via sysfs.

> +
>  static int __init ksz_iba_init(void)
>  {
> -	return platform_driver_register(&ksz_iba_driver);
> +	int ret;
> +
> +	ret =3D platform_driver_register(&ksz_iba_driver);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D register_netdevice_notifier(&ksz_iba_netdevice_notifier);
> +	if (ret) {
> +		platform_driver_unregister(&ksz_iba_driver);
> +		return ret;
> +	}
> +
> +	return 0;
>  }
>  module_init(ksz_iba_init);

[Severity: Medium]
Does registering the netdevice notifier after platform_driver_register()
trigger a spurious NETDEV_UP resume on module load?

When the conduit already exists, platform_driver_register() probes the
switch and adds iba to ksz_iba_instances, and register_netdevice_notifier()
then replays NETDEV_UP for the already-up conduit.  Because
ksz_iba_start_transfers() does not check whether IBA is stopped, it
schedules check_queue_work() to toggle dev->suspending and call an
unmatched ds->ops->resume(ds) on an already-active switch; any
NETDEV_GOING_DOWN between probe and notifier registration is also missed.

> =20
>  static void __exit ksz_iba_exit(void)
>  {
> +	unregister_netdevice_notifier(&ksz_iba_netdevice_notifier);
> +	cancel_work_sync(&ksz_iba_reprobe_work);
>  	platform_driver_unregister(&ksz_iba_driver);
>  }
>  module_exit(ksz_iba_exit);

[Severity: High]
Does unregistering the netdevice notifier before
platform_driver_unregister() stop IBA prematurely and leak ACL memory on
every module unload?

unregister_netdevice_notifier() synthesizes NETDEV_GOING_DOWN for every
IFF_UP netdevice, invoking ksz_iba_stop_transfers() while live instances
are still on ksz_iba_instances.  When platform_driver_unregister() then
runs ksz_iba_remove() -> ksz_switch_remove(), dev->iba_off is already
true, so switch teardown register accesses are suppressed and
ksz9477_port_teardown() returns early before ksz9477_port_acl_free(),
leaking dev->ports[port].acl_priv for every user port.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D10
