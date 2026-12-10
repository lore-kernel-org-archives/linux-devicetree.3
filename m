Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893085;
	b=TjIMIO/HYMAJmsGsLu7YvPTmUoZF/7H+r5Bk4zhk3V9MnA7Kgo8fstPzo53xQVSpWNn0
	 dQV6spw6wyNiR84sM/thbuwk7hetSsBq/xBxLuaKnHK34hlrejaGCNxNjnSZLj99Ib5QC
	 yr9ev54S0LPn5z3+8BjYdzXEZcdDa7zcTBryHLrbl+ztAWaraBaTDn0RK9UJF/wRgNGBF
	 viX4MIZB2r/D9d15NrXe61r2FUTlutxEGgeF1ofJyQIP3D66G3RM4ry9gzhHmhXGGh9uQ
	 JiCULnYMbakVHOPYCNGthfIHxlgFzLo3Y0inOWjl4YzNeAlppK+BeTLxyTUc0ySTvsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893085;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+S2e9SNqiFW4phpD5ahAwzq1KeByOWN6Qsyxef5I8sQ=;
	b=1sV9cnA5fT+7/I1aun80plDSTv8zctJg9dCZfH+4YBKkWUWcGdKt3y3L6kdu+/LQ0eGV
	 Tjpf6VnRueiZjeG8fVosONv/oGbLZKK+Bbb2+bPvlkfPptiPwEdGsUXjw6SrxUoCbqad9
	 AwqrvU9GZ9TcrkYujqopA4DKZ8UmJZQMUpZUW+sgLO1NN26WeQo+V3Q108s9cncdP275p
	 DyqmUMJ7SVEsG+Zubh5v4IB8gswMSAxI0AkApS9Lou43nnxGNK2tQeDpHypTVsqzcAviE
	 AbSUg0miC6QbBG3t01UkXpfO52nRqB7sjDSSPcv9d03PckZAyWjwkAXxrC5oWjPAz/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtqMGhPm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808DB606A31A;
	Thu, 10 Dec 2026 08:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtqMGhPm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518701F00936;
	Thu, 10 Dec 2026 08:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893085;
	bh=+S2e9SNqiFW4phpD5ahAwzq1KeByOWN6Qsyxef5I8sQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VtqMGhPml5ySvwAaAlj+uPmtqHnrPFyLW6d82sY60N90ABbMBRWCiXeSAtZGB1MvD
	 bQtyaMRPfn7wP29lCfLjJS0FYbQe14sh2n2SIT0gAbPD4lp9rn5ZRZEVdl/bs6oQhP
	 RQc4nt0NJ5Xbx2JPT3fj/3z6nBm94vEvV2taf2eJIM1IC9oVrGFclC4IOMelNnW1lh
	 4wA1NGe32eOKFPO1kRenJueJXSJhu6v+NW0hYlfSN+gBNvZY9WcXeD4nnr6Cm5MWml
	 Nyj4+OeWGvW+rJsGzbJ94/EY5qS2k5bos311Lka415XvoVIzEuTuIuQGsKSn2wPO4b
	 KeTTuSxHRT7pA==
Date: Thu, 10 Dec 2026 09:58:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Yijie Yang <yijie.yang@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
Message-ID: <20261210-fantastic-weasel-of-vigor-a0ed1d@quoll>
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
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
In-Reply-To: <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>

On Wed, Dec 09, 2026 at 12:11:54AM +0530, Prasad Kumpatla wrote:
> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
> 
> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
> index 23d12e07e20f..2055f266c08f 100644
> --- a/Documentation/devicetree/bindings/arm/qcom.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom.yaml
> @@ -201,6 +201,9 @@ properties:
>                - qcom,kaanapali-qrd
>            - const: qcom,kaanapali
>  
> +      - items:
> +          - const: qcom,maili

Sorry, but no, pointless. I already rejected such fake boards in the
past. Also, duplicates what was already sent.


Best regards,
Krzysztof

