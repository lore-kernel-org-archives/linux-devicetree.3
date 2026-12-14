Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270559;
	b=NXh9Wzwh5jvlrgiBxB6U2kw58q/vWM4zOwKihEv2IVpLue07GDCIDbQia5Jvn9xXIQia
	 pJkVk74jpk71gU0k4CjoHxc5Skr7B/ITVHaXdohTXTdE8dTZskT14MtuJ7HBAeM3bDvg+
	 NiRC+kU14pcE0gd4UQudKnDva09P5y5dXt4W5oALvWRD4xlhEVDYONk39KIutsSmx0sz+
	 6pa6kt4P0bPCwY/620fjsvgWsuiaO3egOVpBIvmz20VqebbVf70ZdIXJGNsCG1lLLY/Ny
	 hOew+odtLLAo/N1sTqLaN5k0m0X8jYM5lazbd+EnzEq+AFSWqRpB3tAd3VvNwZVMssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gjnf32w0IHyeDYNZ4OJiIaxVbfsNDLKWqPVNopel8jo=;
	b=JQ3zgNTwgHxfIu65sLjFF31yYicEqDxQKR5w3bSUJwJXV5OMIia/ks9zZMTPGrVJFuEI
	 w7jAyXbq7czxGC1m0m+1QcGe46vQvZU79nGgFGUzHdCn204uc+P0GGrjSOvg5qATpaT8K
	 UMyeEYCV7NVsy+zRw8Q8Mx55YRABR/RR8TKIEU/ZGHQcxBmejFPrQqzJjIq5Di0m3Wtmf
	 yYWk1wkcJ9lU6cHb7RfYIgZbw2NvvEdlPw6/Q7ChClkIEcvz9FVcYiDKOl2t/BQeu8P13
	 q44E51xuFdSyDocz50XYOwgSvfPD7Ur91XTvKafpt6ZSy6YgyUIf3WGpdFSQBEN1Hrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BZWFF1/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36587606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZWFF1/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D26F1F00936;
	Mon, 14 Dec 2026 17:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270558;
	bh=Gjnf32w0IHyeDYNZ4OJiIaxVbfsNDLKWqPVNopel8jo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BZWFF1/xEmgkW0kTOzzoaR8/wMlShStYZDEQYcWurAFdfmyAw9pGk6J7FYA++nvbm
	 uo3FtX0WLmDq43cgOD1qolMdGOTTeDzbVlo6A843k3yK1lxeUvueohWoghIfSRBK1e
	 OSH/8OkiMnovrjfT9BL+ifD8ZPnALuPhPUP5ua1DlCnFbnYTu0liSHVzlGGtwY+I81
	 IktwfJw5n/ILXlNShx/6CGAfwhIEsgELODGw5XwUjSBzMZ7/MM1s8MP2woejCFCWjp
	 NIWQQnCQD6xwIpQ9924RfjMLw0geojStAnXMryCR++ORQiT2JBzG3fuzJl2gEA8yS6
	 uFZk70vIjW0XQ==
Message-ID: <sashiko-outbox-269194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 net-next 1/6] net: dsa: tag_rtl8_4: add support
 for RTL9607C tag variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rustam Adilov" <adilov@disroot.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213174812.54542-2-adilov@disroot.org>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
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
Date: Mon, 14 Dec 2026 17:49:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net: dsa: tag_rtl8_4: broken rtl8_4ap_tag_rcv() signature and
  missing wrapper
- [High] net: dsa: tag_rtl8_4: undeclared RTL8_4_PROTOCOL_RTL9607C
  breaks build
- [Low] net: dsa: tag_rtl8_4: commit message falsely lists PSEL as
  shared RTL8_4 field
--

commit 0f13547f1a101dbb36bc53670d2e935e470d476f
Author: Rustam Adilov <adilov@disroot.org>

net: dsa: tag_rtl8_4: add support for RTL9607C tag variant

This commit adds the rtl8_4ap DSA tag protocol variant for the Realtek
RTL9607C embedded switch to tag_rtl8_4.

> The fields PORT, RX_PORTMASK, PRI, PRI_EN, KEEP, LEARN_DIS, PSEL
> share the same semantics as in RTL8_4 tag.

[Severity: Low]
Does the RTL8_4 tag have a PSEL field?  The existing RTL8_4 format
comment documents VSEL for VLAN classification selection, and this
patch's own header comment lists PSEL as a new RTL9607C field for PON
stream ID / LLID index selection.

> diff --git a/net/dsa/tag_rtl8_4.c b/net/dsa/tag_rtl8_4.c
> index 4da3beebef75e..96e9247dfbb1e 100644
> --- a/net/dsa/tag_rtl8_4.c
> +++ b/net/dsa/tag_rtl8_4.c

[ ... ]

> @@ -242,6 +339,60 @@ static struct sk_buff *rtl8_4t_tag_rcv(struct sk_buf=
f *skb,
>  	return skb;
>  }
> =20
> +static int rtl8_4ap_tag_rcv(struct sk_buff *skb, struct net_device *dev,
> +			    void *tag)
> +{

[ ... ]

> +	/* Parse Protocol */
> +	proto =3D FIELD_GET(RTL8_4_PROTOCOL, ntohs(tag16[1]));
> +	if (unlikely(proto !=3D RTL8_4_PROTOCOL_RTL9607C)) {

[Severity: High]
Does this break the build because RTL8_4_PROTOCOL_RTL9607C is not
defined?  Only RTL8_4_PROTOCOL_RTL8365MB is defined in this file, and
rtl8_4ap_write_tag() already uses it for protocol 0x04.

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
Does assigning rtl8_4ap_tag_rcv() to .rcv break the build due to an
incompatible function pointer type?

struct dsa_device_ops.rcv expects struct sk_buff *(*)(struct sk_buff *,
struct net_device *), while rtl8_4ap_tag_rcv() takes three arguments and
returns int like rtl8_4_read_tag().  It is also missing the EtherType
receive wrapper (like rtl8_4_tag_rcv()) to call pskb_may_pull(), locate
the tag with dsa_etype_header_pos_rx(), free skb and return NULL on
error, and strip the tag with skb_pull_rcsum() and
dsa_strip_etype_header() before returning skb.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213174812.5454=
2-1-adilov@disroot.org?part=3D1
