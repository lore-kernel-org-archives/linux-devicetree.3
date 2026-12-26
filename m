Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253267;
	b=vCzgZlV4qWJO9XMrascefCZCAfW8vGi5haCEVxGfkITy27Le+Ijw/2wgJ9GZfSQZmFMr
	 /wc3HKJdR6P5jk5KhWhtOdsE7olbyocMA3l+v0Bur3/R6JbjKFGW55pNLMdWhd+ag9YfD
	 nKe18ZDfTpk8yYFnx19irFokjg8t2IPWOW+VwWjcyVxnC2DsQyh0u/5JcOgqx4nlL2A5w
	 xu9RANFqel8dy2JC+IDeKhPSehY+uo/r8OwVtp1jCSqhJ6IXSWrZ8NnoDiNCdq9BO8qay
	 Q1ELaLW0wGQa6vTE1pELWw8zWjplGvrZEEv2+noP3ivp/ODYzUtge3QLKVu3lNZVjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sk7xeUVNSF8i4hEJQpEqEGU9Q8wpNyUm6yPGFQIT2eQ=;
	b=b3LHdNJgELuTLVLgQD85CR8uTzDsR3ieEDcj7V7kW88Ekid/AA30swZySUggbMJszNoC
	 SP1yib0rc6HsX/4Zdgtl0wAB21Lidhuahhw/7zZtaoV8ATcDFje/sXMTOYXmbbIdcxfP2
	 jje4Zo4ghsm5oX3uqhFBf5DeigcBsukDZbgC4gsU3b3KmvxEDrxrF21q9tIfBJDXaUiV3
	 v7AJqrFzI5KWQc5jhjYzdi4YntvAUTZQGNTSN9KUZcoml2W8mDZ6wtcGdrMid5oiom0hw
	 MbGkArOgjxrZiAodt1PaemVZe7lVogo51tf1nhQzmqBHkbh46vGB+gptX6vEKuuLuOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4OuFlWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE16E606A321
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4OuFlWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0D01F000E4;
	Sat, 26 Dec 2026 02:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798253267;
	bh=sk7xeUVNSF8i4hEJQpEqEGU9Q8wpNyUm6yPGFQIT2eQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O4OuFlWiD0lLAV5v0j5xC9OF6S+x1ueANEdzTBhe6ZjottwCuocTVuweeszZR0UEv
	 R14EiFYp8Y6NTD1cg2sudOq85P9jRc/pnuOv9Aiw8L9WyYMTe8KTOmJsa8kOae+Ma5
	 odIr5YTUF98Zj+vGW90H8gTgobovBDwJHlIhohxivGIePU3WeV0aBaSDXpjk8CBZfy
	 05UChbLtZEr1iR7Rgg5iSc4Ga5w+5tUFzYUUQbf3YyoG2qUJCKjmYH/lkpYen3T8yA
	 p+9wJM9EPOAOGjXjSdBjkwLu4hvcJNwx6ULMmfYhbz2IhOgj5k/KQdJrwOMEBgpm4Q
	 Lcp7LQXHj795A==
Message-ID: <sashiko-outbox-288612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net-next v21 4/5] net: dsa: tag_yt922x: add support for
 Motorcomm YT922x tags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225024717.3956627-5-kyle.switch@motor-comm.com>
References: <20261225024717.3956627-1-kyle.switch@motor-comm.com>
 <20261225024717.3956627-5-kyle.switch@motor-comm.com>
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
Date: Sat, 26 Dec 2026 02:47:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dsa: tag_yt922x: yt922x_tag_xmit() wraps skb->priority >=3D 8
  modulo 8
--

commit d892a62f4a8a4392100cfc9b0864ebedf9d0f133
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: tag_yt922x: add support for Motorcomm YT922x tags

This commit adds a DSA tag driver for Motorcomm YT922x switches, which
use the same EtherType and 8-byte tag length as YT921x with a different
tag layout.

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

[ ... ]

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
Can YT922X_TAG_PRIO(skb->priority) wrap priorities >=3D 8 modulo 8?

FIELD_PREP() masks runtime values to the 3-bit YT922X_TAG_PRIO_M field
while YT922X_TAG_PRIO_EN is always set.  When skb->priority is >=3D 8 (for
example from SO_PRIORITY or a TC classid like 0x00010000), it wraps to
internal priority 0 and demotes that traffic to the lowest hardware queue.

Mapping via netdev_get_prio_tc_map() when traffic classes are configured
and clamping to 7 with min_t(), as lan9645x_xmit() does in
net/dsa/tag_lan9645x.c, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225024717.3956=
627-1-kyle.switch@motor-comm.com?part=3D4
