Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197961;
	b=gAW8eppKCrr8Pym2ZNeHKW1OAVpx7js6zO+1G++kh/0m4BrCOH86kmdGlhMmetPNFpky
	 096Eib/3dcXNwrURkBN6iZHDdJkfpmpn2+fc5vvIOgN+hji568hEMYlN+3dwcRgxRKf/M
	 DpSv06t21CtMtkPPQejNEhvNv1FucGynTtNMO25dy5/JPE/PTVw9BCn1HGpcT9VOs4Ddo
	 JRKE1o4kYI9CPBbuGEOLSB3War1LWxswsDE4VEJTrcUrcQCq/QBcrknqQVLojmN5WdOrM
	 /yNLwBI/8YHFmMfdIZYL9APjVKlThe4Cuns5PgEXX5XTyFoopdsx82KYcPXBJxLs1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H9NzVGU3yF/hOe+HUcneDIgnAY0kZ3g2HKmVL8E2+VA=;
	b=WtbGUZObFWdhvAltQfDp6CX1EsyEhy8kPAY4rXm7adK4RcX50Cdz4T6LfKfARCrB15PE
	 GR0dagzApEjiWEZ4KtUjUJso522lzHx/u5SZNlU/5srTh7Et6tV66EJkqFk2aX6o0r6eE
	 JqUyTQnBlxjCE2urCwSrzx8TnqGKKVAl4Kt2fl0iBQm+B9ipNyi2y8L2TaGkuKrROstZF
	 NYvtpq2O22cB4QnKiypBowMnMTbM1lOv9DB0gfneOYArJxuknFA5icvxEf2hHtgv6JiRa
	 TDtpB+BKZAWCC+ofwim8EjBzrmSASc2U6tHSNKuPHVRnB5kA9h0q5Zhg7BA7tIAwDkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5XsYLNd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EAE606A32D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5XsYLNd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793751F01563;
	Sun, 13 Dec 2026 21:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197961;
	bh=H9NzVGU3yF/hOe+HUcneDIgnAY0kZ3g2HKmVL8E2+VA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k5XsYLNdHQwBg0yczkkIY4LAZPfIC/FiTc0jxdIvlI/EDw6f8njQW+jRsvNzNmUgF
	 lNSdLKC+VgOpJLmW/d9ewDcVg11v0JHIkd+mKUwFDyhEM6AG9/2i9EOwQYf/hGe+EQ
	 cRxFo89ZoKFs3pQPIFwi7b8hVYG34CXAOqeNxRhSBccss0cnVmHg0LuI9su5CggfK4
	 mpaeN8fxE8GLvTgfM2X1Jn78zXpLZBP1/zQ3Q6C7cKhWzdEr26rQSOGRePm1iJp65E
	 ZT966K9i9NlsFfhoMOcyilrprUxB4rf1I7UQPbb2i3077Izmz9OdjDed+1Bfka7Lg0
	 /NoJLNngMrWMg==
Message-ID: <sashiko-outbox-267296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v4 2/8] net: dsa: add a tagger for MediaTek
 DMA descriptor metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-2-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-2-a2e0513944e9@gmail.com>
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
Date: Sun, 13 Dec 2026 21:39:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: dsa: tag_mtk_oob: in-place dst mutation on shared skb in
  mtk_oob_xmit()
--

commit d772e032de66793dfb527314f8605f6629907979
Author: Gleb Pesin <dormancygrace@gmail.com>

net: dsa: add a tagger for MediaTek DMA descriptor metadata

This commit adds the mtk-oob DSA tag driver for MediaTek switches that pass
the switch port in DMA descriptor metadata rather than an in-band tag.  On
transmit it attaches a per-port METADATA_HW_PORT_MUX dst to each skb, and on
receive it drops frames that arrive without hardware-port metadata.

> diff --git a/net/dsa/tag_mtk_oob.c b/net/dsa/tag_mtk_oob.c
> new file mode 100644
> index 0000000000000..93d8f3ad3a010
> --- /dev/null
> +++ b/net/dsa/tag_mtk_oob.c
> @@ -0,0 +1,96 @@

[ ... ]

> +static struct sk_buff *mtk_oob_xmit(struct sk_buff *skb,
> +				    struct net_device *dev)
> +{
> +	struct dsa_port *dp =3D dsa_user_to_port(dev);
> +	struct mtk_oob_tagger_data *data =3D dp->ds->tagger_data;
> +
> +	skb_dst_drop(skb);
> +	/* Take a reference: netpoll may hold the skb beyond the RCU section. */
> +	dst_hold(&data->meta[dp->index]->dst);
> +	skb_dst_set(skb, &data->meta[dp->index]->dst);
> +
> +	return skb;
> +}

[Severity: Medium]
Can mtk_oob_xmit() mutate skb->_skb_refdst in place on a shared skb?

DSA user devices are set up with ether_setup(), which leaves
IFF_TX_SKB_SHARING enabled, so pktgen can pass shared skbs (skb->users > 1)
to dsa_user_xmit().  Because mtk_oob_ops has zero needed_headroom and
needed_tailroom, skb_ensure_writable_head_tail() does not unshare them.

While a shared skb is still in flight on a qdisc-backed conduit on another
CPU, mtk_oob_xmit() clears and replaces skb->_skb_refdst in place:

CPU0                                CPU1
pktgen_xmit() (shared skb)
  dsa_user_xmit()
    mtk_oob_xmit()
      skb_dst_drop(skb)
                                    conduit TX (qdisc)
                                      skb_metadata_dst(skb)  <-- NULL dst
      dst_hold(&meta->dst)
      skb_dst_set(skb, &meta->dst)

The conduit then transmits without the destination port map.  If an
asynchronous conduit TX path also calls skb_dst_drop(skb), concurrent
non-atomic drops can double-release the metadata_dst and cause a
use-after-free on subsequent transmits.

Calling skb_share_check(skb, GFP_ATOMIC) before updating the dst would avoid
mutating a shared skb.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-dsa=
-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D2
