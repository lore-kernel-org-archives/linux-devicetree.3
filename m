Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124778;
	b=lKki40uP5NSZwsKzZW/sQ9T3B7hkmrsMmy3a1IxOQT8EoZlpbQ5cHc3Hhp2RODsnhK3M
	 dsTFGl9sfaB7+Ax2MEj+XXG6X7leGFT+nmVoiNDt6JgdC//t+wiSV7b1onz7vAsV0/CsE
	 f4d/F2aFu6jY36v+K2m3BlMzFTp+4CRqUCzF1ZfvAIGjLdkDz3OvC//yOKkdCo865gz3T
	 SwFL3FbvEuiM/l+q6LuYK6OeV36/fZjXN13wi+9oZO3f98eBQNfoKtMvT7ElTbyiv1vL9
	 Zs5t4eZBlzXHpT0Bup97MA3KJ4LmkPck2xU0J0dKfXARH6aQlSsQ/4d4JpZuzFlo83Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
	b=uWd80i/2K99zrAuIniebJ2zWWi190c7TGIPX4ILSh2zpjc3KwKmzTczBLax9EFhbZEki
	 Q8EqgLDP0dyg4ksFQCbwZr6BUXQ76DRttktrA/v563dI1SWpin+lRx2/F09nljh4Y31v/
	 rd5zylJ4+nw9jUc514SwsCWDR+aWsbuleKRM4d0Q08zPj3jKFaydaFw0NICVlP1MUKWqc
	 ANxkM9b5R11UiWUGOAWLtvwwzrjmwYi1ErHsY6FfcJBcJslQaTisKfAmdwCvRqII+7PB6
	 I58ASD3b3oy9tKsuxTd5+Ii/U97nKJBRv3hNNE6EsNrg0jAc8RIiAhT4AdUQg6xdfOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NwD6T6HP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35454606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35454606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NwD6T6HP
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d21051042so882014066b.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:32:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124776; cv=none;
        d=google.com; s=arc-20260327;
        b=lPZpVK0Mu3m87tY2UzCBI56uULhyMZRzkr6cUXziv9lD0CHhZkKByjeNF85h61qPk/
         3SXEJXnG288JNo1Lw15hdXA1G3DEo+l1jasiTGqRRHluxfY2NQTm2B7Esp5Wmj3aaFGV
         qGjAPS49pfcq5HZ92vnmwSawFkIWXHgU3+NC4KTzLP1EE1mjXuPPSBDyyROqR/GG/LdC
         78472X86UiyzwymdujqLLWfOZNEW6eRUyzLNtb5i2jqTJvB3xCplbefU7+tyUZgTphPe
         MyZppcTOZ3nYMQgYUQHGtr0u1Ir9Q8hpPeK00vXzjm69v2eAictunDghV0rmb07ah+bG
         FL4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
        fh=i2b2BhkQsO1lxik0fSIjLg5SYty0nYAM7MWQ+8UnbEg=;
        b=TpOdLEMospvUAbj4H546I+J/59uWRoqNZTApeoExrXR+qjVajYGNdK6Q3FjM9fRveo
         nmiJpwSXiWfC5cGFcsf0sioMaN002Y83wGPlOglTf/qDnLtszOzF/uNPLKdR+zz+jIhX
         jGxoEtROpt+HkIDZHW0WuDpCasrNR9pc3mfV36xYnx5//bT5Bvuy7j8ZK/ph0kNKJjDp
         SWezgU5BPmELYuppjkJ6vAoO0QwJxJNbP2dOtGxg92uVQQ4IlLoyxbiEYcS8BbWjrloc
         8+FaR2hXkbyJVEt6wLBPUhfW4wePGF4jb+IuBg5Nzrp1/BtVfWH9uYYQPBplot8/hqX6
         B0lA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796124776; x=1796729576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
        b=NwD6T6HPbW1NTUeLYeCFcoiSwSXZGR1xFxjJ16tGOQt/igKikT+8p+3GUltf1o6GW0
         M/6FAJvCiACsHnOV74afFuZeUYjXIMLsnVD67CcrDL/etaWRcE0q1/lWn6POhqgTLAN8
         oUbcG0gQNcVuENLuNuPYnwGLWd51m5Q8EjQqm6YSufleng7E7T02MkhiKmPGQCgWyGLx
         FKAqPifM1JtqYM4oTE29v1e9MLmzupEVExnR9bAHOSy55MbXQmU1CuafwjFVB4JmGbvK
         ++DS1izhCNEEAXFmYPU1OcuU8qT/jyMMBuKKg2kEquKQoKtVmdArCAuZ5oPZxgkmmo+F
         AO9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124776; x=1796729576;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
        b=SrYUxWJUiwW44WRRuQuANmtQDjU5Im5GfxZ+c6KkEEuxC8X0nSdVjfq8oPKxS/ZOSN
         sHF/InbU0E5iPHeL046LOoj7+z7vVWXRLeboNMaXYNo1WR1k7Ie5vG36QkAWc+ziMSOg
         D8s7V5q8z4Cm4iegIxG1E1XNevlwhsZQ3qiERI/DJQ49uc1D+rmm8Y6Kg4lgag0LKcl7
         JDZFSrk3/17HS1MMKk8HiGqw1L/k3wlxEL1rWuHq0LuOc7hFCjd74NBw1BDFDy4vixi3
         74+Urs9Y1XY7GVc/R1U6Z8hoOHEueqyXY1kQY6eirUsLFS0kvBGonnqr6EIh6FNBWCgc
         zdZQ==
X-Forwarded-Encrypted: i=1; AL+hErF1DHaXGn2qv+Ppj9RBx/tMf05jXdDemkVd0JJ14D2TRNPc3P/wXGWBcoErfVa/dzXkWLYnmaFyKjL8@vger.kernel.org
X-Gm-Message-State: APuU4Z+fepo4iVbIhBkh0QQgNz4jtNPxLR5iRj8w3vyiWtFRWXzYvhN1
	lx5uMUMiSRfOl7yKW9K0ngLY0RCG7O4ZPxP0zRDNEJJLBnOu0CFY9cpNqjxkBA9PdONFQcVVYsl
	n+k/O2++s9r4GrjfE3MMNnPA134+v4HZ3r4UcEoJBFA==
X-Gm-Gg: AZFdTZe2SMeOi3zi/lt+AffkQ1ySLn96uwSxrGKIpR1t+fKJaX+YIgPZE+coypaoj0G
	pdjf9VtD8YNdZscpMocC7nBNYhLrU+2qbEek7yfzbgh99RkXTsBhSBosYXRCqhTr9IoH+lX5HEr
	vfRvRtc+Hbh0cXQcwn6TtWj4KoS9lGXzAN0WsRkgXYFAD9ePgJE0CKwimX5cx7Y7EPTglUL1ff9
	tSfqKTyc4tGg3ubK85WVVW3gtDBAd5iwZlalJL1Q/Nt3WYV++MTGp13eQ3qD39D5IBXS08u40KQ
	3024N/SQTqoarrmNTGJTHS0cLGRRySQSTkzPnSOG3sivRUgbojl+tZ0jFuvcKftdzQERZcwnJO6
	rnkF9PRg94tj0Zqho3HIpGdGviHatQMSCp7Pg2IXIW3wFd4zdOIoPn/QK1SezgE1xDtqB8g==
X-Received: by 2002:a17:907:e98a:b0:c51:9ab1:d1e8 with SMTP id
 a640c23a62f3a-c519ab1d4ccmr1628609266b.47.1796124774716; Tue, 01 Dec 2026
 03:32:54 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121-orange-pi-5-sdcard-v1-1-e431e7c46ba0@mainlining.org> <c6930807-24de-49c2-adcb-5dbbc3da0c45@cherry.de>
In-Reply-To: <c6930807-24de-49c2-adcb-5dbbc3da0c45@cherry.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 15:32:37 +0400
X-Gm-Features: Aa3M54oPQVkuJYaxNqJ_mW1QW-zLU4AbaAukvoMuv9ws_a-vfI9uFKbQU1c_OYo
Message-ID: <CAKTNdwH_QMdQAhMQpyAOuyJjsdSHMO44-82faSNAvPOv5y=hdA@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Dang Huynh <dang.huynh@mainlining.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 1:56=E2=80=AFPM Quentin Schulz <quentin.schulz@cher=
ry.de> wrote:
>
> Hi Dang,
>
> On 11/21/26 8:03 AM, Dang Huynh wrote:
> > CD GPIO is currently not defined in Orange Pi 5, this breaks
> > SD card hotplugging.
>
> That's not the issue. The issue is that the card detect signal is muxed
> in the SDMMC_DET function (c.f. sdmmc_det in rk3588-base.dtsi) and that
> relies on the SDMMC controller being powered on to detect such an event.
> This cannot work when the controller is in runtime suspend, so we have a
> chicken and the egg problem. The card detect should resume the
> controller, but it can only work when the controller is running. Hence
> why we now go for the gpio function (via cd-gpios) instead. See
> c7a9549ce46e ("arm64: dts: rockchip: Switch microSD card detect to gpio
> on Radxa ROCK 5 ITX/5C") for an example.> > The SDMMC_DET_L pin is
> connected to GPIO0_A4 on both OPi 5[0],

FWIW, I've done some testing on RK3576, which I believe uses the same
IP block for the SDMMC controller. Long story short:

- Native card detection via the controller itself works only as long
as the PD_SDGMAC power domain is on (on RK3576 either of the two GMACs
keep it on, so it only can go off if both of them are disabled and the
SDMMC controller is runtime suspended)
- To have the controller enumerate the card after detection, I needed
to add `card-detect-delay` of 200ms, in line with what cd-gpios does
on Linux. Without it the detection bit is latched but the card doesn't
show up in the system
- If the power domain is off, the controller doesn't get CD events,
and after PD_SDGMAC is powered back on its INTMASK, CTRL and PWEN come
back as all zeros
- The TRM specifies another card detection mechanism ("method 3") via
the always-on PMU1_GRF (SD_DETECT_CON/STS/CLR/CNT at 0x26026110=E2=80=930x1=
1c,
IRQ 282 irq_sdmmc_detectn_grf), and it latches just fine when the
controller is suspended with its power domain off. But frankly I don't
see any benefit in using this method over cd-gpios, given that at
least on RK3576 the pin in question is part of the GPIO0 domain, which
is always-on just as well.

So cd-gpios with matching pinctrl sounds like the right way to go for
all boards.

Best regards,
Alexey
