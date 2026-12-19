Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698695;
	b=UeAKB2GYCADxYK6BuvqeDFcxvdS8gtdxbnyl34o6CcEWbI4R60m3h7bFyZPo0CQEMkf7
	 VKoBXR1nLwx1vhkY8LfpukbLYUKvDQDJrZO3xXJWmBxAm+66cSlfyypRa0Ms6q2PrfDGX
	 GiF8ewvPtoHT9/0QUunBuKi5LfhtRrMEPlyDB0ogjGydNUJn5pp1E8wNBXhERg7IV/ofd
	 lKhWhyBas1FC/YcYQje7sB4X6NfyeXUlR5tsN9nXeq02gD7PgZzYQLRbZ8nyEI1SYGdWR
	 EbKKiuCH/BpUjsReX7MPUZGy26HC9kMTsoME7+DPYfA4zYr5Sn8eSTMtTsT1KUSj+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698695;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VsOSLRwOAOB/oF5dHfuyix4zU97gqmORdgDUeFYb/OU=;
	b=Q5QQRg2Tzny49qjtf76fUEuPeVR0or5YcaAQkxNR/2R50JEsYnrAsZz7y+YmjLGsgcoG
	 JzeDLk2flTl21GU2Gtmr75q2KZfbUi5qePK1WAFoWGGzgEnowqtj+nyenU+MxqGwBYuBp
	 Bq0UDizyvtl+mQqUmlSWbhV0JhJ1ivg9YEbzZnZAcsoV0WTAbXf2ET9HyKyycFlP+I2zE
	 h72duRiV7qKKFJKSAqjJBVwUmzFEckus+182lVzXgxZHhHZiAgsZgYJ2iFoY04W5SsKDq
	 ipKr03484qhkNq2sNmJvimWLVg4lSVdPpm2LkP6CCLXEjOvYOr3Mo2glMyooP/myK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ResTtz55;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCA6606A32F;
	Sat, 19 Dec 2026 16:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ResTtz55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DD21F000DC;
	Sat, 19 Dec 2026 16:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698695;
	bh=VsOSLRwOAOB/oF5dHfuyix4zU97gqmORdgDUeFYb/OU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ResTtz55hZL0WtzSXa0S9gOyv2O3h0/GsoQuKC7x9XJEg0R0wp3pVjL3P7BmWFfhA
	 8IdA7q5abz86KAPkuVZpajtfRFGo74pImg9rZ6AvnF5egAIu1t/kdKnyg0YsO135FH
	 DhTvLXcvQm/Ubrg/lVe4TMhEeCIaEBslDCXmOT+F2o9md78HQgLJhKpZsfgYPIJd1b
	 H+nrDBNiq1QhILbxG8aPTO6GcGTuQf0xyZNAB3AncYMtB9AzKJGtJW26qHNpQfeeV4
	 yHL1fnetY7TPtmevTQV/E3op4kxS4VVY7Z96S3XnKPfu85wlXETyetug+gTBWVGEG7
	 SWN0QD3SCZcyA==
Date: Sat, 19 Dec 2026 17:44:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: Re: [PATCH v4 02/17] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
Message-ID: <20261219-fair-solid-wallaby-78a82e@quoll>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-2-c57330e55b5e@oss.qualcomm.com>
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
In-Reply-To: <20261218-msm8974-usb3-v4-2-c57330e55b5e@oss.qualcomm.com>


On Fri, 18 Dec 2026 08:09:23 +0200, Dmitry Baryshkov wrote:
> The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
> SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
> identical bit layout, CR protocol port for the lane registers), but the
> binding only covers IPQ806x.
> 
> The analog parameters programmed into the PHY differ between the SoCs,
> so add a separate qcom,msm8974-usb-phy-ss compatible. On MSM8974 the
> PHY has its own block reset in the GCC (GCC_USB3_PHY_BCR) and is
> powered from the 1.8 V analog rail supplied by the PMIC and from
> VDD_CX, which has to stay at the nominal corner while the PHY is in
> use, so require the reset, the supply, the power domain and its
> performance state there. The IPQ806x PHY rails are not
> software-controlled, so do not allow them for that SoC, but keep the
> reset optional, as the IPQ806x GCC has USB30 PHY resets too. The
> MSM8974 PHY takes the USB30 master clock, which clocks its QSCRATCH
> registers, and its reference, fed to the pads by the PMIC differential
> XO buffer.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




