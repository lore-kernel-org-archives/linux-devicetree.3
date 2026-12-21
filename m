Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850757;
	b=4P7yY1TudD6IN9Yx5Jscd9tK14kjfDdLH1/QsKPJazwgNHehd97m793srDcxlM4BxZyL
	 96OM4OtVGgqVI74QY35c78RV5c133DGj+7usIZUzG+d+AWwdh66sLDnL6lSxMjM5Ssl6s
	 IdI9IiYpOe8LeWZlOx+ny6IFlV3POFp2CPtTro/t5WZcwrsTC7+ynGJEsH7NpxwwOjWeZ
	 GMeOxhYAoCUIx6koCHEzTZ2NVFrMKmkaOn2b3obJKKKbwC44G4zhdic/YK3nWh7/NqGv+
	 T0kPFuJJPwKI3Z6pyd3IqpvMaRwavUenCPB79bAs5acge0CN22oAiGFDoYu+M8OFxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850757;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xa2uUZ6BaG2QFsEx+8+b8ien7r6YNRNcG0Y+JDtTaEA=;
	b=Fi4w+CvXHNoJXP93FV/jBiHfPkYrNLale/gV+01ZY8xAg2B3y13Z/0viydMLnVarIn8A
	 lcrRu/aQHIPFmRDsYTZfba94HGAOuEeXSIOS5rrYyLPTp1u+QwcXNOFb1iEXXLrGyQkOd
	 JPrgd/YCuPtAiMSs1v7Nr78CWTPGOVq4R46sGkzo4nQSV3bHNsgsYfa+WEQ506PiOArKI
	 IiZ7ThcX6cXajDRRYXzQva3O0xKTsSTIub87Rs8FzwYzc5sFENqn1xAvtmVCK5pDCKiH0
	 oq6SoWwQX+JUZs2f5dPau9HKYraQHgqw/GrRThhDdODeJJL49QaNiL/ZYB++21lhsYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvugFjTF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34050606A31A;
	Mon, 21 Dec 2026 10:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvugFjTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5875B1F000D9;
	Mon, 21 Dec 2026 10:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850757;
	bh=xa2uUZ6BaG2QFsEx+8+b8ien7r6YNRNcG0Y+JDtTaEA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XvugFjTF8QBPOiXOOgMF2p1UKLej4/4iHlbuF/C5alzdGVbhMKIvFQsr9KjhSzJem
	 zrTAFtIxu+uNs3Pi9TEyM3q4hWw9JazYmgemD8Ak9AZNSQw+zr7NCIAeoG7SUiTLK+
	 v5Tg68UfFAXRcHCe22KfX/KIcVfxpK0hFez81rJlbKi4lNMoXP1zpswpP0cTpNsd0o
	 9kvSgnrnu8A9QAE/SKBa1J8O6mN6hv9Y3oPZZVM/MFlt+841xcklpBHMzBGGmGfiNr
	 3+MqS0UjG49pRHThB1YwchKw1YFvOm5WyO5JxgZkOZKW7KXni4Otoy73a3DBuAK44x
	 +VUFkZnAjNAHA==
Date: Mon, 21 Dec 2026 11:59:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xilin Wu <sophon@radxa.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	Luca Weiss <luca.weiss@fairphone.com>, dragon@radxa.com
Subject: Re: [PATCH 1/3] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp: Add
 Milos
Message-ID: <20261221-awesome-brainy-spider-e8ceab@quoll>
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-1-a3676a0fb109@radxa.com>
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
In-Reply-To: <20261211-milos-combo-phy-v1-1-a3676a0fb109@radxa.com>

On Fri, Dec 11, 2026 at 06:59:17PM +0800, Xilin Wu wrote:
> Add the compatible for the QMP USB3/DP combo PHY found on Qualcomm Milos.
> Require its power domain, which is controlled by the GCC USB3 PHY GDSC.
> 
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml          | 2 ++
>  1 file changed, 2 insertions(+)
> 

Clocks look unconstrained.

Best regards,
Krzysztof

