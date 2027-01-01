Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773346;
	b=mbCikaZA/EUnGHGbNUB5RT6GNeIpy8gex/Sksu8n59+Op+ZXKoqBP6w9B3ehdVRONBRm
	 fuYUBou2YhNor5tF/nQ2zTXvKbZ7svmMp3e1vq9RqMA0EqIBM/xDrGlbjwA7pxEtJR59Z
	 hKk1r3zXaVpR6cWBVI5wwuZ6U+7u+t3Fx7eELsdql/3CWaLJxQWC1eXGbPMTcv71Mfsdd
	 k0VBs+j0geiDyCNarO6XGPiRpVAMdRr30qP/9wMttz+xKsGi0qZnTnLJKN/GK/w/40OS3
	 M5j4kTB6XO8X7Dh+FqDHxQesPv21g4Vqk/KgwAeyFl6q29sBTa95LsdLN1lpOC8H2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yl69k3mFh5bTMI+ZfxsngG/5Lk58ROO7UM7kkKnP/vM=;
	b=kTHZEXu5UzouLY+jwsch53YmrrhreKCLEoKAAA2+vIUqfdlY+H++ZbdTL+u3e7sMsH5F
	 DrZ68YIwwNF+iGLv9dOBKq16RG3Bqyqe2wfqr53FPPBm7eBIK+FxHiihoKVU3F6IROkEh
	 /4jCc2iG+XCSJRYv6JECyC3U5XPhH7Qai4JA9rT/CTKsUpEUyICt/r7qM8wbg8z1SXZ12
	 JETUE6odjzzuHX6LDSiqfqcvSOfaMmSU8LkwEGpKxgtJI6xF0NtKUQs87YoSKQu/m87Xr
	 bHZmxLf3nNyQZYRCt8iw2CeQf6EH04Vj9oBJ21F0lS2wQNp5CvhEyXgb7TuTpFvg+cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2kCusAj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BF5606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 03:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2kCusAj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8881F000C4;
	Fri,  1 Jan 2027 03:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798773345;
	bh=yl69k3mFh5bTMI+ZfxsngG/5Lk58ROO7UM7kkKnP/vM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i2kCusAjN6Gw00DV3gQDJ/wyEEvAZaq7VSz880tyoS1EywKBNWBriP+l0F5iJi4fy
	 c7uy+azIQvQWcHPA7EtmwNkGmO31yhC8oIonZYpHm7qyKOcLc2hN87ltOPaL3S/Deo
	 ufFdpU9dhtDCkW46phrRLE5vH0/4hGRB2GRGVtyEWny37kU046hus7h18/T5jYwP6a
	 YAE7lSNmRzPLZkOr5E9N/yZOSNxEgWMtzMNIZmVX35sTRFkNMZtzhj9HLq/8MdXtAg
	 AtvkD7EJoL/bDk3eEtp8jeqUfKrioZbxkfe7GSk00SAbztTuXpsMhxOxA6n2ugZ0Xz
	 hrrpFDlIMe2UA==
Message-ID: <sashiko-outbox-294481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWRpbCBIw7xzcmV2IFRlcGU=?= <tadilhusrev@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270101-isg5320a-v6-1-1b6733222110@gmail.com>
References: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
 <20270101-isg5320a-v6-1-1b6733222110@gmail.com>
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
Date: Fri, 01 Jan 2027 03:15:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: stale Reviewed-by trailer contradicts v4 changelog
- [Low] dt-bindings: iio: isg5320a: active-low IRQ conflicts with edge
  example
--

commit ebb336bc01d2063bd453e875be1046abc39f1a23
Author: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

> dt-bindings: iio: proximity: add Imagis ISG5320A
>
> Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
> sensor (I2C), as fitted on the Samsung Galaxy XCover5.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

[Severity: Low]
Should Krzysztof Kozlowski's Reviewed-by tag be dropped from the commit
message?  The v4 changelog states it was dropped after making vdd-supply
required, so keeping the trailer contradicts the changelog and records a
review tag for an earlier schema.

> diff --git a/Documentation/devicetree/bindings/iio/proximity/imagis,isg53=
20a.yaml b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.=
yaml
> new file mode 100644
> index 0000000000000..4671557ba589c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
> @@ -0,0 +1,54 @@

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +    description: active-low data-ready / proximity interrupt

[ ... ]

> +        proximity@28 {
> +            compatible =3D "imagis,isg5320a";
> +            reg =3D <0x28>;
> +            interrupt-parent =3D <&gpa2>;
> +            interrupts =3D <0 IRQ_TYPE_EDGE_FALLING>;
> +            vdd-supply =3D <&grip_vdd>;
> +        };

[Severity: Low]
As reported by Jonathan Cameron on v5 [1], describing the interrupt as
active-low conflicts with using IRQ_TYPE_EDGE_FALLING in the example.

Because the chip holds INT low until IRQSRC is read, an edge trigger can
miss further interrupts if an IRQSRC read fails and leaves the line low.
Should the example use IRQ_TYPE_LEVEL_LOW to match the active-low
description?

[1] https://lore.kernel.org/r/20261213233342.098bbd88@jic23-hlaptop

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-isg5320a-v=
6-0-1b6733222110@gmail.com?part=3D1
