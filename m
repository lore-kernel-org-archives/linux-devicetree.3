Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686913;
	b=r56pEOSl0Wgc+lqg6X9emcJEm6y9xHVXIEJv/rlzCgjxi0EOuKDCkWsDsjyYmZP7m/k6
	 rETySA3sCIaCumUu0qWD6qZ+g/gp7YpLjA54XvUu32r9ZcSsYSsyWgBM+bjc1G81Wn78c
	 uw4VGxMaGZUHvFH0LuozBPWM9ZwJ9FwDfkDzvUhXK+F5GTJOGQqymVV72SoVufePUxA44
	 lzPBYI5cmfmdOakr/ttwDMqynPV44OQQA847pU+OA5hnff0Dmsm8taEdkgfiJK0GI6ChM
	 Ot+VHxAYod+LuWxHwWAx46YJeJFUdYJVrnw5dVPCZ8CzyQfzNMwzzo5x5mobfLN6WGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686913;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bcv6dndvVq8UavdQCQIUptFrMLKwk/TVjXM2c8Mc/7s=;
	b=RpAth9WGHHr6ieo6aMYeUujDSnx0sk9hDqzGV+QoOf6A70/97lS2HMnCLaILLHzXs3RT
	 53jNpStBinSIHC9m65EQawXONo3Bw63tWeV0cSniq+EkfEql0279vdGaHjIpj2hcmGR6V
	 FIqGH7ufDtFtCYV2URTGuCKIpcZVXzw48ix9StB75opKU+BlNKip9rcAufKc4tHan+Wi4
	 v6ePghWoVAIgGvypVG2av0152PoH9fwkNqgGmJaROjmvdK0swUhLZM1Lebko7AuDNSjiH
	 N6KopAl8fI+kXp6J1ToGfANcQ0Xy20E/C4DEjymDlqnBfpcxilQQzWchq5aXbqAlUCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xF9+AMff;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3330606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 23:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3330606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xF9+AMff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=bcv6dndvVq8UavdQCQIUptFrMLKwk/TVjXM2c8Mc/7s=; b=xF9+AMffk5100LZAldlMGxSbuU
	618NVdneC0idJ1Bp/F21k6mt+sBBMmCQxRcG8U+3tgY/FTUEnOuVgWzEnjkvFyqWMWiTvZokNc+/o
	wqgQjh2h3V8EUt9tTzfg9ZvmGPStfvO7ZAUuuJqdRLKbXefvudVEbY5iYkXLlxkzmBD+Lll2D6D1B
	VeB6pkxtEmVk6+QaFsaQgZGUEtrYcw/bgUJfZWsqLDHMWNrOSf5YlcU8uWbUdKFQgs0jCa8qzLpNj
	NXQSZOOiRAX/d/1Hbc9yvlWvdfO77J73lDLsgxtXzIUkaSWn8Wf66jIXFE7QpsT7RyrBDJqPCzzt9
	kbhS/z4Q==;
From: Heiko Stuebner <heiko@sntech.de>
To: Coia Prant <coiaprant@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v13 0/3] arm64: dts: rockchip: add RK3568 XPCS nodes and enable SGMII on Photonicat
Date: Tue,  8 Dec 2026 00:41:21 +0100
Message-ID: <179668688566.2247511.14353727313770950839.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123165703.667564-1-coiaprant@gmail.com>
References: <20261123165703.667564-1-coiaprant@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Tue, 24 Nov 2026 00:57:00 +0800, Coia Prant wrote:
> This series adds the RK3568 XPCS node, describes the RGMII PHY LEDs on
> the Ariaboard Photonicat, and enables the SGMII LAN port on the same
> board.
> 
> Changes since v12:
> 
> - Move the XPCS reference clock from the SoC dtsi to the Photonicat
>   board dts (Heiko).
> - Set rockchip,sgmii-mac-sel = <0> now that the PHY binding has landed
>   in linux-next.
>   https://patchwork.kernel.org/series/1180426/
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: rockchip: rk3568: add XPCS node
      commit: 30c01ae7b44bbc0c6ecf7673f77e7e221e1233d3
[2/3] arm64: dts: rockchip: rk3568-photonicat: add RGMII PHY LEDs
      commit: 148717bceaa24991ede8560f76457e55aed6319d
[3/3] arm64: dts: rockchip: rk3568-photonicat: enable SGMII LAN port
      commit: e977e7f4647222de3c528b9a5abd86d74e53bfe4

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
