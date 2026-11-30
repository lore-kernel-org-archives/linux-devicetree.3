Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052666;
	b=zSGcfC+T2gBo5noGyHsOOKkIgebenMjpofVStedWmQ1Dltynqc6egzuzn1o9ecQvNgPE
	 fpBXZ7jGAydhz7RN1jCc8e4XjY1P1sSSqzkpPpkAeHrAc4PbA8rGVnrowbANaH/BmHIhe
	 4xfdOsA8Y7JmaBPMjO6LtH9ENenpUc3aKecB2txo8Av+zw65TJcRxhyFccePFpHzuIMEk
	 NCXGBThcRXQMTeX4kNIJevDOYPNLGFH/ee4SSMmlK9UqRdz6oWB6+o0SV4VW7nNr9jz/3
	 37Gtt1BHfdx1R+FEYVHQmyAlbEIBSaGSbvHkk3abVE6rrzZLaVD/8kkFRuO8y7o5yuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052666;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=h/I50GLeoUI/wY2smP09sErVXGzXYQjMOAD6ZV1d8SA=;
	b=SCNj1C1BFWxCKn8r4PeE1v3YWcP71DoS68zhkpzNtP7G8R/bHeIk4pAZVjnCMAiVEhkn
	 GWlxvET16A6Zpcgg/CiHPHCTqnj4/KjQcI/wimNYcjIweE+2gVYXjXkDbe8uVR8SJtjPI
	 0Uf0oXlsPFw/21lMME7OBboy/U8SgqySuhKuu465DyCTLTVjrT+F8l+evYNdzXTwjFRN0
	 5wCDX0BKQvKjzhDErP937fO3qPCLwBET4U5G267QSwXEzYnmoBWGh+ekdmNLrKG3BviPz
	 09oBcY36NCR6Aer3I7lGmq9Cl8nJjsMceTYdP6CRZW06ethXbvNJrGqU53HltyhnpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C56A606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C56A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5eaabf28c06so7026630e0c.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:31:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052665; x=1796657465;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h/I50GLeoUI/wY2smP09sErVXGzXYQjMOAD6ZV1d8SA=;
        b=sAjBuV9c5WE0fAEEoAPjvxEEHtwsjBgLFqiRdt8qxfUdG/VBadPPTy0iMbrYqml1LJ
         MOTCvMmVTst9QNF5JPFr1qJGUUCAeBmiBM1TDcfCrjfqR0GpAsqWokD9o171Ptsvpuv/
         m6c7z3GZc1z5jJ0+jJSipytxl878kFeMvooj6D7na3ZcV8dwaCvE04fuL2oRZdpxW8y0
         PX10ggF1qSNU80vK/lm7NaeETLs051woO0/QVLyN6frYXNZqzuaroU1zal/TaZuI9Gfj
         FEJH1K8Kc5OJNKEItR/qlwB0eVL2ugpZmL3aFeeaXj/Up1zjSzIbGVnTx9Umhi4Z1tJg
         Ca+A==
X-Forwarded-Encrypted: i=1; AL+hErGtIcvGMxTf4VeBDe7dW409Yl7JgPiJnWqClxrPjPcDULnSSGWe79UwYccU/rl26bfy/TgZ2aP0fw2k@vger.kernel.org
X-Gm-Message-State: APuU4Z9ivHtM8OwpvT5mZDxG61viDltWWyoOWPxtxXEhk7LzQlkRP1+C
	VQTVNhb08Vx8PgdFBT7LmJyIjSlVMy2pT3qB9MUiuK+TshMSumKHpZdPWDhVhzoA
X-Gm-Gg: AZFdTZc3aen9wn0RjKaR536JmDhqRqWkg7066ztGWejx5r1+3eXTU6G+iM0/Xf4iOmD
	qAMWbK0czy8Wo2KVAlce0kUdymEcNh9fTfkri0F5sVxlrCq2LJ5xgQNoQmVEvnkivoNz7WoqSxs
	aLaspI2MB1IZG7Vt1TljvZG9slrrsBNnljJ9AyWNqMypjPuUK2PIqQVTNdCN0MBH4+aBVyVn0e8
	hqjimKbpPYSPSFn2/u8Uy9+PFBCxRSKR7YPCaeib4ik6QkyDVgDkyZSS5IJUna59RbouvtFDQbE
	LEnSBoAlaUOKUJxOdVBXVX+lUQn0Bq183tJrZt+EWzPm52hI0tFAEZzW6M0awLYJxO9hPEeDeLU
	6tedcGkAA5ZnAU+DTEWfGR/ls2XFUXSPZmXIccBU9GZgyqoptAHLimvpRkbvndFUL6OrqggNbMr
	fgg2qglVkzGMnwpMe1guNylQohO1mSHqFh+SfQDv7fJFvNAIpriL+Ucn0deffq79UqRjKWU5TKt
	1vhhrkRJSh+w0c+19R9f+JFbkoAdqAHt5rEEDIgbVIV0FWbuVyPcrbNQdq+Fmw6NYy1/cQ0sA9N
	IVl4RmMqXAFPGR8LdH0p2vWbegLlb0oVBaA+fj2apwPOjPB2ngkiE+bg0C8uWtKGAaxr9Ua/Uly
	Gxznr6/J5Wnj/WFED
X-Received: by 2002:a05:6122:792:b0:5d1:dd67:3a02 with SMTP id 71dfb90a1353d-5ee8aed042bmr19229433e0c.10.1796052663784;
        Mon, 30 Nov 2026 07:31:03 -0800 (PST)
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com. [209.85.221.170])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788ae02fsm280788211cf.29.2026.11.30.07.31.02
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:31:03 -0800 (PST)
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5eaabf28c06so7026594e0c.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:31:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPoqf0MHItkbHgVXExIJ+h04up2O/G6peq1HVC0e+j1xM5e6p73fB1b2uhkhDI0UJpvqkO7FyU31e2@vger.kernel.org
X-Received: by 2002:a05:6122:c88:b0:5ca:f811:25ac with SMTP id
 71dfb90a1353d-5ee8aefbb61mr21231909e0c.14.1796052662539; Mon, 30 Nov 2026
 07:31:02 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20251010-kakip_dts-v1-0-64f798ad43c9@ideasonboard.com>
 <20251010-kakip_dts-v1-2-64f798ad43c9@ideasonboard.com> <CAMuHMdWrMGGHt3g_eF7q+7WCuDg4DK7nLObszKADD2bxmMJhMw@mail.gmail.com>
In-Reply-To: <CAMuHMdWrMGGHt3g_eF7q+7WCuDg4DK7nLObszKADD2bxmMJhMw@mail.gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 16:30:51 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXhUASbRBsmDzO++9n20Y9worHjWcExyQ+MzodCj4jE_g@mail.gmail.com>
X-Gm-Features: Aa3M54rB4lEskLlyodBbjx1Pw8OS2grDUY0TdNxgZx1GkdQFPt_-L-YAc-izuBQ
Message-ID: <CAMuHMdXhUASbRBsmDzO++9n20Y9worHjWcExyQ+MzodCj4jE_g@mail.gmail.com>
Subject: Re: [PATCH 2/3] arm64: dts: renesas: r9a09g057h48-kakip: Add ISP and
 IVC nodes
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 21 Nov 2025 at 12:10, Geert Uytterhoeven <geert@linux-m68k.org> wrote:
> On Fri, 10 Oct 2025 at 12:51, Daniel Scally <dan.scally@ideasonboard.com> wrote:
> > Add nodes to devicetree enabling the ISP and IVC that are found on
>
> You are not really adding nodes.
>
>     "Enable the device nodes for the ISP and IVC..."?
>
> > the RZ/V2H(P) SoC.
> >
> > Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> > --- a/arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dts
> > +++ b/arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dts
> > @@ -50,6 +50,14 @@ vqmmc_sdhi0: regulator-vccq-sdhi0 {
> >         };
> >  };
> >
> > +&ivc {
> > +       status = "okay";
> > +};
> > +
> > +&isp {
>
> Please preserve sort order (alphabetical).

I'll fix that up while applying...
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
