Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918082;
	b=NSZSvANh1K/K0y5duYb710rYLo3oXw0mc4iYSO5MXFL/dfYD6fxCi8FwZFeQsxLsYayr
	 OZWNJL41rhmyh27/ToCEjnP/8CB5XfVLRwhRSveNpXhG8ivxMlmdwDCZuMkFFmwYe7ipt
	 3zydcy1E9XihNJRwLSrM54CLwJ9EVIdEkw0HfwROtuSIkWx/IAd+L9jWAfSYP/AnXFo0w
	 XUsrQJtfrf+x+JIS7yek7McY5O4RFZwsxIdyyrLoEMUSmANZBGtw1w9dZ6QySUvcD3eDe
	 ZqhkbBrQOaZ7oneCmi/0v5nm1CxKY6Vno/WFcARhT+i6JDS7xWw8v7qCtUAmpnWsNsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hTTfxRRuroVuHDqm5ohNyqOT6Yw7CddtTNSqroKoBKg=;
	b=ABfTTGeRzknyww/Q9hB0Fg08bqSzZDfoJCAVKpDUP7clFqFeoXPK+SO5inAacrP/tfb/
	 6/60i54AMvf3EVitYk7ZNwbOaGHrQA9Xd5iZKHYy/WirQV3/1Gg0S49jWpxn3Vs0FYYrb
	 rnNOF87Nko2iWHG3n9X1BLGkLFiKrk6lFttpIf/7yGxKFyozWDfKtB5zawwmXcWKif/Rw
	 BbZzxOlf2WaO4mXL/d2BYwUysVp2/S145wGuu8/P4SnaEsXrIbYcSJUgQOacPO5jZ5jw9
	 AAgIUC8TrVTm2ApBCKgN+jn5wOY5oHAjxAji5k/jmGfkjmqCR3Kh+IKhketIaJa4UeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YD8NEW5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56001606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YD8NEW5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D4C1F00936;
	Thu, 10 Dec 2026 15:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918082;
	bh=hTTfxRRuroVuHDqm5ohNyqOT6Yw7CddtTNSqroKoBKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YD8NEW5tN+JDQEi7jRTEOQZZ76docwK/9Q97gVfc9PEIsQAmu1fhB/k5zQDnC89vy
	 gCRJB5IQn+cHsmUe5GxBDgyT7Pz5IYmS1e3t+p5QUSSCbUSRaiuK1zkg4FXzCdQFg6
	 FiWI2qjSuAsN0371yfaGk7kqzSEXLaluroW9cdfUS/i/wfyfnMfhmxff4ra3213eB3
	 Zlwfv0SdAzeCozOxEU1X228CIbkeUCybt7C5MnuRZbAFPhdoVDaFGHXKx22vK+CqnI
	 YvCHsKe1eLAMBX/kg+00rB7p//ue4ZU2YD/Jp6GQegu3ZMBWp9qeiJ5YUa2Z6RW2V/
	 Xl7osZbKSd10Q==
Message-ID: <sashiko-outbox-261518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 1/3] dt-bindings: net: mediatek,net: add
 the MT7620 frame engine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-mt7620-ethernet-rfc-20261208-v2-1-e714c1853dd7@gmail.com>
References: <20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com>
 <20261209-mt7620-ethernet-rfc-20261208-v2-1-e714c1853dd7@gmail.com>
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
Date: Thu, 10 Dec 2026 15:54:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: mediatek,net: missing interrupt-names
  constraint for mt7620
- [Low] dt-bindings: net: mediatek,net: missing mediatek,infracfg: false
  for mt7620
--

commit a9803a754f0647bf5a72b4fabf742b3787a764cf
Author: Gleb Pesin <dormancygrace@gmail.com>

dt-bindings: net: mediatek,net: add the MT7620 frame engine

This commit adds the mediatek,mt7620-eth compatible to the MediaTek Frame
Engine Ethernet controller binding and constrains its clocks, resets,
interrupts, and disallowed properties in an allOf block.

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Do=
cumentation/devicetree/bindings/net/mediatek,net.yaml
> index 6bbd83c6aaf74..2854cd06f448a 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml

[ ... ]

> @@ -137,6 +140,46 @@ properties:
> =20
>  allOf:
>    - $ref: ethernet-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt7620-eth
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 1
> +        clock-names:
> +          items:
> +            - const: fe
> +        resets:
> +          maxItems: 1
> +        reset-names:
> +          maxItems: 1
> +        interrupts:
> +          maxItems: 1

[Severity: Low]
Should interrupt-names also be constrained here?

The top-level schema allows up to 8 interrupt-names entries, so a
mediatek,mt7620-eth node with extra interrupt-names still passes
validation.  Setting interrupt-names: maxItems: 1 (matching
mediatek,mt7621-eth) or interrupt-names: false would keep it aligned.

> +        mediatek,ethsys: false
> +        mediatek,wed: false
> +        mediatek,wed-pcie: false
> +        mdio-bus: false
> +        sram: false
> +        mac@1: false
> +        mac@2: false

[Severity: Low]
Is mediatek,infracfg: false missing from this list?

Top-level properties define mediatek,infracfg as optional, so a
mediatek,mt7620-eth node including it would still pass validation even
though MT7620 has no infracfg syscon.  The other SoC blocks without
infracfg (such as mediatek,mt7621-eth) explicitly disallow it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-mt7620-eth=
ernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com?part=3D1
