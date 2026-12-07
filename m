Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686913;
	b=5chIQtXY5k+zPOng6c72oKlQUREPF3VN6A4bDeA3PbSohqlOJB20jVIf5Sc0p9zYzmff
	 b8kTlwis0NS7/dwjLUVxWeklIu+dMmWLkJvM9i4SCKyqY9nExcogj8DJG4hubfsqje+Gk
	 MaibSpJw3ThhsujsdWaIGAFA1JqP+GOHcbuwwRggUbPwwNTMrCSLfT7iqd70+A7qA4XFr
	 WBHzw2eZpgbUci6sZ7+otCPgIxq9vcypDXEacb5cvUVzBxXIPS4tJd729CbfPuCILKNVV
	 zBCKbqShRJSY6RO/Bp5taPVERIxwsDbZ6CeSeqF3x2Sr8P9G7rgPLkREPjHwddxciTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686913;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4ldnrV7omiC51q5lhxLFPhYPWw7T9Y2KM3brn43K+AI=;
	b=RDTU9Houc2ebz6fgEevdT0GS0DRAon81/Y5sJrpl1cnLWm9ONIUH0Ppou7OxZNQjKJK/
	 L/c0fR2KqXYgYjeeqpAkS4ZQswE2vU8/5UWmKuiJwaXsYxIGRO1NfIwgLDyjqmZ4/TZXG
	 ZGynexaRzIZeUPv+05rWJFpbdpFhL7uWzb2oPQU5JYrlaaCnw7caTMCkzh1t38zEBz91x
	 wpBLGgwVchk+OQERIkJOJaCqlW5cfR2prufNVKXDfSnQdUy3pkWF7prNVy7cCAPYHauAA
	 c5IkXrKTQYikzBP764BQjE6A4rf+93REwopT0ZzcEtdWEwBvWV02sB6umumt4xUQ1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=z7kEwbwn;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33C1606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 23:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=z7kEwbwn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=4ldnrV7omiC51q5lhxLFPhYPWw7T9Y2KM3brn43K+AI=; b=z7kEwbwnKbRE9gtAFWC6vJaVUe
	ClwPyRVDP9j4/5rQs9BTSSAdu4OgBlwj88pU2rG/uU03B/n/NYtsFf3iAMyFJR1v5S08wWapDMiga
	RgLL3PS9VkIL/fqup/OSzMV2bV4+aW1MmYF8rRtYBpKf4YbOix3/7VGM0Eg7E3zIcvRI4eRfaB4H4
	R0ipTyhayDWIt9UoBrcMYVVIMU0/BwH06mVgCaPQZI8YWKmnBFUomcPBvTezOIM/tCizup+3A7NRt
	nbeL+FtNo3nlwb4X+x1e403lbCJu5Y0LQEtDlO+oS0pndg0oMqiL6xojXuBMVMp6OH810PrKonwbQ
	7F4OF8bA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Cenk Uluisik <cenk.uluisik@googlemail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Enable Wi-Fi and Bluetooth on Orange Pi 5B
Date: Tue,  8 Dec 2026 00:41:19 +0100
Message-ID: <179668688586.2247511.13811014121980627414.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123105358.640680-1-cenk.uluisik@googlemail.com>
References: <20261123105358.640680-1-cenk.uluisik@googlemail.com>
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


On Mon, 23 Nov 2026 11:53:58 +0100, Cenk Uluisik wrote:
> The Orange Pi 5B carries an AP6275P module: a BCM43752 Wi-Fi chip on
> PCIe plus a companion Bluetooth chip on UART9.
> 
> Describe the Wi-Fi side below the pcie2x1l2 controller. The module's
> WL_REG_ON line (GPIO0_PD0) is modelled as a fixed regulator and used
> as the PCIe 3.3V supply, and the PCIe reset line (GPIO3_PD1) gets its
> pinctrl group.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Enable Wi-Fi and Bluetooth on Orange Pi 5B
      commit: 4c84946616ce8776c703d107e3beab23e9d3a173

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
