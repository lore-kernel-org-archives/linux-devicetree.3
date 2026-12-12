Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043714;
	b=ftntLsMtK4/BOci83wCh/Zp80LuAY9sewVNOU+9EUD6P1k7cb2kmr38MxNoMDUE1uCMe
	 aPtreex7N1LXLZg7FT6zM1U0xSU8bnEihp9up5bXxAvKsXx6ZgIPlBjBxiNGHlfkGVhcq
	 oucF+tRiy/wUVP3J43H4r5psNWWzEObVL4pVOEnAjlQhWNzPgd4+2QUnlXLX226ouCPVg
	 Tf38LjoIJu84jQnByzRxU0a3NNWnomkoh6LoQFxXSsIuBfKZ5s8/0Q2r0kbIwslB/39pn
	 R8I7vnaRbueS5YvfSGoORhZlimwLVuEdnN1hULZ/HPWuUWgv0FAe3OotdRpcjN7SsRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KlKyWgCuVsTlrwldSq6NAlVt98hX9EafRiPKUuFcXA0=;
	b=uHJvq9WSSGRd0NLLewccXYKCS+N1pvqE5FoAYzsogps7rbW9mtlSYvTc7IFfJdXjz4pI
	 Oo7zQ5dmdfNtkwe4fUldTP1OsLLUSPHPhP4o0rcrhY96U+PWr8KOhOrCbAHY7Lj0Y3KXC
	 FwKsM8e4VD3KA3g0Cx2Czp2sUC8dbj55A2mirnGUKSy6OKhQ2eu2zYPUyqVnDs2WhM9+K
	 Jnlw334h39TynCVMHqv4UOj10j3bSUibnP8cBOvIsVMJtshEjCQTLWSZev45XIjKiLW9M
	 Rgyy17n3Zd23lAy80HfuqvhG5NvGVXTO+Qvyjt02Wru1/Qp9aVdv9JG3A9Fuj8nb9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCFG2nSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83A5606A32F
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCFG2nSA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D371F01564;
	Sat, 12 Dec 2026 02:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043714;
	bh=KlKyWgCuVsTlrwldSq6NAlVt98hX9EafRiPKUuFcXA0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GCFG2nSA1jxskJWf7fprjfH7EMKrglyuRLGr4xK2sjcM8V7Dffb3NU1VVkCNESDdf
	 aZpPJTSqdjW7tUGdf7p+yIt7X/gJ4fE9AdFVeNCIOXdIAdjntNv9qYfUgLKkt1oJMD
	 lIjhfntRnr0vPhXnA0RVeS5BiyExDqvnvti+mY3sfGcfn34Lzp4cjbaz7iSLq2ydid
	 cvHynxFiLNy2NawfjcglGwvgwwAhy+X+CRczH5HS9Y+XQK0zy+9rc67I2Fldrnyklc
	 /gnoRXiT1LAiLBNQpRogiBcxbJ7vsGop0fseNL1QTX6Pi5Aohh+RS01Ee6qekrJQg8
	 KAGfqilFNx/Qw==
Message-ID: <sashiko-outbox-264907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 07/11] net: dsa: microchip: update IBA driver
 to support KSZ9893 switch
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-8-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-8-Tristram.Ha@microchip.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: dsa: microchip: 2-byte OOB write and wrong tail tag in
  ksz_iba_request()
- [Medium] net: dsa: microchip: under-allocated skb for PTP tag in
  ksz_iba_request()
- [Medium] net: dsa: microchip: lost wakeup between ksz_iba_transfer()
  and stop_transfers
- [Medium] net: dsa: microchip: IBA replies leak to user port 0 during
  tap/tagger overlap
- [Medium] net: dsa: microchip: missing microchip,ksz9893-iba match in
  ksz_iba_dt_ids
--

commit ba95e0b2733e1fddcdd4ac9ff65120a3089f340a
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: update IBA driver to support KSZ9893 switch

This commit adds a ksz_is_9893_family() helper and stores a per-switch
tail tag length in struct ksz_iba so KSZ9893-family switches use a 1-byte
tail tag instead of 2 bytes when building IBA requests.

> diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microc=
hip/ksz_iba.c
> index 9ee1e5226c8a3..d4b580a611c62 100644
> --- a/drivers/net/dsa/microchip/ksz_iba.c
> +++ b/drivers/net/dsa/microchip/ksz_iba.c

[ ... ]

> @@ -296,7 +297,7 @@ static struct sk_buff *ksz_iba_request(struct ksz_iba=
 *iba, u32 command,
>  		if (iba->ptp_running)
>  			put_unaligned_be32(0, skb_put(skb, 4));
>  		put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
> -				   skb_put(skb, KSZ_IBA_TAIL_TAG_LENGTH));
> +				   skb_put(skb, iba->tag_len));
>  	}
> =20
>  	skb->dev =3D iba->conduit;

[Severity: High]
Can put_unaligned_be16() write 1 byte past skb->tail when iba->tag_len is
1?

On KSZ9893-family switches, ksz_iba_register_switch() sets iba->tag_len to
1, so skb_put(skb, iba->tag_len) reserves only 1 byte while
put_unaligned_be16() unconditionally writes 2 bytes, corrupting struct
skb_shared_info if no extra tailroom remains.

In addition, KSZ_IBA_TAIL_TAG_LOOKUP is BIT(10) (0x0400), so writing it in
big-endian puts 0x04 (BIT(2), a port mask bit with lookup cleared) in the
single transmitted byte, whereas net/dsa/tag_ksz.c defines the 1-byte
KSZ9893 lookup bit as KSZ9893_TAIL_TAG_LOOKUP (BIT(6), 0x40), breaking
KSZ9893-family IBA register accesses.  When iba->tag_len is 1, this needs
to write a single byte using the 1-byte KSZ9893 tail-tag format instead of
put_unaligned_be16().

[Severity: Medium]
Does ksz_iba_request() under-allocate the skb when both tail tagging and
PTP are enabled?

The alloc_skb() call in ksz_iba_request() only budgets
KSZ_IBA_FRAME_LENGTH + KSZ_IBA_TAIL_TAG_LENGTH (62 bytes) past
LL_RESERVED_SPACE(iba->conduit), omitting the 4-byte PTP timestamp tag
added in commit "net: dsa: microchip: update IBA driver to handle enabling
PTP" as well as iba->conduit->needed_tailroom.  When iba->tail_tagging and
iba->ptp_running are both true, skb_put() consumes 65 or 66 bytes past
LL_RESERVED_SPACE(iba->conduit), which triggers skb_over_panic() if the
conduit's reserved space lands near the skb head cache or kmalloc bucket
boundary.

[Severity: Medium]
Can ksz_iba_transfer() miss the shutdown wakeup from
ksz_iba_stop_transfers() and stall for the full 800 ms timeout?

CPU0                              CPU1
ksz_iba_transfer()
  mutex_lock(&iba->transfer_lock)
  READ_ONCE(iba->stopping) -> false
  ksz_iba_request()  /* sleeps */
                                  ksz_iba_stop_transfers()
                                    WRITE_ONCE(iba->stopping, true)
                                    complete_all(&iba->response_done)
                                    mutex_lock(&iba->transfer_lock)
  reinit_completion(&iba->response_done)  <-- clears shutdown wakeup
  dev_queue_xmit(skb)
  wait_for_completion_timeout(...)        <-- stalls 800 ms

Because ksz_iba_receive() drops all replies once iba->stopping is set, no
reply can complete response_done, so CPU0 holds iba->transfer_lock for the
entire KSZ_IBA_TIMEOUT and stalls ksz_iba_stop_transfers() during device
unbind.  Re-checking iba->stopping under iba->response_lock after
reinit_completion() (and synchronizing complete_all() with it) would close
the window.

[ ... ]

> @@ -710,6 +711,11 @@ static int ksz_iba_register_switch(struct ksz_iba *i=
ba)
>  	swdev->prepare_setup =3D ksz_iba_prepare_switch;
>  	swdev->management_rcv =3D ksz_iba_management_receive;
> =20
> +	/* Assume KSZ9897 family is used. */
> +	iba->tag_len =3D KSZ_IBA_TAIL_TAG_LENGTH;
> +	if (ksz_is_9893_family(swdev))
> +		iba->tag_len =3D 1;
> +
>  	for (i =3D 0; i < __KSZ_NUM_REGMAPS; i++) {
>  		config =3D ksz_iba_regmap_config[i];
>  		iba->map[i].iba =3D iba;

[Severity: Medium]
Can a KSZ9893 switch actually probe with this driver?

ksz_iba_register_switch() checks ksz_is_9893_family(swdev), which includes
KSZ9893_CHIP_ID, but neither ksz_iba_dt_ids[] nor
Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml lists
microchip,ksz9893-iba.  Because ksz_switch_detect() sets dev->chip_id to
KSZ9893_CHIP_ID and ksz_check_device_id() rejects any mismatch against
of_device_get_match_data(), a KSZ9893 cannot bind under the KSZ9563 or
KSZ8563 compatibles either and fails with -ENODEV.

[Severity: Medium]
Do IBA replies leak to user port 0 while both the conduit ptype_all tap
and the DSA tagger are registered?

ksz_iba_register_switch() keeps iba->packet_type registered until after
ksz_switch_register() returns (and ksz_iba_remove() re-adds it before
ksz_switch_remove()), overlapping with ksz_iba_management_receive() once
DSA attaches the tagger and schedules mib_read.

In __netif_receive_skb_core(), skb->dev->ptype_all taps run before
ETH_P_XDSA delivery, so ksz_iba_packet_receive() matches the reply first
and clears iba->waiting.  When the original skb then reaches
ksz9477_rcv() -> ksz_iba_management_receive(), ksz_iba_receive() returns
false without consuming it, and ksz9477_rcv() decodes the zero tail byte
as port 0 and delivers the internal management frame to user port 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D7
