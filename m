Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688449;
	b=ZMMLauKTIZABHMa8ODtuIWc8LjS5EkeOXmu6KUvtu2pTv9EgXz7M+OXs+NuRMlqqh7UH
	 TVomlEHyi0bV4/6nlN6uAJdjjhkC3VaM5G4/1swlyNKq4/3Uhfi5STHR1KkWElF+m84wp
	 GvTSRaRDKJGY61KYnKOK2NeNn3AEs4mX6+qnZ3YrTGc1zXuIoin48DpjbniEw//iImTz4
	 PacYmzf7C9J2KxjT3cZ7+hp2+OJ0rHk1NaghaHzwYPhMxbbuu0+k3hht791hZz2yMsE8S
	 vocfxmHbRtTlJgfRHZ6/gtg2Ou9dpGkCT67MXqrN/wRkXIaWgjNqyBJZjdnGZJeT1Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688449;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZFuib/9sc7hu1VEfOkOgOXPWQbA2ntPtfaPBGsTsGgs=;
	b=UPsC60WSQtVo5T+FI4MexKwFk6E2Yp+MxbIkNeCNIK4oB+Wul5MCG7ON4jZO2UZ49lnG
	 JKSAFzeR//vhetoO8xym9uLIXjf+aVEbK4iG6cFL14SWwCJux+wiAo9PpA95z3b9wtEfr
	 isXNI1+JdzljsEoV/5BYRSaZl/pCOrdxjswYIlUD9aGcWZc0/2Cu6AapbHfFRsbXOyH6o
	 7BD3jDtID6gQRAleNPsfe158dMLFpBiSsXpj12WsxqKG788dbSFklR/+gGcR6aDUF2u4B
	 pfXa14SP1V3AK1Saynb07iQIJCB3npau/PFJeKqPyy3Bs7xLUxplFHt4i8COBFmt9ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=WhOZ9xYC;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F74606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 00:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=WhOZ9xYC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ZFuib/9sc7hu1VEfOkOgOXPWQbA2ntPtfaPBGsTsGgs=; b=WhOZ9xYC7Zo6pnTJo9cyBsBrj/
	pz2nTbUiTjxB0xGEFfMldvRqRckfY/7Mm+hZ+noY65JUmiz5lILXPVCQbXlFyIkaM9rxvwngMukMv
	CjCmWAbiC9jvU3nq6aCC7rtsd4iuaNODDLydRmmMtLkGgAwOugjXQl75XOmaCEWztVlJ/NHqfLOBD
	HVJGF9KABlZibkq7K/qL7YfkcX0cKutmpuxB1LVwNWXjwEnKEuX7txduroJYYpiccOMO443Fhi1ov
	ttfJyDXLPNSVyDq8VrM1UML31n9KOkcia5qkQzxb9zDABKr1JQsLvfv2hP4IV/tvUnkM0//cR8zQF
	rY+4OiAw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ARM: dts: rockchip: Add ArmSoM Forge1 board
Date: Tue,  8 Dec 2026 00:41:29 +0100
Message-ID: <179668688564.2247511.9574251529478070034.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126192746.1595707-1-jonas@kwiboo.se>
References: <20261126192746.1595707-1-jonas@kwiboo.se>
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


On Thu, 26 Nov 2026 19:27:43 +0000, Jonas Karlman wrote:
> This series adds initial support for ArmSoM Forge1 [1].
> 
> ArmSoM Forge1 is an industrial-grade product powered by the RK3506J
> triple-core Cortex-A7 application processor. It is specifically designed
> for industrial gateways, HMIs, PLCs, handheld POS devices, and home
> appliance display/control applications.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: rockchip: Add ArmSoM Forge1
      commit: 8fc25141492193349ecd334ca92005d6b22703b1
[2/2] ARM: dts: rockchip: Add ArmSoM Forge1 board
      commit: a470c5756affb7b347974cbb625d7a14f34a02d6

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
