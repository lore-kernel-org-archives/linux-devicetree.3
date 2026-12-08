Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749157;
	b=QDEvKFtxB/it6B6fwmuVg+ObMtapD7pr86t+5JFY9iBSY+2RPRTiUtIvEaH/d7dhyuLP
	 1gWhf8yBaDDDBjzx2QGlEBYnE/D2VuLDMYeGH1S5CqLUiul6UjF0sysBHtW8SGVLpfn6V
	 8Xf5b+75RYCC0fQKqUDZN69UFRdo3z3mY//8ApiXF2XLrv4j0LY05CmPEN+YLn/6Q+4d0
	 8405IEyjVWGRBS6m3lWtTZdZ7b+iBHv5ABqH0cjitmqEkJo2UttYjd/LFLVQ7T3eU21Tt
	 HyUCtmx4mw6DMrntgT/vSpglNF3gpjPP+jENvs2F/gZJn33LfTIrtVMtqr0iJ7q6zsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749157;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i9waOIxXvwpFwCYB6ScG26SeZp/hYoBQhvgBRl9eLkA=;
	b=XS7qdwmKkvayKEp4HGCadrBfI5cZeIR08kMr5qrgJBEklZIXHeGcrP6yC/4lkbLj11/W
	 u6DEBoAZOe7pL2MNT8PDRbh1Y7vbJ9I7KnFCcbproOfI6bAyHEu+R/pSonHVxAGQNVmNJ
	 pD8/qrUYOthz9Np/roeR3vwYARhOneR1MGhO9bZsaqq3KrlSHodNzKqMag9HveNE7/zb2
	 iiZOHB8hYpKqM6+ApaO2NaxIePtJGH8FKBVz4Tf06UJAJjl2QnVVKtbL4rOvLQrpPTtIK
	 qn64Xh/E8Dd7P62WvyzEbX5PtIpFA2XcubkkA0zzf8zbBiKlpThN0SJVnjo7dAi159Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adUs8ueJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E04606A31D;
	Tue,  8 Dec 2026 16:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adUs8ueJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E051F00936;
	Tue,  8 Dec 2026 16:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749157;
	bh=i9waOIxXvwpFwCYB6ScG26SeZp/hYoBQhvgBRl9eLkA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=adUs8ueJsc1vqEza1eNItlMwZ3dEZykdPGLbN+1nnI9M2M8mLXKEYL59n01d39v0l
	 2fG6rkT8XrSaaps4r48azGPbUH2k2YgxZEqhZV58tldymQmWJqA+a1sXN0FKo3GCFA
	 QsWCOTUO7SJ5CTuAzbt1eO6OepuBlKv/lFjw7Jf+88DEVN24KrP8ghoNu81naHfKd5
	 uygYvEWhmSVs1tZlsZmJ8Kuovc8YelK7KjDxTnKLfYUg4Z7IhaPl4HMrwa7O3Q37DI
	 Aw6WTiFpIX5FP0xshLv7ifnQvwgIOG4UyZH73lrDe5yePsO7EPa5gUgAU6WhEbVGsy
	 aAzv+JPXpawPw==
Date: Tue, 8 Dec 2026 10:59:15 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy:
 add Nord compatible
Message-ID: <179674915520.953309.18261661747726773100.robh@kernel.org>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-1-95bb41a719c7@oss.qualcomm.com>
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
In-Reply-To: <20261202-nord_ethernet_serdes-v2-1-95bb41a719c7@oss.qualcomm.com>


On Wed, 02 Dec 2026 01:29:11 +0530, Mohd Ayaan Anwar wrote:
> Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
> differ from the QMP v5 offsets used by SA8775P, so it cannot use the
> SA8775P fallback compatible.
> 
> Group the standalone compatibles into an alphabetically sorted enum.
> 
> Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> I have picked up the review tags from v1. Please let me know if you'd
> like for me to drop them.
> ---
>  .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

