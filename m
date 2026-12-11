Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030639;
	b=G+MaEajpEPL9LAXVoXmW6AbELzraYYia0qQRX4ApJCR0kCPFoFDdXqVO5dMrgisl3A6F
	 v5z8iCh0OLuUysKTbtKolC36Xdrut1jTDe29XeAVrJAk6Yta6qwyAWhwEueqRWWEpvigZ
	 r/1J4Fsysgu/cSSJCXDsf1uUrmX4+4DeFLZvmlTnbhnVpxWrz2FsbkA++BdCfePNQLZdz
	 D9/zfCTXmBp4ihk5lZr5BFpD/cLjMKvAqn22LWoGQ+Kb0SZxxm03qjZ2HC4LdJ1Mp9I3q
	 i0jxYL/PFxqGO1Q6ptBEC6n3RHOARRIiyoYAcmxXxgavLlYIVTXp/JK9BLNBKIgYAew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
	b=YFX6igoWgcJeK57tWwM86V9cPjadLRtEbmndwxiy+CgdW7EaqU1DsJvUefzUGxSXdwz7
	 I4InDseIef4nn4aP4QXLsTlw5aUjNSXA5WpQnCqxLAQbgCwwOeKOhs6naNbrPqHxLW2Qy
	 8JEEbWYqMiMZhREQSF54XDpbGiCGBYNR08V2Y2S/Q5/Eq5tbVVEddZzL5iAr3h9CvB1/j
	 RRIKfOS1bi3iBd48CP6K0W8UEayJNNqgSzlsEwPoSzFeDjaG/IglKsUZ7yBDqX+xod+U9
	 b/Wt5ljwUtGi7DtfjH9bzvS4uM0Za+c6B09xhddclZpUWGoKxh9QaXwAesKCrikJppA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YESBGAxZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0922606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 23:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0922606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YESBGAxZ
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67dc7eb1442so1335623d50.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:10:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030637; cv=none;
        d=google.com; s=arc-20260327;
        b=Ru9KNDsz5N5rRg8ChvoZakPYdKef2ILiLRp9tCT4Tim+mfYtrV6JuHcVF3LaPaxRpI
         5r8/ES3fGIqmchlqe8cQU6oh0j66rX/0rYbNl/hRLYame5phZtg6XVO4Hmv3Lu7Mt02k
         BQCCWUZqt/VvPIRDT2EfYCy6HjHBD/Xsbkc6tvMpOqAGY1mSKINVhPPJ7MsX4qScnkbA
         hOCh11N99+TY0TgTH1lUXF1CMhf86OoMq2as5/FQvsRbHTkDOY/CJoYFDvbLDO2axHlB
         YaVnJPRbaq9MULHDn8OiS57ChNSqK8okDQ7WnowWJqImFCYFUlx0M8JGjHIhMR+5WkqJ
         JNmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        fh=BrlXcfIPLeYUCAhe+4AoK0Fxwy5CkAuqqeXIIPeKrRI=;
        b=nxt7nmHJnxiiYbIBSZ9P5LmfBxdHQzByo+PjtCPVdrOsxxizuxUw1R6eM4fd9MpK2O
         UzNMY/rDD4nsBw6CC0aK6PheTGw3R5ZOfku3g1yt1L5DGqpm9y5QipkGTiYxv6/GvzVc
         67VJxplwaQaDpswJjeb0niqONRN3J4nITbr891MH3li3JKbqxpCFd9HGAzPnuHSWAuqd
         v/XPgBqnU2q/EeGSvZZOuEiHvBlilarfnyfS+xz7+jxT+ObehVnvF4+jcAk5xvgp2Byc
         rFk9lpbLKuMj1CxMrCO4nIt/w03q9z1GgGGDfE0K13WQc0HZqh+/1w81/VVQxejmFzW5
         mBJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030637; x=1797635437; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        b=YESBGAxZSHTh6vUCJNuyTGl8/1UUhFghoE857Z+8+5azBQqkKtoIy6Eya11ZwE9Mz1
         tG7nVO1ya+jYzuWKVaM2plRNtJeHB7vn/LypUlkIx9X24raMKcOPJu8TZZNU7FKWyVQM
         3K6epD59I37SdX5M4XQXp5sKlN+kfWXg6cFhYWoV530+Sxw5xcF+WAC4QxiH5ednQ/BZ
         yoX99yDKaHj4kL+wnl9AoOuqJKRJSQZmB8QawYmKixrcLhSRKS6Ikrv2BzKh360kuw5d
         k6GnUXALKMIX7WuYYFd88jZRm02HG9i2ir4uZKtiQbF8yNYuZJJgXSzJEGAgSgncXeq+
         qlfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030637; x=1797635437;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        b=rAtXQ5isFll+IPeBhhcOcLbdNevSW8lebrpUrHFMli5Q8TlhuxZDIAEZVtulkUpusr
         9wRJRwQ0UuCOiJt1wEng5Df9wSk8COTpLEpGNSRLLzJahncd4ObBui7zaqGiYJRCgBW3
         QUMY5BUXMhYouOWLoMmr6ESPkOC+McFW8hPydPM3r8uMnYbmoq9UnKYrTbnmqJVT6c2N
         B0ByBS5DYdUrGE0xhd2DEETAOSueQR3gA+enZkGAfcrG/xnQujkrjd+kIJqIixFOvj48
         utu0AgznwiC0H48cjEoJ1aiNxyOJp0GPOD7//uR1G954GqOTCUGUK0Qhu9zovBkHEW4B
         B5gA==
X-Forwarded-Encrypted: i=1; AL+hErETh5y4RGKqj6tacmncHmR3R2dlJJdUMR2f4a4uj/l2PlsN34yqnPYNhQYwyctPsmBCNubZEg61V/np@vger.kernel.org
X-Gm-Message-State: AB4q+uH039ovTN9wrPA8rhaBFePR9qJ5/TDaopz1/AjM5J67uKamGEZU
	aov10JO+aKVRu7H9RP2lrFaxh7QbCvfHeTsbLKwqAOhyuzcjrF3+a5uH20ppZ5vPfeuPv/DGMUa
	7yrdvG56iYSkYiW5WzVJYySs735Q9+MM=
X-Gm-Gg: AZFdTZdx80iyuFJZM/sTGqOqSsSaWu6BbKq7rqJ4n+Ego5Mu+fSQYJVHxmRvtMXuPTZ
	1ZNV3A7Yb23k12j0wKNNvj5JSfo74lNaelIO+jLJyKvVz9RsVwSp40NPaAD9EvHF1vtNsHjwvd3
	oJmmTOEPkXCIiBOYzzOxly2UoWMFBigAoLRnTHeNY+7xxX1fY5tB9NU1sk9p7TjMT8oYTtD/v22
	Gbr6qqqQ5gOT/H7h3WOgNG99GL1yo/EikIJ10UH3mPE0eF9FEhokSPmUmfCe6+Ex47VZjfbFbtW
	//kAQNz3jeuB2SQSlnN+S2nziBzZSHBS5gc1s3gnMwph7DDfG9Tg+d3zOi7/qF6wwMwA6raJxwA
	c51BavD5vQQer7OAGzOp/us8AAtqRIiY2XU4KI3lfMcGEyqDMVIBg6mCa7g03/9KceRB7ogCTCG
	MX8g94U6g6YOf4720dOlkyGJT2p9sgdkkJoAWsCcthddOHsyPheKQWhHApxSyqwLIG9WTz0fcbl
	dH/yJbq/dR7aD1CZK+uB+19qe052N5qXrecReoOww==
X-Received: by 2002:a05:690e:400a:b0:67d:c05f:a36e with SMTP id
 956f58d0204a3-680500aa136mr2625149d50.17.1797030637424; Fri, 11 Dec 2026
 15:10:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 17:10:36 -0600
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261211-mt7620-dsa-rfc-draft-20261208-v3-2-f01d00695875@gmail.com>
References: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
 <20261211-mt7620-dsa-rfc-draft-20261208-v3-2-f01d00695875@gmail.com>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 11 Dec 2026 17:10:36 -0600
X-Gm-Features: Aa3M54r0-Sw7STmkjoXlr5AxW56DKvlqGyRfltH7GrKQXGC3fWITOjnbmwFlQKc
Message-ID: <CAKb52URSN8YK=PV0v=sDg3=v0JKYqCusiRqo--1SKgkeoD+quA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v3 2/8] net: dsa: add a tagger for MediaTek
 DMA descriptor metadata
To: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	daniel@makrotopia.org, dqfext@gmail.com, SkyLake.Huang@mediatek.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	olteanv@gmail.com, willemb@google.com, horms@kernel.org, 
	chester.a.unal@arinc9.com, nbd@nbd.name, lorenzo@kernel.org, 
	andrew+netdev@lunn.ch, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, arinc.unal@arinc9.com, Landen.Chao@mediatek.com, 
	sean.wang@mediatek.com, p.zabel@pengutronix.de
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please skip this revision. I checked the series against the older
prerequisite branch and missed commit 96a7c38bfe06, which assigned
tag protocol ID 38 to Renesas RZ/T2H ETHSW. Patch 2 therefore fails
to apply to current net-next.

I'll keep ID 38 for Renesas and use the next free ID for mtk-oob
in the reroll, rebased on the Ethernet v4 series.

Sorry for the trouble.

Gleb


On Fri, 11 Dec 2026 21:37:02 +0000, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
>
> The MT7620 frame engine does not carry the switch port in the frame.
> The destination port map is written to the TX DMA descriptor and the
> source port is reported in the RX descriptor.
>
> Represent this as a tag protocol without an in-band header and without
> frame size overhead. On transmit the tagger attaches a per-port
> METADATA_HW_PORT_MUX destination, which the conduit driver translates
> into the descriptor field. On receive the conduit attaches the same
> kind of metadata and the DSA core dispatches on it before the tagger
> is consulted, so the tagger's receive hook only sees frames that
> arrived without metadata and drops them.
>
> Only the user port number crosses this interface. The DSA receive path
> resolves it on switch 0. Another conduit can translate different DMA
> descriptors to the same metadata if it uses the same port numbering and
> needs no additional tag information.
>
> The per-port destinations are allocated when the tagger is connected
> to a switch and released when it is disconnected. Each transmitted skb
> holds a reference, because netpoll can keep an skb beyond the RCU
> section it was tagged in.
>
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  MAINTAINERS           |  1 +
>  include/net/dsa.h     |  2 ++
>  net/dsa/Kconfig       | 11 ++++++
>  net/dsa/Makefile      |  1 +
>  net/dsa/tag_mtk_oob.c | 96 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  5 files changed, 111 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c139a1100dee..7f5e1033f336 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17244,6 +17244,7 @@ F:	drivers/net/dsa/mt7530-mdio.c
>  F:	drivers/net/dsa/mt7530-mmio.c
>  F:	drivers/net/dsa/mt7530.*
>  F:	net/dsa/tag_mtk.c
> +F:	net/dsa/tag_mtk_oob.c
>
>  MEDIATEK T7XX 5G WWAN MODEM DRIVER
>  M:	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> diff --git a/include/net/dsa.h b/include/net/dsa.h
> index 09f3043d57f0..edf44a6b73a6 100644
> --- a/include/net/dsa.h
> +++ b/include/net/dsa.h
> @@ -63,6 +63,7 @@ struct tc_action;
>  #define DSA_TAG_PROTO_MT7628_VALUE		35
>  #define DSA_TAG_PROTO_KS8995_VALUE		36
>  #define DSA_TAG_PROTO_LAN9645X_VALUE		37
> +#define DSA_TAG_PROTO_MTK_OOB_VALUE		38
>
>  enum dsa_tag_protocol {
>  	DSA_TAG_PROTO_NONE		= DSA_TAG_PROTO_NONE_VALUE,
> @@ -103,6 +104,7 @@ enum dsa_tag_protocol {
>  	DSA_TAG_PROTO_MT7628		= DSA_TAG_PROTO_MT7628_VALUE,
>  	DSA_TAG_PROTO_KS8995		= DSA_TAG_PROTO_KS8995_VALUE,
>  	DSA_TAG_PROTO_LAN9645X		= DSA_TAG_PROTO_LAN9645X_VALUE,
> +	DSA_TAG_PROTO_MTK_OOB		= DSA_TAG_PROTO_MTK_OOB_VALUE,
>  };
>
>  struct dsa_switch;
> diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
> index bdeb60af764b..fd5108dddf23 100644
> --- a/net/dsa/Kconfig
> +++ b/net/dsa/Kconfig
> @@ -185,6 +185,17 @@ config NET_DSA_TAG_QCA
>  	  Say Y or M if you want to enable support for tagging frames for
>  	  the Qualcomm Atheros QCA8K switches.
>
> +config NET_DSA_TAG_MTK_OOB
> +	tristate "Tag driver for MediaTek descriptor metadata"
> +	help
> +	  Say Y or M if you want to enable support for MediaTek switches
> +	  whose frame engine selects the destination port in the transmit
> +	  descriptor and reports the source port in the receive descriptor.
> +
> +	  The Ethernet conduit driver must exchange DSA hardware-port
> +	  metadata with the DMA descriptors in both directions. The metadata
> +	  identifies a user port on switch 0 and carries no switch index.
> +
>  config NET_DSA_TAG_RTL4_A
>  	tristate "Tag driver for Realtek 4 byte protocol A tags"
>  	help
> diff --git a/net/dsa/Makefile b/net/dsa/Makefile
> index 3cd53124448d..2ffd41adc937 100644
> --- a/net/dsa/Makefile
> +++ b/net/dsa/Makefile
> @@ -31,6 +31,7 @@ obj-$(CONFIG_NET_DSA_TAG_LAN9303) += tag_lan9303.o
>  obj-$(CONFIG_NET_DSA_TAG_LAN9645X) += tag_lan9645x.o
>  obj-$(CONFIG_NET_DSA_TAG_MT7628) += tag_mt7628.o
>  obj-$(CONFIG_NET_DSA_TAG_MTK) += tag_mtk.o
> +obj-$(CONFIG_NET_DSA_TAG_MTK_OOB) += tag_mtk_oob.o
>  obj-$(CONFIG_NET_DSA_TAG_MXL_862XX) += tag_mxl862xx.o
>  obj-$(CONFIG_NET_DSA_TAG_MXL_GSW1XX) += tag_mxl-gsw1xx.o
>  obj-$(CONFIG_NET_DSA_TAG_NETC) += tag_netc.o
> diff --git a/net/dsa/tag_mtk_oob.c b/net/dsa/tag_mtk_oob.c
> new file mode 100644
> index 000000000000..93d8f3ad3a01
> --- /dev/null
> +++ b/net/dsa/tag_mtk_oob.c
> @@ -0,0 +1,96 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/* MediaTek DMA descriptor metadata DSA tag support */
> +
> +#include <net/dst_metadata.h>
> +
> +#include "tag.h"
> +
> +#define MTK_OOB_NAME	"mtk-oob"
> +
> +struct mtk_oob_tagger_data {
> +	unsigned int num_ports;
> +	struct metadata_dst *meta[];
> +};
> +
> +static struct sk_buff *mtk_oob_xmit(struct sk_buff *skb,
> +				    struct net_device *dev)
> +{
> +	struct dsa_port *dp = dsa_user_to_port(dev);
> +	struct mtk_oob_tagger_data *data = dp->ds->tagger_data;
> +
> +	skb_dst_drop(skb);
> +	/* Take a reference: netpoll may hold the skb beyond the RCU section. */
> +	dst_hold(&data->meta[dp->index]->dst);
> +	skb_dst_set(skb, &data->meta[dp->index]->dst);
> +
> +	return skb;
> +}
> +
> +static struct sk_buff *mtk_oob_rcv(struct sk_buff *skb,
> +				   struct net_device *dev)
> +{
> +	dev_err_ratelimited(&dev->dev,
> +			    "RX frame arrived without hardware-port metadata\n");
> +	kfree_skb(skb);
> +	return NULL;
> +}
> +
> +static int mtk_oob_connect(struct dsa_switch *ds)
> +{
> +	struct mtk_oob_tagger_data *data;
> +	struct metadata_dst *md_dst;
> +	int port;
> +
> +	data = kzalloc(struct_size(data, meta, ds->num_ports), GFP_KERNEL);
> +	if (!data)
> +		return -ENOMEM;
> +
> +	data->num_ports = ds->num_ports;
> +	for (port = 0; port < ds->num_ports; port++) {
> +		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
> +					    GFP_KERNEL);
> +		if (!md_dst)
> +			goto err_free;
> +
> +		md_dst->u.port_info.port_id = port;
> +		data->meta[port] = md_dst;
> +	}
> +
> +	ds->tagger_data = data;
> +
> +	return 0;
> +
> +err_free:
> +	while (port--)
> +		dst_release(&data->meta[port]->dst);
> +	kfree(data);
> +
> +	return -ENOMEM;
> +}
> +
> +static void mtk_oob_disconnect(struct dsa_switch *ds)
> +{
> +	struct mtk_oob_tagger_data *data = ds->tagger_data;
> +	int port;
> +
> +	for (port = 0; port < data->num_ports; port++)
> +		dst_release(&data->meta[port]->dst);
> +
> +	kfree(data);
> +	ds->tagger_data = NULL;
> +}
> +
> +static const struct dsa_device_ops mtk_oob_ops = {
> +	.name		= MTK_OOB_NAME,
> +	.proto		= DSA_TAG_PROTO_MTK_OOB,
> +	.connect	= mtk_oob_connect,
> +	.disconnect	= mtk_oob_disconnect,
> +	.xmit		= mtk_oob_xmit,
> +	.rcv		= mtk_oob_rcv,
> +};
> +
> +MODULE_DESCRIPTION("MediaTek DMA descriptor metadata DSA tag driver");
> +MODULE_LICENSE("GPL");
> +MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_MTK_OOB, MTK_OOB_NAME);
> +
> +module_dsa_tag_driver(mtk_oob_ops);
>
> --
> 2.53.0
