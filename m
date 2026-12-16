Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429930;
	b=wCslZzAGET79wrMQsd6U7i5nqQT8Uk0JkcJY8BAWJwEv/RseWZV+2QEVuz2UnyZtQMj2
	 FXMoFeLH7n8zPKBPeiOWUhQrEOcCcQ9q4c3CTMyfnnxGwuLRO1pXJHAil2BKlLT+i99zT
	 5nOU9hWdKwfIljrWeBLe/GRWDQ1/nDxlOly3czkW8A4CbvOGyQlFdmp3uDf4xUhLs7kI4
	 VpdZL7ORxMU8MoWeomgqTELXryOeDew5AD6dkokOAdi4mDDSMoH0FZGxOp3m7rGRELuzL
	 FMbOjCQLKf32dkvjnavk8hWmqh6/ZzjxvSti9Vq8cSb4Hse426wqFSJfWpkWR3N+vtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WjviVPWZX09Dc34OH8KCtg6RMgGMUMdfZK4zxw3hJgc=;
	b=YzebuZ/6xnn1No9vpjw4MxKN1IGIj6wPA98faQ/SD1V3gLcBkuEUfcrbC2l8s6bmfSK3
	 heJlOjjjeOn4S1djKA5zdU1LT151WPXouYR0frFNwssq8aa4QHdPSSwcfhlJjiL0zBBE6
	 PvX8tfpKpDeXu4J0RTpjmnLWYeATeZ8zecEaCqXiHwfqNYk44QseexvyMxOnTI9W22hQ7
	 lmB39CO8FOdo3KsX904v6U91nlERPy5ND08buL9b4WMxQIPGcQ0LtpMvYut7PizhliGXF
	 S9n0ez9GLfnqhiGzWoaD2VjJnYdfiET0pSzPLLONLQ6NFW6CWu0lE55aGgoBinqHojw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7QPX85w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83853606A682
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7QPX85w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008261F01569;
	Wed, 16 Dec 2026 14:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429930;
	bh=WjviVPWZX09Dc34OH8KCtg6RMgGMUMdfZK4zxw3hJgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W7QPX85wyvoV5QCNwq8IqfUOoSwRzVXBGhz2LjEDKZyE6P0kgu9SQPJfgKOHPllu/
	 4SQQskNLT1+xufwl4pjR+o5gl4Gfd16Hlm1oIWeyEY6+hEyEUQ4BEt33U7drwFUhfp
	 0W7F7BL/hH78M6RwyJ8qmAZSJMohZU+k7Blr3JL7Ko7sCiNxTQT5dA+h6z1tnk+PSU
	 aF3g5uJsHgfFIbp6M3I3c30LlwPfdT4luChenT1ychFqTUatiMXS8mN+oQmTpkAOeQ
	 TeeykkXhc/j7WIC5liEkMBouBQk5zU6ISFk2CeiB6LhSp3iIvcAHt4k9LS9RrxUrBn
	 ZoKQ5rAH5KePw==
Message-ID: <sashiko-outbox-273156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] Bluetooth: dt-bindings: net: bluetooth: Add
 BCM43752
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weihong Guan" <weihong.guan@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216135757.2179563-4-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-4-weihong.guan@gmail.com>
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
Date: Wed, 16 Dec 2026 14:05:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: bluetooth: bcm43752-bt fallback bypasses
  reset-gpios check
--

commit 2f360b1c6018b6db587d1295e854ca7eacefbc57
Author: Weihong Guan <weihong.guan@gmail.com>

Bluetooth: dt-bindings: net: bluetooth: Add BCM43752

This commit adds the brcm,bcm43752-bt compatible string to the Broadcom
Bluetooth binding with brcm,bcm4329-bt as a fallback.

Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.nl/
Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetoo=
th.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.ya=
ml
> index 612d21123aaad..a0bcbad34524e 100644
> --- a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
> +++ b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
> @@ -17,6 +17,7 @@ properties:
>      oneOf:
>        - items:
>            - enum:
> +              - brcm,bcm43752-bt
>                - infineon,cyw43439-bt
>            - const: brcm,bcm4329-bt
>        - enum:

[Severity: Low]
Does pairing brcm,bcm43752-bt with brcm,bcm4329-bt bypass the reset-gpios:
false check in allOf?

Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml:allOf
  - if:
      not:
        properties:
          compatible:
            contains:
              enum:
                - brcm,bcm20702a1
                - brcm,bcm4329-bt
                - brcm,bcm4330-bt
    then:
      properties:
        reset-gpios: false

Because contains matches brcm,bcm4329-bt anywhere in the compatible list, a
brcm,bcm43752-bt node with reset-gpios still passes dtbs_check.  If a dts
specifies reset-gpios instead of shutdown-gpios, bcm_serdev_probe() leaves
bcmdev->shutdown unset and downgrades oper_speed to init_speed.

Adding maxItems: 1 under properties.compatible in that allOf block would
keep reset-gpios restricted to standalone legacy compatibles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216135757.2179=
563-1-weihong.guan@gmail.com?part=3D3
