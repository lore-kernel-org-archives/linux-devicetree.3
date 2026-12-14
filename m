Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243063;
	b=2x2S5pG7+MIqNvhhLDvJzI4rZPC4G1fi7hDjY+PGK02wtllZ8kJlPIKTagSINhFCokrA
	 cnIAcknD61uxByKQS1cwvi6MynShlT/XdWYPuIfB+xwDUWiiMKdNoJ7oSQkDlwBzb0loD
	 MEP9LWBqefP50/EQ3kgHOzgqW9XXZNLPbT8DaLn+nWVn1WzDoTAD6wRLf3n9Iq/XTUmfY
	 j5qdCqdE+NYbvjHgZMARP+/k7Q1rbntkkH89bdoCUm73f4Z78cof2F15RrJ6COumK7EZb
	 6ODjtxVhwkgG+gbGu27/TrYkjrW0mGIrkaA7JyIF3dMCYHdKhTc+uY6CiEdvNfmNokw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N5aPp7iglX/p5k4s/CPvKH7jz4dkdKEDAYh0PkB4Las=;
	b=ndQid5gAwhNizW0SFWWP8JHKq+aWbOYa/nRx/K2DxmJe6CDQ9GZecVRyJKcXHJgbeeFY
	 mIwSkkDoRbDw7Ejy+rG6LVWrwMi0jPBWKn1jP0rFJMekBjUl70ZszVfeS1fZ5y3tnEPU/
	 h3sYcikRgNBDJTrJJRPgpNJ9l97FnJdex2KK1J9Gy5Vp0aiQ0VcN4Lfaq7KeXyptzIcco
	 O0kqQo6IugkuCP+ne8+/0CdO6syI2IOhHWmyXCx8pWtDQqU+duZBwMw+7ZMKVP7HmYXzf
	 N0DDLXzT8qCKAaB4LN8DW2k8hHMmYh90uhKPzGg+/GwjvrDIyxXRACCaoAQHqx7DtTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISD6oNrE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8031606A33B
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISD6oNrE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E87D1F01565;
	Mon, 14 Dec 2026 10:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243063;
	bh=N5aPp7iglX/p5k4s/CPvKH7jz4dkdKEDAYh0PkB4Las=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ISD6oNrE9+ewitvm55r42y09WMkqoX+jHIJ8akBCuUt31wX1LaXh0Bve83yPJi2KN
	 tVmCVP4PrbjGSLtZKerpAFmWbNTUv0EeCcZpPBFF12O5eZihwL8BrBaTPmK4sLZXgd
	 SZFDLvF2JqnXpeMpU//k5YEDnKTWW5orIlY6GXRWqPE2nmcipB0lfmML5k1OamGwfc
	 VIhZXPjJo6TsFUivOzDraCXWWOvPrdN7Wh1BmWiJBJZBlndgdXmP/hejFClpYenTxT
	 OqWJquKdOFyNVLKNuZ9nLMLH7tLHegArlk0E460qYgFPMbTqML6ZrqZ7RU4mn2JG3r
	 0ZJMBkP2DMGaw==
Message-ID: <sashiko-outbox-268270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v3 1/6] arm64: dts: qcom: sm8250-hdk: Enable the
 sdhc_2 port
Reply-To: sashiko-reviews@lists.linux.dev
To: "ShiTou Hong" <redstone.dcity@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214100225.2115624-2-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-2-dc_redstone@outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:11:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: Author email mismatches Signed-off-by email
--

commit e039d51e2bc843ef58996721941bcdbe614090e5
Author: ShiTou Hong <redstone.dcity@gmail.com>

> arm64: dts: qcom: sm8250-hdk: Enable the sdhc_2 port
>
> The sm8250-hdk has an on-board SD/UFS card slot,
> but the SDHCI port hasn't been enabled in the dts,
> so we can't use it after booting.
>
> Enable the dts node of SDHCI for the on-board SD card slot.
> Add the pinctrl node of the SD card pins.
>
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>

[Severity: High]
The Author header uses redstone.dcity@gmail.com, while the Signed-off-by
trailer uses dc_redstone@outlook.com.  This triggers a checkpatch
From:/Signed-off-by: email mismatch warning.  Should both use the same
address?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214100225.2115=
624-1-dc_redstone@outlook.com?part=3D1
