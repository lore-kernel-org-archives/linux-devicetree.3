Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769515;
	b=bjYa0HhDGsfKRZkXMb9ridy5gDJ2sse9ttvpAn6EOuqQSb9T1rxiZBgSb8pZZdICqLsf
	 rAdTwutduM5GUATT5nb6HEpSRqzilrgZPGmfwWSS9DCOn1+I0hUWwoIYuTGHMVnA5r5pi
	 fyd3IC/sGxs1pKZSFwS6TXQR4TWpTu1FgxAUBhmpcx2O7N2aoVbahTA4dvZ9Wf8SNhCTz
	 9lHGCkdElc2AATDpzpz0nu86IxiFMXhkL5ZL82dn909oRpgzQr0sKy7FQ8QWdjoUnf5MX
	 ZLJv/16ue+pz/HcCeOc3aVyOoen6R5PEPJhER/heD9RWJMvHq6rZMe1rMAkmQaLdLLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aTfMEPGYMJDY0APXK8RjIaEKoFZIQwbCf1c7M0zoQNk=;
	b=eOxYKfe+uzh9N+cdy/Lq5MjjOw1wtPDwKO4y/DN+48vYGG3mla84yVw5JKbSHZmJWZRD
	 LvkjnJmEp/DfHOi48yO9YbbnFDWbnJBRginkrnyepwfNQI8BzKZKIZg2RhTHv1wurE8l1
	 B0l/pB6W/yzVr8x19XJcFagT1J1zscn9mSWfi7SpatboUtLj8FIhTfsIQO97bxcwuiHBS
	 UhxOYYr4Gf5EpnpLPhxvggN2Q6DeT0uo0o+RRSpaYGqkUiw32I/067ALQhFZVz6SxF8ff
	 27uNUPfLRPE31QxR9WgK3qYdKPHJjDWcGbLEsctiMceRxnwu0CXVG1rHuxiwC4M+Tng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IZgG57/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C262A606A685
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 02:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZgG57/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73FDD1F000CA;
	Fri,  1 Jan 2027 02:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798769515;
	bh=aTfMEPGYMJDY0APXK8RjIaEKoFZIQwbCf1c7M0zoQNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IZgG57/HhI5V2LQrrN3QHXS79qn83dwJp7BX8SdcdVEH2U7yJtHfkth7xRxJh5jt6
	 3tfrZN75ai7+kYeQSDkZ1uLeo6od/CAQXhWOBTIs2/bIXnARF7jgPm8FddDgxjZspE
	 aUHewyfoivI31gkrLDzfUidQ4NrYUQW4BFNer1UzFHpEoWTHO1bAI8qzlNoF4ak8Yn
	 xRn8vKmR2E1J8KTIZ0I/WTOF5kqT0iHiVNgS4VfYGJVBLRNTLMFyhuhUKruGjgML2R
	 8kLpDTZWsbalsi7LpcmPYIaDecz0TEBcz0xChcCR7CAVml3Ec55zs5oOan9GP4E51x
	 61Ayxvjic/vWw==
Message-ID: <sashiko-outbox-294457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC v22 net-next 4/5] net: dsa: tag_yt922x: add support for
 Motorcomm YT922x tags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231021128.399744-5-kyle.switch@motor-comm.com>
References: <20261231021128.399744-1-kyle.switch@motor-comm.com>
 <20261231021128.399744-5-kyle.switch@motor-comm.com>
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
Date: Fri, 01 Jan 2027 02:11:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dsa: tag_yt922x: yt922x_tag_xmit() wraps skb->priority >=3D 8
  modulo 8
--

commit a7d0b53fbc47877c5da716284b6c85cf955d2e5e
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: tag_yt922x: add support for Motorcomm YT922x tags

This commit adds a DSA tag driver for Motorcomm YT922x switches, registers
its tag protocol and build entries, and adds Kyle Switch as a co-maintainer
for the Motorcomm DSA driver.

> diff --git a/net/dsa/tag_yt922x.c b/net/dsa/tag_yt922x.c
> new file mode 100644
> index 0000000000000..f4dd736cb7f54
> --- /dev/null
> +++ b/net/dsa/tag_yt922x.c
> @@ -0,0 +1,128 @@

[ ... ]

> +#define YT922X_TAG_PRIO_M	GENMASK(12, 10)
> +#define YT922X_TAG_PRIO_EN	BIT(13)
> +#define  YT922X_TAG_PRIO(x)	(FIELD_PREP(YT922X_TAG_PRIO_M, (x)) | YT922X=
_TAG_PRIO_EN)
> +#define YT922X_TAG_RX_PORT_M	GENMASK(5, 2)
> +
> +static struct sk_buff *
> +yt922x_tag_xmit(struct sk_buff *skb, struct net_device *netdev)
> +{
> +	unsigned long ports;
> +	__be16 *tag;
> +	u16 ctrl;
> +
> +	skb_push(skb, YT922X_TAG_LEN);
> +	dsa_alloc_etype_header(skb, YT922X_TAG_LEN);
> +	tag =3D dsa_etype_header_pos_tx(skb);
> +
> +	tag[0] =3D htons(ETH_P_YT921X);
> +	ports =3D dsa_xmit_port_mask(skb, netdev);
> +	/*To fill in the case where the port index is not 0 */
> +	ctrl =3D YT922X_TAG_PRIO(skb->priority) | YT922X_TAG_FORCE_DST |
> +	       YT922X_TAG_PORTS(ports >> 1);
> +	tag[1] =3D htons(ctrl);

[Severity: Low]
Can passing skb->priority directly to YT922X_TAG_PRIO() wrap values of 8 or
higher modulo 8?

FIELD_PREP() masks the value to the 3-bit YT922X_TAG_PRIO_M field rather
than clamping it, while YT922X_TAG_PRIO_EN is always set.  When skb->priori=
ty
is 8 or higher (for example from SO_PRIORITY or a TC classid), high-priority
frames are silently demoted to a lower hardware priority queue instead of
using the maximum priority.

Should this map skb->priority with netdev_get_prio_tc_map() when traffic
classes are configured and clamp the result to 7, similar to lan9645x_xmit()
in net/dsa/tag_lan9645x.c?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231021128.3997=
44-1-kyle.switch@motor-comm.com?part=3D4
