Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043718;
	b=tuQj0gfLMnsgf1s9J+18C0ye7XcJzhuf8E6gLP4cXYUnRC97Nn6kl7obkZhH9ZYt4Gkz
	 ARQy+TP6Uz4eS45XiT5RpDy3YnRAsM5WfC16B+RAu6IEgJ7I2rGBS4b6fvjIrc+EH5Cir
	 1a58ep945qnXTYJhDuoZJFvGzxLlqzgpFFUgsZMp1exAOTfgvjKrehAJqvhwkPWZonHy+
	 s7eEl+5QU6OPEfeOmspjr+u0UKeqb8hiCSuPDfAGSOoXvCrmk3zjdffF0Tyy/jDOWDI2Y
	 ++0CMCBCuJvgGQM4sBO+Li9mXGuF+12/eBvqBebFyHeoOJmyl6OejXhlZJghIakTz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mzxxvY8/z91GyThpEI1P9R79m2686LMW+UlwKYl+n6E=;
	b=OuipSbj7/yCKGtJvrQti+YGYUTjMBveUCK/3JW8Gl3GNSMT66gaclcUT5tVhhValU23E
	 Q0671AWvrNwEmHKFyX1cribI/Gi/dlXFrWmqzskgoJ1HaRjSMXVzYp21qLGt9Qi4lRDHZ
	 mq/rAeTfexNXAPhja5os0oBES2KOSUqiE7Rk/4VsD4/jfJwfF6DG3er1nGhLd+44z6vx7
	 YFaOA66Y/tlfFtlZDYa1nNqoUHIcZuTPsskWBVbfxHWXswP03iwLgXfZNLi1EBnst6LWt
	 CZoqUgJlNE9VGHrRlsgIq/VEMA5wC04EPrBOiyMyP1OYMKtR7Biu7D7UAk4ydVRW9KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VD+AGnH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFA3606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VD+AGnH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B9911F01572;
	Sat, 12 Dec 2026 02:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043718;
	bh=mzxxvY8/z91GyThpEI1P9R79m2686LMW+UlwKYl+n6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VD+AGnH/PI2POKNtblpaNfNObG6JUKEQjzx5JeP4baukxrKaKyOYhAgPRa3xbc+GE
	 fdAmmVdgLyHhNCc/8fMiICLnAzep8TmH1xtHaH/2LKGSbyGLSkA+LctNaxgkQEamW/
	 H7eLb0BY5cNb6fVsfXzUI7rpin7K91rjmHSlhyoAj/jC+luddgUgc4BKKmvo3ophLX
	 bQpnEYGjQd8myPVn1n+PzGAPhg0OJMmI++oht5h/vUFoYW2Rs/alZHV54NoGRgJPuD
	 exuKpbSxAUm834tm+N8lpvm1Mdhn46zpr4nmzW6W5ugVv+oIxsOXZrz2d5vp+qu/0x
	 1lzq69Rq6NHoQ==
Message-ID: <sashiko-outbox-264911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 11/11] net: dsa: microchip: add KUnit tests for
 KSZ IBA
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-12-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-12-Tristram.Ha@microchip.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] net: dsa: microchip: race and state corruption in
  ksz_iba_receive()
- [High] net: dsa: microchip: tailroom overflow and OOB write in
  ksz_iba_request()
- [High] net: dsa: microchip: UAF from uncanceled check_queue work in
  ksz_iba_remove()
- [High] net: dsa: microchip: odd-aligned expected_destination in struct
  ksz_iba
- [Medium] net: dsa: microchip: odd offset for expected_destination in
  struct ksz_iba
- [Medium] net: dsa: microchip: ksz_iba.h breaks CONFIG_KUNIT=3Dm builds
- [Low] net: dsa: microchip: non-contiguous SW_IBA_PORT_M mask 0x2F
- [Low] net: dsa: microchip: unaligned test arrays violate
  ether_addr_copy()/equal()
--

commit b4d111006a0a7bc20ce05bd983c0a1f3c78832d8
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: add KUnit tests for KSZ IBA

This commit adds KUnit tests for the KSZ in-band management (IBA)
transport, covering response validation, register encoding and decoding,
retry policy, control register validation, tail-tag transitions, instance
isolation, and supplier unbinding.

> diff --git a/drivers/net/dsa/microchip/ksz_iba_test.c b/drivers/net/dsa/m=
icrochip/ksz_iba_test.c
> new file mode 100644
> index 0000000000000..e53b00d5f0c8d
> --- /dev/null
> +++ b/drivers/net/dsa/microchip/ksz_iba_test.c
> @@ -0,0 +1,265 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <kunit/test.h>
> +#include <linux/etherdevice.h>
> +#include <linux/unaligned.h>
> +
> +#include "ksz_iba.h"

[Severity: Medium]
Does ksz_iba.h break builds when CONFIG_KUNIT=3Dm?

drivers/net/dsa/microchip/ksz_iba.h guards the nine KUnit-visible
prototypes with #ifdef CONFIG_KUNIT, which is false when CONFIG_KUNIT=3Dm,
whereas include/kunit/visibility.h checks #if IS_ENABLED(CONFIG_KUNIT)
and gives those definitions external linkage in ksz_iba.c.  Compiling
ksz_iba.c with CONFIG_KUNIT=3Dm (such as allmodconfig) emits nine
-Wmissing-declarations and -Wmissing-prototypes warnings and fails under
CONFIG_WERROR=3Dy.  Using #if IS_ENABLED(CONFIG_KUNIT) in ksz_iba.h fixes
the mismatch.

[ ... ]

> +static const u8 ksz_iba_test_host[ETH_ALEN] =3D {
> +	0x02, 0x00, 0x00, 0x00, 0x00, 0x01
> +};
> +
> +static const u8 ksz_iba_test_switch[ETH_ALEN] =3D {
> +	0x00, 0x10, 0xa1, 0xff, 0xff, 0xff
> +};
> +
> +static void ksz_iba_test_response(u8 *frame, u8 sequence, u32 command)
> +{
> +	memset(frame, 0, KSZ_IBA_TEST_TAGGED_FRAME_LEN);
> +	ether_addr_copy(frame, ksz_iba_test_host);
> +	ether_addr_copy(frame + ETH_ALEN, ksz_iba_test_switch);

[Severity: Low]
Are these MAC arrays and the stack frame buffers guaranteed to be u16
aligned for ether_addr_copy() and ether_addr_equal()?

ksz_iba_test_host, ksz_iba_test_switch, other_host, and the stack frame
arrays in ksz_iba_response_validation_test() and
ksz_iba_instance_isolation_test() are plain u8 arrays without
__aligned(2).  On strict-alignment architectures without
CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS (or under CONFIG_UBSAN_ALIGNMENT),
passing them to ether_addr_copy() and ksz_iba_response_matches() ->
ether_addr_equal() can cause unaligned memory accesses or faults.  Adding
__aligned(2) to these arrays avoids the violation.

[ ... ]

> +	u8 frame[KSZ_IBA_TEST_TAGGED_FRAME_LEN + 1];
> +	bool init_req =3D false;
> +
> +	ksz_iba_test_response(frame, match.sequence, command);
> +	frame[KSZ_IBA_TEST_TAGGED_FRAME_LEN] =3D 0;
> +	KUNIT_EXPECT_TRUE(test, ksz_iba_response_matches(frame,
> +							 KSZ_IBA_TEST_TAGGED_FRAME_LEN,
> +							 &init_req, &match));

[Severity: High]
Can ksz_iba_receive() and ksz_iba_response_matches() corrupt iba->first
and iba->tail_tagging, and does the test suite miss the *init =3D true path?

In drivers/net/dsa/microchip/ksz_iba.c:ksz_iba_receive():

	if (complete_response)
		complete(&iba->response_done);

	/* When this variable is not cleared tail tagging is on. */
	if (iba->first) {
		iba->tail_tagging =3D true;
		iba->first =3D false;
	}

Updating iba->tail_tagging and iba->first after releasing response_lock
and waking ksz_iba_transfer() creates a data race on the first tail-tagged
transfer:

CPU0 (ksz_iba_transfer)           CPU1 (<softirq> ksz_iba_receive)
                                  spin_lock_irqsave(&iba->response_lock)
                                  iba->waiting =3D false
                                  spin_unlock_irqrestore(...)
                                  complete(&iba->response_done)
wait_for_completion_timeout()
  returns success
next ksz_iba_transfer() starts
  sees iba->tail_tagging =3D=3D false
  sees iba->first =3D=3D true         <-- stale state
                                  if (iba->first) {
                                    iba->tail_tagging =3D true;
                                    iba->first =3D false;
                                  }

Because the check does not test complete_response or iba->waiting, any
stray 0x40fe frame arriving while !iba->waiting (or a non-matching
61-byte 0x40fe frame while waiting) also forces iba->tail_tagging =3D true
and clears iba->first.

In ksz_iba_response_matches(), *init is cleared to false for any frame
with frame_len !=3D 61 before validating MAC addresses, EtherType, sequence,
or command, so an unrelated 0x40fe frame clears iba->first even when the
function returns false.

On an odd retry attempt while iba->first is true, ksz_iba_transfer()
toggles iba->tail_tagging to true (expected_len =3D 61), but
ksz_iba_response_matches() reduces both 64-byte and 61-byte frames to 60
bytes, so frame_len !=3D expected_len rejects every valid response.

Both ksz_iba_response_validation_test() and
ksz_iba_instance_isolation_test() hardcode init_req =3D false and never
exercise the *init =3D true transition.

[ ... ]

> +	frame[5] ^=3D 1;
> +	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
> +							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
> +							  &init_req, &match));

[Severity: Medium]
Is iba->expected_destination in struct ksz_iba placed at an odd offset?

drivers/net/dsa/microchip/ksz_iba.c:struct ksz_iba {
    ...
	u32 response_value;
	u8 destination[ETH_ALEN];
	u8 sequence;
	u8 expected_destination[ETH_ALEN];
    ...
}

With u8 sequence between destination and expected_destination,
iba->expected_destination always starts at an odd byte offset.  Both
ksz_iba_transfer() (via ether_addr_copy()) and ksz_iba_receive() ->
ksz_iba_response_matches() (via ether_addr_equal()) require u16-aligned
pointers, causing unaligned 16-bit accesses or alignment faults on
architectures without CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS.

[ ... ]

> +static void ksz_iba_control_validation_test(struct kunit *test)
> +{
> +	const u32 port6_control =3D SW_IBA_ENABLE |
> +				  (6 << SW_IBA_PORT_S) | KSZ_IBA_ETHERTYPE;
> +
> +	KUNIT_EXPECT_EQ(test, 0, ksz_iba_validate_control(port6_control, 6));

[Severity: Low]
Does SW_IBA_PORT_M drop bit 4 of the IBA port field in
ksz_iba_validate_control()?

drivers/net/dsa/microchip/ksz9477_reg.h defines SW_IBA_PORT_M as 0x2F
(binary 101111) instead of 0x3F for the 6-bit field between SW_IBA_PORT_S
(16) and SW_IBA_QID_S (22).  ksz_iba_validate_control() is the first user
of SW_IBA_PORT_M, so a corrupted register value with bit 20 set (such as
0x16 << SW_IBA_PORT_S) silently aliases to port 6 and passes validation;
ksz_iba_control_validation_test() only tests port 6 and does not catch
the missing bit.

[ ... ]

> +static void ksz_iba_tail_tag_transition_test(struct kunit *test)
> +{
> +	const unsigned int write =3D KSZ_IBA_CMD_WRITE;
> +	const unsigned int read =3D KSZ_IBA_CMD_READ;
> +	const u32 cpu_port_ctrl =3D 0x7000;
> +	const u32 tail_enable =3D PORT_TAIL_TAG_ENABLE;
> +	bool enabled =3D false;
> +	bool transition;

[Severity: High]
Can ksz_iba_request() overflow skb tailroom, write out of bounds on
KSZ9893 switches, and leak an uninitialized slab byte?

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

alloc_skb() reserves only KSZ_IBA_TAIL_TAG_LENGTH (2 bytes) beyond the
60-byte base frame, but the first request puts 3 bytes and PTP requests
put 5 to 7 bytes, which triggers skb_over_panic() when slab slack is
insufficient.

On KSZ9893-family switches, ksz_iba_register_switch() sets iba->tag_len =3D
1, so put_unaligned_be16(..., skb_put(skb, 1)) writes 2 bytes into a
1-byte slice (a 1-byte out-of-bounds write past skb->tail) and writes 0x04
instead of KSZ9893_TAIL_TAG_LOOKUP (BIT(6), 0x40).

When iba->first is true and tag_len =3D=3D 2, raising tag_len to 3 and
calling put_unaligned_be16() leaves the third byte uninitialized, leaking
1 kernel slab byte onto the Ethernet wire.

[ ... ]

> +static void ksz_iba_instance_isolation_test(struct kunit *test)
> +{
> +	static const u8 other_host[ETH_ALEN] =3D {
> +		0x02, 0x00, 0x00, 0x00, 0x00, 0x02
> +	};
> +	const u32 command =3D ksz_iba_command(KSZ_IBA_CMD_READ, 32, 0x1000);
> +	struct ksz_iba_response_match first =3D {
> +		.destination =3D ksz_iba_test_host,
> +		.source =3D ksz_iba_test_switch,
> +		.sequence =3D 7,
> +		.command =3D command,
> +		.tail_tagging =3D true,
> +	};
> +	struct ksz_iba_response_match second =3D first;
> +	u8 frame[KSZ_IBA_TEST_TAGGED_FRAME_LEN];
> +	bool init_req =3D false;
> +
> +	second.destination =3D other_host;
> +	ksz_iba_test_response(frame, first.sequence, command);
> +	KUNIT_EXPECT_TRUE(test, ksz_iba_response_matches(frame, sizeof(frame),
> +							 &init_req, &first));
> +	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame, sizeof(frame),
> +							  &init_req, &second));
> +}

[Severity: High]
Does the odd alignment of iba->expected_destination trigger deterministic
unaligned accesses on every IBA transfer and response?

In struct ksz_iba, placing u8 sequence before u8
expected_destination[ETH_ALEN] guarantees that iba->expected_destination
is at an odd address on every allocation.  Every IBA transfer passes it
to ether_addr_copy() in ksz_iba_transfer() (along with the unaligned
stack array u8 source[ETH_ALEN]), and every received response passes it
to ether_addr_equal() in ksz_iba_response_matches(); default_destination
in ksz_iba_probe() also lacks __aligned(2).  On strict-alignment
architectures without CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS, this causes
a deterministic kernel alignment fault during probe and register I/O.
Moving expected_destination to an even offset and marking the MAC arrays
__aligned(2) (or using memcpy() and ether_addr_equal_unaligned()) avoids
the fault.

[ ... ]

> +static void ksz_iba_supplier_unbinding_test(struct kunit *test)
> +{
> +	KUNIT_EXPECT_FALSE(test,
> +			   ksz_iba_supplier_unbinding(DL_DEV_NO_DRIVER));
> +	KUNIT_EXPECT_FALSE(test,
> +			   ksz_iba_supplier_unbinding(DL_DEV_PROBING));
> +	KUNIT_EXPECT_FALSE(test,
> +			   ksz_iba_supplier_unbinding(DL_DEV_DRIVER_BOUND));
> +	KUNIT_EXPECT_TRUE(test,
> +			  ksz_iba_supplier_unbinding(DL_DEV_UNBINDING));
> +}

[Severity: High]
Can leaving iba->check_queue uncanceled in ksz_iba_remove() cause a
use-after-free?

ksz_iba_start_transfers() schedules iba->check_queue, whose work function
check_queue_work() sleeps up to 400 ms in poll_timeout_us() polling
iba->conduit before clearing dev->iba_off and calling
ds->ops->resume(ds).  Neither ksz_iba_stop_transfers() nor
ksz_iba_remove() cancels iba->check_queue:

CPU0 (ksz_iba_remove)             kworker (check_queue_work)
                                  poll_timeout_us(..., 400000, ...)
ksz_switch_remove(iba->swdev)
put_device(&iba->conduit->dev)
devres frees iba and swdev
                                  dev->iba_off =3D false  <-- use-after-free
                                  ds->ops->resume(ds)

On NETDEV_GOING_DOWN, ksz_iba_stop_transfers() also returns without
canceling check_queue, allowing check_queue_work() to clear dev->iba_off
and call ds->ops->resume(ds) while the conduit is down.  Canceling
iba->check_queue with cancel_work_sync() in ksz_iba_stop_transfers() and
ksz_iba_remove() prevents the use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D11
