Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309773;
	b=o6G9LRsELOKi+U3LvSiQ4+etK4jEPqKIvK2wvzaN7rvL5OKPF4XZQ4tWLhrzdeeQbcPF
	 r9+d1tlciK6JruK8ekSHCmxVoGx+dwndJUfxwAa8cj8aPZ0EjzdhcFaorbVt9tKNL39ha
	 M/Is6ZUwrCABnSipFuqQqiXBqftSmfioVgNT6TUrxtHleRwstieEHpGnXSrccxV0vsegu
	 +oybQwci4KcPmR78BWyYW1eYuMuHmN/RagLJ0gjnHsd/ZBmPrZBfWyO5lnE4C0+ENDvDd
	 o5sfMd9/j9eA+TzsM829W8k9WV4QvLBapFBNP3gmyhmI7z6g09l6aOl2middLF2Y+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309773;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=SLv6hxbO1mBZEhOljgcbF8acaMpxj7zhsW78q8bPMgI=;
	b=IQ5ML0dGPoZM/AmC5juY19pkgcsQWEgnqwcexa+ZRTLoBEdfE3NE7VqxS/Ga4UQTL9/y
	 iWGMtBuU/bCh1r5KaLwPI4mDxdL785rxA2Y5Reiff41VKBzI27hjfFV6HGacWjFtTQQ2e
	 XvRuFWjZafyfw31Xr1q6uiwDffrN8rMbk10D5WYXlkOURjg/UGtm2QAnPKNx7LjUbm0Xj
	 HscHnwqJhHeOYfIe3qLPXOCB6/YPUopWslA+lEWHcLPB+is//GRiCU0SzqcP5ptd7HRmC
	 tgxUkc8Xhm+QwcMYT7iZhWYsuS/VKHugLx5HEocK1Ko15zaNRB6mSCi7a1+OLP7snUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDzpIwVK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98067606A31D;
	Tue, 15 Dec 2026 04:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDzpIwVK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E35B1F00936;
	Tue, 15 Dec 2026 04:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309773;
	bh=SLv6hxbO1mBZEhOljgcbF8acaMpxj7zhsW78q8bPMgI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bDzpIwVKRdvf2qtXff+0lhRRCLyw1B7/SnOroR7pjHxn5+jDiq7wbCkg0gO7dBDbO
	 uxAoPdWqRUMCIfT5yd1xhYbgzvJh1e0dgcCVGqGFchvdq7M9ZiudMUXdTdZvjrv+UV
	 ji1voLm6EiQOmej5B8Cx49Pj9e7MWdNQYpEK0yig6umJj1jJPLrlXtigKxihs1si+n
	 DenVzr+4JzPOVkm+SHYCCUmRJY5+K6HNJUASqkS54m7Vn/dXQYlDD4jqeuIbZZZ+I4
	 JFDqNxOQSxPm//A6YZcbOP7yuPyfOhtv46y4hQXdxUApqwoYB7ZsXDQlQ23jm8JxO5
	 ZcWlTcnh9YCIQ==
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp-phy:
 document the Seca QMP PHY
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-seca-usb-phy-v1-2-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
 <20261214-seca-usb-phy-v1-2-a99213b370b0@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:42:50 +0100
Message-Id: <179730977007.23258.4536194946025345536.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 16:44 +0100, Bartosz Golaszewski wrote:
> The USB3/DP combo PHY on Seca is compatible with the one on Nord.
> Document it with the Nord compatible as fallback.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml        | 4 ++++
>  1 file changed, 4 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
