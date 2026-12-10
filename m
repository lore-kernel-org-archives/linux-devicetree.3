Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919056;
	b=VH5VZG8t+sMw9pgWL8V1Cin2tF8HY1eVqOYgJs5Y9GXtQMd33lT5EN0EpKVlqkYkfBKh
	 GQEH7Y1+/6gbblCyDrnnYTrgVbH40OJ+cC0aWouAJFLP2U/bjnE8GY9H3F3Oj7ocdTxxH
	 VGovQlkwTQ9Mv7X9YAgVdJez4KhXttuWKyXhvb0xLAj2tdqSGQbDkiY/gVDS0myC/RKkU
	 o6XAmBB0xa2UrnwxI00P5aGGeQv4y/ERIeCkiiRIN29q4vZhtpvcsKC7Stca9Y7Hx3fPI
	 HeU34DYpWcohnNSFKlBF9gN8EiGPcRjoHJKu/hJjNUy/1PB/F+eAlLBE+ozicfjlDwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ye/3ND4qCEaJn/wzcXBtKZhzGX+QOiCMQhzZUK6TCPc=;
	b=doJxinovI2gTAZqwwIJwEBivX2tLuxC/NaaxqUg+fMsY5yEfnpB/tEnd1A0xMdjgI5mJ
	 VlLthp+sJiQBeWkOwDzYxIQGOdzQZYPrKwDeZK+BWLt0IRNON3pjtE03y7yzs1mc8rYY1
	 Vh++7IxhBeBD26HRmOhbUFeWnNA0R7ayE9mxb80FdQ8acujZlDZMsVVR2ROMTJjzseZqv
	 JEnSvD7g7uTzNos2pPT8ql4EuSjiDC/Qv+tk5LeEs3gj/1o/7DCLBUg0HFNlf+5cHk1yy
	 zlg5zi6zAeb8esYFEx9Du+ShYFbog+QaPzUNf4qqF/afdnl/MtfnTlmJA6w9epOVf7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S43mTnHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016AF606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S43mTnHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628E11F0092B;
	Thu, 10 Dec 2026 16:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919055;
	bh=ye/3ND4qCEaJn/wzcXBtKZhzGX+QOiCMQhzZUK6TCPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S43mTnHvdcCZiANfvD/6JwFGsCEWvAIw6v6o3fd9zAcuaL0V1qWZ//h0H9inYIYIg
	 KAOJMYUhFlLVJJLw1rpS+jwumcZ2/3YckCjNPLYGH1lGJmY8U3ZBYZ1NBvxttltzLO
	 THifdOPE2Rz6I2dwQpnqxAa4rcOjJUjH9uCQcv1FhYY4NTT9FpHQOWZppExPuLDa0B
	 HFaYE32tKOdVk8jbYSqIqRvZ+ihOVCVBQvRuQ+/7eWn9y40ItXlPRsAQyuLUXhzi4v
	 IoTOhxOLvs64ui1yvbPq8HVS/dOIxzmdt45sVA2z4W5iu8b/qFO4Z9iCX0uWm5PXdX
	 maLbGToMDyXdw==
From: Conor Dooley <conor@kernel.org>
To: Conor Dooley <conor@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	"Rob Herring (Arm)" <robh@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Fix spi-mux mux control
Date: Thu, 10 Dec 2026 16:10:44 +0000
Message-ID: <179691902815.733238.9580080345762496664.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208212715.2577794-1-robh@kernel.org>
References: <20261208212715.2577794-1-robh@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=326; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=tBasDHaJycOLbpRDJZuma1T0DFRzippplMLJOtgnuuc=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNlS55kT8058vTPjVPqCH7zxh6/N1twRt3UDc/W22yvud f+OrRS+0lHKwiDGxSArpsiSeLuvRWr9H5cdzj1vYeawMoEMYeDiFICJPOBh+CvDW7nqvUCBa2VW qiNrjXt/mm1DkPKb7jzB/WJGi+d2tDIy7Nl5w06Wa1mbtsHZt3dlf+6/xayWE9iTcu+mmus8RwY pdgA=
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

On Tue, 08 Dec 2026 15:27:14 -0600, Rob Herring (Arm) wrote:
> The "mux" provider for spi-mux mux-controls has 0 arg cells, so drop the
> erroneous 0 cell.

Applied to at91-next, thanks!

[1/1] arm64: dts: microchip: sparx5: Fix spi-mux mux control
      https://git.kernel.org/conor/c/69403e63323d

Thanks,
Conor.
