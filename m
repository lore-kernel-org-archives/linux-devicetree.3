Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719786;
	b=mKeW+0RIEP9sH7s9Ghxq+d8A0sAAs+htH6Ix1NQVUGCS834v243V5gH44Cr64l7zrEp2
	 99JugY+bndR9dDK6OYaS1Hwg+r4PK3nB3crMcQ68q5+jshoAwb4Bb6x9ol40XbtYFE0Hr
	 0jYdCTEYFYpTPWgpnA9mC6vRRXBQ4whm4RsN+oa545a/3hV2QuvncZx9NTlmGPfRCW+16
	 q+TnRfT8glM+os32CbQ35/Qdd5pT+xni0fF8k0mnicF1Xn0o2W8lrDTnqv6hvGr9FUFEk
	 4RR/rzuN07eEYHTu1+cGTT0oIEecFESA9EExTCFiCTnWc7kICfCNwHbuDzJqhRL6WMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eQeEjpabwf3H4rW96hGdBQd+wrrLrW7AZ5h3MZPrttQ=;
	b=xszaufj3zuLahoFLrYEqS9qVzzIlOb2r+hlLZnPqTk7v7DvH+uQCurFsHEGKgkHWR3XO
	 6EAofeeVfqiVOT0tV4o/E/GK9gzb8YOJGeGpDED/JkSBPVVVZHQLEIg8hJ6bzuysFOGmZ
	 hOI9DFIFhJAnWqonuGCp9LO6z64qM5JzNAVlGzKEVJzw1I7Z5VAjku6PvR+qgqTRDZSOC
	 WSOckek14qBX7UOxDLkgjhna40GLixNVgWtTLapjPdeqEjOJD238dt868iWED3QHqe2KC
	 R4FSVQwmTKdJODZHV+4NoxNnmkyK4E2baKgl5fGVhygpDVMgfp6/puBmwBf0oI9CiKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAu14WZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677BD606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 08:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAu14WZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD261F00A04;
	Tue,  8 Dec 2026 08:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719786;
	bh=eQeEjpabwf3H4rW96hGdBQd+wrrLrW7AZ5h3MZPrttQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IAu14WZI9LbdTU7b8COdgbGlP1/Q10bFCF+0ychu1WX34qW+twU8q1+3X+QPftLNk
	 XQfB3Yot2nHDw4sNMJrQFe0YWY1pjRDQIrP9UUP1MIs98mDU+zrYGJUdAe2aeYKU63
	 zsWPu+hJD8jieCQeI1WaC6HKH5lGJrP4yYzaHua1KYj2Nbe0+R06u0i4cc6DUtcfGt
	 OjZDyjJXDJq/JJq5hzml5aIZhz15ho3r4MDCPCsDb3LK4XaI8dZ7FQTEQ1WhNudu6h
	 08FbCuiLj6qVu5VtflpYHdRTNVlhnhmQ/2vbfWysl6QeFO0gaFNLNqCplhN8AwX/Zv
	 9+TAJp3QYHVBQ==
Message-ID: <sashiko-outbox-256016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: edac: Add StarFive JHB100 RERI error
 bank
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208083558.2658-2-lianfeng.ouyang@starfivetech.com>
References: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
 <20261208083558.2658-2-lianfeng.ouyang@starfivetech.com>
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
Date: Tue, 08 Dec 2026 08:49:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: edac: starfive,jhb100-reri omits clocks and resets
  properties
--

commit db2694c40ecf6f9de8dcfea8d4f7973b7290190e
Author: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

dt-bindings: edac: Add StarFive JHB100 RERI error bank

This commit adds the Device Tree binding schema for the StarFive JHB100
RISC-V RAS Error-record Register Interface (RERI) error banks.

> diff --git a/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.=
yaml b/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml
> new file mode 100644
> index 0000000000000..1f73cf1d03385
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: starfive,jhb100-reri
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:

[ ... ]

> +additionalProperties: false

[Severity: Low]
Should this binding declare optional clocks and resets properties?

The in-tree JHB100 CRG headers export JHB100_PER1CLK_MAIN_ICG_EN_RAS in
include/dt-bindings/clock/starfive,jhb100-crg.h and
JHB100_PER1RST_MAIN_RSTN_PERIPH1_RAS in
include/dt-bindings/reset/starfive,jhb100-crg.h.

With additionalProperties: false, dtbs_check will reject any DTS node for a
CRG-gated RERI bank that specifies clocks or resets, while omitting them
leaves the RAS clock and reset unmanaged (for example, risking
clk_disable_unused gating the clock once the CRG driver is added).

If CRG-gated partitions instantiate starfive,jhb100-reri, optional clocks a=
nd
resets properties should be added before interrupts; otherwise, clarifying
that RERI banks have no software-controlled clocks or resets would help.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208083558.2658=
-1-lianfeng.ouyang@starfivetech.com?part=3D1
