Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441630;
	b=gyZTalVDYB10ZtQS76ooeUdP07ZT+HwpTa2b3+TpApT2xb90MUIClAl5pRj6Q4BL3g7g
	 /giCgC8U77l6/Hi9wv5tMi/2NbABncrDstUEJOrhk6ZQEKZS6LfkuaU9be7gYU9fmAlwv
	 eeV+zach6o+rKK1amnIfE/4t+nrnfycIBMjjN8EyPZ72CvOPRHQ+3nYzLn2Dk0S/BmCom
	 5D7G5J0sRUZ2TqPxq3z0+M3b8PnFvQBexHB2OtwhWoxkZ29qwUA7F3ZiW7VSp67l9joz4
	 JBtmKF8lGstxoU6L3bwyz7LfasDiJE7LqqwRiZpJ9A7SN97McA/WmADyPoroZlQUfMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441630;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5aECYj3jWnSYyZe9zEPn5XccjiarP3+2jLTbjODh2/o=;
	b=B8BeLOjLH31H+mD+01aNIzGENvnkNbZOqUPPP92u+IWqgQKBrpj2tWE4jSmaWyQEEEMn
	 AMUSqrM7Jgk8GJdWVWU9uE2PFOvOEZQxOY086ciCv5luVBl9sNFy/ogJWZOkbbBYG6Ctt
	 CD5ucNM0H1zpM5SSwmdPlv3vcO/rmOG1zlmXlMNUKrH/lcCHPcYZqCpMExzVgU1bGuB2W
	 dRu4DJPtLFxr1RK1xxv7KjkVoMRhFF9PLD3cLiI2379gZ/R7GV1uJ1GxeEHBM2xPHTV2L
	 3M7KoQ3BRmyiNGAzZkAYCbhZOeLY+PXfoKGwLEV45Cjsohyhq0/p/bB0CSbeoWUyJUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hn8Ipsi1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5574606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 07:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hn8Ipsi1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9F01F000D9;
	Mon, 28 Dec 2026 07:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798441630;
	bh=5aECYj3jWnSYyZe9zEPn5XccjiarP3+2jLTbjODh2/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hn8Ipsi18yyIgROmhhLanlAmexxzIYhFrmsrB9/NQ8GSSrp6bUbC0XS4o08zbk/Dv
	 Jh1giKdZm+hHceBrpnAdQnnMD06MSyZLlMLeQDIitctK7ks3yLawSf7GfTXORkkekH
	 xE+Ol5sxpVGBFHiu5R+sQGM9qvaKvVtP0b8PBTKMUUOnHF1gyR/n0duyL34Tu9xFtK
	 mdISio5Y6LgMMnZ8XsCubk8pvBlq08VpUxFsFpE3Gf9BPcjDXfoqJ19G4ibrpEjVWg
	 f8Kt4oJkLmErUcI6THqyoWoNDCMPaG0it+0T0LZc4e8PEhpADEy19Q4dV9+3Sib6X7
	 /0TUK+RWdqLZQ==
Date: Mon, 28 Dec 2026 08:07:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v3 1/2] dt-bindings: soc: rockchip: grf: Add RK3588 PMU0
 GRF
Message-ID: <20261228-savvy-tan-myna-5358fd@quoll>
References: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
 <20261226-b4-rk3588-reboot-mode-v3-1-30ad3125cc6f@vip.qq.com>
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
In-Reply-To: <20261226-b4-rk3588-reboot-mode-v3-1-30ad3125cc6f@vip.qq.com>


On Sat, 26 Dec 2026 12:56:23 +0800, Ruiqi Liu wrote:
> Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
> General Register File syscon, which hosts the persistent boot-mode
> scratch register (PMU0_GRF_OS_REG0 at offset 0x80), and allow the
> reboot-mode child node under it.
> 
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
> ---
>  Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




