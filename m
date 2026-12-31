Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725899;
	b=reRcwj5Uv9F+5iM1szKH6WroD49l6Pwkuots+rOHAU4Mi4aiqO6A7q0Kd4sgOZnRQYKS
	 Uv5/qZSMVFXTH0vL/S6oO3Y4r3jh1euRP5IOJC5THXmBDJNTR68qx/pG1Pac50ix6W31P
	 deI9bJfY/ixedNH73DdwhQA/F3n966idMvGCjzzalPxohQJ2kfvYxwCT93uQHuGJVAmHQ
	 D5MouNipfesMHWp4+4DiuGmqY4WWt+rYSw6nvur1ZqUsBYttel9hv8H+UqbznEUtZQCNd
	 dwLEufAl3p+1Bx5zirwgaFzSr8iH4SmRtw8pJK4HZqbBtJ3A4TpbUNA+/Qeu62cYhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725899;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EF0CtYw0QRLRC68w0x29MqoCdoa4Y11sc5iLR8HwiSE=;
	b=KOIJ0wdOgpYh0GYxepbMp+rl6LeDbq5+8MHYQnxEecghJaTny5xo5ZmsPbXMBmGQRQsm
	 E9xI3Ol9LnGoAnz80d0ahEWkLen4dSbVjkGbao8peqO/vhaaJg6rRJw6ESlEl6egEwoAF
	 gSvIrOSZLqEqNf1+sjIE8A1tQn8c5WEXqcoTPtC0KSrZU1m5Z0k7RtEORfXpg86EyUBTy
	 BEfTg1WZPZMaBIGGYcnfOFjsP6AB9tQyOtjRjHfHwAevNuNkKjbuP1TwgzjbFIoup5vNp
	 5NB1kFHUZOJfZH0GeGHfvjbizvOT5vQxZx0stC971eyuLy6n4O8K6Jih2/qXZa0cgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grimler.se;
	spf=pass smtp.mailfrom=grimler.se;
	dkim=pass header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=QSudNXtx;
	arc=none smtp.remote-ip=95.215.58.49
Received: from out-49.mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BEB606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BEB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=grimler.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=grimler.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=QSudNXtx
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RIt1xgdAiFA6G8TJ0TIusk+Lme5/wovN+MemE81sbTY=;
 c=simple/simple; d=grimler.se;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798725895; v=1; x=1799330695;
 b=QSudNXtxI56Q+iK+AS4a9WSQn/+vSrD+hAi/YBZLeRC9re7ui5Mc/UMRA2nJOrDUXqPLNkLd
 GFcsrpAhu96EzEg5X0GwTA+ZhO5PAfpCS1QAEg41qFrDsnRY0cCx5g+PTmaufuC3E+PgQAoud8I
 xbqfJxarwfFrcGM5CS9LF5hA=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8e6361a914c18f83;
	Thu, 31 Dec 2026 14:04:55 +0000
X-Mizu-Trace-ID: 8e6361a914c18f83
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 15:04:53 +0100
From: Henrik Grimler <henrik@grimler.se>
To: Nicholas Lim <niclimcy@lineageos.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Russell King <linux@armlinux.org.uk>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/3] ARM: EXYNOS: Fix Exynos4210 suspend and turn off
 more supplies
Message-ID: <20261231140453.GA83897@grimfrac.localdomain>
References: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>

+ CC: Marek Szyprowski

Hi Nicholas,

This series conflicts with the the series Marek sent some weeks ago:
https://lore.kernel.org/linux-samsung-soc/20261209115304.2507207-1-m.szyprowski@samsung.com/

Please change subjects to use `ARM: exynos:` instead of `ARM: EXYNOS:`
prefix.  See commit 45984f0c70cc ("ARM: samsung: Rename Samsung and
Exynos to lowercase") for rationale.

On Sat, Dec 26, 2026 at 11:55:09PM +0800, Nicholas Lim wrote:
> Hi everyone,
> 
> LineageOS 17.0 on the Galaxy S II (GT-I9100) uses Samsung's 3.0 kernel,
> which turns off VDD_ARM and VDD_INT in sleep. When I did the same on 6.18,
> the device never woke up. Leaving them on works, but it didn't make sense to
> me that the old kernel could do this and the new one can't.
> 
> The reason I found is that the L2 cache is not invalidated on resume.
> The 3.0 kernel does that. Mainline did too, but it got lost in 2012.
> Patch 1 adds it back.
> 
> Patch 2 is a separate bug in the same file. After one suspend,
> CPU1 resumes from coupled AFTR into a corrupt context.
> 
> Patch 3 turns off VDD_ARM, VDD_INT and the GPU supply in sleep on the
> Galaxy S II. It needs patch 1, or the device won't wake up.
> 
> I tested all three on my device, with a kernel based on the Android Common
> Kernel (android17-6.18, 6.18.70). On mainline they are only build-tested.

Please test with a kernel that is at least based on up-to-date
mainline Linux as well. How can you be sure the fix is needed in
mainline if you have only tested Google's 6.18 android kernel?
6.18(.0) was release more than a year ago.

Best regards,
Henrik Grimler

> I have not tested Exynos4412, so it would help if someone can.
> 
> I used an AI assistant (Claude Code) to help debug the hang,
> to write the patches, and to script some of the tests.
> 
> Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
> ---
> Nicholas Lim (3):
>       ARM: EXYNOS: Invalidate the L2 cache when resuming from sleep
>       ARM: EXYNOS: Restore S5P_CENTRAL_SEQ_OPTION after suspend
>       ARM: dts: samsung: exynos4210-i9100: Turn off VARM, VINT and G3D in sleep
> 
>  arch/arm/boot/dts/samsung/exynos4210-i9100.dts | 12 ++++++++++++
>  arch/arm/mach-exynos/common.h                  |  1 +
>  arch/arm/mach-exynos/sleep.S                   |  7 +++++++
>  arch/arm/mach-exynos/suspend.c                 | 12 ++++++++++--
>  4 files changed, 30 insertions(+), 2 deletions(-)
> ---
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> change-id: 20261226-i9100-suspend-e3fe7c0d9520
> 
> Best regards,
> -- 
> Nicholas Lim <niclimcy@lineageos.org>
> 
> 
