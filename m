Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043713;
	b=EesO0BRYBt4OiikcSQ4FoW2Se8VuSRB9yEm1oddeaqRBbK616sltrfiTooA3HYbHM/Mt
	 ss5TMRP6aL8B1yd7cWp+5ws3zq2fTMVA50PmrioabWCbglIVcx5XhX8S2YoQslbOBWwWk
	 y50c53/d1Q8lFo5rpuuu5iljdRYNJrzSKRpyHJVy3D7w7qkTT+ez6Hy+qexy6ebwQSF1D
	 Z8Enpn3V/37UDhOmmInIMmEIWNDFeeC2+3GHiuLF6t85HGvpIZxMAugQ612iSXELsTk76
	 ddWjyiai5R9goxVjGR22c5VgghYm/2qsC0f4gTWIOcJnDlhmUjDYKkT9j1PV16iJFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vFeO7suVg9Qs0wFVcUWBpusi4kRwcJWhm2Aqi+cbI6Y=;
	b=3c+XpsVi3HPJ3iZhEFG8aE+qlbzMsXS8WH0e42/CtkvmgrtDB/oNaA1LsoO2GaLaVAiX
	 wkzK5mcOdAswc+Q+oI6lVa3iV7nv4W+SydlpU7iwYb6E1IaQivy1TqF0Q0mQUsWEp5XqQ
	 gXyJUXyqqtOT/efzTu3EhgR0Ttr33QNZaExYactFNSxevGNKoPH5QzcYnol1WtXnoR2bP
	 IhLKM17N2jXvHBWcku8p/tSL07q8YQ9KuGrKBUeGFiJHsnav1LqeAJb0VdejKXArEUlL3
	 SFZ5Lu0DVITFykUnV7I/u41IOddWcw8Dtr5HA5vgDqb2ovxMRWuQR5zuMADLyiLT2hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CumQPP9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147BC606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CumQPP9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77ACF1F00936;
	Sat, 12 Dec 2026 02:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043712;
	bh=vFeO7suVg9Qs0wFVcUWBpusi4kRwcJWhm2Aqi+cbI6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CumQPP9NGtYlF2K9JGo1IZgXtm29jPPa1bO1BtSIFbvd3R63oXE9yKUbBaC3vCzZr
	 ftod7cYKLMnMLRV+Hk4AFRs95Q6YhiVXCTRqCEGiNH7CQgu6qIaV01/p8CiOEoTfb/
	 7xHOY8xHh8byKFEgmIhHddzzhd8Tc+tlQaXS8NvgAjMSxbasxXc5XOrIDakCg50VTu
	 5qVfN6yAT7vgqT5BGIAmCcNBkeWq3Zw7HSq4xeSFoI83Z1ApAUDbmOxtE2/ouOeo8/
	 PxGkK9LAPrH9yM9Myfwvwb98rQfoFgBH8kJBHKAzj9CrJtBVgU6ZATMrVYgl7Mr4T/
	 6eMzwwlz4/WaQ==
Message-ID: <sashiko-outbox-264904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 04/11] net: dsa: microchip: add KSZ9897 IBA
 transport
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-5-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-5-Tristram.Ha@microchip.com>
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
Date: Sat, 12 Dec 2026 02:48:32 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] net: dsa: microchip: prepare_setup hook
  ksz_iba_prepare_switch() never called
- [High] net: dsa: microchip: ksz_iba_stop_transfers() cancels mib_read
  before stopping
- [High] net: dsa: ksz: missing rtnl_lock() and netdev_hold() on IBA
  conduit
- [High] net: dsa: ksz: ksz_iba_driver lacks shutdown callback for DSA
- [High] net: dsa: ksz: unaligned MAC buffers passed to
  ether_addr_copy/equal()
- [High] net: dsa: microchip: ksz_iba_request() hardcodes 2-byte KSZ9477
  tail tag
- [High] net: dsa: ksz: ksz_iba_response_matches() allows port 0 IBA
  reply spoofing
- [Medium] net: dsa: microchip: reinit_completion() races with
  ksz_iba_stop_transfers()
- [Medium] net: dsa: ksz: reinit_completion() races with complete_all()
  on stop
- [Medium] net: dsa: ksz: unlocked read of private dev->links.status on
  remove
- [Medium] net: dsa: ksz: IBA management replies leak onto DSA user port
  0
- [Medium] net: dsa: ksz: ksz_iba_register_switch() ignores of_irq_get()
  EPROBE_DEFER
- [Medium] net: dsa: ksz: regmap debugfs exposed before regmap_mutex
  init and on error
- [Medium] net: dsa: microchip: ksz_iba.h guards KUnit prototypes with
  CONFIG_KUNIT
- [Medium] net: dsa: ksz_iba: complete() outside response_lock races
  with timeout
- [Medium] net: dsa: microchip: ksz_iba_transfer() toggles tail-tag on
  read retries
- [Medium] net: dsa: microchip: ksz_iba_remove() puts conduit before
  regmap teardown
- [Low] net: dsa: microchip: non-contiguous SW_IBA_PORT_M mask 0x2F in
  IBA check
- [Low] net: dsa: ksz: missing can_sleep in ksz_iba_regmap_config
--

commit 9435835cfb6a105663cf91da13cc0c40a6a23280
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: add KSZ9897 IBA transport

This commit adds a platform driver and regmap bus for accessing KSZ9897
family switch registers over Microchip in-band access Ethernet frames
using the DSA CPU-port conduit.

> diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microc=
hip/ksz_iba.c
> new file mode 100644
> index 0000000000000..bd410e350362c
> --- /dev/null
> +++ b/drivers/net/dsa/microchip/ksz_iba.c

[ ... ]

> +	u32 expected_command;
> +	u32 response_value;
> +	u8 destination[ETH_ALEN];
> +	u8 sequence;
> +	u8 expected_destination[ETH_ALEN];
> +	u8 expected_sequence;

[Severity: High]
Will expected_destination cause unaligned access faults on strict-alignment
architectures?

Because expected_destination follows a 6-byte destination and 1-byte
sequence, it sits at an odd byte offset.  Both ether_addr_copy() in
ksz_iba_transfer() and ether_addr_equal() in ksz_iba_response_matches()
cast their arguments to u16 * when CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS
is not set.  The local source array in ksz_iba_transfer() and
default_destination in ksz_iba_probe() also lack __aligned(2).

Aligning these MAC buffers with __aligned(2) (or reordering struct ksz_iba
fields) avoids the fault.

[ ... ]

> +static const struct regmap_config ksz_iba_regmap_config[] =3D {
> +	[KSZ_REGMAP_8] =3D {
> +		.name =3D "8",
> +		.reg_bits =3D 16,
> +		.val_bits =3D 8,
> +		.reg_stride =3D 1,
> +		.max_register =3D U16_MAX,
> +		.cache_type =3D REGCACHE_NONE,
> +		.lock =3D ksz_regmap_lock,
> +		.unlock =3D ksz_regmap_unlock,
> +	},

[Severity: Low]
Should all three entries in ksz_iba_regmap_config[] set .can_sleep =3D true?

When custom .lock and .unlock callbacks are provided, __regmap_init()
copies config->can_sleep verbatim instead of defaulting map->can_sleep to
true.  Because ksz_regmap_lock() takes a mutex and ksz_iba_transfer()
sleeps, leaving .can_sleep unset causes regmap_can_sleep() to return false
and makes regmap delay helpers busy-wait with udelay() instead of sleeping.

[ ... ]

> +VISIBLE_IF_KUNIT
> +int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
> +{
> +	if (!(control & SW_IBA_ENABLE))
> +		return -ENODEV;
> +
> +	if (((control >> SW_IBA_PORT_S) & SW_IBA_PORT_M) !=3D cpu_port)
> +		return -EINVAL;
> +
> +	return 0;
> +}

[Severity: Low]
Does masking with SW_IBA_PORT_M silently drop bit 20 of REG_SW_IBA__4?

In drivers/net/dsa/microchip/ksz9477_reg.h, SW_IBA_PORT_M is defined as
0x2F (binary 101111) for the 6-bit field at bits 21:16, omitting bit 4.
A misconfigured register value with bit 20 set (such as 16 + cpu_port)
will falsely pass ksz_iba_validate_control() and be misreported by the
mismatch log in ksz_iba_prepare_switch().

[ ... ]

> +	if (iba->tail_tagging)
> +		put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
> +				   skb_put(skb, KSZ_IBA_TAIL_TAG_LENGTH));

[Severity: High]
Does ksz_iba_request() emit the wrong ingress tail tag for KSZ9563 and
KSZ8563 switches?

ksz_iba_dt_ids[] binds microchip,ksz9563-iba and microchip,ksz8563-iba,
which use DSA_TAG_PROTO_KSZ9893 (a 1-byte ingress tail tag with lookup bit
BIT(6) in net/dsa/tag_ksz.c) rather than KSZ9477's 2-byte BIT(10) tag.
Appending KSZ_IBA_TAIL_TAG_LOOKUP as 2 bytes breaks IBA transfers on those
models whenever tail tagging is active.

[ ... ]

> +		/* A warm reboot may leave CPU-port tail tagging enabled. */
> +		iba->tail_tagging =3D initial_tail_tagging ^ (attempt & 1);

[Severity: Medium]
Should attempt 1 of every read retry unconditionally invert
iba->tail_tagging?

Once tail-tagging state is known in steady state, a transient packet drop
on attempt 0 makes attempt 1 send a mismatched request format and expect a
mismatched reply length, guaranteeing an extra 800 ms KSZ_IBA_TIMEOUT
stall while holding swdev->regmap_mutex and iba->transfer_lock before
attempt 2 restores the valid mode.  Restricting the toggle to warm-boot
detection or tail-tag transitions avoids doubling recovery latency and
wasting half of the retries.

[ ... ]

> +		reinit_completion(&iba->response_done);
> +		spin_lock_irqsave(&iba->response_lock, flags);
> +		iba->expected_command =3D command;
> +		iba->expected_sequence =3D sequence;
> +		iba->expected_tail_tagging =3D iba->tail_tagging;
> +		ether_addr_copy(iba->expected_destination, source);
> +		iba->waiting =3D true;
> +		spin_unlock_irqrestore(&iba->response_lock, flags);

[Severity: Medium]
Can reinit_completion() here erase the teardown wakeup from
ksz_iba_stop_transfers()?

CPU0 (ksz_iba_transfer)           CPU1 (ksz_iba_stop_transfers)
mutex_lock(&iba->transfer_lock)
READ_ONCE(iba->stopping) =3D=3D false
ksz_iba_request()
                                  WRITE_ONCE(iba->stopping, true)
                                  complete_all(&iba->response_done)
                                  mutex_lock(&iba->transfer_lock) (blocks)
reinit_completion(&response_done) <-- clears done back to 0
dev_queue_xmit(skb)
wait_for_completion_timeout(...)  <-- stalls 800 ms

Because ksz_iba_receive() drops all replies once iba->stopping is true,
neither thread can make progress until KSZ_IBA_TIMEOUT expires.

[ ... ]

> +	return ether_addr_equal(frame, match->destination) &&
> +	       ether_addr_equal(frame + ETH_ALEN, match->source) &&
> +	       get_unaligned_be16(frame + 12) =3D=3D KSZ_IBA_ETHERTYPE &&
> +	       frame[KSZ_IBA_MODE_OFFSET] =3D=3D KSZ_IBA_MODE &&
> +	       frame[KSZ_IBA_SEQUENCE_OFFSET] =3D=3D match->sequence &&
> +	       get_unaligned_be16(frame + KSZ_IBA_LENGTH_OFFSET) =3D=3D
> +			KSZ_IBA_LENGTH &&
> +	       get_unaligned_be16(frame + KSZ_IBA_FORMAT_OFFSET) =3D=3D
> +			KSZ_IBA_FORMAT &&
> +	       get_unaligned_be16(frame + KSZ_IBA_CODE_OFFSET) =3D=3D
> +			KSZ_IBA_CODE_NORMAL &&
> +	       get_unaligned_be32(frame + KSZ_IBA_COMMAND_OFFSET) =3D=3D
> +			match->command &&
> +	       (!match->tail_tagging || frame[frame_len - 1] =3D=3D 0);

[Severity: High]
Can an untrusted L2 peer on external user port 0 spoof IBA responses?

When tail tagging is enabled, a 60-byte frame arriving on external user
port 0 is forwarded to the CPU port with egress tail tag 0x00, producing a
61-byte frame ending in 0x00 that matches a switch-generated IBA reply.
Because user port 0 inherits the conduit MAC address by default,
iba->destination defaults to a fixed address, and ksz9477_port_setup()
clears ACL rules without blocking EtherType 0x40fe on user ports, a peer
on port 0 can spray all 255 8-bit sequence values to inject arbitrary
32-bit values into kernel register reads and read-modify-write sequences.

Installing an ingress ACL rule to drop EtherType 0x40fe on non-CPU ports
would prevent port 0 spoofing.

[ ... ]

> +	spin_lock_irqsave(&iba->response_lock, flags);
> +	match.destination =3D iba->expected_destination;
> +	match.source =3D iba->destination;
> +	match.sequence =3D iba->expected_sequence;
> +	match.command =3D iba->expected_command;
> +	match.tail_tagging =3D iba->expected_tail_tagging;
> +	if (iba->waiting &&
> +	    ksz_iba_response_matches(frame, frame_len, &match)) {
> +		iba->response_value =3D
> +			get_unaligned_be32(frame + KSZ_IBA_VALUE_OFFSET);
> +		iba->waiting =3D false;
> +		complete_response =3D true;
> +	}
> +	spin_unlock_irqrestore(&iba->response_lock, flags);
> +
> +	if (complete_response)
> +		complete(&iba->response_done);

[Severity: Medium]
Can calling complete() after releasing iba->response_lock wake a later
attempt with a stale iba->response_value?

CPU0 (ksz_iba_transfer)           CPU1 (softirq: ksz_iba_receive)
wait_for_completion_timeout(...)
                                  spin_lock_irqsave(&response_lock)
                                  iba->response_value =3D val0
                                  iba->waiting =3D false
                                  spin_unlock_irqrestore(&response_lock)
(times out, returns 0)
iba->waiting =3D false
reinit_completion(&response_done)
iba->waiting =3D true (attempt 1)
wait_for_completion_timeout(...)
                                  complete(&iba->response_done) <-- stale
returns val0 as attempt 1 result

Because ksz_iba_transfer() reads iba->response_value without holding
iba->response_lock or verifying that iba->waiting became false, the stale
wakeup returns old data (and on a read retry commits the flipped
iba->tail_tagging state).  Calling complete(), reinit_completion(), and
the post-wait check under iba->response_lock avoids this race.

[ ... ]

> +static bool ksz_iba_management_receive(struct dsa_switch *ds,
> +				       struct sk_buff *skb)
> +{
> +	struct ksz_device *swdev =3D ds->priv;
> +	struct ksz_iba *iba =3D swdev->priv;
> +	bool matched;
> +
> +	if (eth_hdr(skb)->h_proto !=3D htons(KSZ_IBA_ETHERTYPE))
> +		return false;
> +
> +	matched =3D ksz_iba_receive(iba, skb);
> +	if (matched)
> +		consume_skb(skb);
> +
> +	return matched;
> +}

[Severity: Medium]
Does returning false for unmatched IBA frames leak switch management
replies onto DSA user port 0?

During probe (between dsa_register_switch() and dev_remove_pack()) and
remove (between dev_add_pack() and ksz_switch_remove()), iba->packet_type
runs first in __netif_receive_skb_core(), matches the reply, and clears
iba->waiting.  When the skb reaches ksz9477_rcv() ->
ksz_iba_management_receive(), ksz_iba_receive() returns false (as it also
does for late replies after timeout).  ksz9477_rcv() then decodes the
trailing 0x00 byte as egress port 0 and delivers the IBA reply to user
port 0.

[ ... ]

> +	swdev->no_reset =3D true;
> +	swdev->prepare_setup =3D ksz_iba_prepare_switch;
> +	swdev->management_rcv =3D ksz_iba_management_receive;

[Severity: High]
Is swdev->prepare_setup ever invoked anywhere in the KSZ driver?

ksz_iba_prepare_switch() is assigned here, but neither
ksz_switch_register() nor ksz9477_setup() calls dev->prepare_setup(dev).
As a result, REG_SW_IBA__4 port validation via ksz_iba_validate_control()
and the warm-reboot VLAN cleanup needed when swdev->no_reset skips
SW_RESET never run, which can leave standalone DSA ports unable to pass
traffic after a warm reboot.

> +	for (i =3D 0; i < __KSZ_NUM_REGMAPS; i++) {
> +		config =3D ksz_iba_regmap_config[i];
> +		iba->map[i].iba =3D iba;
> +		iba->map[i].width =3D config.val_bits;
> +		config.lock_arg =3D &swdev->regmap_mutex;
> +		config.wr_table =3D chip->wr_table;
> +		config.rd_table =3D chip->rd_table;
> +		swdev->regmap[i] =3D devm_regmap_init(&iba->pdev->dev,
> +						    &ksz_iba_regmap_bus,
> +						    &iba->map[i],
> +						    &config);
> +		if (IS_ERR(swdev->regmap[i])) {
> +			ret =3D PTR_ERR(swdev->regmap[i]);
> +			goto err_remove_packet_type;
> +		}
> +	}

[Severity: Medium]
Are the regmap debugfs files exposed before swdev->regmap_mutex is
initialized?

devm_regmap_init() calls regmap_debugfs_init() immediately, while
mutex_init(&dev->regmap_mutex) does not run until ksz_switch_register()
(after optional reset-GPIO sleeps).  A concurrent debugfs read can lock an
uninitialized zeroed mutex.

On probe failure, ksz_iba_probe() also drops put_device(&conduit->dev)
without setting iba->stopping, leaving those debugfs entries live until
devres_release_all() tears them down.

> +	ret =3D of_irq_get(iba->pdev->dev.of_node, 0);
> +	if (ret > 0)
> +		swdev->irq =3D ret;
> +
> +	ret =3D ksz_switch_register(swdev);

[Severity: Medium]
Does this drop -EPROBE_DEFER from of_irq_get()?

When the interrupt controller has not probed yet, of_irq_get() returns
-EPROBE_DEFER, which is ignored here and overwritten by
ksz_switch_register(), permanently registering the switch with
swdev->irq =3D=3D 0 and disabling switch, PHY, and PTP interrupts.  Propaga=
ting
negative errors (or using platform_get_irq_optional() and failing on
errors other than -ENXIO) avoids this.

[ ... ]

> +	dev->iba_off =3D true;
> +
> +	/* Suspend tasks like reading MIB counters. */
> +	dev->suspending =3D true;
> +	if (ds->ops->suspend)
> +		ds->ops->suspend(ds);

[Severity: High]
Can calling ds->ops->suspend(ds) before setting iba->stopping stall
teardown for minutes?

ksz_suspend() blocks in cancel_delayed_work_sync(&dev->mib_read), and
neither ksz9477_r_mib_cnt() nor ksz_iba_transfer() checks dev->iba_off.
When a conduit unbinds while a MIB sweep is running, every remaining write
(800 ms) and read poll (3 retries x 800 ms) across up to 36 counters per
port times out before cancel_delayed_work_sync() returns.

Setting iba->stopping and calling complete_all(&iba->response_done) before
ds->ops->suspend(ds) lets active MIB transfers abort immediately.

> +	WRITE_ONCE(iba->stopping, true);
> +	complete_all(&iba->response_done);
> +	mutex_lock(&iba->transfer_lock);
> +	mutex_unlock(&iba->transfer_lock);

[Severity: Medium]
Is there an unlocked data race on iba->response_done.done between
complete_all() here and reinit_completion() in ksz_iba_transfer()?

complete_all() writes response_done.done under response_done.wait.lock,
while reinit_completion() in ksz_iba_transfer() writes response_done.done
without locking after a sleeping GFP_KERNEL allocation in
ksz_iba_request().  If they race, the shutdown completion is overwritten,
letting ksz_iba_transfer() transmit on a stopping conduit and stall both
threads for KSZ_IBA_TIMEOUT.

Serializing iba->stopping, reinit_completion(), and complete_all() under
iba->response_lock closes the race.

[ ... ]

> +	conduit =3D of_find_net_device_by_node(conduit_np);
> +	of_node_put(conduit_np);
> +	if (!conduit)
> +		return -EPROBE_DEFER;

[Severity: High]
Does ksz_iba_probe() leave iba->conduit unpinned against netdevice
unregistration?

of_find_net_device_by_node() only takes a struct device reference, not
netdev_hold(), and is called here without rtnl_lock().  netdev_run_todo()
waits only on netdev_refcnt_read() before enforcing
BUG_ON(!list_empty(&dev->ptype_all)) and running free_netdev().

If a USB Ethernet conduit is unplugged during probe (before DSA takes its
own netdev_hold()) or during ksz_iba_remove() (after ksz_switch_remove()
drops DSA's reference while iba->packet_type is still attached and before
dev_close()), this can panic on BUG_ON(!list_empty(&dev->ptype_all)) or
use-after-free conduit queues and dev_addr.  Acquiring netdev_hold() under
rtnl_lock() (and checking reg_state before dev_open()) keeps the conduit
alive for the driver's lifetime.

[ ... ]

> +	if (iba->conduit->dev.parent)
> +		supplier_state =3D iba->conduit->dev.parent->links.status;
> +	supplier_unbinding =3D ksz_iba_supplier_unbinding(supplier_state);

[Severity: Medium]
Should a driver reach directly into the private driver-core field
dev->links.status without locking?

drivers/base/core.c mutates dev->links.status with plain writes under the
private device_links_write_lock() mutex (for example in
device_links_busy()), so this plain read races with concurrent supplier
unbinding and misses conduit unregistration when dev.parent is NULL or not
unbinding.

[ ... ]

> +	ksz_iba_close_conduit(iba);
> +	put_device(&iba->conduit->dev);
> +	platform_set_drvdata(pdev, NULL);

[Severity: Medium]
Can putting iba->conduit here cause a use-after-free if a regmap debugfs
reader is in ksz_iba_transfer()?

CPU0 (ksz_iba_remove)             CPU1 (regmap debugfs read)
                                  ksz_iba_transfer()
                                    READ_ONCE(iba->stopping) =3D=3D false
ksz_iba_stop_transfers()
  WRITE_ONCE(iba->stopping, true)
  mutex_lock/unlock(transfer_lock)
put_device(&iba->conduit->dev)
(conduit freed)
                                    netif_running(iba->conduit)
                                      <-- use-after-free
(devres_release_all() runs later)

devres_release_all() only tears down regmap debugfs after ksz_iba_remove()
(or a failing ksz_iba_probe()) returns, and ksz_iba_transfer() dereferences
iba->conduit both before acquiring and after releasing iba->transfer_lock.
Using devm_add_action_or_reset() to release the conduit reference before
devm_regmap_init() and keeping iba->conduit accesses under transfer_lock
avoids this.

[ ... ]

> +static struct platform_driver ksz_iba_driver =3D {
> +	.probe =3D ksz_iba_probe,
> +	.remove =3D ksz_iba_remove,
> +	.driver =3D {
> +		.name =3D "ksz-iba",
> +		.of_match_table =3D ksz_iba_dt_ids,
> +		.pm =3D &ksz_iba_pm_ops,
> +	},
> +};

[Severity: High]
Does ksz_iba_driver need a .shutdown callback calling
ksz_switch_shutdown()?

As documented on dsa_switch_shutdown(), if the conduit unregisters its
net_device during .shutdown (common for USB Ethernet controllers such as
LAN7801), DSA's upper-device reference blocks unregistration and can hang
reboot unless the switch driver implements .shutdown.  Omitting .shutdown
also skips ksz_wol_pre_shutdown() and leaves mib_read and IBA transfers
running during shutdown.

> diff --git a/drivers/net/dsa/microchip/ksz_iba.h b/drivers/net/dsa/microc=
hip/ksz_iba.h
> new file mode 100644
> index 0000000000000..68586e094f017
> --- /dev/null
> +++ b/drivers/net/dsa/microchip/ksz_iba.h

[ ... ]

> +#ifdef CONFIG_KUNIT
> +bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
> +			      const struct ksz_iba_response_match *match);
> +u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value);
> +u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value);
> +u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg);
> +unsigned int ksz_iba_attempts(unsigned int operation);
> +int ksz_iba_validate_control(u32 control, unsigned int cpu_port);
> +bool ksz_iba_supplier_unbinding(enum dl_dev_state state);
> +#endif

[Severity: Medium]
Should this guard use #if IS_ENABLED(CONFIG_KUNIT) instead of
#ifdef CONFIG_KUNIT?

VISIBLE_IF_KUNIT checks IS_ENABLED(CONFIG_KUNIT), so when CONFIG_KUNIT=3Dm
all seven functions in ksz_iba.c are compiled with external linkage while
their prototypes here are hidden, triggering -Wmissing-declarations and
-Wmissing-prototypes build failures under CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D4
