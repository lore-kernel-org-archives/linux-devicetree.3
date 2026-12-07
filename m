Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640121;
	b=d3X2BQl+QfmJxqeXaBnW3p21efx0WIIu8KslZP6WYGJ4DQMcKyQQU3mI4ReL+u7+qYmt
	 dk/Fqod/Xc6MwUGC8KSVLGvU1IszKM9fcBrFB0TAES8mNWLEfqW8QlvXa4i4a6W1gwfo8
	 gS2Ey1WdBhSn1PI6lr4rdWhTz0vJcDHQEXT30O2EUmNbWJ76MwHwgbm4zzD5O2LQWq7Fa
	 aFGKkq8eDflgyHL569/wRzXDyeD0oUJZjcd1cCbK513GSpXY837xwhCDzq1yCh1q9CAkX
	 +8HX/cvgki4M0AyG/b/VbwfLI0G7DukUPmBHpyZGsXl7fDVUBA4t3gajW+XwEQw2i8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640121;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QWuCiWsJinINr7iOKSor2XdR/H+YtQvVGDaqemDxWyM=;
	b=qYRJc4gFjBlqfzGntNR0jBipAOTJK5ShUe49ifqK8HTamnxJYVvlsWrXVtIRGRKzyTuz
	 Wk+PJYj3tmNbmVnX9tpWY2cR5SG+x5lB3ZgSt9H3eYlOCf3hzKwIWZG8KqLWVwJiDweV+
	 9lNZUmipKZABg4j2aXZefxPXSfxmxYo9f+mjqCoet09ed0FLoFzlYpcPpVffOANtA3tFg
	 Y+WNt6hgrgYg5my4KLZIkxF8dr1t0nF0JRpzsG2BV3ifqGS4gtTItqIkbIY+Rao67GsqT
	 BHC0Z/C09D6E0BQeAxZIRz5A14fpPd9qVMQk6rTO8CQJb1rXS6W2BTHPlGOHH/OLaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdrDv6p6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9B295606A335;
	Mon,  7 Dec 2026 10:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdrDv6p6
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5F4C11F00A12;
	Mon,  7 Dec 2026 10:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640121;
	bh=QWuCiWsJinINr7iOKSor2XdR/H+YtQvVGDaqemDxWyM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EdrDv6p6rP+YW5RXYXi5l0s7WhcbMWxYhv9s6uN0rRVys1izi8SGE2KI/KBwP1kA6
	 EbIrOPRT2NRHlCdMBJr+3WsaUgPh7QNFyq4LqLOnBGUx7ePrWX9IUonU4LbgVv0eW+
	 mvKss5+HQMrZqwPJANNU+PPNYSEHnnAAvza2ELyrwrOaKYNou1mDOaVil/Rq+TZNXy
	 UKzo+dePjRn48ij4uBBBms1vnjOUR49oR0/m+04bUGYfaSmYM4PxROGR9PRmgXzvdg
	 jMTZwauX+4UVEBzzY4HpQMy3SDVsW8pAPm2tvksMp4hCVTFSPl0lj/C1QBKG4eElC2
	 0fsA5GZrBWaRA==
Date: Mon, 7 Dec 2026 11:41:57 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Message-ID: <pahfmmwvoo7r44axbnpf36o2vho3gg4orrqmblomfwbq3gnvxs@3ewqodq2vbar>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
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
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 01:29:10AM +0530, Mohd Ayaan Anwar wrote:
> This series adds support for the Ethernet SerDes found on the Qualcomm
> Nord SoC.
> 
> Nord uses a QMP v7 SerDes block, which is an updated version of the
> SGMII SerDes PHY IP already handled by phy-qcom-sgmii-eth. The driver
> currently supports the 1.25 Gbaud and 3.125 Gbaud configurations used by
> SGMII, 1000BASE-X and 2500BASE-X. Nord additionally requires the SerDes
> to operate at 10.3125 Gbaud for its 10 Gigabit Ethernet interfaces.
> 
> The series can be broadly divided into three parts:
> 
>   1. Add the qcom,nord-dwmac-sgmii-phy compatible to the binding.
>   2. Prepare the driver for PHY modes which require different SerDes
>      programming and readiness checks. Existing SA8775P behaviour is
>      unchanged.
>   3. Add the QMP v7 register definitions, 10.3125 Gbaud programming
>      sequence and readiness checks required for USXGMII and 10GBASE-R.
> 
> This series has been tested on:
>   1. Nord Ride SX platform, which has a MV-Q6223 switch, running in
>      fixed link USXGMII 10G mode. It has the QMP v7 SerDes block.
>   2. IQ 9075 EVK, which has the QMP v5 IP, matched by the existing
>      qcom,sa8775p-dwmac-sgmii-phy compatible.
> 
> Changes in v2:
> - Group standalone compatibles into a sorted enum; explain why Nord
>   cannot use the SA8775P fallback: Krzysztof.
> - Rename default_interface to interface and fix alignment: Lorenzo.
> - Rework the series to separate out v5 and v7 support. v5 only supports
>   line rates of upto 2.5G. v7, with its different register offsets and
>   programming sequences, has support for upto 10G: Mani, Sashiko.
> - Link to v1: https://patch.msgid.link/20260923-nord_ethernet_serdes-v1-0-f8ac1c487882@oss.qualcomm.com
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---

LGTM with Lorenzo's comments addressed:

Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
