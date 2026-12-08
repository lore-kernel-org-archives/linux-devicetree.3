Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731905;
	b=0skD5xNLE35Dmf7F/37+qaN/ey8f5KxfNbDcL5pFUp7ttuxuc+/xupMxPeKysD4xzl5e
	 zRbPd/YvticsAos3QP0LXZWdJURTJDG+PF8fNjvk7zJUYohYmYuNLaIIG/HmGptjfOysQ
	 j0xUzV29SHGcIfhyEEsaY/Sx5iXH9ImwkyIFcwFPnG8/4D6VFdkwcgUoS6puk4aW0zCPh
	 AOvsOyzjnahAjgLa+uwRso+Xqeds9x4+zl6wucLF8iJlRrNzy998RQQex5DKp6pON1++0
	 14h1mD4ClwC/eyNGwXNCRxA/IcuWVc4VBdD70YvDVrx0c6pKOng/1dK2enpWeROZ8JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bjB8UvUeSleWq3u4Ic88v0KVdr/pMEZzFba4e5Dcqzk=;
	b=IC/sQugfR+fJnTg+jn5mzsgsINERoNAZwGISeVpuLXz4Hy79FAJPK1m77CMl300/5066
	 eWY8i9klCb1TcbdBW+zm5dKasVyyD4xdiMuQXksGGTH0A6rcaIRmibSka7P5qXZ+UIKob
	 Ye3vu6M1kMb0xt8ukCEX1R/w3voMBtGPA152+ICZvR+p7gSrwEd3ZQFvZ/rKR10pctBaC
	 tMijRlNtb9yGGMX9ElXkHD96cvmHbgfWyLBogsQfMXykFcCCo31lxG0Ixl7QyAqTMfav/
	 yye4/F9xOWXDLtwRDpxbBy9cCNmjebCBrtp0LSpnbhfujHEXqbYURyjkQHH4en8EmEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A6c53l/9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947D2606A333
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 12:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6c53l/9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2660D1F00A04;
	Tue,  8 Dec 2026 12:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731905;
	bh=bjB8UvUeSleWq3u4Ic88v0KVdr/pMEZzFba4e5Dcqzk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A6c53l/9QLg9OmqRBK8yDZkUANiaixvjjrpz1jFPmc0RIIUAm5e0qULt3LiPQ+DvF
	 TpJFbvaxRCY7Rn2R8xvYa4hnHHf1n0cBYoXp1vIvAb9YKhRv3Pi0y3smOxleFQLCNc
	 F5X4fWDQcclrXnbISwm4WRn2/NIMIoHpCFi/d0izSyQvIXkEHEfNJ8xdGPZhtG796p
	 HAzAYRRarrEMnc32JRt83MvExnuGEcaq/bXR8AEq/nq2hsifOjvQ7AS2v4kWEimBph
	 CRXDAGUnuNET1bPzLqA2DclX8WTPbDjhxJNHhOZlDLWM8RyOChiA4FnZPy/qddBdZW
	 zI7f718vQx+PA==
Message-ID: <sashiko-outbox-256412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA
 pool memory region
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Scott" <gilroyscott1970@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207120955.88611-2-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
 <20261207120955.88611-2-gilroyscott1970@gmail.com>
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
Date: Tue, 08 Dec 2026 12:11:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: airoha: npu: memory-region-names optional for
  multi-region nodes
--

commit a8f326396d0bc2b0eb737ca81c8b7cd07ac63ae2
Author: Daniel Pawlik <pawlik.dan@gmail.com>

dt-bindings: net: airoha: npu: add DMA pool memory region

This commit adds an optional coherent DMA pool entry to memory-region and
memory-region-names in the Airoha EN7581 NPU binding so buffers shared
with the NPU can be kept in the lower 1 GiB DRAM window.

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com

> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml=
 b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b4246..85d1b2b58d6df 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> @@ -42,22 +42,35 @@ properties:
>        - description: wlan irq line5
> =20
>    memory-region:
> -    items:
> -      - description: NPU firmware binary region
> -      - description: NPU wlan offload RX buffers region
> -      - description: NPU wlan offload TX buffers region
> -      - description: NPU wlan offload TX packet identifiers region
> -      - description: NPU wlan Block Ack buffers region
> -    minItems: 1
> +    oneOf:
> +      - items:
> +          - description: NPU firmware binary region
> +          - description: Coherent DMA pool for buffers shared with the N=
PU
> +        minItems: 1
> +      - items:
> +          - description: NPU firmware binary region
> +          - description: NPU wlan offload RX buffers region
> +          - description: NPU wlan offload TX buffers region
> +          - description: NPU wlan offload TX packet identifiers region
> +          - description: NPU wlan Block Ack buffers region or coherent D=
MA
> +              pool for buffers shared with the NPU
> +          - description: Coherent DMA pool for buffers shared with the N=
PU
> +        minItems: 4
> =20
>    memory-region-names:
> -    items:
> -      - const: firmware
> -      - const: pkt
> -      - const: tx-pkt
> -      - const: tx-bufid
> -      - const: ba
> -    minItems: 1
> +    oneOf:
> +      - items:
> +          - const: firmware
> +          - const: dma
> +        minItems: 1
> +      - items:
> +          - const: firmware
> +          - const: pkt
> +          - const: tx-pkt
> +          - const: tx-bufid
> +          - enum: [ ba, dma ]
> +          - const: dma
> +        minItems: 4

[Severity: Low]
Should this schema require memory-region-names when memory-region has
more than one entry?

The fifth memory-region entry can now be either the Block Ack region
(ba) or the coherent DMA pool (dma), and required: only lists
memory-region.  A multi-region node without memory-region-names passes
validation even though the driver looks up non-firmware regions by name.

An allOf conditional requiring memory-region-names whenever
memory-region has minItems: 2 would reject ambiguous multi-region nodes
while keeping single-entry firmware-only nodes valid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207120955.8861=
1-1-gilroyscott1970@gmail.com?part=3D1
