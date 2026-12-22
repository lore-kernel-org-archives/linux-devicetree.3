Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955805;
	b=RCR22QF9mwptpGVLEtSmIKTXIpLAtjhYW6kyjmk+8CyicTK6gVE/8TNenbWFID66BRP0
	 eedL34QANfk/GJvxY/2owEu/L+YAJ+02l48gT+ivNMDd5ZVDEB2nFR+xfrWMJCwE8DIp6
	 4MSo+T27wlKH7JM0rpPiulLUAYhlvLj3+1EIskXhkURcUPb1KpgSOu67ygFtyYrv5ibfV
	 ZqQQ03YuveJp6FDEIg6S3vEXSiUPqyELn0yYcpwGyOgaEG+tSYs3whq4NzUa1QJfBjkmI
	 sdV0Bj5m97Ezyp3GH/9KfSeqX4YTxt11sg/u94tuRxHLMWnCyUOPJkzPfhAK9mAtGxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
	b=v5K9NSoxbZEqsyLaAgvsxW0dPVYfkwJipqKK7P7JkeefvyOVuyXxqM4VD4h0shnmFroN
	 IAUVrQoI9BW0DkpgaTDgCiZ6Wjly3RATGQwycJTJ8PRDCQOpDy1Bd8W4lv0jXqU3qAR7Y
	 yv7pfftF1aScq42czucuRxvlecfoxsTf+j/xYHRNAm837FVhw8WOyN62ikHhgfTkiDog6
	 qegZXeQH5y1Xq7dTCstTTFhga3MwCadSrwQHWUFaZ9bPPzlOttJuLG0qho8hyYQSaJKD8
	 /aXQu5J8epfAI58/yFQtS1P7MehSawIVGBNzpaB3KXYfNxBdcnpLrmQnDi6E8K8XEUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+xilkEF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE2B606BEB4
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE2B606BEB4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+xilkEF
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-517e8f05332so374324fac.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955804; cv=none;
        d=google.com; s=arc-20260327;
        b=d7RpJTh0w5MMNlYBlEERv2C4pQT6ze3fTDlr+Cij0nU74f3tn3AzaBwO2AEaiq51ei
         kUItVTruQdAN5nTUSACJaCMv6swpZkq5AvBeD8505nWiURPUl926+uyCcn4nxaBpvrNh
         E1iM8MPtCNlQmajq7zJlvS89fbgdOlUDzp8T8RTVpjhBz6rORivx8w+s6bpZ0gzSHhAE
         HiiJlouBGiu1lekc69rK5nT91eX0GpKZ/gvL52x5CgNHQ8tnOhvDrZIWV8s60I6PnNDC
         rH6WqCkV9Vk8M7tGYJ5G7wyg+gjnA10576VMoAQovDxUHrYYGt9Z8U0uqByqg53djPk0
         qR6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        fh=qTI8s5jK17JJaZDaQky2cpwpwbUPrK2SDnSjC16Saoo=;
        b=onPjnwtE4C49W5yP/IcSmYSf/alg2S0dULXmD4T54TeO4OpsOsbKVOCiGKSeP4VTnP
         DLY5gkut+6wy+LhUXrfnpKgSr4Xy3a86psHLPvfBIA1L47shgLcNC/u3yjJ00OOLIYtx
         Vmhg/4oA/4hAnue6OwLY/+9jdwtBSoYU9rd6q067/hkquHyfcnJFTKwFoYslPJaBN2c/
         9RRATKIVpfFF4+o27RxmJUUWhnkWmDwL5f7LcXnQvMQmRDeV08bD/d0T+8yNDikVc0Wg
         3k9IRjQgqK5aT3eN6Nt6NKOV9GY0tyYaid0aJU5QgZ8njXe78kiwuBKEyKusXAlYDoXM
         3YoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955804; x=1798560604; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=x+xilkEFxufWF+tFINlgNElDehCfEV4vmnlyoF7DenIqGazS3ZgF5C5D2YXTur8Y3W
         HxHLWMhgE2O9SUF1AEjRAEaCR9DPiIyJKR9tL32FmSovcQ+ShSlbBFWR93Z2gh8DK45z
         vJdandu7kley8B7Yd1Awb2wYRo+rHGCHMFBUMCAY46ndIEP9WKbklRLW146ZCMTW4nY/
         ZW1EWqzdZcMh2LxYbYkVxvVvnxOhbhDmJA0VDsd1fsdINIDxPdTt8nsrtPohk8n859MT
         tQ3f4BdgjPPUsz8t7B9Lv0pXNG4hMPCK8rLPg1ASFssWkm9EbhLbyq8xCeXNDkZxTBcU
         j7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955804; x=1798560604;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=1C4LFbBkIA7KCwK5KsWwzVxhR7BNtGAzxzfeTnQZM1e2ujeKcHdQodtMOV1WhW0vJG
         it0mfhWV8CJHtMi3qoM7nBt2lE99u9M9m4SzBpmGq8a933cK0cvVCcXDFUumJsWVGJsG
         OwAOm+MSjIwqrlYkKbGuUSSoHvHgFzS2y7yF5/z9u/gJipB6pWMsmJZtnTy+okpztoga
         mc9qJaTDDsu7U5HqklkLf7qLk3iU3SapDorB6RN7RJyDNmGzF6FRxZi9loH3w8FrWt9U
         F3zQTk1zYMC7c9aNyEslra63Je+y+DawgHQi3zCjRPXTxuZ/TBPXC+jG4dk2pbx/eCcn
         9oBQ==
X-Forwarded-Encrypted: i=1; AL+hErH0WHjYaXoJk3U6Gx+FWB1uS1hbj5kyT36bTvRLk5EJrJ1CsYWabQME06wCBDewvqSqqZz4u0UkRyLQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFCFXOKk7j6g5ZSRkkbEQwL5zU8yWwDJLX46IRZEUEiOikEHumS
	+uyWAHE9pQppCAG0sl4Z+cr+PndPA08XKfX26w6OcXYTwCRxYj6JqGptn/VBdaPaXbH7FxUckRh
	TbAOhkpeRCnmPGggP2nqepFT9NSw/pcQ=
X-Gm-Gg: AZFdTZe5R96kj4P0XCTjQ7ltTIy22zZUTH56oMr68iSsYSdqSXdvJP2jbqbRkOBlZKD
	WJcouI3r/aDAaRdUKV0e5q8BEf4og49WH6IoWF6li7nt9gTkYiYoUSTSelpuPj4Nwkf0Gq3eYHV
	3KuKqWvDdAG0mx91FRxp2pM48mT3cUq8BxS7jzUlQyDEeV/1ZaTeEirrnsGkNE5QjoNdmE66WwK
	wjGxhz6iuIJ6x1egT8+DDP+TGfSH+PKNj9Op/A02Vjo0pskWrX1zBI9/ItHmoP48eRKYdgtNVpZ
	EWi4EKU1Nc5p98fJ5BNMQLhzS7neCgGWwdzZtDNbbIxYf86AiYRg3f5B1eYSjXK2TTvOtKRfjxz
	gnCj+lp2wHJwLaEpsGMuuky/jnF8CZrHp2kOLk0lWZTdR3sQuuAwMW2clZA==
X-Received: by 2002:a05:6870:ed8e:b0:42c:49c7:a499 with SMTP id
 586e51a60fabf-51a72b898fbmr2060063fac.3.1797955804059; Tue, 22 Dec 2026
 08:10:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:03 -0800
In-Reply-To: <20261221-didactic-naughty-bettong-89c3b4@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com> <20261221-didactic-naughty-bettong-89c3b4@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:03 -0800
X-Gm-Features: Aa3M54omrsXS-3p1Zst219C81yjVQ192cOrsEVyKCWq8UJ1yNsYshIS6m1NuJwA
Message-ID: <CANiBRxdfM7xzq60Z4=WG46vSdSp-_qtGHmRwgoWp0TxasKRbfA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You are doing here way more than new hardware support.

I bundled three changes to the common driver with the SoC code.
The new power sequence sleeps while signals settle, the additional
clock paths need their own unwind handling, and the internal HSIC
link has no VBUS supply.

I split those changes into separate patches in v4. The locking
change affects the existing PHYs too, so I'm checking their power
paths separately. My held local draft also fixes HOSTOVRCURCTL
ordering relative to PHYSWRSTALL and clock-rate rollback/restore,
but remains on hold because the split doesn't resolve your question
about which clocks belong to the PHY.

Best regards,
Jiang Tianyou
