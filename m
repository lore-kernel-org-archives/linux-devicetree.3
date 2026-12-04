Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371448;
	b=TFLnJpgN8Lnkeujl9xzZnkIZffXCEA1DcS66Uh36n0IDMiq8fE4d3ZB4eCy46HQyOYqG
	 wh2OI4nyE2pCgpgz6zkoxuNF8ogS1OTaX+Lol/m3chHQicYzjpyJI0TTxcwhMaWIpSb/1
	 0sj6w+Pp/cccxz1v5q40QM4d3rV/+vI3VfKbXGaixkhY6+sjbJfjUPSnska/8Y2TrIhDN
	 6Crh+eJ9a6tZP8OOzLRn0HhuElKTE463vSZymp96xzbgFirE2PxNDyT2VIZiZI5EvTouo
	 Gvh3wffrDwTctVP8+oBXohgLBN7a53OD+sWn3QEtYIP3dcGcCfWe1CUjHpM/fC4JjqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371448;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pq+isKJyu7My/augsDRElC+OyRlzRPodePyxHA9Ta78=;
	b=TnQbfGCp/f4OdPmgP/EBFrriwlX+fFD6dtYuJC4LymHGnePN/AoJtInf8limLHJO9RHQ
	 vm7arCTbUF37wA211FtUKWJsS26za8Pw/p4lnuczB5asUUTbx8SR2K4PVxZ1Y0bX9RYO5
	 XPpq9KwPUnGh/BKkE+f63TQZhOLwv2hhuGcPWOAOIUIHr2sh06s4Ipbbl2ZJRJaY62hcV
	 xiNDFbb7Sh3iB418j30n8AbSl2DdP2LSOekT/D02tqw5bXEx4PhQOHdL0+YdtAUhRvzHv
	 5nJsdAURdgodzu0mHb1ZgKHL+QjfJUITbN24r8thC4+ycSMkgBtJlG+tzGM73seen6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvuIRuJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B477606A32F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvuIRuJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2AAA1F00897;
	Fri,  4 Dec 2026 08:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796371448;
	bh=pq+isKJyu7My/augsDRElC+OyRlzRPodePyxHA9Ta78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nvuIRuJ6zqlEUfZxWbUuoS0zzV015oTCC1QGlsNkU1BosOJ2yqFoQgpD2DK0w+c88
	 88LwaC30KTnoUGevPza9tjPpay7C2gZbKAEBRRQ+6Q/B5Bjo3rbFMWFdPrrp2ixAO5
	 z8qgBv4dMhuqfeL8DEz4uSg0Xl1al94lIRJk8gIbDQctwYTaPsk5zJG+uDS0lIz8SH
	 T6I0JeHXb3iNmzWXFS1e7HM/0vER0gzHOpGujAfvoq89pJaEwc3G/7bvZax3691wAI
	 ya2cspnQeObRuP5LSsgqTAYzyyAtu5ttd0o+pZBHprUhNkZsrmP0N5XSMRdpRPGqbA
	 isv82JbvscvFg==
Message-ID: <sashiko-outbox-249362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261204075339.4077387-3-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-3-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:04:06 +0000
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
- [Low] dt-bindings: interconnect: qcom,sc7280-cam-icc: interrupts
  before clocks
--

commit 61ba0d9117be4e8de4d760531a3bf432faf63ada
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC

This commit adds the Device Tree binding schema and interconnect ID
header for the Qualcomm SC7280 Titan camera NoC.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-c=
am-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-ca=
m-icc.yaml
> new file mode 100644
> index 0000000000000..2d8bc60dd3be0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.=
yaml
> @@ -0,0 +1,156 @@

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - qcom,sc7280-cam-icc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: GCC camera HF AXI clock
> +      - description: GCC camera SF AXI clock
> +      - description: CPAS AHB clock
> +      - description: camera NoC AXI clock
> +
> +  clock-names:
> +    items:
> +      - const: gcc_axi_hf
> +      - const: gcc_axi_sf
> +      - const: cpas_ahb
> +      - const: camnoc_axi
> +
> +  power-domains:

[Severity: Low]
Should interrupts be placed after clocks and clock-names (and before
power-domains) here, as well as in the required list and the example
node?  The canonical DT binding property order puts clocks before
interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204075339.4077=
387-1-atanas.filipov@oss.qualcomm.com?part=3D2
