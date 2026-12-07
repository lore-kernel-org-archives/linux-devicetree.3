Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686913;
	b=JNN71Bsd6kqa0L6PGnD9fQQbIfgFCPKPFNrFT7Rlpktp59CH/nBAmJJo04spiarPeYoj
	 h7b+XuQ0n40fMoKbteT28YtpHW7DPB9lMxsfLIPZbr7GjnTbh0OPg5L7WiN3WjDAFbzaH
	 U6p00kf68fHW6XntPNZq7j8JJjuXaNuePxnRjnR8TIsUFLTYg76Bzbd2pRwhnYn/8BIdZ
	 T5IxXxoaLyDTczkzgDeUFRAbA7Qflhy1q9HFYI59oYOoz05ItPLw4rPT3Nbw1Fkzvovp3
	 pP9cyEhHQRAtMVx9vBllhaTS+4I1NIp7ZF8lb3HNjcURRe4c46+TZMVMiw3K2LH33bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686913;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LtuxcUIrX5KcXu94JYhWHkXEflTlXPj96UE6chesLek=;
	b=mP+pRNDaUOX/WpFpMr6rAz0AD3a+0bSfXo9+dukJPGZVgE/JBRkO4aoFrQ8NXXUKUx1o
	 1k7xM1ivwzepRGDJM7R/ztsiVyjGg8HARXguslLMXB7h4PjuRW0hy4x9PaVftU8dyNZO3
	 JHhBsIxIpLzXMuEt9Y8PQbD3HDZpThHnRH9+hqjGEA49M17bXQMCgwNtZiL6j2/l9sUcS
	 DemO0NYA2WXTG4yP05o/yrenl7+hYhM3D2LwjWNG/QR8Ka9vq/536HVTBSuk88q02jR14
	 Z3WGq21OVCX04TQVgsUNcHbvBZXC1Vw2fw4e2lAsRIGHk95PViO21s/fN8aGCHy6GRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=sHwNxF9d;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736D2606A33A
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 23:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736D2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=sHwNxF9d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=LtuxcUIrX5KcXu94JYhWHkXEflTlXPj96UE6chesLek=; b=sHwNxF9dDn8AZfjjwKZAabei9P
	NP+xFtGhQTvXlEtP8xsP/j0O6q270FO38v+z6EI1F2mrPXaUaoPV5w6CADYRUKL09Uc4RfeYylyCK
	uVEPJv7j3ikmi5w0irdh48+7xjtN9MuGCvgErO/+5bqf+id1W4LttNL0cKkTcXkNjgGgxS0pk1sgK
	dlyFcY/w2+QfATtshBIAOCs9NmKA63we3r6JplaJuAv1n6NcFqMMmzjg5l0mmxZANk6Z5pQ9FVg20
	xUX1q7UhNGZnxTHI5rrbkI1OimGLuI14P6tkf16J7P7vTqYQTM3DEktPmcF4pLC8/Jc8TSnKDHGN/
	uKS8BRPg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/1] arm64: dts: rockchip: enable Type-C for 100ASK DshanPi A1
Date: Tue,  8 Dec 2026 00:41:17 +0100
Message-ID: <179668688574.2247511.1502483439162137904.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201100000.249569-1-amadeus@jmu.edu.cn>
References: <20261201100000.249569-1-amadeus@jmu.edu.cn>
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


On Tue, 01 Dec 2026 18:00:00 +0800, Chukun Pan wrote:
> Enable the HUSB311 controller and the corresponding USB nodes on the
> 100ASK DshanPi A1. Remove the VBUS regulator from the USB controller
> supply, as it is managed by TCPM. Tested using a USB 3.0 flash drive.

Applied, thanks!

[1/1] arm64: dts: rockchip: enable Type-C for 100ASK DshanPi A1
      commit: e4421a2e1e249d26f59dbcf641b5dbb9eba2f167

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
