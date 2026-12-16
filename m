Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409802;
	b=I8Ym/M68ShskbVGYV36XWFxQOxCGKtgEq2agWMN3hQlyHf3xZa4grVzU+kfA8C9EOP83
	 eLYOY6dpBH9hngec+dlhdmw8PgfW8tRezqhhnjQhbJkznzKfPvgyDYcSLPB0ZAVTXXML5
	 QglaStXCJwUpojsruapK6mq/GzimF92zMuaZBNrW3NTw52aayGnLo70C6cF46uge8gAtD
	 EHpsKAaFOtelkemxFkhPm9cub9RjHEfqKeUKTdYM1ryjLdbDaRxRbmhUNdpgDULDRjdaf
	 riv+V4dLuRdae+Jcd62pQ9l0iBh1kyNm/Wf5ozIg4R6Q1l0ake3B1+/kHdf+5xDMRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409802;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DWf2PV78EbKx6Bst/pDyVLtXrQHhQ1GQKhXyw0qaCDw=;
	b=KcAbtmMYNqI3/f3Qy/hDWL/8FH6tKA1I11KBCtD3+vZDyrSwyTAuVwzAIuGey/BCi7u+
	 h5z3s/EmbomunBCY0Fsb6SwoKzyBE6HfiDdL0Xee/sNqa0UkbYMbHFs4h5ebbxbr6uSfz
	 V/amsEetw3hAfOqoqxVY5j1OVPS4kjbuxX2Ba0I0vMBbdJfQ1Cw59BzaXSzdZ4QLBuOSJ
	 6hhBoStdP6BhRNfB476fbGgbxOjL1BO9Q1ozrsUND+Us5D5e56nXN1J1JZWVSRZzCnmJK
	 OJQBhMd7xnIoFmj/wQ9v6w6ZxlO0m98R/hQxciLEZsES+Cm7wEa6VNdb8bxUea5niwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJJtrZre;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47DC606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJJtrZre
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FBA41F00936;
	Wed, 16 Dec 2026 08:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409802;
	bh=DWf2PV78EbKx6Bst/pDyVLtXrQHhQ1GQKhXyw0qaCDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JJJtrZre2454ueKcUT0F/3CHvhbwsF8VEwYNZN8IIe6l4USFXzuCE4/5v58b3nMO1
	 QYCrBbjjfPaY87O7Q4aTSMlg6SzAMth3ZWvzukUhxz79d/2uUZhf4Rv0rTl8DoC7rc
	 ZEPMNSjImRLYNLbwzzpNsjPXESxtvJ4nLkUaYxCaOf9KKfAWXGZD5R7fn9IGvpQRB6
	 n4Cozq7Tlk63rHXOxONq+mgBaufWbBFmEqtbvw+MaMc0f2ojfZc4HV3zTvjEQ2C6VO
	 K8BQWCY5nI+w3zkOd5rVPFqaac56M+QoK66x0QBEh6nJ5TOdxa5lfZQGPge6HcgSI4
	 FMcyLiKAzvmkg==
Message-ID: <sashiko-outbox-272513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
 RK3568
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-3-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-3-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 08:29:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: npu: use if/then/else with sram-supply: false in
  allOf
--

commit 9b531ca828a761f46cd2e143a04e4f8e5f10a50c
Author: Midgy BALON <midgy971@gmail.com>

dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568

This commit adds the rockchip,rk3568-rknn-core compatible to the RKNN core
binding and makes sram-supply required on RK3588 and disallowed on RK3568.

> diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-c=
ore.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.=
yaml
> index caca2a4903cd1..a0207b76a71d9 100644
> --- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
> +++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml

[ ... ]

> @@ -75,7 +76,25 @@ required:
>    - resets
>    - reset-names
>    - npu-supply
> -  - sram-supply
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3588-rknn-core
> +    then:
> +      required:
> +        - sram-supply
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3568-rknn-core
> +    then:
> +      not:
> +        required:
> +          - sram-supply

[Severity: Low]
Could this use a single if/then/else block with "sram-supply: false" under
"else: properties:" instead of a second if block with "not: required:"?

With "not: required:", dt-validate dumps the whole node as a negation
failure when an RK3568 DTS sets sram-supply, rather than flagging the
disallowed property.  A single if/then/else block also avoids duplicating
the compatible check and matches example-schema.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D1
