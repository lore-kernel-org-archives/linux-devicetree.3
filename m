Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015681;
	b=H2dfz3+N1QcTIyXKo+oXwpz/Tc4DZCKMhFS32DhBATjjr1qjbxv477N0OFpayiAMzpXt
	 sRLX+pNnPTTq+YOC3MLATZy16NFZLyPusLsBsh6irpzQZLVaY1ggEsXWiCaRXg1FE+GcX
	 LMDVQrc6ajTqzwP/WBLoWNMKSA2TiG7bmeP5BP+Nw2WqQE3JG5y9qg0SZKQfK37vhVhGQ
	 4VuTuvpmIG7uYlR7JYM/oLeo6V6ChSA4UrBrqYgqQdsdpGCKkBQp5kKr4rJuhPR+Ol32X
	 smvH5Oo60cuFcmOwfXhJl3IEoHYEzdg5C5KT0JZ+1GOLUWbrdvuBGi+cUVyXIUs4RnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015681;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eY8RaW17Mo4rk96QXrBo4RlSH1SZDheawaedo02NjMU=;
	b=BUl1srUojOwpOqEtdU2k2c1tR0hYPjiF+uqoh98QI/Xqqvcs+S28Pq/wWN54Lov+w2W6
	 MaODU4E+76V6P4ZlGyrEYYug14oMLoVyRZ/5q0AmYMoIFHvIQJVToWN1HCvKE7TRU0OB+
	 90XtTbkWF5ncW7dNmPTEuquIejOSSbC06Zk2lptxnVveY9UVYWFUt3Mf7F+xEk41huwz6
	 MMTCo1/oiQlhviJxzG4wywQllPtIK4sKdEW4BIwvagBhgEIanpPtgtrbVAQe1D3By0P/y
	 u1kjV7Op5U/EVGfClH0lD+JxYmAairb3z6sGXHxyGZic0H4/4ry/3oAB4AgKTtwjALg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jD9oDCH6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FED606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jD9oDCH6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322351F000D9;
	Wed, 23 Dec 2026 08:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015680;
	bh=eY8RaW17Mo4rk96QXrBo4RlSH1SZDheawaedo02NjMU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jD9oDCH6FqXv7HLG15k031yeW8zSAwUpf2HplORWdSYHhbf48NrIPGO3BzNojloM6
	 HEUYSwa+NkItQOJmpaDX1KKP8nQyXQBnIj7Tqv6tdHHRMPE0XeaRUAyJqhKaFxObby
	 wySSYe7YjeOw3IARPdTUjoldnuis/khu7miQ6jU+iQknNatIvT09nPIF7kQgHD6Ic2
	 FG8+JzJ306FtQrNyHev3dIf8YOROB+D2yk6YvGcGQXH3z6j+sMM4GxxUxkcOUOHxDh
	 FQY/jgGicflmasNFhuiW5YUaX+nTRodqBVFcAf06UiI7d7vCstm5DYSDn60eJfnKQs
	 4tFlU7jJwqmxA==
Date: Wed, 23 Dec 2026 09:47:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shravan Chippa <shravan.chippa@microchip.com>
Cc: Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Conor Dooley <conor.dooley@microchip.com>, Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org, 
	Albert Ou <aou@eecs.berkeley.edu>, linux-riscv@lists.infradead.org, 
	Palmer Dabbelt <palmer@dabbelt.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Daire McNamara <daire.mcnamara@microchip.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: riscv: microchip: document Motor
 Control Kit
Message-ID: <20261223-skinny-golden-leopard-dcfb12@quoll>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
 <20261221060409.1448973-2-shravan.chippa@microchip.com>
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
In-Reply-To: <20261221060409.1448973-2-shravan.chippa@microchip.com>


On Mon, 21 Dec 2026 11:34:08 +0530, Shravan Chippa wrote:
> Document the PolarFire SoC Motor Control Kit base board (RTL v2601)
> with the "microchip,mpfs-motor-control-kit-base-rtl-v2601" compatible,
> built on the MPFS095 SoM ("microchip,mpfs095-som").
> 
> Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
> ---
>  Documentation/devicetree/bindings/riscv/microchip.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




