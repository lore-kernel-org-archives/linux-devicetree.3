Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043716;
	b=y3Xfz7N7gFicCIDOdPMYIU3MRiQ0fVFP0dGtXClhvfsHidFVZvJbsYbpFbLtsEzsCrtP
	 cByL87DbGo83d+9CbAj8qvHauaN5kv+0Ca/JkoaVwL/rOVE+2hIcdu5KCXxkyPBICg2tF
	 nGJ/EVoPl+RcjY80YygViGP9IklBmTZ6msz3js1WtWu4e93xEXOd705NpGHKyfFceuOyZ
	 sSwrvpYIQiWW1YqWUT1Mw24IATXR+0qeNM287BbLqoj3zs4/5oE85NOcfLM+y2cSmtXY7
	 rjagqyLYs0rCDX9YVm3b4IK9aexvs9LTiQm9p+oU3S8N5qTA3NqTRIB6JHUsl0X8dSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AV36g8NVaIA6RfzMqmmdtTusjXeev75Q9CXCfxZkw78=;
	b=TXA/nXbe6IH0//tKbQPJG5qmqv1nroZSFMqn2ONRRUZaOvSXFFkAPiS9o3zQUrE5fRdN
	 7NLLTAs66+gBdUYlTL7KeC9p1zVprO4XAQKIjHR7fH15F7vQ8MAkBZQJvaPGkim05Rwny
	 uiOGxdEMGXjis0caKHVnAOYuCjHXhuaRzkrJ7sQDJXWn4WSPz5EaDfWltCzc2gJTtZh1A
	 hI5MTZ9PjhZe5OQYZKmNZHwB0sTGVkaARC0HXFckQHxIt44i9r2UJCmWk4AlNwtJMX5Q6
	 sfD1u7edmYb5WAQBGVyoicldwzT7xoAH8P/soJ86oKPjoVucebvKTPmW3VJF2rhvV6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJlpNAOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A448606A330
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJlpNAOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FB091F01564;
	Sat, 12 Dec 2026 02:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043716;
	bh=AV36g8NVaIA6RfzMqmmdtTusjXeev75Q9CXCfxZkw78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJlpNAOMagKccWXI+q16pR+qixmbwvTQJo/Gysw6zFtMqAooD7baCih9HOXtgsCzz
	 v/VWTmDc3JyeMin42q4k2vr/57nc7eVYbLA3Af3TjQQw89GUXTV3hEm432w7lESlVW
	 0rFtoQEo0HR4yOi/Sl47o1ayN/fy60UrmAz7H9foDEYV7XjwDFUnLt+dpbb364vRnv
	 d94aUF0IgoCBRwhP9O1s61quIKuGFpt9TsKtKu6q6RTuOgeVJcIcl9+rodpoWj1VL0
	 +oZPtxQ/oLnsmaOIoFPxymDSDYZrhlU1Q/vhD/HFICjvuJH3J5+7C4XS+efPJ+D+Wx
	 RJmGoDnYSz8zw==
Message-ID: <sashiko-outbox-264908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 08/11] net: dsa: microchip: update IBA driver
 to handle the very first request
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-9-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-9-Tristram.Ha@microchip.com>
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
Date: Sat, 12 Dec 2026 02:48:34 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: dsa: microchip: OOB write and wrong tag in
  ksz_iba_request() for KSZ9893
- [High] net: dsa: microchip: unlocked post-complete() race in
  ksz_iba_receive()
- [High] net: dsa: microchip: retry attempt 1 rejects all replies in
  ksz_iba_transfer()
- [Medium] net: dsa: microchip: uninitialized tail-tag byte in
  ksz_iba_request()
- [Medium] net: dsa: microchip: skb tailroom under-allocation in
  ksz_iba_request()
- [Medium] net: dsa: microchip: unmatched frames corrupt iba->first and
  tail_tagging
--

commit 711a4c73f58b03ad9cac276c745d0c7c8aa92679
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: update IBA driver to handle the very first request

This commit adds an iba->first flag so the initial IBA request sends a
padded tail tag that the switch accepts regardless of whether tail tagging
is enabled, then infers the tail-tagging mode from the response length.

> diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microc=
hip/ksz_iba.c
> index d4b580a611c62..3bc028fe62fe8 100644
> --- a/drivers/net/dsa/microchip/ksz_iba.c
> +++ b/drivers/net/dsa/microchip/ksz_iba.c

[ ... ]

> @@ -293,11 +294,21 @@ static struct sk_buff *ksz_iba_request(struct ksz_i=
ba *iba, u32 command,
>  	put_unaligned_be16(KSZ_IBA_CODE_NORMAL, frame + KSZ_IBA_CODE_OFFSET);
>  	put_unaligned_be32(command, frame + KSZ_IBA_COMMAND_OFFSET);
>  	put_unaligned_be32(value, frame + KSZ_IBA_VALUE_OFFSET);
> -	if (iba->tail_tagging) {
> +	if (iba->tail_tagging || iba->first) {
> +		u8 tag_len =3D iba->tag_len;
> +
> +		/* A quirk of hardware accepts request with larger length
> +		 * whether the switch is using tail tagging or not.  This
> +		 * length is different for KSZ9897 where the tag length is 2.
> +		 */
> +		if (iba->first) {
> +			if (tag_len =3D=3D 2)
> +				tag_len =3D 3;
> +		}
>  		if (iba->ptp_running)
>  			put_unaligned_be32(0, skb_put(skb, 4));
>  		put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
> -				   skb_put(skb, iba->tag_len));
> +				   skb_put(skb, tag_len));
>  	}
> =20
>  	skb->dev =3D iba->conduit;

[Severity: Medium]
Does skb_put(skb, tag_len) leave the last byte of the first KSZ9897 request
uninitialized?

skb_put_zero(skb, KSZ_IBA_FRAME_LENGTH) only zeroes the first 60 bytes.
When iba->first is true and iba->tag_len is 2, tag_len is bumped to 3, so
skb_put(skb, 3) appends three uninitialized bytes while put_unaligned_be16()
only writes the first two.

That leaks one byte of uninitialized slab memory onto the wire.  On a
KSZ9897-family switch with tail tagging already enabled, hardware also reads
the 2-byte ingress tail tag from the last two bytes before FCS, so the
lookup bit is shifted out of position and the port-mask byte contains
uninitialized data.

[Severity: High]
Can put_unaligned_be16() write past skb->tail on KSZ9893-family switches?

ksz_iba_register_switch() sets iba->tag_len =3D 1 for KSZ9563 and KSZ8563.
With iba->first now entering this branch unconditionally on probe,
skb_put(skb, 1) reserves one byte while put_unaligned_be16() writes two,
causing a 1-byte out-of-bounds write past skb->tail.

In addition, KSZ_IBA_TAIL_TAG_LOOKUP is BIT(10) (0x0400), so the single byte
inside skb->len receives 0x04 instead of KSZ9893_TAIL_TAG_LOOKUP (BIT(6)),
which breaks KSZ9893 tail-tagged requests.

[Severity: Medium]
Is the skb allocated with enough tailroom for the larger initial tag and
optional PTP field?

ksz_iba_request() calls alloc_skb() with LL_RESERVED_SPACE(iba->conduit) +
KSZ_IBA_FRAME_LENGTH + KSZ_IBA_TAIL_TAG_LENGTH, budgeting only 2 bytes past
the 60-byte frame and omitting iba->conduit->needed_tailroom.  With
iba->first && tag_len =3D=3D 2 this path appends 3 bytes, and with
iba->ptp_running it appends up to 7 bytes, which can hit skb_over_panic()
when slab rounding does not provide spare tailroom.

[ ... ]

> @@ -520,6 +531,20 @@ bool ksz_iba_response_matches(const u8 *frame, size_=
t frame_len,
>  	expected_len =3D ETH_ZLEN +
>  		(match->tail_tagging ? KSZ_IBA_RESPONSE_TAG_LENGTH : 0);
> =20
> +	/* The very first request uses a larger length.  The length of the
> +	 * response can indicate tail tagging is enabled or not.  For KSZ9897
> +	 * with tag length 2 the size is 64 bytes.
> +	 */
> +	if (*init) {
> +		if (frame_len =3D=3D 64)
> +			frame_len -=3D 4;
> +
> +		/* Tail tagging is not enabled. */
> +		if (frame_len !=3D 61)
> +			*init =3D false;
> +		else
> +			frame_len -=3D 1;
> +	}
>  	if (frame_len !=3D expected_len)
>  		return false;

[Severity: High]
Will retry attempt 1 of the first transfer reject every valid response?

If attempt 0 times out, iba->first stays true and ksz_iba_transfer() flips
iba->tail_tagging and iba->expected_tail_tagging to true on attempt 1,
making expected_len 61.  Inside if (*init), 64-byte, 61-byte, and 60-byte
frames are all normalized to 60, so frame_len !=3D expected_len is always
true.

When tail tagging is enabled on the switch, the valid 61-byte reply on
attempt 1 is rejected while *init stays true, ksz_iba_receive() then clears
iba->first anyway, and attempt 2 falls back to an untagged 60-byte request
that the switch drops, failing probe with -ETIMEDOUT.

[ ... ]

> @@ -568,7 +593,7 @@ static bool ksz_iba_receive(struct ksz_iba *iba, stru=
ct sk_buff *skb)
>  	match.command =3D iba->expected_command;
>  	match.tail_tagging =3D iba->expected_tail_tagging;
>  	if (iba->waiting &&
> -	    ksz_iba_response_matches(frame, frame_len, &match)) {
> +	    ksz_iba_response_matches(frame, frame_len, &iba->first, &match)) {
>  		iba->response_value =3D
>  			get_unaligned_be32(frame + KSZ_IBA_VALUE_OFFSET);
>  		iba->waiting =3D false;
> @@ -579,6 +604,12 @@ static bool ksz_iba_receive(struct ksz_iba *iba, str=
uct sk_buff *skb)
>  	if (complete_response)
>  		complete(&iba->response_done);
> =20
> +	/* When this variable is not cleared tail tagging is on. */
> +	if (iba->first) {
> +		iba->tail_tagging =3D true;
> +		iba->first =3D false;
> +	}
> +
>  	return complete_response;
>  }

[Severity: High]
Is there a data race and wakeup ordering bug on iba->tail_tagging and
iba->first after complete(&iba->response_done)?

ksz_iba_receive() drops iba->response_lock and wakes ksz_iba_transfer()
before updating iba->tail_tagging and iba->first without holding either
response_lock or transfer_lock.  Because ksz_switch_detect() issues a second
IBA read immediately after the first completes, the next transfer can race
with the softirq update:

CPU0                                CPU1 (<softirq>)
ksz_iba_transfer() [1st read]
  wait_for_completion_timeout()
                                    ksz_iba_receive()
                                      spin_unlock_irqrestore(...)
                                      complete(&iba->response_done)
ksz_iba_transfer() [2nd read]
  initial_tail_tagging =3D
      iba->tail_tagging  /* false */
                                      if (iba->first) {
                                        iba->tail_tagging =3D true;
                                        iba->first =3D false;
                                      }
  iba->tail_tagging =3D
      initial_tail_tagging ^ 0  <-- overwrites back to false

The second transfer then sends an untagged frame to a tail-tagged switch,
stalling for KSZ_IBA_TIMEOUT (800 ms) or failing a write with -ETIMEDOUT.
Updating iba->tail_tagging and iba->first under response_lock before
complete() would close this race.

[Severity: Medium]
Can an unmatched EtherType 0x40fe frame corrupt iba->first and
iba->tail_tagging?

This block runs unconditionally even when complete_response is false.  If a=
ny
0x40fe frame arrives after dev_add_pack() while !iba->waiting, or if a
non-matching 61-byte frame fails header checks in ksz_iba_response_matches(=
),
iba->first stays true and this code spuriously sets iba->tail_tagging =3D t=
rue
and clears iba->first.

Conversely, ksz_iba_response_matches() clears *init whenever frame_len !=3D=
 61
before checking MAC addresses, sequence, or command, so any stray 0x40fe
frame of another length while iba->waiting is true prematurely clears
iba->first and causes the real 61- or 64-byte initial reply to be rejected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D8
