Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355533;
	b=JI3vblE7p9UDaygBqIfOoUlcVwiUYcbw/JffJcRVFkwtlo7B+l3Tmycu67NyCLuPdUHe
	 otVVOVFmhHMLDxP82Urohu1D4V9Y7e8o0UD6Vxts/dEdukF/UK0NUmBFxXZai2ijqGtF3
	 ndYsmkAECBl/vlJiNr1S+apwiBvkT68anusNWZMYcqTtkoBprBzWgHx6Vnuxg2hZc319c
	 vn/0ft16CTSyiMlYuBFwk3D4jTqJC3NnmfmHHsFuN/0J0GgPqE0R5X/DCcIJ1N96/9Ur6
	 X0K62kNcroPRkAYFwcxxJ4RyG7n5npAsWRbajax8fnZ2P9A5we24n8+RwuHd0MxZLIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lEs6QsV15xh1zLuyWbyjN4pZIbjjqf6/iG+7syi8FMw=;
	b=EB07d3QAAHvzAFv4RHmXc97eGWsxTL08Ain6lHjwDeDnZDu+TgdQZ1HWR61yxbmuPlBO
	 tEuhEKv1AXCitypY9Bu6XBlkXKothBJ/dYasCj8bEN9QaapRXZ8ubXcPU51XsJZTg/nF9
	 UwhGiQ+tdv4u7LY+CMjtiA+j1xBzp2p3COKU9Plmtt21EC6CConXq6i0no4/CtaHo8yuF
	 aHpmUfS33DXnKE/bmoiY3NQfxo0f3MbZYHwLgyHRbFNnCFydzOny+gq53MV6goyTyePbI
	 CMI8XtCbApTijg8gN28Sv/5MUkrpGbMN3s4bLtnRaq35mr/UaJqYOSxCQgupmnky9iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=ieGQ507C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998F8606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=ieGQ507C
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso1207397a12.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:25:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797355531; cv=none;
        d=google.com; s=arc-20260327;
        b=RtbzgWsnHWO7xF2o7B3lBaryYJQAg6bh7yFSKJf+AH1EJNWeiZ+aehKcEAbPQoX5Jd
         7vQ8yvOD82DIIp24yTaCIK/GDVtdMnfrAieudA+eR0HnTVeGR2metl8D5g8EDaLKqZw8
         NhcoZTDv76gVfmL5IPPsRQzU2MfqxVmKDoIm+ybwce2fWD0aFXOYRC6eAo0L3hXl1aX7
         7DCsVx/vpO0/ppQkRnLQAI/jNNfQQdyWUm7ObTOncYxBCqRk3yBGGmNVdZ/VTP2uS4yb
         4LWHUwoIny0hlzye4+rc5/4o2seSqZ3Dvd9JqGCz2t7GV/M+7Vii4FK+mN7Pcxn5tV2P
         0g/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lEs6QsV15xh1zLuyWbyjN4pZIbjjqf6/iG+7syi8FMw=;
        fh=ICzLLpOHuTcRtwyK1OIaaIaa8OaUblnHNAQ8zsntPEI=;
        b=MeyIZ7UN0yjLL/qGl4hx1MphHhoBYqFVL0t5sJ7Ie2m9eAhzHqx8Qqj+3AiIdKANFb
         jsg4aq1I1rLX7DxZMTCvE7EUpivzuxU89gUBPB+PqXijaufCKOAcWV6moGu88f72j64R
         d2dIGN6BvtMUUwtsASc6308OHWCwbaQCT2z1GVdDo3CxudCSOyDd1idOG9HWLmLPnuNJ
         ERbXmDZ0t9JbSStzBTrdKHbYqtdn+e+IGWmnZFnhJEgjhmUoJF1dzpWHoP1mW/KRW4M1
         33XJcdmF1aYdnJDLBbLIFJ3d+MOFnGCY09cBOdTkzE8fNeECXDnpXsJmfgvcb0gKkusy
         me9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797355531; x=1797960331; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lEs6QsV15xh1zLuyWbyjN4pZIbjjqf6/iG+7syi8FMw=;
        b=ieGQ507CX+ox+d4ikzvjDJEIoJ8ryTfftIBzCX6NysN9iWLPxykt0bG9Vf4TMCbGzo
         DF9KfeUV4+2ZBgXMbO1+qa68Ln+sJsl2J6wm++l6EMSghXm62AIjaVZnDz7xpp2O/HmQ
         qj7yg3dOO865olvFKa53LTZBcapKTg/bEuV27mrfVzYdmdZIoE8fsT0+9HAmdF2uVnPx
         IxpjyfHjrdVk1nWJZXocmLHTeq4gG44barsHX94CYcuDtzqS0zltPtN3n+bg3QyxAiLk
         YATdfYvewdrZRMIWQWePPopvBSysbmgESYmnMAUV70dXPMqR+m5him/LOY5YtZIiNxm3
         Tvog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355531; x=1797960331;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lEs6QsV15xh1zLuyWbyjN4pZIbjjqf6/iG+7syi8FMw=;
        b=yOHANf6V/fzqgDWjMHIHIFIyyc6Td6Pj1LJeO4RWrN++vdoUfNgmImKBrIaMPPa4eX
         Tg3Dx9HniAdBhi0tvdnnxAiQH2Ymfvm7GtMM94oj8EOXGo4BMq3z4gtioiaFLbXuaGcq
         DGXF1UkUIHR9uOyVtb67y4Gz1O4QlbOjCWNuWcBc5/6lEVI8BDqeeWz5IJ6ozm6Vkolc
         7p7UiY9TJMuFcnlD9qlUCRo9MiP6jWo/0wpwiIqVy8y6tAeyav6+7L/cLEPmgQW6zgRl
         ny9rnBxIUR5UjAAVxRJ80oABkhOBfXuEjx9AcNvt/2GHtWQwOVCFzUer082kATPudtX0
         7qFA==
X-Forwarded-Encrypted: i=1; AL+hErFfOcYo1uRaANiCYoVlbNIogvl+upAiZoRvCUfAyuKcEzpj547dx4eo9iYck+wsmgsWvQuxS02eASI+@vger.kernel.org
X-Gm-Message-State: AB4q+uF63weeqMMBxZieCxKCG67d4JN0mB/+GgSb+a2//9NatvH9Gp9x
	05RmVz2s29DWa5mlJJ8/XeW7qG/s3bXj0steQ3wgJeTQ9/9M3mveI6TwjTPbBZn1WR8LJ63o3K5
	DHHNerihxrKYSl8kLElwXAl78X087p40VCB2LOhrStA==
X-Gm-Gg: AZFdTZf2YabEtSI+l9RyNXmIJIDsACFI1I8KGhbHSbHLbdbxUpEJtP06aYwPtkmkkf2
	lIv5NAH57ntrjEZS+C1Fsi6tXofzFzvo0n9QeOVREJTRQ1aqA6qG40wxrgSF6ut8mtsvbKdNDCL
	e7bxbDowhohytng3++NZzqYpBJa2BJ72lq+OM281rjJKJsQu40qNF+Int8pzVFrpONUpNzLnuL7
	KpI3coRqEVkyRK97xvHCYj4auL93383wlQGnm2PEi7Nf3U1Wrqh4lLtGy7hEY9dxERuOSfLzdKq
	pfD+TQr1lLcmWmMjVqqDbWe08JaooxUeoPLmjx4hGbV4YeyFYm0SC32H9ChVWzd6qMKVKf951he
	qkLjNUTAw2gsNPMdyqJ+z4r1FUmxxDJJojxz+CTxkpn98MmQ0pZ70GwG3PoxCptQK3mNc
X-Received: by 2002:a17:907:3d55:b0:c55:8c17:3784 with SMTP id
 a640c23a62f3a-c566e2614c1mr32141266b.4.1797355530935; Tue, 15 Dec 2026
 09:25:30 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209153639.727669-1-pbrobinson@gmail.com> <20261214102017.132957-1-artemmartus2012@gmail.com>
 <20261214104358.138226-1-artemmartus2012@gmail.com>
In-Reply-To: <20261214104358.138226-1-artemmartus2012@gmail.com>
From: Phil Elwell <phil@raspberrypi.com>
Date: Tue, 15 Dec 2026 17:24:54 +0000
X-Gm-Features: Aa3M54qDPqY9vfW6jRJKazW-_IEOg61brldrlhOhLZaWZF6lcOjNmF8SPlCFbQ8
Message-ID: <CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com>
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
To: Artem Martus <artemmartus2012@gmail.com>
Cc: Peter Robinson <pbrobinson@gmail.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Gregor Herburger <gregor.herburger@linutronix.de>, =?UTF-8?B?TWHDrXJhIENhbmFs?= <mcanal@igalia.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Artem,

On Mon, 14 Dec 2026 at 10:44, Artem Martus <artemmartus2012@gmail.com> wrote:
>
> Hi Peter,
>
> On Mon, 14 Dec 2026 12:20:17 +0200, I wrote:
> > - The stock firmware (bootloader 2025/11/27) didn't start the kernel
> >   with my CM5 dtb until I set os_check=0 in config.txt. I haven't
> >   checked whether the 5B and 500 dtbs are affected too.
>
> It looks like the check wants "brcm,bcm2712" in the root compatible.
> With os_check enabled, my CM5 dtb boots once "brcm,bcm2712" is added
> after "brcm,bcm2712-d0", and nothing else in the dtb changed. Without
> it the board doesn't come up and needs a power cycle. The vendor DT on
> this CM5 (D0) has "brcm,bcm2712" as its only SoC compatible.
>
> The D0 5B and 500 dtbs in this series also end in "brcm,bcm2712-d0"
> alone, so I expect the stock firmware to refuse them in the same way,
> but I don't have those boards to check.
>
> The binding doesn't allow "brcm,bcm2712" after "brcm,bcm2712-d0" at
> the moment. In next-20261211 the only kernel code that matches
> "brcm,bcm2712" but not "brcm,bcm2712-d0" is the broken EL2 virtual
> timer workaround in arm_arch_timer.c. My CM5 doesn't reach it with or
> without the extra string, because bcm2712.dtsi doesn't describe the
> EL2 virtual timer interrupt.
>
> Dave, Phil: is the firmware meant to require "brcm,bcm2712" on D0
> boards? If so, should the mainline D0 dts files list it as a fallback,
> or is os_check=0 the intended setting for them?

Yes, "brcm,bcm2712" is the compatible string it looks for. It makes
sense from both an semantic point of view - C0, C1 and D0 are all
flavours of BCM2712 - and from a backwards compatibility stance.
Otherwise, "os_check=0" is your friend.

Phil
