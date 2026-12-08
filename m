Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753307;
	b=fzOa7DLawS7S6bbo1b2ESv+A73tTSmhu10mlPQE9pbpY+noZn8WADtOghm1eC8TunbY+
	 DA5XSu1FYaXL8Q/goNUcXlvDueFEe4CRtg3p29wvYmz1m+PAvYE7PHz1cMl4AAIqNFAkY
	 BLskDWhjcbhyWhDMUROCGKMTFOm57pYE87Cy9ylj2BIrdueVed64RhMHnydOfOWepfi0p
	 8sbDYmyuzu7RCDkZZAyAfIvLsuf8lALGvzt5qCzTmyBn8qnzUDWMs0RmNEVGSw9WjJJy9
	 IITZSWXJiCy09JFc8fsHbsaGIbNzlV6/YquOTddNm1rS0/tt5r3DPH/AtWqof9jMMTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IMUK06959Lwm3zJNSsp/fDstDjMZ4xViCteNTJ9A5kE=;
	b=rQycFAmfJB/P5x+GIP7FHUrUoH1rGfEpibS5yFOpc5SrrzA8ZLx7GTxgdibf2EdDtbLh
	 lX8vNGb4xOUbzBNDxnqBSlkYhk2KKsfLupFxRVo6qZIDr/kO9E5zaMwhf+u4D6z8WEvQY
	 QXBUldE5xiwFg048PCXrO/klQzs4HiiB3plvr6S8iQkswA9ACbAibXoHg3F3xr8cUUN0G
	 H0l4LYhFI4mUt4U8w23L4IMkhzjHCxfJxsXskIFYR42PcQlFnMoKYH8I4K5zwu3rXWIPX
	 CmaHM9nfzqNDMdh+U/JiT8GuCPpfW1sPrMBk1NkKuPqxvcheD2R540rGrZL/EzkxRXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIhFN440;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7088606A333
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 18:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIhFN440
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1A91F0092B;
	Tue,  8 Dec 2026 18:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753307;
	bh=IMUK06959Lwm3zJNSsp/fDstDjMZ4xViCteNTJ9A5kE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PIhFN440SxKfvNZtN7JBkeOAHA+3+0ZPvEYKMrc0qCh67F6CCIZRVxNOFS0lIWJd/
	 u2Tq+kQk/5Pb6s1pHUXlgAiSlKm3LbLIi756KC2nafyfIQgj9X3e+lhhIIGkIQvLsu
	 Su6VEYSjS8u7xPKwoOgxB3yhzxih7XKkiy4xjHJ0dvhq3ZfJNYjZstnzyYJAyG6er1
	 oPVHt36sMuRpwDNlRgpipg07AoizIIpXlx4SNiAud3IBdBm0qw4e58RaRmm9sPs2CU
	 JsXggHJFexMRcHDT/m9PIMAiWt0aM2QkSc8YroKaHzJM48+1XMBUxEqXb0vro8PKFc
	 1xj9Cc4izeaaA==
Message-ID: <sashiko-outbox-257223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/27] dt-bindings: media: add Arm Mali-V76 VPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-2-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-2-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 18:08:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: media: arm,mali-v76: interrupts listed before
  clocks
- [Low] dt-bindings: media: arm,mali-v76: resets description refers to
  driver behavior
- [Low] dt-bindings: media: arm,mali-v76: unused label mali_v76 in
  example
--

commit 681769325308ecf69ad53a6e37ffd02e24ca1b9f
Author: Charvi Mehta <charvi.mehta@arm.com>

dt-bindings: media: add Arm Mali-V76 VPU

This commit adds a devicetree binding schema for the Arm Mali-V76 video
processing unit.

> diff --git a/Documentation/devicetree/bindings/media/arm,mali-v76.yaml b/=
Documentation/devicetree/bindings/media/arm,mali-v76.yaml
> new file mode 100644
> index 0000000000000..2ac4934ddaf4d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/arm,mali-v76.yaml

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: VPU core clock
> +
> +  clock-names:
> +    items:
> +      - const: core

[Severity: Low]
Should clocks and clock-names be listed before interrupts here, as well
as in required and the example node?  Devicetree binding conventions in
Documentation/devicetree/bindings/writing-schema.rst and
dts-coding-style.rst place clocks and clock-names ahead of interrupts.

> +  resets:
> +    description:
> +      Optional VPU warm reset control. Platforms without this control mu=
st
> +      ensure that the VPU is released from external reset before the dri=
ver
> +      accesses it. The driver performs initialization and recovery resets
> +      through the VPU's software reset register.
> +    items:
> +      - description: VPU warm reset

[Severity: Low]
Can this description be rephrased in hardware terms without referencing
the driver?  Bindings should describe hardware rather than device driver
behavior per Documentation/devicetree/bindings/writing-bindings.rst.

Stating that the reset control is optional is also redundant because
resets is already omitted from required.

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    mali_v76: video-codec@6f030000 {

[Severity: Low]
Is the mali_v76 label needed in this example?  It is never referenced,
and scripts/dtc/dt-check-style in strict mode flags unused labels in
binding examples.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D1
