Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846762;
	b=ZISBorOPKNuV96Mp5U4NbBO+C2xD1t2fWL/NdfowNG5Hl90bMc1YbkNMpBwfsqJs0Qzc
	 NNApAxc/+BnfiFr15jHOrvwqYveTq3xvmzAuksdxSwjf3xP63RPrDc96cENIno5um+rXM
	 5aCrzjTrdlP1FhiiT9/Q1qHQ9juypap2ezdOIygAP0kLGclaA3W1QIn9qsdRKJHvoedoG
	 Aa5WmdNzXJ5zDlOjL2mEGu/y4Y5BDGwovVl4+F7ZWX3M40m4t+OcZ/KKxWGRQkC3yZv2A
	 xVIofqPEsfEAiSdSIp2Rzwx8kYKn9vsMFBdwJEpxx5dmI0ga8Au4zzOqS89KdPEkXKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4tALHK3BzyKiAnv9j1oqPU7br/JY/alYU1oZo3n6cxM=;
	b=pvDkmfSqm3fEV8aKQfflBoEpGpCpSZVCc4uOkS/xz5ZEV/gB0PZ8Zrs2pFvPcVkMBZ8T
	 D9g+SBOLQwUbOT3ggb/jmCgpU5j+pwDOlDe2B/detnVhUDO+JHdjik7SkJhz2sNv1n5rZ
	 0op1zkLgBdn/RsweIXWmokjRxVOA8tve7Zk4TT6cs3TrV3dM90qEHwtUQ9Rq0jlBJNj3c
	 9xAz6QVgaAELx3RKV6WtN6aVKXCvjz1aXBfD/f5s8468oPGsIzH7TI7TL4bd9Um3zDw1T
	 jyHZdMj00HuIq8k59FHD3FmEPh9qSK95LwGgqiZzSCxinabP0ClT8nHkA2jCjghv3Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kweRVSTm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0394C606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kweRVSTm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216F01F000DD;
	Mon, 21 Dec 2026 09:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846761;
	bh=4tALHK3BzyKiAnv9j1oqPU7br/JY/alYU1oZo3n6cxM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kweRVSTmuIUjtlAwwxcYE1Lyh3Bc12r2WtRjW8o8RLJWHvNaJ5CDWnFdo3gTToeJa
	 BYxJhZgjJ6/xbr6rqHt37PVPJUsaQ8o2XkFxt8lKT8SMaIpnj6glHL2bIHv3MiPH0Z
	 V9+SVI76xNYFgUOG0MklTu6CHnXUeiBe1ScFuQdiGcC65Axpsvmacoynr3w65+d1+C
	 IKk8frp0uZH18tE1OqeULJJFWtfg5wJtJC9B+pCRyUrVX3Fler2x93EtxZ9O6c2hI9
	 FZDdRsRJ5ClHhkRI/htzIS+9kys+K8+w9Jr7MYgrzq1mAM+o6GAUES0C6LfarOK03h
	 xbSaHfNQHKTuQ==
Date: Mon, 21 Dec 2026 10:52:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: soc: amlogic: clk-measure: add the
 bus clock
Message-ID: <20261221-primitive-stallion-of-bliss-2e8596@quoll>
References: <20261219093827.1038690-1-tanure@linux.com>
 <20261219093827.1038690-2-tanure@linux.com>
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
In-Reply-To: <20261219093827.1038690-2-tanure@linux.com>


On Sat, 19 Dec 2026 09:38:25 +0000, Lucas Tanure wrote:
> On several Amlogic SoCs, the clock measurer registers sit behind a bus
> clock gate. The binding has no clocks property, so the gate cannot be
> described, and it is turned off at the end of boot as an unused clock.
> After that, every measured clock reads 0 Hz.
> 
> The T7 measurer does not work without it, so require the clock there,
> and allow it on the other SoCs.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml  | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




