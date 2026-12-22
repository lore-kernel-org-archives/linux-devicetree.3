Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915376;
	b=ablnC+IPm8PoJdgvwiVlOTBrdf6ImfXc2Rc+aC3ofPZh3Hnns6sJnm1M1wTUwNlWMPEW
	 MJFKZDWoHfp3buAI6+qiJJZmAjtG0qZ4tgKCWrUEPAwB9EUlztcArYEb4tm69zuyd66EE
	 7alk5p9QcHtff8U9LEHWLvNp9AZv4GUwKQvJqILhcCReXBTpKeVvdv97vYJluqKOOM+zI
	 e3fzhVvMsZ8buHYM4XFTLzkSXHwk1R358ekJt5nfSJYFGqGFKc9NTMtwpPLIgkoOVzRpK
	 tCsFLGM7FzcNLwQbvYooRF3npS53m0GJMQJ5FaYjNjL0z7C8iVuAAAHVPAwUJsYKGJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=srPstGiLI8KkyY+RzKo6jl8e9Ny3lVsfQfLqAggxHwM=;
	b=RJOLnUT03yivLBBCWAjeK011eCVZ+XNsp4yG3NnZDiD0P83w71CnaA63qmvx8Zz4+bV/
	 emOoIrfday//6Fu4lkL6g1KowOIFvy3zD/4yRFxore9DBsRN5/vUnu1jh4Z6uFTEkaozu
	 fbKFajoE7fzKVIDX5vqAJ3k1g7Thf8av/1lVX4hZYEPABFJwxQV+OZs1Ltlx7pTYEmlCL
	 Z2Y4ryJbo1mOuWyuIFetP34Ze/KHG7gwBXxRhOCZqFJvlMsKV/yAYeXAeMnZwZ7pPVo1z
	 SEnfaY94MOkuZChTgFR/O7H7fs7g9+fF43FpMB8OeLjxd28dXM0lDK1Eazcb26MbfIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7ZICRoh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8013F606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8013F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7ZICRoh
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c2b7c03566so376461fa.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 20:56:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915374; cv=none;
        d=google.com; s=arc-20260327;
        b=al+tm/1xeBdMO4L7cY7qox3Avy/9ricUSc98M4Yc7JbP4TcWTVd2X/C7eHwY9KUD4Y
         VPVCz9KarAJixRgrK1mcTaSTuH7Bs4NQ2mtoWwfzP7NREtiIu/aX4pRBdN41BjLC1Ki6
         dizqsW7veww8q6eZPkcEP0YCwO8K5vVQcbyjmxZLJ+MNZw6Rn1RjHduue8/HzL7kIRWq
         uLM27CZSftuBlw/Buh9D4Vuu7YEzmzhEJb7iNvnDQ+04vp28sz2YkdglFRd9YItMoJtZ
         XdX/3yhJ+1SxoYv0HAgOKACsTGdh8KkPtwKQQwQRHGgG+MhIGD9uJsZBj5x8uH47cF5F
         fOrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=srPstGiLI8KkyY+RzKo6jl8e9Ny3lVsfQfLqAggxHwM=;
        fh=e6ZyflDtjQ0fa3i/UMenBQtl2tP/46dvMy3aV/4iM6k=;
        b=TlIkvhRevQDqwpGRLswLvDYDV6kT1+zvrMSQKP+1PERVXx7NXfB+loXWrcnVfkkOg4
         OV0tPZLGEzkDNytpTj6MkWlBt+5eQa+r4lHzfigJ1Hx++2zapWTFB7sX/MC6ba9e/+qL
         4w+69adChAfJaxUyAeZc61G0DkJQB4hSA07NrtcaHbs4fu6fPxdRF2t6J8bOQMfou/k3
         Y7Del+UWZ05rA1eCZie7rWczX/lhi74HxguXgkKMUDQzCHhv0pSj1ros2WJGSelEFOmH
         iOgdK33KAP4epYV6xANAa+R1jDhAqJYsfqMZsEm8QP58VFcewNB2DEMefrSz/WKYrlG1
         VUdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915374; x=1798520174; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=srPstGiLI8KkyY+RzKo6jl8e9Ny3lVsfQfLqAggxHwM=;
        b=y7ZICRohJDoIGvuYqIg548CzlSVFVFslv+ZrgtwwoHr7e6bZ2DfcyOLb0czLtclGrl
         zKqVCe7QJFkswxzjzBJblwhbxz1bM2KVnpkPaqWB1C0vJuEhpGzNrHygwL2PhgtZFWO+
         SQ7a4GcjT5439CjvudOCQnS5Os7Qk01gv0FL2cEcgxj/2k8UPhZt01GsGTQ/bE+M4YNw
         UzLQLLZuA5JuxdTmY9UZme5Owr/ahpybnbYMl8RB996bvyJ++4xaReJfws9+aUkRpw5s
         RMpFlz11Am8jI9yHb60GP/l8wG/sEAUrQmBAuz6/T+klLiecgZuBSdtCxfRaUajMrEhL
         qQ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915374; x=1798520174;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=srPstGiLI8KkyY+RzKo6jl8e9Ny3lVsfQfLqAggxHwM=;
        b=TXHPewelKJYhmKWys8gcbKdzNaOd4Lr03aP1CSdNhs38f1G59VYa56H+fUkc3sRDwz
         YKihiZ7PxlI/pM/sHxWEAbM6xqNzgJxCfl9RjVJ+6+3kuRJ5J0KA0/2bgLHejhJDWxGN
         jdOYGnoF6xwpPGB55oai6VY1uM80CG/GYn07aJ6wwHewq6SNun3UdS9PANszuQOJmUuo
         VM4vGX78j/pWXMNfeWrue+K9eb65PiiTRtcC/BCH7ZOkGIkPY0L/VP1OwXVu+UBp3qBE
         cj1i0spAi1jS1DsDx8gwCGlUeoFzQ0u1GY6Xyd7OatIGFodyRT4MjqF7VDKf1j5ZNZkV
         TieA==
X-Forwarded-Encrypted: i=1; AL+hErFanAvHs4KWea8X3DBHSwuSO3tFgvFhFYk7DASETEXK3uQnBiJZuhZTLEQscDc0qH3wwqP5QbgI7HUU@vger.kernel.org
X-Gm-Message-State: AB4q+uFVxuQjoEVPrFC9ZDO04xdnJXdExfsu3vYwZH5ys+hj5GS4apDL
	NJ4fNnhFOW341vsYx5qPEkpXYdB4Xj4fnABgYWs3nSl7YTzsjjU8mhswgHhSaSYXCOX8zZq/oFa
	3iU+wqpU4kyLaToJtr4k6Q7qRwr18Ho4=
X-Gm-Gg: AZFdTZdw0aCj6wwPNBC2PNjs5CqMjEYXB+5BsSBg9AwxfIE/CzPQC2G6afjY6Z4XOdE
	4WQ7YmvBIDsq0hxX1cJPGbum6HJfT0+TRg6aJMgQF3x7xoRvWtI0Y/RUz6FZPxcQDYzomceltN0
	yTE6tH5DPvDxuLiGX0K96ZQ8OWkqIBKqTpiUevhZju1YmqSARmpg4sAWvOsOYp9ob7qnszhTocP
	cLrqSsycUFYrRlcSHeCooeFL+SN6GQvKCrBKrVNGOpAOf00AuzrIYVqacG2sYdRj/gt6Al/ovZV
	MwANGAzdIj5O5Sbk9+nDCn6wS+o85dQYnbxkkPNMRs70MJht7HhOIuBN3CpNOPint18+0BFL8QG
	N7s5mbP1JhIvHhONYHEDUuRciE4FcG+k3LTCVWxnjGP1W5Bj2PuB4lAf4OL0HfGhzoEmr1NZQQT
	t7E7RGNuP76CPFp/SBZw==
X-Received: by 2002:a05:6512:124d:b0:5c3:bbf6:48bb with SMTP id
 2adb3069b0e04-5c5a3cfd9bamr210150e87.11.1797915374215; Mon, 21 Dec 2026
 20:56:14 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de> <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
In-Reply-To: <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 12:55:36 +0800
X-Gm-Features: Aa3M54qXUnxGsXi5A0ZSprnegFaT-T7UWQO0iQbq9dx3xUZnMo13ulJIL71JjRY
Message-ID: <CAAYdFTeaWLKq+=aJaPki8iioubmrCwpWpfxfSjmfA5UUnO_whA@mail.gmail.com>
Subject: Re: [PATCH v8 1/6] can: flexcan: use dedicated IRQ handlers for
 multi-IRQ platforms
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	kernel@pengutronix.de, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, Haibo Chen <haibo.chen@nxp.com>, 
	Enric Balletbo i Serra <eballetb@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc, Ciprian,

> The combined flexcan_irq() handler is preserved for single-IRQ
> platforms with no functional change.

While testing the series on a SpacemiT K3, I was able to reproduce
the ESR double-read issue reported by Sashiko, including in the
combined flexcan_irq() handler.

K3 has two IRQ lines, so for this test I registered the combined
handler on both lines. Only the error IRQ fired during the test.

With CAN0 running at 50 kbit/s and berr-reporting enabled, I
provoked bit0 errors by muxing only the RX pin and leaving TX
unmuxed. I sent a single frame and let the controller retry until
it went bus-off.

Two consecutive reads of ESR returned:

    0x00044042
    0x00040042

BIT0_ERR was cleared by the first read.

I then compared the original driver, the driver with just patch 1/6
applied, and a local change passing a single ESR snapshot to both
helpers:

                            IRQs    BIT0 error frames
    Before patch 1/6          32                   32
    With patch 1/6            32                    0
    With a single ESR read    32                   32

"Single ESR read" means reading ESR once in flexcan_irq() and passing
the value to both helpers.

I ran each test twice with identical results. Warning, passive and
bus-off were reported correctly in all runs.

I also reproduced the same issue in flexcan_irq_esr() from patch 5/6.

These tests were done with the FlexCAN driver built as an external
module against the K3 vendor kernel (6.18.3-generic).

Thanks,
Peng Shun
