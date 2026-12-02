Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222120;
	b=AmcbUpszox+vc1LNReFy8FsIhRuxbRjiBOaAUKmn8TaJtaJ1ojs2LMUfLcxGFLwJOcba
	 QmFXzk4wm7lZR7vESpA2+F9yRfnu+3udw8sQrlBFUllqkMlSGjzyFguP7f1ZQ4nZ96Qb+
	 Ljyi7Gz5yi/DzK1exiLAJrhP92iGvKKhdSv0yFjg6uVtjdDj/pxjYnC8O5iz2zuJgo8Lj
	 a6isMRMHpRAvMSSNmar7iP2Fha7kRTmMGrk5Ca9fd6fRcV37H4m2S4scLlLddfyMexdG8
	 cmaarcIw0VJASP4E9eyEDR2SLvzs/u43YJUNj8b9uXMxH3Af4oJCkDgp94GCnx0nrkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222120;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ochz2RQX22EH2sgmFHWJophKQL9fIqNZgDmN2MycCGw=;
	b=U107s+74Hhj/8IYPzM1AxgnEEsKcD611wJuDm4aWRF3A9CgPrDH0L4iir4rI7WRJy/hU
	 C+ut4cD75/GUxZ8vhpB+HePn3iDpliDinqNCTC1c8qg96gF1jCPNnKX/goPPOyZUke97F
	 Qi0WZd8jCkF2BE6PfnvyKqqE+fSX+nXH4sUOHKMdaycUUx/wK90Viu60G4hSPoWgBW7Db
	 /0INr4JaC6kWwFIsFET3ue0hsraWgBQ5x7W+w91VUYJwXPgRY047EJVft3Jv/5K/jeUxm
	 Doq16hmXTIcoO145tMOtdZL4Tjc/J6iuGuiPgqxqWTiUHVi1x4fKrMdMom7Eb0CV42g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCV+Bydh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A128C606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCV+Bydh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707271F00927;
	Wed,  2 Dec 2026 14:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222120;
	bh=ochz2RQX22EH2sgmFHWJophKQL9fIqNZgDmN2MycCGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gCV+BydhmzhiRfVAaTOlwgi3oL/Z6upnUI+XqCQf5Ix2otDw5gXqd5xMW/Pf1+Hyq
	 VWXG4Zi3LEK4UR6k2QarVHg1lxh3Pb4LydzlP5sIZKQ9YuGW0d8s/siZ8LZtKuw0Jl
	 pG36ck96rPbk9+efnFNPDIvTLRxGnTOmC+cbp7hVsPWiN66pejsHqA+aUFkCZmKYmm
	 +dJgum0v1RFiX2/qD119EMH3z4uT+35XY4qGCuiI7PBWwgADUfWGYHHNsjLNyS219r
	 oQyXx7pd9SDS6kuAfSd8/rrEhGd58xV9+X6sVbQPPukmhCzLgum4f9hK3Yd1F3sRPd
	 rUjNXp0kPT5DQ==
Date: Wed, 2 Dec 2026 15:35:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: mailbox: add Marvell MHU
Message-ID: <20261202-greedy-ubiquitous-muskrat-0d42f9@quoll>
References: <20261201112804.92793-1-paul.cercueil@bootlin.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201112804.92793-1-paul.cercueil@bootlin.com>

On Tue, Dec 01, 2026 at 12:28:03PM +0100, Paul Cercueil wrote:
> From: George Cherian <gcherian@marvell.com>
> 
> Marvell Message Handling Unit is a mailbox controller present in
> Marvell OcteonTx and OcteonTX2 SoC family.
> 
> Signed-off-by: George Cherian <gcherian@marvell.com>
> Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---
> 
> v5: Add a marvell,mhu base string, since the MHU units in the
>     OcteonTX/TX2/CN10K are basically the same thing, or maybe even the
>     exact same thing.
> 
> v3-v4: No change
> 
> v2:
>  - Fix binding path in MAINTAINERS file
>  - Move MAINTAINERS entry so that it's in alphabetical order
>  - Fix formatting of DT example
> ---
>  .../bindings/mailbox/marvell,mhu.yaml         | 63 +++++++++++++++++++
>  MAINTAINERS                                   |  6 ++
>  2 files changed, 69 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> 
> diff --git a/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> new file mode 100644
> index 000000000000..43f1d5fa5b4c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> @@ -0,0 +1,63 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mailbox/marvell,mhu.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Marvell Message Handling Unit
> +
> +maintainers:
> +  - Sujeet Baranwal <sbaranwal@marvell.com>
> +  - George Cherian <gcherian@marvell.com>
> +
> +description:
> +  The Control-Processors Cluster (CPC) provides Arm-platform specification
> +  entities for managing the system. One of the CPC processors is the System
> +  Control Processor (SCP). The SCP is responsible, among others, for booting
> +  the chip, clock and power initialization, controlling power consumption
> +  through DVFS, monitoring temperature sensors and controlling AVS. The SCP,
> +  as each XCP, contains mailboxes for software-to-software communications.
> +  Mailbox writes cause an interrupt to the local XCP core or to the AP.
> +  This driver exposes AP-SCP Message Handling Unit to the system, providing
> +  the mailbox communication mechanism to the system, with the intention
> +  of plugging into the SCMI framework. It is designed to work with Marvell
> +  OcteonTX and OcteonTX2-based platforms.
> +  The mailbox has no other usage than SCMI communication. In case of
> +  configurations running without SCMI support it should be disabled.
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - marvell,octeontx-mhu
> +          - marvell,octeontx2-mhu
> +          - marvell,cn10-mhu
> +      - const: marvell,mhu

No, compatibility between marvell,octeontx2-mhu and
marvell,octeontx-mhu, and most likely marvell,cn10-mhu.

Best regards,
Krzysztof

