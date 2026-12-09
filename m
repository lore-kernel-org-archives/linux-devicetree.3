Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820995;
	b=qrQt5Wl+CgPcY2j51h+PrV1jhlESMyfWusso9A8dsKXrBx6xACKs8cYvJopdMUeTQmT5
	 DLh7Y+jtBunjs7dZWwYoL9769moCgNy9/YtQ/1h/55sAPJ13AD8KzGAeoMUws7BBTPHp/
	 GYbCMKmRWzU1J3e0Orj2+zTr0LD71gSDvPTHg7jL1UG0DjOCjx9utHMkQ5XMIUvd+A3I6
	 JF5PD8MWmkuA9bqQGMuOZj33TWa1hWvzLW6VLxCkGnkGnPPLIsDcwrxyU/bl1u7sJ26Qs
	 yd/ATv5SaLZ+NW9mTt+q9fZW4b69wPxkcw3C+wz7xhgv129ANXst8TryvLxNRgzzdBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820995;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
	b=gYl9qY4+Yj0koJeqVRvYIEPnsTXnVT8za01vVB65xVZu91w3xpcI0X/3GuceutKjSQJ6
	 9rE3j4+reSuokSdVA+lnaJJvUXy/9IjKiw/upkHORjtT3LIFVWgZ0Ug+PqTqCczQIIFxY
	 HXZ1YqY/WRvWYObljp2xzfu/zfUdW/io9lDCS0at8PJqkweStJ/yFtelfPIeDoI3fKbfx
	 /IlCXXDwgKn4AJhqcE92IQ36w6x8dYzjHRU7UJl9B5lffl9WhRs19IfxqPvwm5vzptxN5
	 KBqYhcoCXzXnnk8WPIADrVJMsLOHqr27cVSZaHqgPluIiHSy+2ALqDMNiDLjVUSdkiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8BD606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 12:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8BD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f03f54a003so628828e0c.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 04:56:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820994; x=1797425794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
        b=WyNrCkQ6dNiCmMNVM6VFvWARB6lVFVpkcAxhxhWFyj4m0h2/qp9aoCw6Pjo5CKs0CI
         DGLGYF5Ip+9QD1vrCpSnnDAkiyN5muetIwsXye88ZTy1uXqnDP6qOExM0S1CJ8iM4X5J
         8rX4oM3mfubDdFWf1aErWFUwHIQkeZXmSYp0lnAi/PdqfG411mgsYw/8zvtu587OykJF
         wzEVWY6eQAVWxbrCipX0KacoRUtj2mS6dOhNNBo7Ya12daOfurha4dy5skF2llSH1wW8
         BIV4Y5Zmy8mvNzkSZgJBuMOrr90Hbj7LeV7ugu1Qf+ktsk6cGAbrurunUZQ47CJYVdfS
         VnVQ==
X-Forwarded-Encrypted: i=1; AL+hErH2mHSlIdpeQL6ShaSL0+/HC1buY+s+Amxi9gnGWDRiYznx8iEh55U0Q47RZUw9NxZVKRwsR6CABilw@vger.kernel.org
X-Gm-Message-State: AB4q+uHBZHmMPQZQDjO5hQef4YbO8XVZ4Sd445U/67n1xLfyZMyf/VjI
	ZkYJSkTFPspr4o4rRIko+IT3U8ZMfYJzxDYW6eDBKtXwOn53S55QBSHBa9TZiVBC
X-Gm-Gg: AZFdTZcNB6EQ3T3r9pllvFTvnHJQ34gJBvSiQ6UBqp82u3pedvK2cw5CMczONXG2rSj
	YIuOxDeYryijbS54ghIrPdll1X1H4jxo1sJafX4s1i7L5mNA2m6tHSqOVMHieD1tL3kjcUyb984
	404NWBieAr+9LzMci0CjoOdtvFUB3ifWpCVWgisceEzf7vw2rqmfrhU2PtDO9C1RWc2zeGLwscs
	d5Y41mEMZySLNB0wyS7nyZ3k1gclHSeoeqHAMMpP6j/9hjiiYfJiNzil9Kb8UL1stoiAvf7uJhW
	b3lw0p3qfbhWEZCE6ISZ2sWF84eJGLrZNgNCjMsDh00pWG4RXWLEeAMBcwwAof3EoiTTSwkxHZ0
	zI5sDbzy9lMELlfwJa7As2uDfXElotarVjCduSoW7YOjKY18iV7yG61K9KEkkXSQroJIeGMvLg3
	i4uIsbWBEuzViQjwhtTC/fD17J7+8CZhX1oI6CAMu7oe7dLKGCPOyzuZun6CZj2p1cJcVTiOP+l
	C5WGhd0ksce3WlUZUNakV8SJJVreG6aE82ysXthg4A/pF2OL0RuMcOtGlO3b6ozkwuiXpKbqKCf
	JE9/wwZJ2RbudDd0qBspmh2bGHRr01GOrFGOq/Mv9hALnjczbgkJoRpQMebw8m9oBw==
X-Received: by 2002:a05:6122:3d11:b0:5f0:12b6:1d8e with SMTP id 71dfb90a1353d-5f0532d724amr740487e0c.6.1796820994065;
        Wed, 09 Dec 2026 04:56:34 -0800 (PST)
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com. [209.85.217.43])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f053047748sm692287e0c.9.2026.12.09.04.56.33
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:56:33 -0800 (PST)
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7db1113ab5eso450872137.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 04:56:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHjkOUdzZcDgb0bCDAvNpCRSPVGmTE2R9SVMnuz0mj86Z5F5DOHoe/O7Ua9bygpFZP03L6i6zReDtiU@vger.kernel.org
X-Received: by 2002:a05:6102:3f45:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7db48ef7712mr975112137.21.1796820993160; Wed, 09 Dec 2026
 04:56:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com> <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 9 Dec 2026 13:56:20 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qlwGMJjKlpCYmrEHPeh4yGyZSmjW_rYIJafgrsKMH1BaZDdHc4eJKJFrU
Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in of_parse_phandle_with_args_map()
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, Frank Li <Frank.li@oss.nxp.com>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Herve Codina <herve.codina@bootlin.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Leonardo Costa <leonardo.costa@toradex.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 9 Dec 2026 at 11:24, Ernest Van Hoecke
<ernestvanhoecke@gmail.com> wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
>
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
>
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
>
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through =
a nexus node")
> Suggested-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

--=20
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k=
.org

In personal conversations with technical people, I call myself a hacker. Bu=
t
when I'm talking to journalists I just say "programmer" or something like t=
hat.
                                -- Linus Torvalds
