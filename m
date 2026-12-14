Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236615;
	b=OsxGJvdm15/RTroBp35N1zcO1Nq5J6PhBURFx2qeH2cAmhQt1r3lUlFrA1/tv5dPXSUW
	 dZwAWN+r4e5pGfGC5qsgeIL7WgJYQWVxr1XlkP8c8caAGtpAhopfDU78CnymL8cLN6WIL
	 WdfCIIICBr5YIgfQnors7gaTMyrQTNw6DQ9rHqWSP67ieS/bWlS1b7FPe8WibFM19SnUJ
	 aFhlAqTkeLrnlKrUT8ky2tXsr0EuIe6+OZN8L368Tswlwf8vwcYivjfb0KnhvS1NMhHiO
	 FQllSOXt97pRifMbyAkbirnTzT6TzD/yDKuQX9X6sMGj8Ew7kCqao4uivNo6GWS1L1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236615;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MFyXGr7YVxCVq1ByyEjmt1bp/BjvjNnJ7XtPKHen38w=;
	b=dgWqrugu9fygTuNd8JBslqGYbLu7vT+bIRWXHajiahTKb/3URw9XXMsWNE4kPI63gUgr
	 cFFB7yz+rwARSyVv8PCNkRcjOCH/e/rwmGeqVNJwBPvRTxhuxIj49qas9/iaMKMSAuKJ0
	 7DTRkZtvyvr4vCiZWNyv9fVVAdAQJC5MEDzosUzt0yxKHmjLrMRQodSyd3bQNn22puJxX
	 oez9aD3NRTJToqAM1xPPQUw/nOWleYok3Ovxu4wbCfOemogVLUAXdvkqIQLPIkjIKKRPA
	 9lijTM8bFTXpRKq1UUO7cQLxyNFZ93D33hLP9td0DMjiD6H7L2/FsqMoWMXoR7/mFFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQRPWPgc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329E4606A32D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQRPWPgc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5E7B1F01574
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:23:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236614;
	bh=MFyXGr7YVxCVq1ByyEjmt1bp/BjvjNnJ7XtPKHen38w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WQRPWPgcLnXbEytydSsmBO+7z6fOObR8QySCKt29ANupumN53WgLcMacf0USiiDCR
	 +U1s+LfjYrlPUulce95lV3kVaT8eboIeHoJ73DDTSV1+k9XjhbIO5sii9UFllu6BOh
	 jBe+RlVVz7osf/pzg0PS0YFqIAitKgoCRhugbecuvBGRpG05Nprkp5yD4JNA7HztaJ
	 hAJtmdDw7IAASKNu8JbB0VsiaxLwGq0ShvmaiotujRuRrvXfkHHiFM5QvvRtueJ4Fc
	 CjOP2kK5dxv0cKZixutDGPVHlUyMaEP58VD6eNTMbU+/bXR3fXxS53HYxqg97xWNa0
	 cFDERz5ctT/0Q==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so2414448e87.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:23:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFgHwefDuQFaPnvK2JsmN0hVmfSujua1shECSZKdPjR3HY9+zULBSVZEkjgyIch1SQvtlfsHatcab3d@vger.kernel.org
X-Gm-Message-State: AB4q+uEKGCxDx55beTQVDDEEBu/PPRa6MXxRmXRU44RixWTk1G8yZ1Va
	VLg7P3qEexDFDv5STvgv7PVkgb0ELuKY8156cTZE1XFQhQmd19e/9SH2ZbT3h7ikmycD4TxWdH0
	fZSpVC5ns4OilhpD8ZKKViDcnPVaHfFM=
X-Received: by 2002:a05:6512:a83:b0:5c1:a403:618 with SMTP id
 2adb3069b0e04-5c51894f53bmr1107952e87.37.1797236613567; Mon, 14 Dec 2026
 00:23:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-3-wafgo01@gmail.com>
In-Reply-To: <20261212125311.1494299-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 09:23:21 +0100
X-Gmail-Original-Message-ID: <CAD++jLnmZ618YBQZJerGGko=awhwc6wafPegUMGVtfxK0zPAxQ@mail.gmail.com>
X-Gm-Features: Aa3M54rlUsisR-61b5BVcl6BvnfFXgIIhYFb7KI1RyOzH-agtLSClmwT721ZSHs
Message-ID: <CAD++jLnmZ618YBQZJerGGko=awhwc6wafPegUMGVtfxK0zPAxQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 1:53=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> w=
rote:

> Add the watchdog and the MDIO controller. The watchdog is a separate
> block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
> watchdog.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
