Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832862;
	b=zyWhVl43fyh83GXAp+nh8fnGV3afK6x1DZw4lHuKlMsncfghJ5mdsS1NW5h8D1/t9+rt
	 rGWOwtOQmFHUvy+TLiXf7epJyeQHxDiTCS+HcbeUYKUoNkJ+477z41Dnzpy4pXO+wBU2e
	 NlQMJ070K9CS0dP7ja1+eEyu0yvYEtLJjYZAkMFCpozHP2mhPEgw1M2qNujd2bm1DVdoH
	 FIuwDmbX6DQWf+tpPHC9sRjnYWabnF1Ta8SD/xtwxfOWqPFVIiiPJsAP6vW6TUwADMRJV
	 uad0W4nAyyppa5iAJAQPMzERmQFU8VMkzmH56OvaIosL4YkJAG/5NMXBJLtAOpulBuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K+UoVPrfuexxsjZfvlS0MFL811KNfbFAlF0pThJxNJs=;
	b=Rl9LhGhe5eyl+6fSMc+XU68ZISLzQyowyTWNjzzexXvI+sNhPWoWzlxMXyVCNab7odqC
	 rkqO9IQe037klPoVEGMuLN3S+Opd5GpTUTY0SkV6LBzA0b1hGzU6sCOKRDEGUW87pyM/Q
	 e+iQ8sy+9E/eALcnc4vZvG2B0hWvMAz8zYN0Bxx5YvU3giwKKCWFOZ5vACKLOrUCIZmLP
	 Jvt+SPCxyH7XHdXlwCMXp3ws/9DiOGKhAUEGENdssWX8rwndZx67e9NsSjPpOfBsQc5Fn
	 7zgMp24pQXjx/Ty3UX43NittnUNvy0iVSszPBFaNoeTFep+Kc7ueLriayTkTGjbfT6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcT1SvZu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D3A606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcT1SvZu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45531F0092B;
	Wed,  9 Dec 2026 16:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832862;
	bh=K+UoVPrfuexxsjZfvlS0MFL811KNfbFAlF0pThJxNJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LcT1SvZupxCcjdWiDhZoWM+kPmUIpUEP/p4rd8sBGpu0m8r5GCar2aOtU1cKYAVS0
	 fSsLCeYSv+gDuG4KtD3Yj9zIx+Z7UXS+OScXJA7I7wSSchGMp9BFg4XbndbNaj/N3g
	 cYKKrWPCLYwMH51v0QZZYtw8x/Xb+ri7QideAAdQoTIbCUwPHihIaPEG3SjY2wp+lX
	 z+7MX+yl/G0uPr6rk+Bualf75En/bRtdP9LTwioyQ7dr+1jV4647E5LL6b4wyVltMw
	 MDrL4amwEiZ5FBBDfkyoDl/6iEudakLOHGAUFktVoALnGym9iHvSJaJuaAbSBr9tz6
	 fSsNQGy/yjbHg==
Message-ID: <sashiko-outbox-259154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 1/3] dt-bindings: net: mediatek,net: add
 the MT7620 frame engine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com>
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
Date: Wed, 09 Dec 2026 16:14:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: mediatek,net: missing interrupt-names
  constraint for mt7620
- [Low] dt-bindings: net: mediatek,net: missing mediatek,infracfg: false
  for mt7620
--

commit 36ef8438968a3f631f0d854ba4ef7aeb02781eb5
Author: Gleb Pesin <dormancygrace@gmail.com>

dt-bindings: net: mediatek,net: add the MT7620 frame engine

This commit adds the mediatek,mt7620-eth compatible to the MediaTek frame
engine binding and constrains its clocks, resets, interrupts, and optional
properties in an allOf conditional.

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Do=
cumentation/devicetree/bindings/net/mediatek,net.yaml
> index 6bbd83c6aaf74..ef8e98f3e9144 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml

[ ... ]

> @@ -137,6 +140,47 @@ properties:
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
> +          items:
> +            - const: fe
> +        interrupts:
> +          maxItems: 1

[Severity: Low]
Should interrupt-names also be constrained here?

The top-level interrupt-names property allows up to 8 entries (fe0 through
pdma3), so a mediatek,mt7620-eth node with mismatched interrupt-names will
still pass dtbs_check.

Every other SoC conditional in this schema narrows interrupt-names to match
interrupts, including mediatek,mt7621-eth (maxItems: 1).  Setting
interrupt-names to maxItems: 1 (or false if named interrupts are unused on
MT7620) would keep it aligned.

> +        mediatek,ethsys: false
> +        mediatek,wed: false
> +        mediatek,wed-pcie: false
> +        mdio-bus: false
> +        sram: false
> +        mac@1: false
> +        mac@2: false

[Severity: Low]
Is mediatek,infracfg: false missing from this disallowed-properties list?

MT7620 has no infracfg syscon, and the other SoC conditionals without
MTK_INFRA (mt2701/mt7623, mt7621, mt7622, and mt7986) all set
mediatek,infracfg: false.  Without it, a mediatek,mt7620-eth node with
mediatek,infracfg passes validation even though the driver ignores it.

Other inapplicable properties such as mediatek,sgmiisys, mediatek,hifsys,
power-domains, and cci-control-port are also left allowed here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-mt7620-eth=
ernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com?part=3D1
