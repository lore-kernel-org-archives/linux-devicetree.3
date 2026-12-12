Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043713;
	b=KKdUqaDrsNAZeNCIRRCvex/JdE5hkocltjBE7NcrIw8bJagibWCmuJElgE5Q8qlCBYDE
	 OQ61lAqU7ZYL+fHxaA9OXa7eMegudPgB7QgLhmhXmaIStFDbZbFVKTldiTqJFAFURDOkT
	 p0D1C39M8GCPKge3uYL01/Ek6XfvU3NX015pqy8wSFQbVF3VQ7F+00ildMuBs2yWD1zgy
	 FVslmGJAFUYrXVQTs1OwkOifPedm+ipkblBkLvKz+apV9zknmjzZcuiEucC8H6/0dfa6Z
	 sQnY/Z7xUz4xajW7qLapc8PE7Z/lqx5XHW0CM+UBNwGcKUzWnVWbKtSKfYYXhRbmmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=th9or95R2IekHakIafIUabP0+j8IT4HkGITaZNUCd1g=;
	b=dcf6SZRzQYLk8dhnO7Dk3z5nVprhS/XbI2jc3GSVea9mn89mP/t7bD5e5m47ufygyFev
	 ERQoeVWTVf0TBzjavgPQCXFU9M0cbrJeDUOIV9X6PBCzEoVT4YX77sYp6VohzwjVuWIIN
	 1rhzXhQTken7Q/cX7oo6KqFE+43VQomoWchf1lSH4XcD4jAndyiadCoalhBr4nxbLnahW
	 R+NaCgfkrDA1WunYGL/LgqKE1JjW1JEizD4H6gkyKmnnKgNvCSPdmY3Nfj/o+tAs57Qzh
	 Wzdw4sNPh+k9lX2B6/B+hnkNiQlDR6FtP6ngXVfcNqigpff87jXXM7soSXwg+/eqgOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rhuejqmx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA3F606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rhuejqmx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7771F01562;
	Sat, 12 Dec 2026 02:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043713;
	bh=th9or95R2IekHakIafIUabP0+j8IT4HkGITaZNUCd1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RhuejqmxYVR4/bl8iab23r40eeTCfTNo0AFeUSNyfEH2KrqO+j78meNqRHxm6hoHf
	 MIpYHqvOcVhb7Eew1Cq3RtHNG9AVjDy4EpJI6HEnKorurKtAsvjFudR3cVHUnKJCcM
	 BudIOv9L/bMuaIGKi1fpf/DDVO9KyQ/aqFWg6IWawSDZ03CLnzOUfrms/z44reTQsy
	 5hY+OJnTUKqq515PA9K6RBNLKWiklCkDY+B1l6mErwn844PCaLOJdN9ZX8Tdynd+Zi
	 8gFJbxcnuYT6OZsZ/tIxXTglCgSBA9AxUhlg7R6UjCmr+ZJW3IKnrz+pmRvBUrOu1M
	 UdBVfKLIf1aQg==
Message-ID: <sashiko-outbox-264905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 05/11] net: dsa: microchip: update IBA driver
 to handle enabling tail tagging
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-6-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-6-Tristram.Ha@microchip.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: dsa: microchip: ksz_iba_request() uses KSZ9477 tail tag
  for KSZ9893
- [Medium] net: dsa: microchip: unlocked complete() races in
  ksz_iba_transfer()
- [Medium] net: dsa: microchip: stopping race with reinit_completion()
  in ksz_iba
- [Medium] net: dsa: microchip: ksz_iba_stop_transfers() stalls waiting
  for MIB work
- [Medium] net: dsa: microchip: ksz_iba.h hides KUnit prototypes when
  CONFIG_KUNIT=3Dm
- [Medium] net: dsa: microchip: IBA replies leak to user port 0 during
  tap overlap
--

commit 7f28520606be49ef6fa34c6a8bf7efcfed9c7a88
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: update IBA driver to handle enabling tail tagging

This commit teaches ksz_iba_transfer() to detect writes to the CPU port
REG_PORT_CTRL_0 register that enable or disable tail tagging, retry the
transition with both framing modes, and update expected_tail_tagging and
iba->tail_tagging accordingly.

> diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microc=
hip/ksz_iba.c
> index bd410e350362c..11f325a52c689 100644
> --- a/drivers/net/dsa/microchip/ksz_iba.c
> +++ b/drivers/net/dsa/microchip/ksz_iba.c

[ ... ]

> @@ -316,7 +342,17 @@ static int ksz_iba_transfer(struct ksz_iba *iba, uns=
igned int operation,
>  	}
> =20
>  	command =3D ksz_iba_command(operation, width, reg);
> -	attempts =3D ksz_iba_attempts(operation);
> +	if (operation =3D=3D KSZ_IBA_CMD_WRITE && width =3D=3D 8 &&
> +	    iba->swdev->dev_ops) {
> +		u32 cpu_port_ctrl =3D
> +			iba->swdev->dev_ops->get_port_addr(iba->swdev->cpu_port,
> +							   REG_PORT_CTRL_0);
> +		tail_tag_transition =3D
> +			ksz_iba_tail_tag_transition(operation, width, reg,
> +						    *value, cpu_port_ctrl,
> +						    &tail_tag_enabled);
> +	}
> +	attempts =3D ksz_iba_transfer_attempts(operation, tail_tag_transition);
>  	mutex_lock(&iba->transfer_lock);
>  	initial_tail_tagging =3D iba->tail_tagging;
>  	if (READ_ONCE(iba->stopping)) {

[Severity: Medium]
Can ksz_iba_stop_transfers() race with reinit_completion() in
ksz_iba_transfer() and drop the shutdown wakeup?

CPU0                                CPU1
ksz_iba_transfer()
  if (READ_ONCE(iba->stopping))
  ksz_iba_request() (GFP_KERNEL)
                                    ksz_iba_stop_transfers()
                                      WRITE_ONCE(iba->stopping, true)
                                      complete_all(&iba->response_done)
                                      mutex_lock(&iba->transfer_lock)
  reinit_completion(...)                  <-- data race, clears done
  dev_queue_xmit(skb)
  wait_for_completion_timeout(...)        <-- stalls for KSZ_IBA_TIMEOUT

Once iba->stopping is set, ksz_iba_receive() drops replies, so CPU0
transmits a frame onto a stopping conduit and stalls both contexts for the
full 800 ms KSZ_IBA_TIMEOUT.  Checking iba->stopping and calling
reinit_completion() and complete_all() under iba->response_lock closes this
window.

[ ... ]

> @@ -376,6 +415,8 @@ static int ksz_iba_transfer(struct ksz_iba *iba, unsi=
gned int operation,
>  			}
>  			*value =3D ksz_iba_decode(width, reg,
>  						iba->response_value);
> +			if (tail_tag_transition)
> +				iba->tail_tagging =3D tail_tag_enabled;
>  			ret =3D 0;
>  			break;
>  		}

[Severity: High]
Does enabling iba->tail_tagging break tagged IBA framing on KSZ9563 and
KSZ8563?

ksz_iba_dt_ids[] binds microchip,ksz9563-iba and microchip,ksz8563-iba,
which use DSA_TAG_PROTO_KSZ9893 (a 1-byte ingress tail tag with
KSZ9893_TAIL_TAG_LOOKUP =3D BIT(6) in net/dsa/tag_ksz.c).  When
ksz9477_port_setup() writes PORT_TAIL_TAG_ENABLE to the CPU port
REG_PORT_CTRL_0, ksz_iba_request() still appends the 2-byte big-endian
KSZ9477 tag KSZ_IBA_TAIL_TAG_LOOKUP (0x0400).

Even after commit "net: dsa: microchip: update IBA driver to support
KSZ9893 switch" reduces the skb_put() length to 1 byte for KSZ9893-family
switches, put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP, skb_put(skb, tag_len))
still writes 2 bytes into a 1-byte skb_put() region (1 byte past skb->tail)
and puts 0x04 on the wire instead of KSZ9893_TAIL_TAG_LOOKUP.

[Severity: Medium]
Can a late reply in ksz_iba_receive() race with reinit_completion() and
prematurely wake the next attempt or transfer?

CPU0                                CPU1
ksz_iba_transfer()
  wait_for_completion_timeout() =3D=3D 0
                                    ksz_iba_receive()
                                      lock(&iba->response_lock)
                                      iba->response_value =3D ...
                                      iba->waiting =3D false
                                      unlock(&iba->response_lock)
                                      <hardirq before complete()>
  lock(&iba->response_lock)
  iba->waiting =3D false
  unlock(&iba->response_lock)
  /* next retry or transfer */
  reinit_completion(...)
  iba->waiting =3D true
                                      complete(&iba->response_done)
                                        <-- races with reinit_completion()
  *value =3D ksz_iba_decode(...,
             iba->response_value)     <-- stale or racy value
  iba->tail_tagging =3D ...             <-- committed without ack

ksz_iba_receive() drops iba->response_lock before calling
complete(&iba->response_done), while ksz_iba_transfer() calls
reinit_completion() and reads iba->response_value outside that lock without
checking !iba->waiting.  A reply arriving at the timeout boundary can race
on response_done.done, return stale or racy register data, and commit
iba->tail_tagging on an unacknowledged write.

Calling complete() and reinit_completion() under iba->response_lock, and
reading iba->response_value only when !iba->waiting under
iba->response_lock, prevents this race.

[Severity: Medium]
Can IBA responses leak onto DSA user port 0 when iba->packet_type and
ksz_iba_management_receive() overlap?

In ksz_iba_register_switch(), iba->packet_type (ETH_P_ALL) stays registered
across ksz_switch_register() until dev_remove_pack(&iba->packet_type) runs
(and ksz_iba_remove() re-registers it before ksz_switch_remove()).  Because
__netif_receive_skb_core() runs ptype_all handlers before ETH_P_XDSA,
ksz_iba_packet_receive() matches the reply first and clears iba->waiting.

When ksz9477_rcv() then calls ksz_iba_management_receive(),
ksz_iba_receive() returns false and does not consume the skb.
ksz9477_rcv() falls through to tail-tag decoding, interprets the trailing
0x00 byte as port 0, and delivers the raw 0x40fe management frame to user
port 0 (the same also happens for any late IBA reply arriving while
iba->waiting is false).

Consuming all KSZ_IBA_ETHERTYPE frames in ksz_iba_management_receive()
regardless of whether ksz_iba_receive() matched prevents them from leaking
to port 0.

[Severity: Medium]
Can ksz_iba_stop_transfers() stall teardown for tens of seconds waiting for
ksz_mib_read_work() to time out?

drivers/net/dsa/microchip/ksz_iba.c:ksz_iba_stop_transfers() {
	...
	if (ds->ops->suspend)
		ds->ops->suspend(ds);

	WRITE_ONCE(iba->stopping, true);
	complete_all(&iba->response_done);
	...
}

ds->ops->suspend() calls ksz_suspend(), which does no register I/O and only
waits in cancel_delayed_work_sync(&dev->mib_read).  Because iba->stopping is
still false and the MIB read path does not check dev->iba_off, an active
ksz_mib_read_work() keeps issuing register writes (800 ms timeout) and reads
(2.4 s across retries) for every remaining MIB counter across all ports when
the conduit stops responding.

Setting iba->stopping and calling complete_all(&iba->response_done) before
ds->ops->suspend(ds) aborts in-flight and remaining MIB transfers
immediately.

> diff --git a/drivers/net/dsa/microchip/ksz_iba.h b/drivers/net/dsa/microc=
hip/ksz_iba.h
> index 68586e094f017..1dc34f19fc769 100644
> --- a/drivers/net/dsa/microchip/ksz_iba.h
> +++ b/drivers/net/dsa/microchip/ksz_iba.h
> @@ -24,6 +24,11 @@ u32 ksz_iba_decode(unsigned int width, u32 reg, u32 va=
lue);
>  u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg);
>  unsigned int ksz_iba_attempts(unsigned int operation);
>  int ksz_iba_validate_control(u32 control, unsigned int cpu_port);
> +unsigned int ksz_iba_transfer_attempts(unsigned int operation,
> +				       bool tail_tag_transition);
> +bool ksz_iba_tail_tag_transition(unsigned int operation, unsigned int wi=
dth,
> +				 u32 reg, u32 value, u32 cpu_port_ctrl,
> +				 bool *enabled);
>  bool ksz_iba_supplier_unbinding(enum dl_dev_state state);
>  #endif

[Severity: Medium]
Will this fail to build under CONFIG_KUNIT=3Dm with CONFIG_WERROR=3Dy?

ksz_iba.c marks ksz_iba_transfer_attempts() and
ksz_iba_tail_tag_transition() with VISIBLE_IF_KUNIT, which gives them
external linkage under IS_ENABLED(CONFIG_KUNIT) (including CONFIG_KUNIT=3Dm=
).
Because ksz_iba.h guards these prototypes with #ifdef CONFIG_KUNIT, building
with CONFIG_KUNIT=3Dm (such as allmodconfig) emits -Wmissing-prototypes and
-Wmissing-declarations warnings and hides the declarations from modular
KUnit tests.

Changing the guard in ksz_iba.h to #if IS_ENABLED(CONFIG_KUNIT) matches
include/kunit/visibility.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D5
