Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846762;
	b=yzztThKoy9PYhkqruwENXiAX2p8jr17VekBZbx8hcC8NoYY73sh2saBop3cI+PCYbge/
	 EOhFMZktQ7qSYh/lifUWe9+YHYGAweZ8ZGPKCL4M6rTHRUeAq6P/BQDlImOXEg4hkHCt8
	 +wFCxQIbrkQGhkKYaJFhedclcppc+SmRHCL+UasfvqUQ8LEXH9JY0llf3ZuvucgRUbagw
	 1POl0JQW3q4CM8xejVsmaKU8dcHkKsXXZpvd2EuhSE++WyZ925s2HoKpF/CAtOuvatkK9
	 sqiDgbyiWadtmT1h3XVENWdBFYhzfMV6NFq8+boWRuokyaylUxnmP1sBWR+VMXekxMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ub3MykB2+1scZ5/ZdcHWDmmRsQ7wyzgv+dNdH+mn1Eg=;
	b=3TsYvi+GTXDUbCJ306AnSYW32OGRRWaStIR/nLp1Akzy37tRy+NxJ1yG5fgIu6TI8Hy6
	 3+sm0FJRKV0soXWdmOrwA2qSAEHCASvXhggLR3Ppow3/Ur2WyA0Nlsx0PoY4OLIEre5r3
	 wXWG+9/ugRGb9zPdVfcyV89ghCkNia+FZIrTIkTGxpnXDFiI+n4QRkVNS/QgWPLzz/8wE
	 98v4GdOHDfT9Z4mhkA022eusPPGY27jiCpGwx+tDLMKAQJbPio2P/nvsMvqsKiIq8FD8m
	 y6o5XVqSFls2vxhc/vo7t4toeZVCo4WXdj2mCLUQPMVJS+Q27T62n6CPz8n0si7T/8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I2pbLx/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BBD606A335
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2pbLx/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FD9C1F000DC;
	Mon, 21 Dec 2026 09:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846761;
	bh=Ub3MykB2+1scZ5/ZdcHWDmmRsQ7wyzgv+dNdH+mn1Eg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I2pbLx/M7zit5t/u7QfK4NCasobfPg8ZZoy4KkfGKKscF42+uV1dXVOMGj3Q6+xw1
	 E9Opl6eNweLFXfh1Xv9dErVgyvZ9KnSzTY0R2jHBZUxu1COSppBH0+NC7Iq756pJSf
	 yFv5VwuGJmywy2/aHlf27gNEmjqxpm62c3XkSYRHwppY5sIaz1PdqJrqBvjkyDxcMO
	 I0baHV+8zGzdKT4ShtKHmoFJ6bhps/McaPoFAQqf4mGtpkM4WB2ff+rcBnKojBac5u
	 Df9hgG7lNvTv4YhkGgFUl9sqpBpW5vJ4YdNZGt2Gfdo6wFPF9XXeG8kwGWBBoVbCke
	 0NLA74J717HUA==
Date: Mon, 21 Dec 2026 10:52:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 2/3] soc: amlogic: clk-measure: enable the bus clock
Message-ID: <20261221-hallowed-jackrabbit-of-tact-be2b4c@quoll>
References: <20261219093827.1038690-1-tanure@linux.com>
 <20261219093827.1038690-3-tanure@linux.com>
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
In-Reply-To: <20261219093827.1038690-3-tanure@linux.com>


On Sat, 19 Dec 2026 09:38:26 +0000, Lucas Tanure wrote:
> On the T7, nothing enables the clock measurer bus clock, so it is
> turned off at the end of boot as an unused clock. After that, every
> clock in debugfs reads 0 Hz. Enable the clock when the device tree
> gives one.
> 
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/soc/amlogic/meson-clk-measure.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




