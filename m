Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448715;
	b=xiMjqw3F9nHQx/UkgAhF9b8PNkEs4qsZlje7WSSFN0C94YuU/dvBJZoD5DvT91mcOGX1
	 VzbqN1jIRpTiQvGIHNEz16kLGmAO0sklylZTxLMNku37NEzrk1Yw1G9mMr5KBIgOb4ztQ
	 n54CQHmyIZloIrWn0dJW7VaB9TcWXLJAxauzLz6ug8BFC6CDOEcQtAFr6cpaoI7x8wZ3f
	 IBUbW7sDVp3hefp6y9hzysLqiDUZMr5PsnPp6rviKMgBXEG+KZpp6rcCYgZejBk/avA+e
	 zsj+95ck3LXhu5M0AY8GR2xnsYxFodwY/Am/MAIl65hO5t08P3Y9eww+Lcer5zJFOZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BenoPtH5J6d3S6RGFJXdKM7Ud7WfMJqatUXy9Yp1lxg=;
	b=OMzNGaD060tEfVswR/wwofwELjPI0JpNntO4srggxn132gaZOZJGOEbelNbQBAJtdlaF
	 moCoIEHFWupAh2uTZmiA/b8l1o3jFcKBA3a92BwHXYCJdf2V3VzUj8IukrNP1c4m4l0dp
	 UgsOkdC7zmrPBIiKC5+0snNLB7j8Od+Kl0m1Bn4J/KVa0YjrdoQvDNA8UYeyjNOIzKDVa
	 ptoyVEMemw10V46XVkVcI4cOKY5vFSv7tBX41KFxqr/iRLFZn/FOuNTrKU3HWTlzbVTwk
	 d8nVg60EMW1ziCFOCuf98ygRh/WJbQ0cNaV/nJVoa1Oi/eKMSJYPaZn8RlKqja4A42w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBBqKIiB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E169606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBBqKIiB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87391F000D9;
	Mon, 28 Dec 2026 09:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448715;
	bh=BenoPtH5J6d3S6RGFJXdKM7Ud7WfMJqatUXy9Yp1lxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KBBqKIiBmoNci7P3ckhpCB4m/6JyyTyI6H46+wtw306stmAZE+vNYYCQl5yg2De9u
	 SssBjsgGz7pM548bdMDJc6lVCvrS85mL1GIDlmvqK1r1M9tUv+7NiXZaIDP0Psv+sd
	 WU0mEGgJ5X9mhzVV2fVkHwfhQH+J3NHftD91oOk4l6CWkhhAuIyXS3Egq9RRLZ0G8p
	 Cuzd69UUEkxu43ilS8woOvWuLUZ0xAooEsAfFvWqNMvNBcac/g4ZVoj1lxahOw8j5T
	 SfKhvtkF8pgCe28aki5f9ES5lvXMzqJeLTxEGZcRTHt88zczNpaI6ujBVuPB5I56zJ
	 MpFLmbfnEfmwQ==
Message-ID: <sashiko-outbox-290177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: i2c: Add HiSilicon Hi3516CV610 I2C
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Yufei" <lyf98405@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b4-hi3516cv610-i2c-v1-1-73099003ab35@gmail.com>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-1-73099003ab35@gmail.com>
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
Date: Mon, 28 Dec 2026 09:05:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: i2c: list clocks before interrupts in Hi3516CV610
  schema
--

commit cde5303f3c9bc6d9bf781e4874dcbbeb799032f8
Author: Liu Yufei <lyf98405@gmail.com>

dt-bindings: i2c: Add HiSilicon Hi3516CV610 I2C controller

This commit adds the Devicetree binding schema for the HiSilicon
Hi3516CV610 I2C controller.

> diff --git a/Documentation/devicetree/bindings/i2c/hisilicon,hi3516cv610-=
i2c.yaml b/Documentation/devicetree/bindings/i2c/hisilicon,hi3516cv610-i2c.=
yaml
> new file mode 100644
> index 0000000000000..f5a705031f1c9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/hisilicon,hi3516cv610-i2c.yaml
> @@ -0,0 +1,58 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: hisilicon,hi3516cv610-i2c
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - resets

[ ... ]

> +    i2c@11060000 {
> +        compatible =3D "hisilicon,hi3516cv610-i2c";
> +        reg =3D <0x11060000 0x1000>;
> +        interrupts =3D <GIC_SPI 15 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&crg 22>;

[Severity: Low]
Should clocks be listed before interrupts in properties, required, and
the example node?  DT binding schemas follow the canonical property
order (compatible, reg, clocks, interrupts, ...), placing clocks ahead
of interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-hi3516c=
v610-i2c-v1-0-73099003ab35@gmail.com?part=3D1
