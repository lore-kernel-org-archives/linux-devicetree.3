Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919053;
	b=M/WuS0LZ6Dqg8d7z14htr/tn2ddvX6feZryag4VrFUyZ5EySiUjXOmIwn/VkRUzhgLgK
	 8mZOAuqITTpsStF+nyqCZq1jwyc+G4o7ui37U0byRy5lHCBfpLR/8gGuys8wYqp+Eo8D6
	 9rpPbJeiOoIN3bW+Zc4ayiMm6Z7k1JHlZH6sqJcSeis0TyRqgu3YI2L0Y1Qb/+AnEAKnR
	 jYHkKaZaXO/EEBYs2MpuQp1coHTDMEt6ulERLXYEDR98nAPhrm62/w7IBS0LsWdjUcs50
	 aNlUlPFzEGm3ji0pPM+0OMxiAN6nMyfLZrCsaBKMuwgKGxosAJR8x9jq3uHJ25+nQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=LOBVyYrDZio04hWrM9wd48OW4+GJrIYcbaH3ut3+QqQ=;
	b=ZLEKhtbzpLCjEiAAc2ga4QgehbI45nM9tHVl9YQqQxG0NieHpcnYiYXpe9tpriEjmk+N
	 e+jqdIA8rc8esquWKH3UTBj1YNO7QXa3NBXR4cDpytCrhHv1aPkSjc6e9M4xI0IXXPYVi
	 pwPwtPDoRVKrcZCrcSHS4WDPbfzhvm0nVz9PoakGjkRO61JV5f/Tv4Q3rIyf/qtonhszy
	 TytWjETkAQJ5zVd20J+4Rqcaka5BdWybnTHrzaMJnydsPiW5GqglENtcCgzNCg+uzwSKm
	 IVbjAq2f9lQ7zyvMAeKM6LvHJ/7jMOCDmxiIyvBduANWVFU/s1pag80qwwEADaAyEXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUV0fZlY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3A9606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUV0fZlY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3DB31F00A15;
	Thu, 10 Dec 2026 16:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919053;
	bh=LOBVyYrDZio04hWrM9wd48OW4+GJrIYcbaH3ut3+QqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gUV0fZlYnnoNGxGa/a8lxcni5lBR/tOo/BZy0EZ9kwSkBBvEeVhsHp20xXWbWWj3q
	 0n2GNxOBfs9t/zEjXDjN3DtAvwbCwlp2gM+fcyCed/hTpwWiT4MIDAJKAYzfdO8nmI
	 Z1L5UvrMNQs/0+64ai4lKY+9uiaRKfdqBuO7Jc0eFaRBaL7sIILU69jZKX46VQvbgi
	 LS4v8ktNNoRFE4GJmbRjcLqXKkwEHFy8NnlK5uIJb+9UKyYqQljUoctDXiyfhTyjE4
	 oADpeB2dUdxPWGkWTEGQ9mB9fm+CpGaWvrTs96oFAmIAQTv7shgLTxKv9KgrYgfNA9
	 /jH30SKoNgu8w==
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
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
Date: Thu, 10 Dec 2026 16:10:43 +0000
Message-ID: <179691902815.733238.4635787205498846342.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208212726.2578180-1-robh@kernel.org>
References: <20261208212726.2578180-1-robh@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=389; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=jOWHT65WtaBP3zz618r0yFbKqNmwFnLKGjlfNuDiXoI=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNlS55nfNku7pZySt+ZRl4hftWmy7KUV945xJbhUnnFtN YkL2t3dUcrCIMbFICumyJJ4u69Fav0flx3OPW9h5rAygQxh4OIUgInMXcTwz/LU7ydGm2bb3eQt n5d5LPbCzCaj94pcTXdZGLLuz9nN8ZaR4VPOZi9GrkiNTyYVmf5CeybPnVsTMHdCa2Fk2uSW+Mc TeQA=
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

On Tue, 08 Dec 2026 15:27:26 -0600, Rob Herring (Arm) wrote:
> Remove "reg-shift" from the Sparx5 DesignWare SPI controller node. The
> controller uses reg-io-width and num-cs, but reg-shift is not part
> of the binding.

Applied to at91-next, thanks!

[1/1] arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
      https://git.kernel.org/conor/c/5a13bc608a4a

Thanks,
Conor.
