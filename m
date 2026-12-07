Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674285;
	b=p6dCL2b0fo9jIUV20NNWDA8rtUR6LzcZZC1/ZNybV451hyjYe8qWErlOH34haW2ijuON
	 OYpPJ1Y6TEu55ubyKowL+RBJ/YbGVotj21GwvG5P/TuAV5Qe1FRaQH7o8IAklLJezJ99g
	 BuHrozK4xWg8LiAmURd8WLxdeLyeV34FQ8Ns7LR2AuWv0hbVqc4ae2kKRH4/6PKDXBPxS
	 NUypkEtAEevUhAGxq6QP4qLL6DQDMINnn16UYWTSDQ7Ze+KeRDlshgyTrU1Gg8HZ4F1o7
	 sjk3H/gjF8D4u9zZ52AaqS/OSvHgrCgiakXaO3b2IvGDZ8MGOaTvxvpJo5s6bP1NXIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gZyZD1RjtdhWc3/zDNX2l4dNyFsNlpzkeoQV7KTQpBc=;
	b=ezZxldXk/ffQgmRgSgiRjv+KEcJpqIac3spp2ug+6Tqaq/66fD2HKjr4ro2gRb2M7Q+N
	 nNtGQFx75i4IX1Bz/vURownIvbElUmyAkHSsaFNpaZdxRMvNOxBwu856olnEjPaz6o62U
	 qtjvN6wPCXt3TiSdpI9HQvWfv0X2nOE5GwktePI0Mmiv5wvF4tWYY13CHihhiXCihmRCu
	 khjkLrLfNvtEC7z9+aQS+ozjqynE1t9uiDU6SGaRsSgHaV0p0a4Jib5NVwJWSWrgHugcA
	 TvyFzenweHqRj/jwqZiUStpNGX8SlHqzgauiVBpVe6LKHpUmWQDfDGyYM+oH4+WdMqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/yG0DoV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5649606A686
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/yG0DoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3531F00936;
	Mon,  7 Dec 2026 20:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674285;
	bh=gZyZD1RjtdhWc3/zDNX2l4dNyFsNlpzkeoQV7KTQpBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F/yG0DoVqaz6yjROPSx8QFRSOLsgF9r75FEb2iFZ7Caq2KPc2gueroZB6YLTU088W
	 +MURZI0z8I+imTngxB5zw0sHaAFowLi2y4MZY5sFm0UhTfqi9+7Zvs0/Pp7O6bRMd9
	 Y9clQMKMhN59Fn5mjkAlsppvK5NzsKetwqGh3zHdfAkj7K2HEXqGwuCrnAfSE3it8y
	 PN9IEtZcQYrzjZeL85xLgDYOlczZnVDOU041qnVlfKt6oPq7YHruYxBVqjs9AM3bjK
	 HbrJZvc0Mnop8TMfw26FxmEU4YLsmkXlnUCvJl+LARV2eWe6X82zqmeeNN0UGAe567
	 TYvQH760XlLMQ==
Date: Mon, 7 Dec 2026 14:11:23 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-rockchip@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>
Subject: Re: [PATCH 1/3] dt-bindings: nvmem: rockchip,otp: Add compatible for
 RK3506
Message-ID: <179667428314.3008502.7863843044391038877.robh@kernel.org>
References: <20261128221713.47445-1-jonas@kwiboo.se>
 <20261128221713.47445-2-jonas@kwiboo.se>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128221713.47445-2-jonas@kwiboo.se>


On Sat, 28 Nov 2026 22:17:10 +0000, Jonas Karlman wrote:
> Add compatible string for the OTP controller in RK3506. Similar to the
> RK3528 the OTP in RK3506 does not have a phy clock or reset.
> 
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
> ---
>  Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

