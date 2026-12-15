Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331398;
	b=oLQBloLeNWpi6o8jkaEJf8nhgiSg7hVj0pGOKueZ5926VDp2ABNKuTsmYDZu6zmeUxXy
	 8BSTfmWc1CG5xwzO0IEGTWxXWFKFjp7oE6iaDgk9L8T2/GBm6zQ10Z56MABlcU+0jI40v
	 R73I8KRk1jZKGVLFS2OQ3RUVkgqKQlc1xR0PjPIYuIt+3a91QPE6bHNTX1aMb/YsWgQ3y
	 h9jawssr8sdo/890H7FGAiEuI81/dMQeYDQa5VVYabd+SxqbQ5LvgmO37tIR3FZwVQC3R
	 fYdCyJOMllWy1mP6e1iotZ/JeCv3rTP8TsmmFsSTsXvqDTDL0RFGegQ6bf3NSVbtZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xbc8RHWq8w/w1k1xoVsebPBsBE6+myfQZss5JZvrBFE=;
	b=LXvX3W3pZt2fD1Q+XTRhJXJxIZyNgimUW3Q6FVxxXhfgR6uCWpNUgwQJIt8ihzrU63pE
	 797DfMS4KeoaBmLzF5JBw0M/uPD61NvsDkhXtjfprD2/xxvwfISPQ7Yv4PlRtDR0CFNCo
	 BbfRGVZC83sFDuQEwNXgbYt4WU+LeSh4UE2ClmBMVzi5pRsv58138A6631lMfmlbAEtjz
	 CVXVeEt1mHfW9f2Dqickkw/OgCIxPIQlmXm5t91yIe+LknCier+8DkGSvrx1HWn0+nJMe
	 upvsA/XHzm6Cbz9cv5Gbly8cta9pkLAaKuOUZr48O7e2mMzgjakNCBUU5Bt/uGklR+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nri+BZRs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D77C606A68E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nri+BZRs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E120A1F01564;
	Tue, 15 Dec 2026 10:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331398;
	bh=Xbc8RHWq8w/w1k1xoVsebPBsBE6+myfQZss5JZvrBFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nri+BZRsG6AriDNuHwqGtI1CIbk+tbBaMTHYOT2YZvRrTfsJOjUDcX0OtQ3P/N1Gk
	 UmbswHItTc2FryPDWkXXESyq1coGeQTy4vfDs05SRtJ+qXifS29PhjuQpkNDpx5obu
	 am4a+JB9YesSfFn7YpPPcHLBn9yKy/Px+fW7N7AQaCzA+SrfYoXLgSOUU/f98LSwzH
	 1pBYEtg9pZqFlx3kR14xQbJGHyWGHhg4OlOY43nVp1IRHe35vAi97IH1NT3sSJUx88
	 IG0KPMEZCxXq9/cK4rhTV+MInfBcrqFN1qcdfuZI6/dJQmo7c6b8HIx2Xyj8XUV5Fz
	 Q701BSc6wPITA==
Message-ID: <sashiko-outbox-270404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v30 1/3] dt-bindings: net: Document Motorcomm
 YT8824 PHY package
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214104254.2019202-2-kyle.switch@motor-comm.com>
References: <20261214104254.2019202-1-kyle.switch@motor-comm.com>
 <20261214104254.2019202-2-kyle.switch@motor-comm.com>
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
Date: Tue, 15 Dec 2026 10:43:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] MAINTAINERS: adding co-maintainer to MOTORCOMM PHY DRIVER
  without Acked-by
- [Low] dt-bindings: net: non-canonical property order in
  motorcomm,yt8824 example
- [Low] dt-bindings: net: missing child reg maximum in yt8824 10g-qxgmii
  branch
--

commit 1b7e84362fde431a6c45d4c13d1156c1a2a954ce
Author: Kyle Switch <kyle.switch@motor-comm.com>

dt-bindings: net: Document Motorcomm YT8824 PHY package

This commit adds a devicetree binding for the Motorcomm YT8824 four-port
Ethernet PHY package and updates the Motorcomm PHY driver entry in
MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml =
b/Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml
> new file mode 100644
> index 0000000000000..8b547e1be6343
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml

[ ... ]

> +  - if:
> +      properties:
> +        motorcomm,package-mode:
> +          const: 10g-qxgmii
> +    then:
> +      properties:
> +        reg:
> +          minimum: 4
> +          maximum: 31

[Severity: Low]
Should this 10g-qxgmii branch also cap child ethernet-phy reg values at 30?

In 10g-qxgmii mode the four member PHYs occupy base through base + 3 while
the package reg is base + 4 (at most 31), so no member PHY can reside at
MDIO address 31.  Without a patternProperties constraint here, the
inherited ethernet-phy.yaml range allows an invalid reg =3D <31> child node.

[ ... ]

> +        ethernet-phy-package@9 {
> +            #address-cells =3D <1>;
> +            #size-cells =3D <0>;
> +            compatible =3D "motorcomm,yt8824-package";
> +            reg =3D <9>;
> +
> +            motorcomm,package-mode =3D "internal";

[Severity: Low]
Should compatible and reg come before #address-cells and #size-cells in
this example node?  Documentation/devicetree/bindings/dts-coding-style.rst
places compatible and reg first, ahead of standard properties such as
#address-cells and #size-cells.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0675dbf094ac6..482068f54184b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -18931,8 +18931,10 @@ F:	drivers/net/ethernet/stmicro/stmmac/dwmac-mot=
orcomm.c
> =20
>  MOTORCOMM PHY DRIVER
>  M:	Frank <Frank.Sae@motor-comm.com>
> +M:	Kyle Switch <kyle.switch@motor-comm.com>
>  L:	netdev@vger.kernel.org
>  S:	Maintained
> +F:	Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml
>  F:	Documentation/devicetree/bindings/net/motorcomm,yt8xxx.yaml
>  F:	drivers/net/phy/motorcomm.c

[Severity: Low]
Does adding a co-maintainer to this entry need an Acked-by from Frank?

This section also covers drivers/net/phy/motorcomm.c and
motorcomm,yt8xxx.yaml, and listing a maintainer here grants netdev pw-bot
patch-management authority over all files in the entry (see
Documentation/process/maintainer-netdev.rst).  Because Frank is still
active on the driver, adding a co-maintainer should either carry Frank's
Acked-by or be split into a separate MAINTAINERS patch acked by Frank.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104254.2019=
202-1-kyle.switch@motor-comm.com?part=3D1
