Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492964;
	b=Jxm0yxjl0evTwZVOpUNbpdOQ7bIkPqsRER7hh7Hj6c09u+usm6Ak/1NikfMBkC3bzzn8
	 /QkHw0mYi4Me/VJchsgCOd4UJkKiRRZ7qk1CkzS7niLUNux3ozF+h8E+lSJ7nhluFSKi4
	 p8Q9v5IqoeUrowDsgdB9Kd25THkU+bBHJT6YLFwgB5WdZzhW55CRDvjMuHu6ru+FbUPhp
	 C9mMGcIk2s28tkhsOZRewX3wPWLjm1A7/UafN1J1QwaYlEfrjjGlO1LfPLCBY88BK6tY3
	 NwITg/tUG2Wc/cWpz6v/Y62eecTsVa/bpkMwcqDKw+jyDgSvkW+TxJcd0+mVHictSLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492964;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7JqnbsAv3Q3sBxHwgM/9WXHPZCEYJQHpSgMvXK5t+Ng=;
	b=ckJI1GEvZluVAnu2RQj1nlvyKt2nvjDRLfk09Zlbs7hjyQEfctD818wZhMJ5psyUVIJd
	 DlwbXFDTGa23Ge/aou/RyYfeSnv23rBoOLI6mC4jfTWc9isYywIF5Jfcxq7sWduNMhOqv
	 wtFHNWG3Z81LaPbuUsL71+vqUcayKcGH//qVK/peGDfW5JPaBDU8+T2/kWHDu+8l6CCX/
	 d/6By4bWGifZHHhgEqXp/LfhOgfAJSf2W46mPPm16Tsa2ug20AbCEDyqtpf7fju8MgNP+
	 tWaDsRosvt0w6Z8CH8mICUPFVE5m/idAeQhf4IKzA4ORKr9nYwIHq4NwTQI/Ri32sMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFoOtLZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7C3606A31D;
	Thu, 17 Dec 2026 07:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFoOtLZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9801F00936;
	Thu, 17 Dec 2026 07:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492963;
	bh=7JqnbsAv3Q3sBxHwgM/9WXHPZCEYJQHpSgMvXK5t+Ng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bFoOtLZegXa0TWiqRZvTH6oZWU00ar35+16Oc++9gYyp+Yvc6SsuY36AHP9Z8ADWE
	 SB17OQbPMA2bsMDrDiReEXfSJXGvFxljq0uztuY0UG85Mqm9OHMeX/24BalZFG3vlp
	 +wINreSeLkWNnri+5CkUp2bw8kR9QRS6VQqEhMSaygDvDcEQu7gORg+r6XCF2iXCVE
	 gfKnFPcj55NiuBs16NIvRibPxH35Ku/hKGiMXlMSrj6sgE5VzAXB9zLGlcR44riyHf
	 HM4bmfmX26hs7QfkG30BcrW8P5bEUMsCn3Bv+/iRfV8gR+U2zkX5QmKjX4Nenymzvi
	 mlmOBwuhcHaYQ==
Date: Thu, 17 Dec 2026 08:36:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Christian Marangi <ansuelsmth@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 04/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 the MSM8974 reset and supply
Message-ID: <20261217-competent-discerning-falcon-af03eb@quoll>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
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
In-Reply-To: <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 02:26:11AM +0200, Dmitry Baryshkov wrote:
> The MSM8974 SS PHY has its own block reset in the GCC
> (GCC_USB3_PHY_BCR) and is powered from the 1.8 V analog rail supplied
> by the PMIC, but the binding can describe neither of them, leaving the
> PHY to rely on the bootloader state of its block and on other users
> keeping the rail on.
> 
> Add the reset and the supply, required for MSM8974. Neither is used on
> IPQ806x, so do not allow them there.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml        | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)

Same comment, I don't get why this is separate from introduction of
qcom,msm8974-usb-phy-ss compatible.

Best regards,
Krzysztof

