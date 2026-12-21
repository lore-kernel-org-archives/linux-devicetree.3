Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863111;
	b=4LzAnzG5fy6dCxiUuRzKVAhgv2TKIvjEPf36T5VlRbU/tmtmHIm6RKNUfnnAeoVHDhBU
	 cqI/Hz5gXlnxkUiEMKwEbCS+hjpXcAzclSM2YsmQ/kZIpZY42YdmcU89XnjU0x+JYYOa1
	 83XMuk7bZazCHPKaBGuzwZwkQeEH8+spdCz3FZCbn62GF5qUm6GSf6LPVFQHVfHHQ2iMZ
	 pMUlCm6W/YGBgLKokX8sY/589HbDYvMgN6eWqFdO3Z+o6JOsj5OtCu+aGtQCTspOiSg+p
	 jOha62fnoLjL7hPcSUKj9hHczZsVB66Yt8xES1IlM8a4INJNBrYZpRV1sKJn+KprGcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863111;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=AsNFX91Ta7GxF3UjuXlCPWCofdw/iBx+XnyJvigJEiM=;
	b=R6RX7rpfjtBKOL7HeWINvtCfcX3wLhQGmst3uGzb6MWgqXY/H6IS7zjgEigbZLCH1Z21
	 NnP+s3g7TFxf264bqEz9R/EIj1Vm4rhCPpR6MEVPwZEvHFPy1RW0mhL9nQ0s4Mm5+i/oG
	 GP9a9zPTNb+MwNGNMP9zY8rOviptGxp8VX2uTAB6z1yEq1r10eVt2KxDr6cgpElDA0ga4
	 mBLUnZ+MX8H1JBcjaIPB0KxiCI/OW+CqxgZLfIUWOfp/fLjiSVrdYsLzZQDMOmiTdru3j
	 X2V00afIWTW+yC7aWJ7i4mNxpSI63Ygbd3DXPYdSSpyN5DrZrjP5+cD7clrMYimsd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvxj7l65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBFC606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvxj7l65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE841F000D9;
	Mon, 21 Dec 2026 14:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797863111;
	bh=AsNFX91Ta7GxF3UjuXlCPWCofdw/iBx+XnyJvigJEiM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dvxj7l65bq0zor3Pv8zcnT3IPv7i87eEc5JlLF2vLq2TrBkH24k9RJVGZoTwBFmt+
	 v+zp32bXhL8SDy5sZL3vgRQrwCSFecW5vL9ynEMDk7L1fyajI3zjIwkqjgiKbaALh4
	 EJrxI7x/t8c66CEC/MfrExZvlkYAylyV17++ZcnBnJtNbDoM2Cnxt66QPdLzWDrrCQ
	 ko3ZpRNKZNbeCjZeAjM8vOpWKqsVOUCoQsl/hHG98v7lLbBetl01kEZHvm2keR2Bkq
	 BNXYQxwY/vX8K00WLCGFNkJoJbWqFy8rcr5/09hIWvD7gioJjdNPfmY2ICs5fZSHs8
	 IkF4tLEhFAVmg==
Date: Mon, 21 Dec 2026 19:55:02 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Heiko Stuebner <heiko@sntech.de>, Niklas Cassel <cassel@kernel.org>, devicetree@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/3] Support using internal reference clk in SRNS mode
Message-ID: <ayk1gZbpOxBW6bpg@debian>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211080311.4020096-1-shawn.lin@rock-chips.com>

On Fri, Dec 11, 2026 at 04:03:08PM +0800, Shawn Lin wrote:
> 
> On RK3588 a PCIe3 PHY port takes its reference clock either from the
> external ref_pad_clk or from the internal ref_alt_clk derived from PPLL.
> In separate-reference-clock (SRNS) mode, allow a port to select the
> internal ref_alt_clk instead of the external pad clock.
> 

Can't you reuse the 'refclk-mode' property [1]? If SRIS/SRNS settings are needed
on the PHY node also, we can define it in a common binding.

- Mani

[1] https://lore.kernel.org/linux-pci/20261206222606.2922399-9-cassel@kernel.org/

-- 
மணிவண்ணன் சதாசிவம்
