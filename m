Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597548;
	b=CD8kXxOxGFFtRtBW75As/U/3Af7NSV7FtCdots3hyuPuGTMauaAvm92jSrDgGuCVA+Aa
	 aGNvhoCY/7v8d0DJbFEaiDa12J24G/kKfeifFzrbbrfx6dblQeCsugnN+rOBFVbYvVH2U
	 OAdU8kooQpGhYz2MjDKyutCZmFyy+yjPld87P0gJuJHjaUC+qrK4imOkwPyBlfY0YdFij
	 QMLhLPTMx6SrA8oLIfvGnjpxsu/Zk8uJvG71xWBYygTcmo/rTHQRUVb8h4vNwMBTNuK6A
	 BzRQvzlZQq+jY6ggjq1MZ+qv8MwJKT2PNMI9nekDYnY+Wxv+EchqY7e1sj9KTDm033g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cfbaXjhA1qPZCXrl8F69QJPT3y7ev5RwGlYf2mGgmu4=;
	b=ZgWN43AkIJXM5V4lvjT0ePbjBltLJm5UkbkZaRVkUEGIJbVbvBLQd8Go9dHt4f0/KD2e
	 dPE2YQd90lOMd3F1kDxXkq3m5EJBK78Gi1GIzs2ACTlQVWg1fOJ0vBIJu9TJMh1A/ZWdv
	 EoHPWVG3A0YoauqxmmyPnPRvXO/NjdnkNR5c1XUPxDQqQSFcw4dDIW5GvG2c3SPF3z+ze
	 CmysrXaMFdZgfqszmGAkdtxS1M8W/nulExvIH0Mn47CBU85Q9LUS1PYwZPm4H/+ihbOPX
	 AJAED++HEVA2id20e2kdKwbxm0gBz6QYgYIToVYfVlgE+FPWNAc97i92L37MY1cp96A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4Jy5YeI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43815606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 22:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4Jy5YeI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5951F0093B;
	Sun,  6 Dec 2026 22:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597548;
	bh=cfbaXjhA1qPZCXrl8F69QJPT3y7ev5RwGlYf2mGgmu4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y4Jy5YeIWAdxOy05mI6QCyFYKiHiMv1G6DbGo58wKECRegsJM4wVxVefop1tJR/jW
	 KekmsRslvy6A13ZPpcYul2Fb3vWOw4ZhC1VrVQIxhsaY2j6BV2Hi67U53LrIu8nFX9
	 U5jlraPHeyN+sfVAX9Ln1KtEuxQmx4A/Np0PZa7/ufg/LG3Ty5AEPopSxwhRO5BoA2
	 QBiKeqpMd2ebhfmRQm1fPlRtmgb2yWdmgkOJbBHDIegknQxUT+z8aoVKDkwxuyyV1W
	 wWv98fjE2IKfp63uslWtKijayfICU7s1Pt1qwh+DCCY4REgZD2bdg25/ycu1TU9/TL
	 8qMTS7K0AX7IQ==
Message-ID: <sashiko-outbox-252978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Gorlas" <michal.gorlas@9elements.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-umac-v1-3-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
 <20261205-umac-v1-3-0796aa6e51c7@9elements.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:52:27 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: define shared use-ncsi locally instead of
  common schema
--

commit 64ca7fbf8bf4b9236398ebe24531e0386f1fbffd
Author: Marcello Sylvester Bauer <marcello.bauer@9elements.com>

dt-bindings: net: add HPE GXP UMAC Ethernet controller

This commit adds the devicetree binding schema for the HPE GXP UMAC
Ethernet controller and its MDIO bus, supporting both external SGMII
PHY and NC-SI configurations.

> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Do=
cumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> new file mode 100644
> index 0000000000000..9cde099faaea9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> @@ -0,0 +1,156 @@

[ ... ]

> +  use-ncsi:
> +    type: boolean
> +    description:
> +      Whether the device should use NCSI. Only one of the MACs can
> +      support NCSI, and it requires a physical connection on the
> +      board to be present. This property being set implies that the
> +      physical connection is present and should be used.

[Severity: Low]
Should use-ncsi be moved to ethernet-controller.yaml instead of being
defined locally here?

Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml already
defines the same generic boolean use-ncsi property and also references
ethernet-controller.yaml.

Promoting it to ethernet-controller.yaml, like commit db2d2de1c2a8
("dt-bindings: net: move ptp-timer property to ethernet-controller.yaml"),
avoids duplicating a shared property across individual bindings and lets
this schema keep only its device-specific description.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-umac-v1-0-=
0796aa6e51c7@9elements.com?part=3D3
