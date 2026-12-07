Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623359;
	b=NontN0pVoi0Apb2T9u1EZcrJ9DO2RLlpEB4bnb4u94BQj4YhPbezJgZRj/vHtQY9nDIE
	 k7SaBhcoXXgXvKzVgPXN0yxmA6Pe8vsVBG0J0Mt1sYen8Eg9ccTIFIaNgDUUQ4WEN7MH5
	 0I9P/MocyjOKSbLHzcz9UrPqrjjOVLwgM0w4vp63MEkY0HUcWcQwLnwfGCekKOpEpz4dr
	 nDA5tALScJ4DIWiaeyBH1mMYqSkvqVrevV6gixOkHqLOGQmClJPRdIrUCbx54lpelB3g/
	 KmFDquKYRLjjUL9L2Gy+yl7QP9O43dde0vC5L+fWAC+xi22SY7teAqHmPDfNMilacFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623359;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ADgD70MXkOEnrL77Mxz9bVl1ylo4hM6mnA3shQX7218=;
	b=Slhi1FntAtMNKihyWl5QkAD/l2E4ETXdN3jORR007m76anXpjc3ogD5iWjaclxJuSj7d
	 jXc6uZDcr3apNk2i8SfdHwGJ+KyoWBphjXpp4pJ5yvtoLvDWTIxPjOLUTNsEqIYDw1dHV
	 9inn5rja3BGwhVy9wG5YgmSQFtJsfDFmnER5HAPG7+jDrZR1eMvNk8xenKmQ/rf3718vk
	 DjpYUTDekGB8oEX43cidBIWR26yNaxcRiimpcIpXIYFdT4LkKUoBfKsVb2XzKMYyIpJix
	 ZZYPCP2BYQsKPPmMcbn6OKsQq9x5p4dM9vtXhMoNwXYSVaow/svE2G/sC4x4kGXAWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoD3OqKS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4777E606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 06:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoD3OqKS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F981F00A07;
	Mon,  7 Dec 2026 06:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623358;
	bh=ADgD70MXkOEnrL77Mxz9bVl1ylo4hM6mnA3shQX7218=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=EoD3OqKSVHnx0BpQ1oKAije8lRuaGPSYdDtGVKDHc2Gk74rocgsHPwf8d0LWUrSpk
	 SNPCqkRnQLxTOFk17QGykMPItN11fVwit9U5u75g/FIAGNaKcJFTsBnX1Z3EkgezP2
	 Ef3R5X3fWrwo7lZaxLRAWC9Lx6De2dhIHfC1g3dCOzbT9oBcA5mMwqnDIoTE4i8ah2
	 RVp0vlBkW1COM53wNjDZhzC877D/hH+WAIyeWcLe2ipVIKimjp5CDQtGN636+eWtXv
	 +xWCvJm/i+015bT7wUHX+7xNWYprcKw5SJWh4l8AfEYemqaFZxUBkIT1Krxs9mwj/2
	 WF5z3FwEK1FyQ==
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
Subject: Re: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Techshine
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 thierry.reding@gmail.com, sam@ravnborg.org, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, Andrej Valek <andrej.v@skyrain.eu>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204151201.515408-2-alessandro.zini@siemens.com>
References: <20261204151201.515408-1-alessandro.zini@siemens.com>
 <20261204151201.515408-2-alessandro.zini@siemens.com>
Date: Mon, 07 Dec 2026 07:02:34 +0100
Message-Id: <179662335447.586375.15709823761902247287.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 16:11 +0100, Alessandro Zini wrote:
> Add the vendor prefix for Guangxi Techshine Electronics Co., Ltd., the
> manufacturer of the TS-P0700031A LVDS panel.
> 
> Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
