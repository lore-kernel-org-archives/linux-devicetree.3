Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311031;
	b=aTw5vBKdeb7zSrqeJ3BVd1WKP5K8LM/RPwlFf1uX6ZOGgEWKrSaYR0XHcTXFl7KHfLXs
	 TIYthyuWcbLHtbce3yuVOy6t7crUeiMOdm1jpl0oh2naZdIjbFfjTc0ZzMQQLsEQJtXpJ
	 wTlBfgVUmL5T4kcgqrPIhCqbNEuHUokmWkbfx8g9exxzhA9Gwj9dD5eGRL+J2kaPBA1Yt
	 x2PXaXmu2q3xRKVNCaTgwQf70hPoqpTHZdPRMrDBULEPSEdDgPoPhE7qtsp/t7JilxkTk
	 lNY/AXrNhKYFPtFcWHn4rIdpyK9gHoVnrF5NkvSdKZyy8LiiMHma+DyWSmKEZUqbHug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311031;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Tk/e2hNUSP/Itd0FWYO9QxccjO3tHqX2wyTASEezB+I=;
	b=q/k8aLlXPZc/p/kN6CzxjPf3u/fo7078Mqv6tWUUZtdMsTDvSpJ0v8N1M9lPUnebHulX
	 umTbkGOIBB8jobEejdrez9e1PXc3FwzkomdleX3BSq95vJ1hsKHYzsYRcNupEIKsQALdB
	 jtStizf0zXRyg+cPVMl5gLYMOFtQeWEkiO0AAFEfz8defELiWmhhUvKI0s3wMJYrVf4ZB
	 kN5mPjCr+E75csPEhmq6iTvbhoY+cbglgF8KB64qyCwVyp8rSRUDkn7lo+a0nknbxo6S/
	 FZkd3fk8++EVi7lyCh6ggU9PwWgzLe10ozm7hHyxHuNzgtI+6W95WQhIYcl7q5UJIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2jgFrgb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D22606A31D;
	Tue, 15 Dec 2026 05:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2jgFrgb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC8D1F01564;
	Tue, 15 Dec 2026 05:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311031;
	bh=Tk/e2hNUSP/Itd0FWYO9QxccjO3tHqX2wyTASEezB+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d2jgFrgbcX+ayrXtf6Ei55dMfk4mY81DMHkErZqkSz6xtN1H+VJ4CuQM9EJOiyOkL
	 qL0hx74pTLbKtPmSeDeGkd0XpKcrTrqQ4NDvMV+TpUfUC5nzTWNrMoKSzIXROtVWeU
	 5Mr+aem73bYGNNcXXMqxFnzuiO8mAX1BvCFJMiYX3UCe2UfOqpKu5/2oYv6gaCQBBY
	 x3suVhunNnf3NPH925k855W58Z1Tam+TUVxht7dwd0G76tI99HHU4+YUY1Ow+IGnVt
	 Td2fbGVAzxACEar4J723OKqFwzMtxujteLDOFjPY8VFJaGnZE6KE+020gHFOi5N+9t
	 fAr7qy2e8kexw==
Date: Tue, 15 Dec 2026 06:03:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Bjorn Andersson <andersson@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: firmware: qcom,scm: Document SCM on
 Seca SoC
Message-ID: <20261215-eagle-of-massive-renovation-96eebe@quoll>
References: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
 <b3b7c8b6a7200b85e2d321e125833631603eb454.1796846406.git.yadu.mg@oss.qualcomm.com>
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
In-Reply-To: <b3b7c8b6a7200b85e2d321e125833631603eb454.1796846406.git.yadu.mg@oss.qualcomm.com>


On Thu, 10 Dec 2026 01:30:05 +0530, Yadu M G wrote:
> Add qcom,scm-seca compatible string for the secure channel manager
> in Qualcomm Seca SoC.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




