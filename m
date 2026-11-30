Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052473;
	b=W0/qL6PmXd87YDV8zqn4LAc0QD9zNNxnks5OMUj7ni26308e/mVYgfVsE1ISYz/aLgSw
	 B3MbVnyFnG0KiZHH9i9dlYy29ltjwSJC2Xw5Fru2nekJwVSj9dr8OvXQb6KayOr0XVHgb
	 RVnnrOPZdzrDQC7gfaZSzfWACzV83bQs9FRMPQGTX2LZLc62sw9XHl/yapof05Sr6QWbj
	 OTXVS6L3YNpQ2WGsCjLRuoOaPTPFjOQst9rx58vIOlf8HjLSdUkZuDSBipHYRiTXAdFeo
	 rM7v4woeYN7P5HBFgOTVDH4eSTsWb+DBcFQP/I5zG/k5Xx17hDZKPSuwv2T08AtbCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052473;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SYyml4n1OGHQbpwy24yskuOpyM+DuwC3PqCu5AtPanM=;
	b=qtJ4pWL8WmxGuVf2xwmQhmgsgOaq3S9Qus2tyMtSoumxsCXye/7LmIQ4ee5xBMaDu54N
	 G4Ko0iTRT7M3R6vBmOv0I1AGSQG0/AroTEeXXEv0M9V078C4esuLKKJt/e11i7X37G+sH
	 BMhCjjVngo+ves4XgwLRLWyAe/HOIw5AP69T6AZCGF5r4NowRQMqGAEAgGN8hWNk04QGt
	 7T0+tw1bqMHSWHLTgcoYzee0jpkFpFglVT9n8JwB/zMRWatRdEKLyQy6gAsHyGChKiq5K
	 qWdmBX/Stj2Oo2HtodbmEPb+QGvve4eCPOzOFno6bZJoYNCDIq67FpVExvoJOMIZGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE3A606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE3A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f2f2edb19so883104885a.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:27:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052472; x=1796657272;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SYyml4n1OGHQbpwy24yskuOpyM+DuwC3PqCu5AtPanM=;
        b=k1PaF45rmeEvnkX9OzIzDQzJ6pAxAqReWrQDvNw4I7CJUMxpIu0x9nBa+HipEpn87r
         WB2gd2pi+bRb/YxtsDenj3Inn6u7YZoad5mao6WNg19DN3JP98atdsdUvEl6F/Crt9yI
         J5WtIFt9EUEac1Jl9Ud5kU3Cm5bqHTb9A9/wBwW1lmeVbwbAe8Dso2Q4IQWfjUAt4O/y
         twMilJMclhJae1os/b2TZ/OLHkb1HAlpg9rQU0+lplgwSpEul9ECrUGgExDDDWZF98K7
         SfKUVG/vxG+tRGAKaU0DnxCcCfT/L0G2s61w9NxCjhBPJ+nHi5h5To4/ahcOhxULeA+K
         BeSA==
X-Forwarded-Encrypted: i=1; AL+hErEAFdvqnINqJLze2LNDpthJ9oP/rpLMm9H58HbnyE7PWgN0TOGDPHC+JWTSDNbv36rf824kcIYmIdrY@vger.kernel.org
X-Gm-Message-State: APuU4Z/kOUZeWGHFAS8pn+DBRF8Yf9b5Pz+duj/UUnPRYz/yh7otbviK
	+Zrlh97mv1RqYwYY6HUtQzUIdESMWCKgEfaIyiYk3IkEr10hoTVYsxeqA2PdZUGB
X-Gm-Gg: AZFdTZd4GJsJ8La7irIYCHx1u9CflmVtpAj6BaaV+uBBit+PKcgb3Vp2sSCz9qjYJ6W
	6AxAv5L2vCLiiwQBjl1riI/wyAXSvclyWrahSbcTn+GBxOifX5aB5NOieF1+kAAAwr3WQM/7Ptd
	IcIDGXL7sNFvecPhBJjkxMKQAifC+EctTdY0tqoXviOrZKifiQTYVI3XZp7r5VuH2KaemVV4dHh
	z2kIPPGIx8FTEHaJcljbDpDmWbGkEWM3BvZuh7Y4JPb0jO9BKgwc2mzkvh6pFFV0Almn8ZcruZ7
	SDZnAF3ohNnQ+43qzI8/PEHzBGDQXySPCoSYC5oURnLa0PR+kRyu95i9QiCy7m9dsMODTEYXEWH
	5FYCPusuvkvopj3LYAMsffcsDdHlMOZOVfu44kyCxruPA9Kal5CwfegdXVNxxDs2aLhmpThfAe4
	axAJ8mumRHSUvKhsfF1RixO6tMAqkL2QeDPYUwoB0WD4lfEUYyhl3Fljij9CZ+UZfwDzqAjGIRL
	4dDd01pSnGhrjAWcV3snsvuztIuwv7VRBu72pdq/qlQtKUlLUJdaGhmtHJhrChnBLhbZv9Pe+ri
	TmSrlQ0cjUyP+ZCG/iymuSgBba2kpfNf2kSV6BkKFgYhltIalN3tUWNjFi8OZEnnuoM=
X-Received: by 2002:a05:620a:f11:b0:93e:5016:e3a6 with SMTP id af79cd13be357-949ba9c6e0bmr6792482785a.26.1796052472381;
        Mon, 30 Nov 2026 07:27:52 -0800 (PST)
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com. [209.85.222.54])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb41a341sm2578669285a.37.2026.11.30.07.27.52
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:27:52 -0800 (PST)
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso3197256241.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:27:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFFJLLG9KjOD2NGO+S8m2m9x2j0jyL+7jR2ZvC82b4sHpRrb67a59tROHxnoK5GlTwEhsBiUj33kvlM@vger.kernel.org
X-Received: by 2002:a05:6122:62b1:b0:5e9:6d96:a910 with SMTP id
 71dfb90a1353d-5ee8adf0e32mr19622836e0c.3.1796052471638; Mon, 30 Nov 2026
 07:27:51 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-mali-c55-renesas-dts-v6-0-7dff41bf7107@kernel.org> <20261105-mali-c55-renesas-dts-v6-4-7dff41bf7107@kernel.org>
In-Reply-To: <20261105-mali-c55-renesas-dts-v6-4-7dff41bf7107@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 16:27:40 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXFbAtSz3us4_J+U-HfhgyE43=D+BHSQU6R5fv6V6H3CQ@mail.gmail.com>
X-Gm-Features: Aa3M54pFmStyTkbkpJzhChAyGNqZwampkN3ZbnHm_9IZEIExwmKZLPIfMaf2TTw
Message-ID: <CAMuHMdXFbAtSz3us4_J+U-HfhgyE43=D+BHSQU6R5fv6V6H3CQ@mail.gmail.com>
Subject: Re: [PATCH v6 4/6] arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
To: Linus Walleij <linusw@kernel.org>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 5 Nov 2026 at 13:53, Linus Walleij <linusw@kernel.org> wrote:
> From: Daniel Scally <dan.scally@ideasonboard.com>
>
> Add the Input Video Control Block and Arm Mali-C55 ISP to the device
> tree file for the RZ/V2H(P) SoC.
>
> [Rebase onto v7.4-rc1, place the nodes in address order, add the missing
>  interrupts in binding order and name them. - Linus Walleij]
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
