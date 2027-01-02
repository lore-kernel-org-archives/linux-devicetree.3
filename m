Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884062;
	b=PBMnrHjYYNeE7k0DyWzAflFA0v72xOKWUFVMwSP08DARWkoFQHg6/sC/dO0vZ3hXFzsF
	 GzJbhlxkdfN9v54ymFP+MuilFyb435IrHd7eoGqrARNi2l6W0r0+xhrTS8E7Ehu6SPN5r
	 0tau0L4TwpUyFsovE2V3SXNhocP9QMNhYNlrDn510LdTJ0TlGvxEV7TpHikNNeP4ALa4J
	 TvgvIeeoc8p7VQ8A060j0JOHWwkEgQncT/XkihSf/VOaQjk5bU8YVDAWDAqa/BPaspmvY
	 HUK3/ricjVOQS+8Kz8aMZ4mlPWXe7JUvslKR45wCu53tYm+D+SED84sfCb7Ty0QP32g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884062;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z112vPmBUaNzs82zu+NU65L2mpMuialzARY/rCWcr7A=;
	b=5pi6UrKRFsGqtfYLuRwL5wkEwQdz+qzEI3H2b3AnlqCrhN09VhtQZto4rEY4Op+rFJJa
	 WEc3uNYJ/j+Qva0C/M4WRyvg0popiGfLw4itKSmfXH30tEeS2SmujmdxrMAGSJyTCrVEF
	 BBe8zTCUXEfUAocWJoO/wmsZDZnLVVydXdzNih7TGAInvGqNto6la7AJo8+hqJUss5rFj
	 ST3hJWqpXXjxRgU+oV5ggNOaz2lJ24vWjgqRif0Jsi6WaDr0b7wNaY7MOc8amnxOa3lvZ
	 YWMJ6eyAQpWBTXOL8sLCclJjPJga9dfROAEG5sxfpyKAw3OxNHelQEiAge8i42palXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acwADVnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1C3606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 10:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acwADVnA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3ACE1F000D0;
	Sat,  2 Jan 2027 10:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884061;
	bh=z112vPmBUaNzs82zu+NU65L2mpMuialzARY/rCWcr7A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=acwADVnAMnEQiorjSY09ql0MjZYW8jGMVn2RbVCoTVPLZLY6LZRz2YG+/W6k7dq7n
	 oreSLsqHIokdjfw3s/wcuoXNLsa73yPZK8DGnuzFY6OWOCPeI/20h1O0l/nUM9Kkrc
	 D9Bc8LoFG3epvFjXqu/8xE4GvfRthA5aEFav+HLraSArOzUe/QwisP2tQ26jFuakTT
	 ezIlGJMaRtE6gt6xVBR7zhUhkLFcxHW10P+Oxx8zo14CRyxoXKY87DC4ZO9n5PDRxs
	 keN0UuqZHQYjSSVMkmdCl+LBqlev2Fhybt0EO0nMm3x07dR06KfvCcmbLh+f/uGs17
	 kYxg5aYesGEdg==
Date: Sat, 2 Jan 2027 11:00:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 01/10] dt-bindings: vendor-prefixes: Add Volla Systeme
 GmbH
Message-ID: <20270102-chital-of-improbable-tempering-9db0f0@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-1-5511d03af302@erikinkinen.fi>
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
In-Reply-To: <20261231-mt6763-initial-v1-1-5511d03af302@erikinkinen.fi>


On Fri, 01 Jan 2027 01:45:53 +0200, Erik Inkinen wrote:
> Register the vendor prefix for phones and tablets from Volla Systeme
> GmbH.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




