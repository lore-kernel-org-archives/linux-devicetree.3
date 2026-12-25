Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188174;
	b=PRwJz/tmMXMGa+qF3FqzPZE3adTIlxTHWFPwd1esG6F6UBNZTyaheOMqKGH0nDLNHR0a
	 qP68MYtPDhdbJO12BmypOoO9+Lb9dY/cOxmeHoiFoSdqDlxoeZGvFPP7dS3osORSKuoYT
	 tR/A1mvGKHcKVANS90TgHYNFkxq0QygsBeUWdUMTp+yD93PPJd8MOxJ03XozVhPFXUZZd
	 3YXzZiVV/MbCG7Q89/9CbPvguQgnGKiOS0mvKH0qqs7dQvLHE8jsT9FMITjUQ86ym2haH
	 0IgQ+B2VsAWEbX+dxU4yOvG4E2Cen4Eo8dr+QrPGXb7HMTmG0+8WFlJhYVku17x6inQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188174;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=x+8aJS9YwcLVKNlvrQhZFAQRcA09SNCvdYeezgVhbFQ=;
	b=CurlxsQH10zN6KgoWMghQBZIVjBbnceIfFHgV3MpmMBvAUSbMrIUSzWaLz1E/3dXfc6y
	 YThfYZQj/1C3yDHBC4iZAIs82P9JqpFolVegdGrWw85RcHCB2oRo+gvRlx6Ow8imRhVgj
	 p54sCOqwQkNC9i9pozzuYh4Loh6wpWnkYDpE+WRJemm62knI4QFvxn4m86DuhWzOyvwNF
	 /2Pg02gZdYVFlgWV87RQy/m+DVwoWZWXGY2S1ZXdIQjQNP7/y8k66qsWCwbXUXYxPuJcA
	 IBmh9MFOHfrsSv+A1FVGZd50a47NCcJKVmdAIHIBQVq0jsvMLyizuabgCGepbn3GJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hG2zoIti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4CC606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hG2zoIti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440741F000DA;
	Fri, 25 Dec 2026 08:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188174;
	bh=x+8aJS9YwcLVKNlvrQhZFAQRcA09SNCvdYeezgVhbFQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hG2zoItiPzvnXXhdcwhvBwCF5JSsmJM4mRx6RUUmLe5otmd1qAnl5OvjVvd/mAW8M
	 IzyKbrZ8/Zoe7oVEucw1wrp3cr95vgn9ZGEnRhMLCRtZscBfFX4mCf+E0HEvAFXLU5
	 itaCbfCKqP5f+BQFqQ1sTbELrTU98hn8Nn05JVM3f9ni+SezmIiX5+/e1UaJZBV6Yp
	 w8pKepgd+iO5/DmChTjhz5R2YQU+yKrKIm0nktWNYO/PfqwPBNrhTKth07Wf+/MSkI
	 ybCDXkZT4lJv5bAI0LqC62rZm4D43UiWMzj0lDY3npHc7lkj6fM0PzPLQiAu3IpvVP
	 dOY7/u52p5Lxw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/3] dt-bindings: soc: rockchip: grf: Add USB mass
 storage reboot mode
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261225-b4-rk3588-reboot-mode-v2-2-0135b767204d@vip.qq.com>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
 <20261225-b4-rk3588-reboot-mode-v2-2-0135b767204d@vip.qq.com>
Date: Fri, 25 Dec 2026 09:42:50 +0100
Message-Id: <179818817042.33409.33747274689612406.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-25 00:19 +0800, Ruiqi Liu wrote:
> Add BOOT_UMS (REBOOT_FLAG + 12, 0x5242c30c) to the Rockchip boot-mode
> header and allow the "mode-ums" property in the GRF reboot-mode schema.
> 
> The +12 offset (leaving +10 unused and +11 for BOOT_CHARGING) matches
> the fixed ABI already defined in upstream U-Boot

No, ABI is not fixed. Whatever bindings U-Boot contributors wanted, they
HAD TO consult it with Linux first if they want that to be ABI for
Linux.

rock-chips adding some random ABI bypassing Linux is therefore not an
ABI for us. Even if it was added in 2016.

You never responded to comments, so I need to keep repeating myself.

I will not repeat more, just NAK.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
