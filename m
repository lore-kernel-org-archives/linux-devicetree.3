Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846762;
	b=EEcslSVGtbhLowr3IoSu8qtLYiToHm9yZAuB+ZiN+LCmpnnD//usBMN2sTHn3uTpTzwM
	 ylRfD58y25oSoKY5MhN3t8JW4A4BWxxLacYBDacf7+mXgR6fcW/tBIFEaR6HHjatP7xDn
	 hPimvPtrpOze9aLY939fb/ru7m/gKjhLPJxNeRY+G4v++AiRbS+/gfZN+h4mCo7evg4oO
	 0P2Kn2yen2gITxufN3i9/4aMJK5Ai2wgl0NlgCgeqzDYYlvc0pPnfE8wVv1FMoqVuemjt
	 oYMOtJ7qXpv+/heeTa4GBLifNVaJXY5h7cCoXQU8cn0Tu7bGnwyXIaw04lWMKiWE+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z9I7+qgkq0yQHlPjkWuZ9hcR0mGc3vW59Gdjhwfb08g=;
	b=1ZDmGcHMEcnDSLi+m6fjCyK40UEG9S4QRq8qFpwvHFNX7SluG1UK/8KpLK5HvqzilKv6
	 WMVjyNR95weN5i3+IzZqPLDguuNToTTgIZvjnUZuzdLJnvnkHPiGWRwQrUJgHVpoHvLeb
	 ZuGygI0gYUolXq5zMuZCBAS5vc+LP4WOGABGmgFsPSd5PZD7UhDbvrkvWoT9szXXdDC7D
	 lpXsYmmabZVDDEbtyPNPLvasErpJ7n8R5/aabMFUo3LJsCliDyg67PqBv6xFt9mK/8na6
	 2bClXdHTx3Jho6hFtOf9wBbn8ABqveDsesPPP4iz2rdZlbxUNxwUjpAW6nZWmHcBT0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFJ9J90Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A46606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFJ9J90Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5461F000DB;
	Mon, 21 Dec 2026 09:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846761;
	bh=z9I7+qgkq0yQHlPjkWuZ9hcR0mGc3vW59Gdjhwfb08g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SFJ9J90Zg5dead893uxmLaQkhpp0G45P8m3Zddr3s1A56i3xVKR1AaRN7DqHVWA3U
	 USVO8IuIMCjsYIiXZ+wQYHnfDDhGW3MCKepHtE9XYa5LBoshzBhVakHikWIVjD+LrZ
	 O2Ef/6P5wjivS9ZgDUqmd4CiRVBxC4ApV43SjZxefSawbbMGvrsyHzMIPB1RT/P3fb
	 D5nqTuoQMw6ARkyF+U52/wQV+yfd93L6Pjjftx2ctmv642tksGtbqOyYvDnXZ+AMkC
	 +zBHZ6NzEgN52r5NpwwcU7yYZ5hF3u4MZmnq49SAx1l7ApmvsaQONwQFgEeTFouHak
	 Q2yNmlxTCnDSQ==
Date: Mon, 21 Dec 2026 10:52:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	Kevin Hilman <khilman@baylibre.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Subject: Re: [PATCH v2 3/3] arm64: dts: amlogic: t7: add the clock measurer
 bus clock
Message-ID: <20261221-proud-bipedal-bumblebee-8cdf16@quoll>
References: <20261219093827.1038690-1-tanure@linux.com>
 <20261219093827.1038690-4-tanure@linux.com>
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
In-Reply-To: <20261219093827.1038690-4-tanure@linux.com>


On Sat, 19 Dec 2026 09:38:27 +0000, Lucas Tanure wrote:
> The clock measurer node has no clock, so its bus clock gate is turned
> off at the end of boot. After that, every clock in
> /sys/kernel/debug/meson-clk-msr reads 0 Hz.
> 
> Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




