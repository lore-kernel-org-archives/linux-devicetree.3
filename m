Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294535;
	b=nHOtiqi7alietrud/rRvJNEepwNPg4ANFH9XkfmQmjX4Jfz7aY/wK5eFeEHT/TJ9skf2
	 0bX2AVuyGsM40J71V5rQoBZTeCWRZRVhSvqDblfXqrLxEGIXsm21izLCLZqTwDzgqnpjs
	 E7JY7lPjEY6DMjSHWkP/Qq3q9UadbsD6N2KVi6aaHZnAUai0+U9w8ufLgGgbK3csGs2NH
	 ljCnSxEQypTU7n34CNSm/AloajCiQgK2vIeHRTbkMQ3ULf5dol8lafvgq6vBc/4r+zdpn
	 91oztqLfeD+uWz31Tok0iKsTut7ITywTF2BJ0t8fHR8hn0Y2LoH81gyYQZQX/qXMwUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294535;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5xg0X+X8QxNRtukm4M6/JCOh6sGg/jzDeC5AAB/3NVI=;
	b=N8DGoAP0NqHpOzlk0RIi2k5gxcLNNXh5Lno4AoL1d5UvtsZFActa/v9sOuCUwp+eW02I
	 TsjyP4lNjH3WmNcJl6Q7iCNQ88tid0I6o8gJj/4ZK5fSqpvjLMyz/eLU2Ak0lLkV2hfaX
	 YrQ0prhb3YugJsQcNzZj3iT28nostrhN59x8RShWBl4BeyrQhlESQIc0nDANrqA9ZfnUA
	 x9f+Go2uZc97WtNSh98nT3sYjbnmS8iQGjNMQxqM8jABkuC6yLMMSLvay0PFu6vITSoI6
	 aBLgLUZbaE0x8kEwDwEjiKB7jB1IhTCnlu1zAV3odu/Av5OeJMbZHt279zAk6l6ff7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34337606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34337606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9851592ada1so3911453241.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:42:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294534; x=1796899334;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5xg0X+X8QxNRtukm4M6/JCOh6sGg/jzDeC5AAB/3NVI=;
        b=0H/IwaG8iZFJCvJiTAhm9jcxTW+RciWddwaNkypGf7jjoVbEasy9XkRFThspPMwiPY
         H/1M6WU3DZtNYEZMT1isSW2qY31JtuXAFs1hIpiXY7fbX84OwRo1tm2l826RThw7w4Vz
         2wEDRgYdvaSOYK0O4zu+9t/xVwtSlDpUZ/o7BKdcKGYM5Irl+wzinH8B79BdW8/P8sHn
         7+dISK+VAYBaGUYVO1P+w00uXlUOp289hB5OGwJepXxHwJVcTP1Hx/XynRFlYMyZ640k
         AWXHzZVSIxI+uRMoar4I6azv5w5PaBrW65nsR+5a5Xg3wdObJvxIgssOEyrxPiRzm2qw
         sy8Q==
X-Forwarded-Encrypted: i=1; AL+hErGc4pEbxSOxiVqiKA4jjNAY6vyePBI6XF6LGMPb/F+i8mpwCR6C71SG/F8W859V7FUi+661/hRP80b4@vger.kernel.org
X-Gm-Message-State: APuU4Z/bT3jqkq1Ny8b/geDVLlVj394GgFWPbiIFsAH3FPELmj0gOYle
	HKDPyiE8hnMrKyTzusLrg4ynx6tUqffYmSzGLZAS67A13DC92a7YePiX/DvyIa1+
X-Gm-Gg: AZFdTZcmaHMdJvmHmtTSsLKqcOWMPuwP+h/kILfcaOaXXN6edH2IIQlJHopq+C3M2qP
	wke4NChoKg8UQorZjYqhRyLB1uYwy7W1fZngueXUzjgmEoiL5kXSKS/aBQicG70gjP76M2XNP2c
	CuCbhri0QWvSl11NtfK0u4jLdvJL+iysXBBSVxyCFRWH7daz6UtTqdYAyf/OWlShcRe/r3E42H7
	Viyw7f6d8S4rtuQW65ZEKAqTrZ9qbBDyuctCjkL/+itj8ROfeSg+sex0YTlN6bh29Ie55nO+hHI
	eknx4v8wadoUoC+/YxItV011pUHoylwe14QDkwKf3qlVjmZN3QYU6tZ+y9Qcy43TJqCY1JFj2ts
	XyL3Oks+CE/YvGwiqd+wq9Kmjt5E+wiX7f80aysk9iwK+xbL6OlMLyKIuKWbElnJRSe9xy4aUAB
	Nrcz5yrUSxQz6WnucrqTby3N0ASEtw7PHlJ5WdR0l2nRRkOzrDEYLm1YNSfikpGASpU8azk3lb8
	gIm32n9yZmwB09Ml/Gm5IaqGGW92da6zS1TpGzXHq5I5oCK4Ico87F5MWRC4gqTas9if2SOY7oT
	HYVhr3XoRY2xWXNQjDw87BvJiVV3zXjEiWApY7ytQeQnw2ULaAZhb222jqo95Hp9XH0=
X-Received: by 2002:a05:6122:792:b0:5c7:a9ee:dcfb with SMTP id 71dfb90a1353d-5ee8aeb7fcemr29886237e0c.5.1796294534111;
        Thu, 03 Dec 2026 02:42:14 -0800 (PST)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com. [209.85.217.47])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee91b6b057sm40050630e0c.0.2026.12.03.02.42.13
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:42:13 -0800 (PST)
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so4621655137.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:42:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRCovospP/aM+fF5Vm8y4iJPPg4M260Hcx/0F0kDFGuSj9buxvxPung15iHmYj0tH+b7Qbg9D5JXfD@vger.kernel.org
X-Received: by 2002:a05:6102:580a:b0:7cb:288a:b68b with SMTP id
 ada2fe7eead31-7d74432e4a1mr27076060137.37.1796294533397; Thu, 03 Dec 2026
 02:42:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001094041.135697-1-biju.das.jz@bp.renesas.com> <20261001094041.135697-10-biju.das.jz@bp.renesas.com>
In-Reply-To: <20261001094041.135697-10-biju.das.jz@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:42:02 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWPbhTPf-bcs_92jUtBHXvJEmCSCe1R1oZ47ANU3+sacA@mail.gmail.com>
X-Gm-Features: Aa3M54oo8SCWxGHLQ9sdwLEMZFUr20enBsfEPnFpSN2DoB-jNtNvL6QsU3blF5c
Message-ID: <CAMuHMdWPbhTPf-bcs_92jUtBHXvJEmCSCe1R1oZ47ANU3+sacA@mail.gmail.com>
Subject: Re: [PATCH v5 9/9] arm64: dts: renesas: Add LVDS overlay for RZ/G3L
 SMARC EVK with ITE6263
To: Biju <biju.das.au@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Biju Das <biju.das.jz@bp.renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 1 Oct 2026 at 11:40, Biju <biju.das.au@gmail.com> wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add a Device Tree overlay (r9a08g046l48-smarc-lvds-ite6263.dtso) for the
> RZ/G3L (R9A08G046) SMARC EVK board to support LVDS-to-HDMI output via the
> ITE 6263 HDMI transmitter.
>
> The overlay enables the LVDS controller and the display unit (DU/LCDC),
> and configures the ITE6263 on I2C2.
>
> Update the Makefile to build the overlay as both a standalone .dtbo and
> a composite .dtb (base DTB + overlay).
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> v4->v5:
>  * No change.
> v3->v4:
>  * Updated license header.
>  * Dropped reg_1v8 and reg_3v3 nodes as they are redundant.
>  * Renamed it6263 node name from it6263 to hdmi.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
