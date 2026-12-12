Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043714;
	b=ws1Ap+U3jvYcBz3lbd3OYBFxdcTU9VVeOhcbpic43PMR2Rh0m1H7zbP/i4odNbUU1MMa
	 TY+UMEVhH6QlUOISEfTOjaYSad8c59Zwk25yhQbRqB6T/sHDpgUMhvsTtT/oixmh9t4A5
	 o0E25Q1EFHCzuczSJXxL9jlYVekrafUqiPHXZKeZKWnRzarqvYDJ6RaKiQSllYBrb6fxD
	 p+YrwDqKaOZcXVGyAIHRhGIkwypo9nbuqY3Gm2ylu6tHo1CH/2fgi8K9O6ngYZGD0HkLA
	 IsCdQa1w151UXYvGSTzY1Nd5iDCYM03m56oCJ+N8vaoUH4XACwkK0Ha7VKkwfYpTrlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FODUTj0soEky+0rTCjS/hfQ4N6J8KBT84fYmJUHZirw=;
	b=uBzRxZDB3PieRe0KAWwEUjHshA6fyLHp0ha7VbD3WeQCixXHgitIlvvuEUtfSPPfA6aO
	 /289eLLxh8UvFt1Zt2559hd8xfv6dyy3TbSMiZlpRaupNAzeFXEO4Wk/9rb+lvD2ak5pz
	 fGlSv/PNkN+tX+9rdZEWCYzkNKKkDdfLDF5kuYFYndYgyhkOvIrC597SGouuKWXw9YxVF
	 AZxUQablRnGD9fN9WjUw5UftzC/rpaWgpXml9znhZmSYsTCk5j/+2Hg205xvgwlzZ99yx
	 oFKXp0+aOtiO/KjckhsFMGhZrDS7rCGGtK3KrJtdZXe3mU/KDskBaMCPm4ovsIPneKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGSIXbv9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FEE606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGSIXbv9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE1381F01565;
	Sat, 12 Dec 2026 02:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043714;
	bh=FODUTj0soEky+0rTCjS/hfQ4N6J8KBT84fYmJUHZirw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BGSIXbv9GuHNk7qN0huCdtCRaYB3zH9K4rFbaDb7Cddaz2frQxnsQZgokvzk1vfnX
	 dxKOd4hjH87zvapLz7pAQSDRjPu9SK9HK0eeTlorI9NKkU/TV9V7QgZtFuvuGGjrWg
	 tdMtXQPN1wUMuKkceNJCcviXFXXl6NzHL2uDOimf2fAtdEK9f8aTlLeYIA5bFv+j28
	 dbNjHT9yxTo++JgcJLrCbbUy/d1+I2LWhS3wWf1XGx09VDdwydnZDIyr4hklppg+Fk
	 kj9DvObPxrIDW8BTL6RWI+OuT8EID8NR1X0mC6aVXnz5FeDwu9Z6IEGMGaHDXSjjhw
	 Wj/qYzEmHmg5g==
Message-ID: <sashiko-outbox-264906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 06/11] net: dsa: microchip: update IBA driver
 to handle enabling PTP
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-7-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-7-Tristram.Ha@microchip.com>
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
Date: Sat, 12 Dec 2026 02:48:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: dsa: microchip: under-allocated skb in ksz_iba_request()
  for PTP tag
- [High] net: dsa: microchip: IBA probe fails on reload or warm reboot
  with PTP enabled
--

commit ec11bb809e910cc35892b5cc822c58aa13802383
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: update IBA driver to handle enabling PTP

This commit tracks PTP enable/disable transitions in the KSZ IBA driver
and inserts 4 bytes of padding before the tail tag on outgoing IBA frames
when both tail tagging and PTP are enabled.

> diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microc=
hip/ksz_iba.c
> index 11f325a52c689..9ee1e5226c8a3 100644
> --- a/drivers/net/dsa/microchip/ksz_iba.c
> +++ b/drivers/net/dsa/microchip/ksz_iba.c

[ ... ]

> @@ -291,9 +292,12 @@ static struct sk_buff *ksz_iba_request(struct ksz_ib=
a *iba, u32 command,
>  	put_unaligned_be16(KSZ_IBA_CODE_NORMAL, frame + KSZ_IBA_CODE_OFFSET);
>  	put_unaligned_be32(command, frame + KSZ_IBA_COMMAND_OFFSET);
>  	put_unaligned_be32(value, frame + KSZ_IBA_VALUE_OFFSET);
> -	if (iba->tail_tagging)
> +	if (iba->tail_tagging) {
> +		if (iba->ptp_running)
> +			put_unaligned_be32(0, skb_put(skb, 4));
>  		put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
>  				   skb_put(skb, KSZ_IBA_TAIL_TAG_LENGTH));
> +	}

[Severity: High]
Can this skb_put() overrun the skb tailroom and trigger skb_over_panic()?

Earlier in ksz_iba_request(), alloc_skb() only requests
LL_RESERVED_SPACE(iba->conduit) + KSZ_IBA_FRAME_LENGTH +
KSZ_IBA_TAIL_TAG_LENGTH bytes, without accounting for the 4-byte PTP
padding.

When both iba->tail_tagging and iba->ptp_running are true on a conduit
where allocator rounding does not leave 4 spare bytes, the first IBA
transfer panics in skb_put().

[ ... ]

> @@ -352,6 +376,11 @@ static int ksz_iba_transfer(struct ksz_iba *iba, uns=
igned int operation,
>  						    *value, cpu_port_ctrl,
>  						    &tail_tag_enabled);
>  	}
> +
> +	/* Check whether PTP is disabled/enabled when tail tagging is on. */
> +	if (operation =3D=3D KSZ_IBA_CMD_WRITE && iba->tail_tagging)
> +		ptp_transition =3D ksz_iba_ptp_transition(width, reg, *value,
> +							&ptp_enabled);
>  	attempts =3D ksz_iba_transfer_attempts(operation, tail_tag_transition);
>  	mutex_lock(&iba->transfer_lock);
>  	initial_tail_tagging =3D iba->tail_tagging;

[Severity: High]
Will IBA probing fail with -ETIMEDOUT after a warm reboot or driver reload
if PTP hardware timestamping was enabled?

ksz_iba_register_switch() sets swdev->no_reset =3D true, and teardown
(ksz_teardown() -> ksz_ptp_clock_unregister()) does not clear PTP_ENABLE
in REG_PTP_MSG_CONF1.  On reload or warm reboot, the switch still expects
the 4-byte PTP field alongside the tail tag.

Because ksz_iba_probe() starts with iba->ptp_running =3D false and the retry
loop in ksz_iba_transfer() only toggles iba->tail_tagging, bootstrap reads
never probe iba->ptp_running =3D true.  The switch then times out until a
cold power cycle or hardware reset.

Clearing PTP_ENABLE on teardown and probing the PTP-enabled frame format
during bootstrap would avoid stranding the switch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D6
