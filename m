Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615323;
	b=q3HVcrbjwpoB7T55FZp5eYvEohi8V9xvaf2nbH0xYkFu4a97xA+jpyjS8IfNqhX2KNf4
	 7lGJF04AMkUl8wxh8pW1t6IIGPgnnqRFPMAqIT3ktxIzQ7IYOjPb2yx/gYsp9kcBp65GD
	 JhzA5ZvwLST8KHdIl9VBFrmwmFSqKHyi3KwxKAC9DxRKJwe2s12zAYYiV9no6dZH/TxMi
	 0+tyhPBIA8w0FiA7bfixlRVWyeYTwDqrY0FTsVqiGP7ZoylHAl5qi7+2w8ea7c94Zg7+6
	 9L9Gay1DAdgt1Q8/crxFcs7dg93C3IU3NWD33DSLZEJPxStwEXxGxM8Fd8qzfcoZ3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615323;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7sW6TFYPgkRKm+ofE3omf/J00++kkV7jLHu98nwDEQk=;
	b=yH28MCab4UA9dxV1irjTTwcOl3cYBS2Sjv/hATwGSl8jS2uN5waYLReOETyqZ/LjNWXA
	 x8KoN3mVV9y0ez1GTQpNyhwVdlfGdiiJbKQd0IYtKF9HpYKlNKYmPra62/LlFUK8+Fa6L
	 m3ivWuzGcpK35bcvnNQTNAkcQTIE+DglUArKtg0ciCd/ssA0wMQDM/VAXqVSW7ZcoEV49
	 a4uHo5qtkKGBsfCEYG2QeFFth7hjthTYq+6ipFDvfnv6DYcS4JpB3u1DGoOM/VNISgsBG
	 p8h7ErH3CoRDazZe/qZfrqVVhxHUorL5U9xI64nhE9FhLqr8994ZTz2DjqDY4ZvFBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eey1YvAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B716606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 03:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eey1YvAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049861F00936;
	Mon,  7 Dec 2026 03:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796615323;
	bh=7sW6TFYPgkRKm+ofE3omf/J00++kkV7jLHu98nwDEQk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eey1YvAJCUOuXCD74wffvKpv+gO6aTe7m1oL/C8syylcN8J7XLH3raN7WaUPxgpNL
	 UW6LaxBHLQKUF92WtnfF/iSuei89B6bnZ4VFaYAUlim4rz1kcSlyJkx9bqg6MfetG1
	 1+JrkIgKot4w3dgCjuCxQmbddrj1iARY5Do2XRyIlM91yyIgt0BdzsI88NJMxeqH+l
	 MSEvu+kjq4kahoWbzNA87tkuiBaeX7tfVnrj7/YGzP/7r9UT/3/QwqcDe9sAvsfbTV
	 /l4M1371wf2g98eiFeV3Y1Gu5cuXwYJWzkYPv+Zxyu4UoR8QM7gkUKe0mPGTVExrtK
	 K2fLw1mTbyeBg==
Date: Mon, 7 Dec 2026 04:48:40 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Subject: Re: [PATCH v6 1/2] dt-bindings: mailbox: add Marvell MHU
Message-ID: <20261207-flawless-maize-koala-ed92b7@quoll>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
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
In-Reply-To: <20261203161314.150563-1-paul.cercueil@bootlin.com>

On Thu, Dec 03, 2026 at 05:13:13PM +0100, Paul Cercueil wrote:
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
> v6: Make OcteonTX2/CN10K fall back to OcteonTX
>

Binding looks fine in general, however Sashiko has valid comments.

Best regards,
Krzysztof

