Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578588;
	b=a99l5s5RBziHvpOXhYJ5LJscHkECSpHbOXWHtxzBRVCjfOEkdBpnYoJ6wPKX66dJV0/I
	 SLxDOu4O4SEbOq5CVOsmK2jyeZi9woP9PQ2zKLE8yHUdBq2M8ibMzlv8iibUis1+VAme7
	 jqVLuBGF6Ugw0gWOgDZP0JnLa5oHpqxFuSzocFFSX6i6fUhCqTyRtZO6BVGWyqr6eRx7l
	 yyG0F7HQeiE6ZxafNa4U6h9qO7+nt22fS/sjWg+8DAdB0DpqPSmqEWjWFxmWHeX3E5pEv
	 BDPKM7rE6CK+HvP160v/vG7Rv5rg3w2/HFJ9736dgo6to/grmllXvwjJWaUF86bJXmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578588;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gz2EuD3+fOzNCau/kUxQZS6Q/+72MKDh7Sux1KruBFc=;
	b=nd5wQodKGqHdqIUlgZGBHLbyp7fVnE3mBfOGTY3C2EZrIq5EUCatrwemMX+egwU+sdVr
	 Wc6VxMyYfFZqenz+iMyXTk0ZktgXPZUFLMT3mj0dqo0YW0KzQTvm1GWpgDZ3DO1ASXKwr
	 zZuESB1Zg2QKHPCeaOXNddjFWr7YklYD3VqKRQbiQ7eKPuXKX9aihBLJIkSVieIhdkcXS
	 3DM+6avNk7hWMl7/lXvaXcMMUEs1l4tY4ECdigMszKSvpknOGQWOZen3aXC8YXsIxI56c
	 6BnkfM5gSfjJM4tz6fULOLR7SlUYGa2/lM31LL5S64ehHCLuf6QxvqcZ1+PKgOZ+qbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX+hNP++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAD0606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX+hNP++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12A541F000D9;
	Fri, 18 Dec 2026 07:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578587;
	bh=gz2EuD3+fOzNCau/kUxQZS6Q/+72MKDh7Sux1KruBFc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZX+hNP++bZDRmrHC0oyYuQo90HxpN28yOgvc38G/AhXdLMI5uKgAxaxbuxD60bliU
	 xLFfWSObHNkFc0ynuk5AEtwPW4fH67T/K3KGWhzeMV48Gf7VWaEiGfl3hnMizn8QE1
	 +z5Zfw8Yiuf6dNRQ/FDyxNWOo1YYzgpuDhbiVNVk2IVCzTZWQbO6RYjbmCmVRfzVkh
	 kRwD+gcm0FfVCKE1oiomtIbSa+iinnglrkrJWxEHnwiL0bL5v5Pnr09WEOsGb4m28w
	 Aqpefgu40EjDVcPttqMMN/yhU6exIZ9noCGE26vBshnVE4gLqX90IpFOu9iW1PYm3w
	 jt92iMWcOM0Wg==
Date: Fri, 18 Dec 2026 08:23:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Heiko Stuebner <heiko@sntech.de>, 
	Niklas Cassel <cassel@kernel.org>, devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 1/3] dt-bindings: phy: rockchip: pcie3: add per-port
 internal refclk
Message-ID: <20261218-foamy-mole-of-champagne-adbef8@quoll>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
 <20261211080311.4020096-2-shawn.lin@rock-chips.com>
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
In-Reply-To: <20261211080311.4020096-2-shawn.lin@rock-chips.com>

On Fri, Dec 11, 2026 at 04:03:09PM +0800, Shawn Lin wrote:
> Add rockchip,port0-use-internal-refclk and
> rockchip,port1-use-internal-refclk to select the PHY internal reference
> clock (ref_alt_clk from the SoC PLL) for a port.  They are only
> meaningful in separate-reference-clock (SRNS) mode.

Does that mean that external reference clocks are not connected for such
devices?

Best regards,
Krzysztof

