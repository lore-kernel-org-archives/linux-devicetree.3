Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672580;
	b=UepU1Rwu035JQgPALx1uu/3WSz7zCfAs2AHawn+eLuudY0QlRoqHTRhuGPeDaWecRrSo
	 qeJ7ossKcGSXWamA5lccsDYphy5p264EYsEm9CdEE2AQi8q2LAuvW2XyLeUot2eLvX8jr
	 zQ2Z1oZCpJT/Jr7Ks3XK+ISm4/eCjhtKiouT4gWQ1lBoFtadLzGZ/el1m1RTbEWrV90vZ
	 lbyZw2HE/vV0TiL/M1Hz/gqKS6sQv/SdU9ZXMoT0UmAfRvPa8+xmAZhFfm59c5S2LL+SJ
	 dDJ/7DLjwnILnjYbLmcRb3IL06oBIXHAQpaGPwGmEh29f/YSlgEDuqdsO1bTB85U8Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HlxlLfG3U5+yTiXI88LTzy8cnai+vqPp8Km19n633XY=;
	b=5Z8xxyuybCGjxXIdh+TXDwkbWeH4xelpu1Z8SzPzE4PR8weAIefU+/K5t/5m5uRfFXTd
	 ZsKsjyoCAhHzcexydq3LwYYpMiN4Cn1ZYy3qfd57U95AmWFBQPUjm7AqUh6rGDfaPxR0f
	 zmmna+hDZzme/9ibL28fpQSiTrp8gfEehrIToqw1eOO9LmHUe4AGJ5vMXFCgC0hjo5SaF
	 mxA93FGcFUArTDdbPkToptPIWAG4/JI2a2hsbcHrkBPsPReQZqn8ewpbeTGF5lg5FLhB0
	 wnS6ul65TV43LuBIxaethgE0jqFukKmdrSvpcryoFHyL4DxC1kOhFMWgoyrq9hu2PWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsI7cHuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B41606A31C;
	Mon,  7 Dec 2026 19:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsI7cHuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9EE1F00A06;
	Mon,  7 Dec 2026 19:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672580;
	bh=HlxlLfG3U5+yTiXI88LTzy8cnai+vqPp8Km19n633XY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WsI7cHuDTaoAO0SdUqMUy4WqTW1JmQLh0VYsGgs9RJNZ/ORwoM5CZV43TKKAmRz85
	 9lggMcRN1HgG8R39llay1OzdEPY50F/Y7rMkgXKZAjBoKp8kDFw9WqzoeNYC/xaV+q
	 xgHgKWCEwqmE/W3uuCZKqmB7gqfQIypGKDIZGEWoa27FEkVXBM20yyoV/jAF3FlOUS
	 fjlfk2OS5XUpHstPUu0Gihe8P+LYIjz9Ad3kXuRtwv8XqU2pTyAQ2kglmPNCUJqwb5
	 QRQaQ+oPZ4vV9SEtZwFZpWnrqE98MRCZHEtqKuYWKTIpy0TmxgxRAAH5he8MAtn9eP
	 Utu2YoxUJjXWA==
Date: Mon, 7 Dec 2026 13:42:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: document
 the QMP UFS PHY for Seca
Message-ID: <179667257837.2950290.15516134262824834079.robh@kernel.org>
References: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>


On Fri, 27 Nov 2026 12:44:25 +0100, Bartosz Golaszewski wrote:
> Document the QMP UFS PHY for Seca SoC. This is the same IP as Nord.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

