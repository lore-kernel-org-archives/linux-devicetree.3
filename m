Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919048;
	b=c3hkUcl/xw3u9636HBZeth96/nGSCtIrlYX5zENy9v16t6+whTq41xy9ebud1m1X4umi
	 MEcLXhTMLRlhWQhAlL889EP6LLwoxHUetwppJuxnMbKgwG3ROcbGAHA0w9ta2KRkQsm8c
	 Eon1TpUnD1CBx6+RWWka3oyrmyFBStGJvlkenr4sGmSk5urBnYCN//hz2B1hB2CKY3HCO
	 ZNXNZIZfLuSxToAa80qpiNa7AjGIHpkvkwdVRTinXgNGDVYydvnxJZnWtftWn7bNEaDx/
	 CX8BbhkS1g9vhEd64kmo5EO27/VOLPGZFmLnNTlT/JSgzTAXxKd2MUnUsdLX9rPri8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=V7zfepHo5oaVi8MCfrKEh2IyyJXyZNBMbWuFCx1ItnM=;
	b=IJEibK1VxNPuA2cY6OX2Fg5DZZbmyNBOlgLAvItIiTwh2BXEY6cydu9FLePGxsgImMJV
	 oD6gS2RRvmMe0hULm3cEoL36hVfxN+8i7YEOgHWSzCTdlRkG2F7UHkkckUpM6B2L71pvJ
	 fWTbojZNL4rN9zx6aJZcZDKf27ibtuNgfDVPia5twoOBO1qSUa7+LSiIbCr5WBV9B8Lq8
	 EFdQDmLtt0usEWWNwJHv1DQANlaCzwS9RDXmxZ4Zg3NmVh1+F6+RWcRu9ZVS9U32WkYB7
	 qGacWuRU0HtUf2ccliHyYJvq060kZwZxUt0M9kx4H/Pc0OlJca7BmI+puNa+jumYh/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YF7LnGAZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C56606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YF7LnGAZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13FF1F00A04;
	Thu, 10 Dec 2026 16:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919047;
	bh=V7zfepHo5oaVi8MCfrKEh2IyyJXyZNBMbWuFCx1ItnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YF7LnGAZBRPlqJocpuqbbNappG5XYUyMSaJbWS4tq4oJIbQfQWIvDYckzThB2GahQ
	 aTZB4X463U1E0y/TCN3tM5Ckn3YYriMwYTsnd01AIk+ShqIJMp9Uxhg3iA2nBUGJ0q
	 lVgo7rz1Zqg4BcJuuLYjoBRP1Ij+7FBENx0zCkRKr9Y5zP75Jlo4SZZRcFpM5wpv4X
	 s82r8ZZCtBOcObhExZEhGgNimw3S/UCjKqpIRAMQosgoefGpx1jCxUYaraL6kxEONB
	 RaIZaN5G8hYd8CcZihz+i0W7bG5OTmGEHy395y9ahrsFvuCt+NyrJmL4ZeP9ZPJkCa
	 DXV3h/2FJzcmQ==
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
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Correct switch "reg-names" entry "devices"
Date: Thu, 10 Dec 2026 16:10:41 +0000
Message-ID: <179691902816.733238.575456973750286982.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208234549.2804894-1-robh@kernel.org>
References: <20261208234549.2804894-1-robh@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=346; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=Qltm1c7ysexW8MRd3SJJtJUrLOUzX0rVLNAng7wl1dE=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNlS55kuc0fNuV/X9IT/+t6PB3d0NGzomrL/sLfpypOn7 GsYat4kd5SyMIhxMciKKbIk3u5rkVr/x2WHc89bmDmsTCBDGLg4BWAizScZ/ocp/M/ZHC9Yeqov LSmKa5/16cMHZi/7s/RU180N+Uy/5v5l+F8zn7siUePovqsRHlWfd82TFTCw8fswXda0siKyTjv pNDMA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

On Tue, 08 Dec 2026 17:45:49 -0600, Rob Herring (Arm) wrote:
> The 2nd "reg-names" entry should be "devices", not "dev". The driver
> doesn't use the names.

Applied to at91-next, thanks!

[1/1] arm64: dts: microchip: sparx5: Correct switch "reg-names" entry "devices"
      https://git.kernel.org/conor/c/1dc04c8ff32f

Thanks,
Conor.
