Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495381;
	b=3c/N//bVGWaSjp+nKd05I+cN+dOw5gXIx+qyzb7CBRCXalEg8t0hPpczucN+yZw1dKAS
	 RU3krHPNvnTO6iYtGBXKubn26U/Tt60kFGhvo4TO14pIZOkvQBvFVNnmWRlRdoFSPd7Dj
	 kzVVy75lmxmfIOTMvUxihwQWpT/bmOZIry0tAHzG6KbuCbcWHEdfVjRC5qnTQn0veX26E
	 kKpSeyH9HZfSv2oOcA3neaEraoRKFsZ/K1Jl8gM+LhcnwZDlip6YL2IdPek5fCR596iOA
	 PStQTlSwbGGDtlnKayFDJReEqOuvhcQSguIqcbUHfyNo3NDQRz2OLKYOkhx/k79joqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fiw/YnoxLlROvSD7+jQ2woOyO56QP9sIWETSjxHbIpo=;
	b=eiJiPrhz1XVv+cg1d32/goZh2MCEqOIhLzWKNgCkzyzCD974zOFwjIs47K3oqpTBB14a
	 APJlzx6nWEm66QA4Avm8lja7kZByV+khsUyQrhXoRBFEFu9JAboCRVY86VvhO8Smzjq5a
	 L2jHImXwCmdbi3dD+Gk1eip36VXFymTyb67Ssuy2tAWrYo7H+URPQyTMeTwWFGghRgrbP
	 vqAxy4KEFaud/9G+mLhzs6H1zqXSqBhXoWcVWfp8Vhvs2V66KxACkRT2U3LQs/UbBtWQ7
	 GJWNm5KUEK1wqUq3V3gJ20ZK1mRySzWRK+eEXTkiyrJkMxyp9pRnwzoL+VurS593CZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gq/SEWxT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA2F606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 18:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gq/SEWxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742251F0092B;
	Sat,  5 Dec 2026 18:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495381;
	bh=fiw/YnoxLlROvSD7+jQ2woOyO56QP9sIWETSjxHbIpo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gq/SEWxTC9xdUtCD/9wq/rZXkW3WXWqL2XGFQkBOJumiWiD0/TOdwt7w6Fckgq9Rw
	 qNf5UW0ZnwXMQ86EE0VKnEwGiubzp/ISI7bWBOJsZTMkO7tByWSFjWSNQNKclnhxK4
	 OPbBzFBeHjU4YLBM0bkJJGj63zPs6APhS9pOLjQEtkrqiwL4SPBfpMzogTY/7Il6rd
	 XyE2+IC3RHUJF/JxkE7j105SK95CZaXm08Kw35TqhzL6FUOKrOiQ3BJ4XeyehL/qss
	 JP+UHqwOftfnhba2G+JejOu3XrPqlFjNS27VEx3CW8vtLMkjmjqMD+BUmRGehqEG6r
	 6pwh0xW8dHgDQ==
Message-ID: <sashiko-outbox-251792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next 1/6] net: dsa: tag_rtl8_4: add support for
 RTL9607C tag variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rustam Adilov" <adilov@disroot.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204182553.33952-2-adilov@disroot.org>
References: <20261204182553.33952-1-adilov@disroot.org>
 <20261204182553.33952-2-adilov@disroot.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 18:29:41 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: dsa: tag_rtl8_4: undeclared RTL8_4_PROTOCOL_RTL9607C
  breaks build
- [High] net: dsa: tag_rtl8_4: missing rtl8_4ap_tag_rcv() breaks build
--

commit a17239447633aa6ec098c0f294ff74fbeb5aef44
Author: Rustam Adilov <adilov@disroot.org>

net: dsa: tag_rtl8_4: add support for RTL9607C tag variant

This commit adds the rtl8_4ap DSA tagging protocol variant for the Realtek
RTL9607C SoC family to the tag_rtl8_4 driver, along with its TX and RX tag
helpers.

> diff --git a/net/dsa/tag_rtl8_4.c b/net/dsa/tag_rtl8_4.c
> index 4da3beebef75e..902821524ed36 100644
> --- a/net/dsa/tag_rtl8_4.c
> +++ b/net/dsa/tag_rtl8_4.c

[ ... ]

> @@ -153,6 +212,44 @@ static struct sk_buff *rtl8_4t_tag_xmit(struct sk_bu=
ff *skb,
>  	return skb;
>  }
> =20
> +static void rtl8_4ap_write_tag(struct sk_buff *skb, struct net_device *d=
ev,
> +			       void *tag)
> +{
> +	u16 pmask =3D dsa_xmit_port_mask(skb, dev);
> +	__be16 tag16[RTL8_4_TAG_LEN / 2];
> +	u16 pmask_low, pmask_high;
> +
> +	/* Set Realtek EtherType */
> +	tag16[0] =3D htons(ETH_P_REALTEK);
> +
> +	pmask_low =3D FIELD_GET(RTL8_4AP_RX_PORTMASK_LOW, pmask);
> +	/* Set Protocol; set  low forwarding port mask */
> +	tag16[1] =3D htons(FIELD_PREP(RTL8_4_PROTOCOL, RTL8_4_PROTOCOL_RTL9607C=
) |
> +			 FIELD_PREP(RTL8_4AP_RX_PORTMASK_LOW, pmask_low));

[Severity: High]
Where is RTL8_4_PROTOCOL_RTL9607C defined?  Only RTL8_4_PROTOCOL_RTL8365MB
is defined in this file, so both rtl8_4ap_write_tag() and
rtl8_4ap_read_tag() fail to compile when CONFIG_NET_DSA_TAG_RTL8_4 is
enabled.

[ ... ]

> @@ -268,9 +419,23 @@ DSA_TAG_DRIVER(rtl8_4t_netdev_ops);
> =20
>  MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RTL8_4T, RTL8_4T_NAME);
> =20
> +/* Ethertype RTL9607C version */
> +static const struct dsa_device_ops rtl8_4ap_netdev_ops =3D {
> +	.name =3D RTL8_4AP_NAME,
> +	.proto =3D DSA_TAG_PROTO_RTL8_4AP,
> +	.xmit =3D rtl8_4ap_tag_xmit,
> +	.rcv =3D rtl8_4ap_tag_rcv,
> +	.needed_headroom =3D RTL8_4_TAG_LEN,
> +};

[Severity: High]
Where is rtl8_4ap_tag_rcv() defined?  The patch adds rtl8_4ap_read_tag()
with no callers, but omits the rtl8_4ap_tag_rcv() wrapper, breaking the
build and leaving rtl8_4ap_read_tag() unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204182553.3395=
2-1-adilov@disroot.org?part=3D1
