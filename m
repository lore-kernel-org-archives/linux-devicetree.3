Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101473;
	b=RKAiB12sMYrgxYoyw1VK66D6DAdFRGL3L1eRyuPEkAYc5E4OM04WFcid5pe6djRftEiP
	 yKRsoLtaFUFJEoAtXNXMSQMtIjFvMDkCuxk9apj8ERku1GSH3S5wPxlXhDQaJQGVP9oi6
	 4ayjRqt0WJxC4xXVKHxKWAPWc1dyeAkcHUj4fIcBdVwK37UwBekRUyBz04bfuFPs5w0uR
	 6yzXEDMZxBueI2J39Y2Ioit7s8wDLzLj/34WwU8wFjjRcQrKNoBn0jCdHhPc5ZggCGdVD
	 3eQg7si6irmNSMsiE6F0OsPAp18iXkPCpxsuex6n2sErHfNp08XZuuP3BWiPZrrHvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101473;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=htC8gXJz4NizW2AQ0LPSOIqa3QlG2sBnhFgh93BNbs4=;
	b=maeolDT6+0QytdFYrbyV5sjZapmvrZgXUqWqsX29ISVvMLFpev3sRbWpNp+HNV2UFU/x
	 /Umr+O2Yr0SbCsA6kSxohkpw9TYBxQlQlQr3olo21enpG0QeksXmOLy1VQBMIBtPkPTRj
	 ts7XmliVZUPId/hjtinpcr3O+PfFHQqy8z+KM5Watz/sgFpWRDUfBV9/mariGvGFXvEog
	 yDylQdUKHNSWe0f2g65Uy/LSRo9vGgCv7XpfXA1dg+KYmVwcFtlqsP8QKvse4TiAW+DYM
	 AGuyKFGkN7AiqrR77eZkQgWr6VwDB4FSTa84s+3QT6qTfE6XvTFRZLtbl6PAVo/Kg0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1wVkXs6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEDC606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1wVkXs6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EF971F000D9;
	Thu, 24 Dec 2026 08:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101472;
	bh=htC8gXJz4NizW2AQ0LPSOIqa3QlG2sBnhFgh93BNbs4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=F1wVkXs6MOVsLV28+h+3QLc/9Tux+AE4jvXb/uY5RY/pIxnXOtewlp55fAn6pVQOe
	 z/F4WS57I74SMitGt1sur8yRjZBE1g2Wp0yLvK9btbuWtjSXG1rIAuX2wPOIsas2Gc
	 YBdRI114OrgXSGTjhFr0gxia6zQqbdHZ/IRhts11p7DJXdbj2kESoMcs0P85vxoiDA
	 /0FIPZqqmH8IgxETm/wD+85JCmLG+RJ9VY52mn5clb7F8nvV5DCwpL8td6zn1OJQIV
	 rAdu40KrbV4KMMZvauN80n2aq0FYPBG202Q798tWfEcIWb3ssMZuoH8x33jYEnzVRj
	 O57kxrdt0NbPg==
Message-ID: <a60db6e6-9582-4297-b3ff-f62d3d64a95e@kernel.org>
Date: Thu, 24 Dec 2026 09:37:46 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] dt-bindings: riscv: microchip: document Motor
 Control Kit
To: Conor Dooley <conor@kernel.org>
Cc: Shravan Chippa <shravan.chippa@microchip.com>,
 Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
 Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Conor Dooley <conor.dooley@microchip.com>, Alexandre Ghiti <alex@ghiti.fr>,
 devicetree@vger.kernel.org, Albert Ou <aou@eecs.berkeley.edu>,
 linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Daire McNamara <daire.mcnamara@microchip.com>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
 <20261221060409.1448973-2-shravan.chippa@microchip.com>
 <20261223-skinny-golden-leopard-dcfb12@quoll>
 <20261223-translate-dreadlock-a6a43ecc6154@spud>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261223-translate-dreadlock-a6a43ecc6154@spud>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 23/12/2026 23:52, Conor Dooley wrote:
> On Wed, Dec 23, 2026 at 09:47:57AM +0100, Krzysztof Kozlowski wrote:
>>
>> On Mon, 21 Dec 2026 11:34:08 +0530, Shravan Chippa wrote:
>>> Document the PolarFire SoC Motor Control Kit base board (RTL v2601)
>>> with the "microchip,mpfs-motor-control-kit-base-rtl-v2601" compatible,
>>> built on the MPFS095 SoM ("microchip,mpfs095-som").
>>>
>>> Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
>>> ---
>>>  Documentation/devicetree/bindings/riscv/microchip.yaml | 6 ++++++
>>>  1 file changed, 6 insertions(+)
>>>
>>
>> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> FWIW, you can just ignore anything for this file, since I am the
> applicator. I just don't provide acks cos then b4 picks them up and it
> looks wrong to have me ack and apply something.

Yeah, I assumed that. I gave ack just for formality.

Best regards,
Krzysztof
