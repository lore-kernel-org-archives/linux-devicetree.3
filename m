Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151848;
	b=j6eAHfvOGZsfXATv9Uo+H8MLmym+/vCXkfHJJNT2yhQJgq8dOvP73oX+FN6fMKLTkU+f
	 CkrNYB03n4rmtYTE8eTGDY3BtHjYcx3G7SgIHoB0ZEQNOqDAB8cVAHFlRY9hXCdg6I15j
	 jtVD3JYYfDX6Vi1c//wxN3ZkYL1objk99uMKjwfDqshMsdviT6i2aq10BmVIsYglxkp8N
	 rA4Cib8/vDR+3IxDNUNJ/kNCjpXOZpIfTrief63mZUwh3M8m7LkNHrB+2YMK+9C+21xLA
	 wpE8udhyhUjIWLBUDGJHMmiexTDVDFxhqcRTBkEzfvCYaWmVdcky+KNovgAo6zHm5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WABmYSDUsvWZwp4s8av/A2DryhlL7mX3jWHlYzu5D7w=;
	b=Bn/+SNozthTjtwCwshrZP2VGtc8ZuYJENw+09UBvIXPsSxkzcnQzFTP4/Zhln/4eO5UR
	 FgivCmIIur0Z6bsLAvzCiZmIMjYliQa2RTljYbHb3qOOAgCkEgMm2J40Zqv6zC9UG5MZN
	 XjMlIWzy029OHx9509VKdnUO0fCTtQvw7eiqPpgLSweTY+ypiaoNtplT1aznkfMp8/RKV
	 eslglYznGv5ijRkW3leKjNpUxZ6iGwAneD4EmlqMMFCZnV/Ne6NaFlfB+BNhDNmgKfbeQ
	 JkI95TXuGza1XuEadg2+idRZr2RGT1nxIN641M0BBw+MylMO3M/Ds4SFKRkPQVt8nkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4gcTNdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7E4606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4gcTNdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0290F1F00936;
	Sun, 13 Dec 2026 08:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151848;
	bh=WABmYSDUsvWZwp4s8av/A2DryhlL7mX3jWHlYzu5D7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C4gcTNdtML4hItH4rga33u1YKvUyc1IrBFbbWIjdGtEykqFoduJVh1TjonAR4dqvG
	 jV1Qibn233YuJameN96CCt1ML4jaqCOesIUZW0e7lSSldhMDNEyzTbzNF78ygqdpKb
	 ABt70H09GoGZLiKaiK4f+1Ix4etcfsaAwywUZ81VfFJCjJwZZoqcRMRQV5h/s88wOf
	 wCe1QPsJvKvzErtjGYlwI1h61W4zqWTw6qjVnF/QdXQgruj6Vq1NVSSulz7glACWGh
	 OPXqunGWg9Sz2Dp9u+lhGl2YV05fa0RyWan1ZJnlxZepwTihEY2liBmug95Y61IVRr
	 9vmCtaWuUpKpA==
Message-ID: <sashiko-outbox-266485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: mailbox: mediatek,mt8196-vcp-mbox: Add
 MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-scp-v1-1-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-1-c971ecd4f07f@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:50:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: mailbox: redundant per-peer MT6983 compatibles for
  same IP
- [Low] dt-bindings: mailbox: stale VCP-only description contradicts
  SCP/VCP scope
--

commit c4829778413d83c15b64765e674f86a91b8f049a
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: mailbox: mediatek,mt8196-vcp-mbox: Add MT6983

This commit updates the MediaTek MT8196 VCP mailbox Devicetree binding to
also cover the MT6983 SCP and VCP mailboxes, using mediatek,mt8196-vcp-mbox
as the fallback compatible.

> diff --git a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vc=
p-mbox.yaml b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp=
-mbox.yaml
> index 7b1c5165e64e2..c6b358397c27c 100644
> --- a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.=
yaml
> +++ b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.=
yaml
> @@ -4,7 +4,7 @@
>  $id: http://devicetree.org/schemas/mailbox/mediatek,mt8196-vcp-mbox.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: MediaTek Video Companion Processor (VCP) mailbox
> +title: MediaTek SCP and VCP mailbox

[Severity: Low]
Should the description block below also be updated to mention SCP?  It
still describes the hardware as only enabling communication with the VCP,
which contradicts the updated title and the new SCP compatible.

[ ... ]

> @@ -16,8 +16,13 @@ description:
> =20
>  properties:
>    compatible:
> -    enum:
> -      - mediatek,mt8196-vcp-mbox
> +    oneOf:
> +      - items:
> +          - enum:
> +              - mediatek,mt6983-scp-mbox
> +              - mediatek,mt6983-vcp-mbox
> +          - const: mediatek,mt8196-vcp-mbox
> +      - const: mediatek,mt8196-vcp-mbox

[Severity: Low]
Does MT6983 need separate compatibles for the SCP and VCP mailboxes if
both are the same hardware block?

Per Documentation/devicetree/bindings/writing-bindings.rst, distinct
compatibles are for devices with different programming models rather than
different peers behind identical instances of the same IP.  Adding both
permanently encodes a redundant compatible in the Devicetree ABI.

If both mailboxes share the same programming model as MT8196, a single
SoC-specific compatible with the mediatek,mt8196-vcp-mbox fallback should
suffice; otherwise, any programming model differences should be documented
instead of sharing the same fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-scp-=
v1-0-c971ecd4f07f@yahoo.com?part=3D1
