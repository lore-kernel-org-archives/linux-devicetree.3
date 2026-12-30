Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621681;
	b=MLY7o95QILUK3qfN5CkQCzcZ94SP6SSSHhIy9fuASRhqB/RIAoCF1S4l0d4qRYqpyM/+
	 9xhjsod4Nh/F498OjttUCPbCrNoXzKEcAC2bmOp2mpRWIcMcHk4B7Hu+J8kbZifbS8Jwk
	 ZzViIhnBnbgMFsxkw8qF2CdxN9SpnAvlvuXeUm9CTbAWDL67Av9v1ARbr2kBB21lD9TIR
	 +4vH9aqW8bRSOzAReGE0R8vYtD55eY8ibhi8LWc5IyuA+Th/WEu85DSdURLcLkndT9SUZ
	 uhbvqRPOew1VHrz2p4PFGVx1lpkAiEAh12Fjk5jjYMbxU2eHkI6m1OiPMD4Hekx/X4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0WmoGu/O/QmS9dS/e3sOdD2eBgS0I74k1Cnf35Kgo3k=;
	b=QY1c12bgnu7fb/CIpsKIXQdLsaQ/7iZvG5qFHUZnKMtU6aAWfyhdgsIfpmF+QC7gXuJh
	 am1xkIJTXppj12j9iHpd5phpyX62KpmKU4pdn8kLWJ3R1td3B3e/OK+xTEGrkkGojFySh
	 DohXDfeu4AhePuH15l+HtTq9eLwQVgegWdtX2BcMH5lONP9FpPSpgbrMjrArdIAA9dslT
	 It0F4i4qnMGv8xoqboR/DkZcHGfNDH9CuCiqvDSTlkXR/TCyvLBL4OXYqKvnxol6plP7i
	 A5Ul7d1Crc5dbyW5wifgeW8uR7zfwAD0Wgf7LawNJwayALKBYGl8EWHmBjR2t6ZUUiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTYeNcQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF702606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTYeNcQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A949F1F000D9;
	Wed, 30 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621680;
	bh=0WmoGu/O/QmS9dS/e3sOdD2eBgS0I74k1Cnf35Kgo3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kTYeNcQYndcg+/dgCFVjjhdUxMOsMDpuSUg0flgQoIQ0rsTY1OOuHMmzVy8jHN0vB
	 KV7/qaDOeoS0tbsMVJXYE9RZfY8V4/UEdS+4gmXI2zeI4RTyqg9qcge3CBB0HNlKYS
	 GNpZ1/c+BHP598/xEQ76MAl5EesgwYNNm10jeNVmcCkLc1neoIX9Izj6gYgqRmUV3Q
	 nM6DcYx40qgw4xHey/U/ZGeQrVDxJe5sZyt8T0CRRzHJNfzbtAnoOtKf6oY9W00ejq
	 OOfZyIUsRHcnRbHxhzcwgebIJefb35IDhqE7mA4S718oSkZvx/IiRl5mOvWnzUfC/R
	 pBsRKIS/qpJBA==
Message-ID: <sashiko-outbox-292548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] dt-bindings: phy: rockchip: usbdp: Add
 rockchip,dp-lane-polarity-inverse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261230090012.347079-2-damon.ding@rock-chips.com>
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
 <20261230090012.347079-2-damon.ding@rock-chips.com>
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
Date: Wed, 30 Dec 2026 09:07:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: rockchip: duplicates generic tx-polarity
  binding
--

commit aa35b18de7aaa319e75ac64b55df7a466500a905
Author: Damon Ding <damon.ding@rock-chips.com>

dt-bindings: phy: rockchip: usbdp: Add rockchip,dp-lane-polarity-inverse

This commit adds the rockchip,dp-lane-polarity-inverse boolean property
to the Rockchip USBDP PHY binding to invert DisplayPort TX lane
polarity.

> diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yam=
l b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
> index 89efaf005a7b0..25123b9ecb16f 100644
> --- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
> +++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
> @@ -67,6 +67,11 @@ properties:
>        phy lane1, DP lane2 on Type-C phy lane2, DP lane3 on Type-C phy la=
ne3. If
>        DP lanes are mapped by DisplayPort Alt mode, this property is not =
needed.
>
> +  rockchip,dp-lane-polarity-inverse:
> +    type: boolean
> +    description:
> +      Invert the polarity of the DisplayPort TX lanes.
> +
>    rockchip,u2phy-grf:
>      $ref: /schemas/types.yaml#/definitions/phandle
>      description:

[Severity: Medium]
Can this use the generic tx-polarity and tx-polarity-names properties
from Documentation/devicetree/bindings/phy/phy-common-props.yaml instead
of adding a Rockchip-specific boolean?

Commit fceb17ac05e7 ("dt-bindings: phy-common-props: RX and TX lane
polarity inversion") added tx-polarity and tx-polarity-names (including
"dp") with phy_get_tx_polarity() in drivers/phy/phy-common-props.c.
Adding a vendor property duplicates it and creates a permanent DT ABI.

Referencing /schemas/phy/phy-common-props.yaml# here (with
unevaluatedProperties: false) would let boards use tx-polarity =3D
<PHY_POL_INVERT> and tx-polarity-names =3D "dp" instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230090012.3470=
79-1-damon.ding@rock-chips.com?part=3D1
