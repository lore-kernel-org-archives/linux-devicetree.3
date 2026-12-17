Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492636;
	b=D95Wdt3Mrfz8aCuQT9EPsL3MoiuS15oJk2tdHvwZ8GcgSIKulYwgE9if+bFbHiNdC4oM
	 h8+NhYMZQXEhxh0WNUF+8bx6Mc6lgLu2LQspQOOJiCP80C9oNKDUdU3xAgg9c7+IusBDs
	 rthWZSpklNY4fnv/xH+LxHuGiRtQ9HX6iJXnHgYdNYVWO1OhGBRCmZ4mS95ueIlIUhvDk
	 /hIaWHvvFsJpu/GVd6or1z4Pak14KspmkW3FyQgpmizpHm3RSzPfmjCIaq3oK9uLvzwgN
	 wPvDcwW0BVb8/EjYnG7tN4Qf2rUTUiMCdd6Fkbh9MZU7dSmQpKAKT8z1RKWS3F7egmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492636;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5FVkscGa6bv6BOhPEat17/Wz8wvsZRVDcSu/A4b03uE=;
	b=c3m/vZsO69+dYzlCF/0oc9JQ8VtyRTP0k/nx/tXgQEyw5I9CH/8CVueT9ywVdmrostB9
	 Tdsff1OBdzqZHSSXidLgg+MD3JzsfBupFTD68gR1GmRKv4OMDQ04s9kxcOOIqEuXgcWtW
	 IJX7iu/itbP/UuCrwkgjj1pkU0GeuN/iUePGgEK//rkTH0pN46xUtdKSdlHFh3ZvrmC/X
	 fF5PO8Cn80c38FNkF2k8lpKhtXMGd+36+WhlsMuC1Pt2x+L/Rt/t3ttZQ3wSLIv17ZGV7
	 37bI/QiGXMmT2x1xe8G+gHpQZkdDl4lby5gE6q8vnYvhHx2uavUNvwxWceq8jCECLMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ61JysZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B2C606A31D;
	Thu, 17 Dec 2026 07:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ61JysZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25471F00936;
	Thu, 17 Dec 2026 07:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492635;
	bh=5FVkscGa6bv6BOhPEat17/Wz8wvsZRVDcSu/A4b03uE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KZ61JysZi9rDOd2Cc1bz5hX2+cdr7yaDLxRDEdhPdVrFdT8+/yE6BfXxlaGGhg6jx
	 JXJopcwE6ezj9YK9TqvS4ciL/KKKRUCGUTtleT34pDPS81R2RSGW1/Tui6MAhKiVVU
	 sEq8ecmWppTYiLNEEgnPDaxDcTTxXPwRtIngLtUZx4jufl10Bmfyn/5BXfx991fQ8G
	 p8u7E68UD4lscmjT4c5f/DoRnomkmDrwGKEpIanmxR3K9pqfYFVNmjr4wOobTV9q6Y
	 Zc38vVxpGKIrVaCyOS8awcNc5qdgGnpBh1LF75iaIGcwT+4CS6+TgZJzTHMllbB1Tx
	 p/st4qfemJ1hA==
Date: Thu, 17 Dec 2026 08:30:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Christian Marangi <ansuelsmth@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 02/18] dt-bindings: phy: qcom,ipq806x-usb-phy-hs: add
 the MSM8974 supplies
Message-ID: <20261217-supportive-sapphire-barnacle-938d14@quoll>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-2-22f424155c58@oss.qualcomm.com>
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
In-Reply-To: <20261216-msm8974-usb3-v3-2-22f424155c58@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 02:26:09AM +0200, Dmitry Baryshkov wrote:
> The MSM8974 HS PHY is powered from the 1.8 V and 3.3 V analog rails
> supplied by the PMIC regulators, but the binding has no way to describe
> them, leaving the PHY to rely on other users keeping these rails on.
> 
> Add the supplies, required for MSM8974. The IPQ806x PHY rails are not
> software-controlled, so do not allow them there.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml        | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

