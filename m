Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043717;
	b=yoHdaXrsGdFStDDUCqoLmW1BKmihpvjjCMW+lCuNOl43qrM/ULH0XhKe7utDcF7hhTP/
	 STF0P1cp3OeNNjqhsU4y+kCnuW2G6JJA6EjKNur2ODwfK1M1qn0VL/lsAJ82xEruiXHQh
	 bnyahapJ2exa3xgi8H6t1KJ9+64vsYPN2kds2Vz7NUEt9qqFYCTihbIsQ4t6GSSPpG8BX
	 tfMf0HOCvT3TUsbkTuXKWnUo4+uSPqE9cOuZizECk8YiR2LMBWY7ehkAxkYZXX0Svhhi3
	 +doJLBn6hxQJLP4QSfblTw9FzFdF9IZC4FLMLgEaF3R1tsmI3Fw9pXr+sViTfyC7hMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KamPQEHk5mZFDxrW3h390fsRBcEiduc8dFc89pJ1dX0=;
	b=Te+mgoE0fhcm2drtfh7mQ2+ZmC0ibfdq7q6gvOQ1RBnniqIkb32iCBDFbHkrtvv3tNaN
	 ON5pNz+Cyq7k8UL3Z3exTdH4c0Wl+mXGgh6VJ/38zDwV1JQGzr7wiSXPr1vA26viWdBIQ
	 eNQUeingy1wpSPmRRKEToX4Nw6EEjiMoz7ulv+CB5pRG9AclsIZMJJQB1n3SCqDBbjPng
	 EoW9TeCifl1PWBp50Z2XXyVaJujiBxsdqCjJN+f1gEfED/vD0yg3KP9tDu9RW6/VYckOV
	 v0r+MMvgTwRaU8msUA9bxk1oyoqs+5QiLXYatjyy+Y7h7iDt58bvjorZPPLFXtgpL/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgvvznLT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81873606A339
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgvvznLT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF1F1F01564;
	Sat, 12 Dec 2026 02:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043717;
	bh=KamPQEHk5mZFDxrW3h390fsRBcEiduc8dFc89pJ1dX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hgvvznLTE3QGAJFDhuQrPnnb1b/Vj1g5cP0HIJCQy9eXF6BbcH88L2ol0MQ1Aq4aL
	 WPnKJhB4QWZO+xapPR1cSdf7CE0LsqYGESQHkfa9CSYxYEqzHalxkFhgvCdWGAt6QA
	 sLotiZv3BVgoN97qZEBAMttIQX2RzZglNk2fY7txcY6Zd2MDGbWu+S05Lq1YZGxOql
	 3yWFML8j8qqsG6RUPSLat63mJU/ewJP3YVU4tliHVFCptfbPo3M/5cHU8EeK3MpWuS
	 Z74knYwTk8iQZ/b5w2pB4SxjxYRpfZP4fAqS0vaZ0//QU5qABMH4geMFFvyUG8uFNj
	 T9fcBnseEwETw==
Message-ID: <sashiko-outbox-264909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 09/11] net: dsa: microchip: update IBA driver
 to handle the initial delay
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-10-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-10-Tristram.Ha@microchip.com>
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
Date: Sat, 12 Dec 2026 02:48:36 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] net: dsa: microchip: OOB write, under-alloc, and leak in
  ksz_iba_request()
- [High] net: dsa: microchip: unlocked state corruption and race in
  ksz_iba_receive()
- [High] dsa: microchip: poll_timeout_us() accesses conduit without
  netdev_hold()
- [High] net: dsa: ksz_iba_ensure_conduit_running() lacks netdev_hold()
  while polling
- [Medium] net: dsa: ksz_iba_ensure_conduit_running() polls after
  dev_open() failure
- [Medium] net: dsa: lockless qdisc_tx_is_noop() races with multi-queue
  dev_activate()
- [Medium] net: dsa: microchip: ksz_iba_ensure_conduit_running() ignores
  poll timeout
- [Low] net: dsa: 100 us poll_timeout_us() causes excessive hrtimer
  wakeups at probe
--

commit dbe5bd20636d96b540aa835dc57f4be80e9d4465
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: update IBA driver to handle the initial delay

This commit adds a poll_timeout_us() wait in
ksz_iba_ensure_conduit_running() after rtnl_unlock() so the driver waits
up to 800 ms for the conduit interface's transmit qdisc to leave
noop_qdisc before sending initial IBA requests.

> diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microc=
hip/ksz_iba.c
> index 3bc028fe62fe8..8a7d7a14dd61f 100644
> --- a/drivers/net/dsa/microchip/ksz_iba.c
> +++ b/drivers/net/dsa/microchip/ksz_iba.c
> @@ -843,6 +843,14 @@ static int ksz_iba_ensure_conduit_running(struct ksz=
_iba *iba)
>  	}
>  	rtnl_unlock();
> =20
> +	/* Need to wait for queue ready to be able to send packet to switch.
> +	 * Note a large timeout value is used because the MAC driver may
> +	 * output messages to the console port thus slowing down the link up
> +	 * indication.
> +	 */
> +	poll_timeout_us(int noop =3D qdisc_tx_is_noop(iba->conduit), !noop, 100,
> +			800000, false);
> +
>  	return ret;
>  }

[Severity: High]
Can poll_timeout_us() read freed conduit->_tx memory if the conduit
net_device is unregistered during the 800 ms wait?

ksz_iba_probe() looks up iba->conduit with of_find_net_device_by_node(),
which only takes a struct device kref via class_find_device() and does
not take netdev_hold().  During unregister_netdev(),
netdev_wait_allrefs_any() only checks netdev_refcnt_read(dev) =3D=3D 1, so
free_netdev() can run netif_free_tx_queues() (kvfree(dev->_tx)) before
put_device(&dev->dev):

CPU0                              CPU1
ksz_iba_probe()
  of_find_net_device_by_node()
  ksz_iba_ensure_conduit_running()
    rtnl_unlock()
                                  lan78xx_disconnect()
                                    unregister_netdev(net)
                                      netdev_wait_allrefs_any()
                                    free_netdev(net)
                                      netif_free_tx_queues(net)
    poll_timeout_us()
      qdisc_tx_is_noop()
        dev->_tx[i].qdisc         <-- use-after-free

Taking netdev_hold() under rtnl_lock() when looking up conduit, matching
dsa_port_parse_of(), would keep conduit->_tx alive across the poll.

[Severity: High]
Does anything pin iba->conduit or its parent device across this unlocked
polling window before DSA sets up its device link?

When ksz_iba_ensure_conduit_running() runs, ksz_iba_register_switch() has
not yet created the DSA device_link in dsa_conduit_setup(), and
of_supplier_bindings[] has no fw_devlink rule for the ethernet property.
If the conduit is hot-unplugged or unbound (such as a USB LAN78xx
adapter), dev_shutdown() resets all TX queues to noop_qdisc, keeping
qdisc_tx_is_noop() true and causing poll_timeout_us() to dereference
freed conduit->_tx memory once free_netdev() runs.

[Severity: Medium]
Should ksz_iba_ensure_conduit_running() return early when dev_open()
fails?

When dev_open() returns an error, __dev_open() skips dev_activate() and
leaves all TX queues on noop_qdisc.  Falling through into
poll_timeout_us() stalls ksz_iba_probe() for the full 800 ms before
returning the already-known error.

[Severity: Medium]
Can discarding -ETIMEDOUT from poll_timeout_us() break initial tail-tag
detection and cause probe to fail?

If the conduit TX qdisc is still noop_qdisc after 800 ms, ksz_iba_probe()
proceeds into ksz_iba_transfer(), where noop_enqueue() drops attempt 0
and returns NET_XMIT_CN (treated as 0 by net_xmit_eval()), stalling for
800 ms.  If the qdisc activates before attempt 1, ksz_iba_transfer()
flips iba->tail_tagging to true while iba->first is still true;
ksz_iba_response_matches() then sets expected_len to 61 while its
if (*init) block reduces every valid response length to 60, rejecting
the valid reply and leaving attempt 2 to transmit an untagged frame that
a tail-tagged switch ignores.

If -ETIMEDOUT is propagated out of ksz_iba_ensure_conduit_running(), the
error path also needs to call ksz_iba_close_conduit() because
err_open_conduit in ksz_iba_probe() skips closing an opened conduit.

[Severity: Medium]
Can polling qdisc_tx_is_noop() without rtnl_lock() exit before all TX
queues on a multi-queue conduit have left noop_qdisc?

qdisc_tx_is_noop() returns false as soon as any single TX queue is not
noop_qdisc, while dev_activate() transitions queues sequentially from 0
to num_tx_queues - 1 under rtnl_lock():

CPU0                              CPU1
ksz_iba_ensure_conduit_running()  linkwatch_do_dev()
  poll_timeout_us()                 dev_activate()
                                      transition_one_qdisc(txq 0)
    qdisc_tx_is_noop() -> false
  ksz_iba_transfer()
    dev_queue_xmit(skb)
      noop_enqueue(txq 1)         <-- dropped, NET_XMIT_CN
                                      transition_one_qdisc(txq 1)

Because ksz_iba_request() does not pin skb->queue_mapping to 0,
dev_queue_xmit() can pick a not-yet-activated queue, causing
noop_enqueue() to drop the initial IBA request and stall for 800 ms.
Waiting for NETDEV_CHANGE (emitted after dev_activate() completes under
rtnl_lock()) avoids this race.

[Severity: Low]
Does the 100 us poll interval cause excessive hrtimer wakeups during
probe?

poll_timeout_us() with sleep_us =3D 100 expands to usleep_range(26, 100),
generating thousands of wakeups (up to ~30,000 over 800 ms) while waiting
for millisecond-scale phylink and linkwatch carrier bring-up.  Using a
millisecond-scale interval (as ksz_resume() does) or a NETDEV_CHANGE
notifier with wait_for_completion_timeout() avoids this polling overhead.

[Severity: High]
In ksz_iba_request() (introduced by earlier patches in this series), can
the tail-tag construction write past skb->tail, leak uninitialized slab
memory, and exceed the skb allocation?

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

On KSZ9893-family switches (KSZ9563 and KSZ8563),
ksz_iba_register_switch() sets iba->tag_len to 1, so put_unaligned_be16()
writes 2 bytes into a 1-byte skb_put() region, writing 1 byte past
skb->tail.  On KSZ9897-family switches when iba->first is true, tag_len
is bumped to 3 without zeroing skb_put(skb, 3), so put_unaligned_be16()
leaves the third byte uninitialized and leaks 1 byte of kernel slab
memory onto the wire.  Finally, alloc_skb() only reserves
KSZ_IBA_TAIL_TAG_LENGTH (2 bytes) for the tail tag even though
iba->ptp_running and iba->first together push up to 7 bytes, risking
skb_over_panic() when LL_RESERVED_SPACE() leaves less than 5 bytes of
alignment slack.

[Severity: High]
In ksz_iba_receive() (introduced by earlier patches in this series), can
updating iba->first and iba->tail_tagging outside iba->response_lock and
complete_response race with ksz_iba_transfer() or allow unmatched frames
to corrupt framing state?

CPU0 (process)                    CPU1 (<softirq>)
ksz_iba_transfer()                ksz_iba_receive()
  wait_for_completion_timeout()     spin_unlock_bh(&iba->response_lock)
                                    complete(&iba->response_done)
  ksz_iba_transfer() (next req)
    read iba->first / tail_tagging
                                    if (iba->first) {  <-- data race
                                      iba->tail_tagging =3D true;
                                      iba->first =3D false;
                                    }

Because this block runs unconditionally after complete() and outside
if (complete_response), any unmatched or spoofed EtherType 0x40fe frame on
iba->conduit also flips iba->tail_tagging to true and clears iba->first,
corrupting subsequent IBA framing.  Similarly, ksz_iba_response_matches()
clears *init on unmatched frames with frame_len !=3D 61 before verifying
MAC, sequence, or command.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D9
