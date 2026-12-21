Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845849;
	b=ZsqFXI7x5DwxZ3CtdH0SFxBMCCZimu70arYocAaSONHJyNuZQVNKWN8kK0DHWPIyL3PU
	 fDp6bSy1a8nJjt/s6Jn7+WrYsurx2n3ai0KB0pkS/7OObq/gycyvIHBW2S8jNUKVvpq7X
	 f+o0niVFOa+SNpD8iYNRAR6Yj8z5NfI60n9afvcx/BXNZD4ivbLa9mjWbeoHcPcSnpQ02
	 sHSSVlsXWHrJCTq3Wz04nHg30vo+CaixLfbJq8acYLu0jq2fnErXKyuHnRJS9odwrhHQj
	 4hSU4yvhQqqNLcSQUna/V9ro/9Pi0YIrvH+p+nkNCtnU6t7kEIKmXa5RdfdF+mtaxCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845849;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jW+ndOgIJTE8J8DGPdbsqGc3fX2auDu7nkHIsa1fE+c=;
	b=cCrrjpWG7wRXhWNBQToqferuJqSkVOMS9y5HxNCoXph13dbsCJSw9MzWuG7/lTnyIyWc
	 11t4GVs1cmqGd5CiXe4nqfNPPekRnLfJZ6ztUDZ+y60xI2/MfD2CYqr0HfbeX7u+0u3AA
	 dNAUPNLzzj4BaiWErjObBKZxSSvAE76woIo1HDsQ8A2E7IhwfTfYFY6xs834WJFFdmd5A
	 9D+ctvEgJdTn4FXxKVJpSG2iXepU6S1uMKS7vj9dlH4RflBORm9BSEBZJiMhfQbwuElQp
	 Tr7BeTJDCWM43GBRxY02ke+IcV6W6AXUSkafJQfpI+XXoEzEdq02AVV9NpnTy1Z57FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDLVaSoi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3544D606A69A;
	Mon, 21 Dec 2026 09:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDLVaSoi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E26C1F000D9;
	Mon, 21 Dec 2026 09:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845848;
	bh=jW+ndOgIJTE8J8DGPdbsqGc3fX2auDu7nkHIsa1fE+c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JDLVaSoiB2StRSsjeIoKRxo9V7MY+wOyZcG/OSTjFjDU2Rb5mfoD0NfIU20cnpCbg
	 47bog5NBwGLXdEW2Ufts3nPbW9G9icAiD4Xc5NrZb5utwoROolPDITBRANToBOmHFy
	 JczKRXgvqDCqEBK/ysGNRLiVIavqjbTajQcbNvodpA+PiSFSkJBZIHIZzAei1tSBi6
	 PJN5NkYeqAtD6r3n0LHi7JtIwP4cQljL0MuybPzveonnM7KGpie9dWrFpH8I8g6u1+
	 6KDpKXC7/jDt1zO96+C5TMmb72DW5aqF57OCB95DHOMgtozvSXObsmlZmlWJtSQkr1
	 mAw0GiHbreKnw==
Date: Mon, 21 Dec 2026 10:37:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Souradeep Chowdhury <quic_schowdhu@quicinc.com>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>
Subject: Re: [PATCH v2] dt-bindings: soc: qcom: eud: document the Seca EUD
Message-ID: <20261221-talkative-crab-of-fertility-f39c24@quoll>
References: <20261217-seca-eud-v2-1-0f77383b307b@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-eud-v2-1-0f77383b307b@oss.qualcomm.com>


On Thu, 17 Dec 2026 16:19:04 +0100, Bartosz Golaszewski wrote:
> Document the Embedded USB Debugger on the Qualcomm Seca platform.
> 
> The Seca EUD can be switched between two UTMI paths with EUD_PORT_SEL,
> like the one on SM8350. Require both eud-path nodes and disallow the
> legacy ports node for it.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Changes in v2:
> - Require both eud-path nodes and disallow the legacy ports node for it
> - Link to v1: https://patch.msgid.link/20261215-seca-eud-v1-1-d8ba3e2eaab3@oss.qualcomm.com
> ---
>  Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




