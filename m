Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953708;
	b=YdO+Jh5ON+V2y1T7/bMXET+tus3IiCBF8RaSUtgxD5h3ZT5Uw35qXsPOQluAqYX2jm4G
	 yxCRK2hb2Ptm3Z1iH1cym8LbnFKozUup/NYfnolyOWcS1JQJgQLQ/ol4Dxk4G+bcFlx40
	 eZ7U0+eD7q3gmRt2OSSRxe3gv+qqrKPprQwl39SQydZZAOZ9cUszT7qCG0euPb6lRm2/C
	 FFiqYhZTFvbSP2a+H2oeNvUp02EmjS5SAL8gd5Ouw3/xiE2znHfoAqWhXC+Pq4hwq9ByO
	 3pm4mdqL/4U4DYHMVTLyME9Dvv2i3XSIxgJQGNP3P/RmzqAxiZM9gGotPUeDRZywDOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953708;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=SvfxBWVbJSnz+mWIjdw9o67kr6iH5V7oaahv+TUpcEQ=;
	b=WuYaEUUMXtU/oS+Rn5uMbqgBe3rKrZ5zsVDw0rpCKTzmXyVExytb4FazZ41c/1xJsQDE
	 iGzBurn63UJuwCsuhXlt9jWmkM1twsCLT1iVzDwRcUVpymB2SMyqNNLGYn1evE0E6ojd/
	 Om4bKI4doUrDbq+UdIynLParUHm4wCz6EextxHjvNbtDea9YqDTUpLmpds0EC8b7pQxfH
	 d0y9htFBSswReJPDFmJS8AY+BsM3ltV9f9v+uyPlh2908bpDY3Q7xiXA2vdmS5VdgWrgr
	 S9+rmLu3gYMZkC0e66RkwlZpLRV/kXMkDwjIgdbgkGG1Btd/A1XGx6CBDi0J/PPA5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR7P7oc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E001606A31A;
	Tue, 22 Dec 2026 15:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR7P7oc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9DE1F000D9;
	Tue, 22 Dec 2026 15:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953708;
	bh=SvfxBWVbJSnz+mWIjdw9o67kr6iH5V7oaahv+TUpcEQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SR7P7oc8clNKi7Ex26tjjjYQQ/T+olwbcj4bT78zB1MAdf0rqCS2fImnW4P5ypwa4
	 mY1CrProSEXCUmW7zl6aIRvl3FsiVjjo1DOvnqhg2HnyOR5OUJaPORQFoTMHa1uvSK
	 fYgf0Ej2YqIBrfXMZvIX40ZaX/z19HaZjJv/ddTRzCOS3J60OjfclCrq+SNidjIcGd
	 IYhpC8LlmE/U8t1jcMwCiJ1L1OK7BWwK0Ni6W3r0X0Ve9jsVXgBN50SMuwWccz8mvB
	 fysZgg9gd3m+8qSvWNt4CKLpN6I2dPmIAkO1Yj93tCAUedFouBH1nBc/fSHuLPCzYk
	 Y46bY67wKBShA==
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
Subject: Re: [PATCH 1/3] dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy:
 Document vdda-qref supply
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
 <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:35:04 +0100
Message-Id: <179795370492.221401.959998179326745175.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-22 14:21 +0530, Hariharan Sreedhar wrote:
> The reference clock of the Nord PCIe PHY is routed through the QREF
> (refgen) block, which is powered by its own supply, separate from the
> per-port PHY and PLL supplies.
> 
> Document the vdda-qref-supply property.
> 
> Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml         | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
> index e8a779bcfe83..666f9ee0f4c4 100644
> --- a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
> @@ -100,6 +100,8 @@ properties:
>  
>    vdda-pll-d-supply: true
>  
> +  vdda-qref-supply: true

Looks incorrectly placed. Take a look at other bindings how we recently
represented qref stuff.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
