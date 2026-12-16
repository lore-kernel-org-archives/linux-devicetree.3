Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403237;
	b=mWw6zbNqvg4AUY/U2BvWml8kfuShxYe6CF+nc77uQwQzXAVqgmbIz5q/5qC/vpRwf/g+
	 gWFsCevpPDV9iwgiH7WN6hq7JbuKCn1rgmr7yD9SUKz4A+0YbiZ2mGVDFV1Z1j3f32mK/
	 7fN2IgvuzjD6XU6yMKkZMCGqeBAX6ht1XN35EayfHidOfB5TgRyCSEtITpOZyNeC5O2ij
	 6IHjeG4b6OVhTIAx8Zxca58JVYI8EEDqqTUSkaDX6hgE2Duyl2yb0Wq5X3Vq+fbZGeMdi
	 d4uLswb5V4zfo4RC6mYiODBXf0pEtXfa+ybhd33wRcfvIl8tWCzvgPQuZeE42xFLIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uRVDGwnV5sOMp/vMYgwSt4I4M7P69qnoJgEYoYlCJjI=;
	b=h8cZUuTdAEL4ccCT1iSqE4lcH7/xcuSsid0eifp+JaIrbzj6i37O9wBL70HpSeTL7247
	 Xfi6INB8ci6jQ7PDgnQlZn0MCj5c2xi/mQiJAziTWtDFOw6erg9I/u/5dC2CL4uhg4UAE
	 xyYZb7URuEivqDvsG6iyZrmhfcfC33E3oKQ8exRKsQIsyNrlGOfZMi7/Bkm/KSch9j0FU
	 8MwufPJO75efXuvlN3ygwsxsRcLiihStQ4ov7J8ti57GrKVncWKXY5V5GtK+9Ew604fD5
	 RHH+uvqY2vnOo34+NnQBhJUVjzJPJnax6HFOWvHSFbr07ZRa6dSGHOoN6MvGW2qfJqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4Qt3xtD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F136B606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4Qt3xtD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C401F00936;
	Wed, 16 Dec 2026 06:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403236;
	bh=uRVDGwnV5sOMp/vMYgwSt4I4M7P69qnoJgEYoYlCJjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L4Qt3xtDbapqviyniIqLNC0YPxaiSU4ugiQesFDct7rppFfNGqGxjwzHK2lDLdKBo
	 nxfTwwxVxouSkIvzq1v1x1fyXTumf0FCJyB/fZ/LK5DJQuupO7UPixdXINBkka0isN
	 1gvJ42cG+3K4TczCmZ9GTQqg61LRPGStRWNg7XBsAAP9Aoub3ku9NcOO+//aJoEtRg
	 tfvjeUxqzc0RKrKVqtzUCs2cS75ZdpvsbDYCWpr0mbqp2rHRj3YCKk0kewy9agqJog
	 JRxe67uRgW1ayVQEobnROZaIpHoZO5QlxZOUkOA53HDyV8mk6aSdEAm+/ofRW7pHr2
	 p8fdLirSk5V9w==
Message-ID: <sashiko-outbox-272328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 5/6] net: dsa: tag_yt922x: add support for
 Motorcomm YT922x tags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215064004.2133749-6-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-6-kyle.switch@motor-comm.com>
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
Date: Wed, 16 Dec 2026 06:40:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dsa: tag_yt922x: yt922x_tag_xmit() wraps skb->priority >=3D 8
  modulo 8
--

commit 9c5d4949613aae974c206280919d91cd749d40f8
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: tag_yt922x: add support for Motorcomm YT922x tags

This commit adds a DSA tag driver for Motorcomm YT922x switches using
the 8-byte ETH_P_YT921X tag format, and adds Kyle Switch as co-maintainer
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

[Severity: Low]
Can YT922X_TAG_PRIO(skb->priority) silently wrap skb->priority values >=3D 8
modulo 8?

YT922X_TAG_PRIO_M is 3 bits wide, so FIELD_PREP() masks skb->priority to
its low 3 bits while unconditionally setting YT922X_TAG_PRIO_EN.  A
privileged caller setting SO_PRIORITY to 8 encodes priority 0, demoting
high-priority traffic to the lowest hardware queue.

Mapping through netdev_get_prio_tc_map() when traffic classes are
configured and clamping to 7 with min_t(), as lan9645x_xmit() does, would
avoid the wrap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064004.2133=
749-1-kyle.switch@motor-comm.com?part=3D5
