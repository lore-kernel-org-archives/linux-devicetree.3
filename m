Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911359;
	b=APA0lxy8eNgKbHAThSJePPUhy4lLYh13YX/f/k1AY/GJX6t5MGU7jpj+rH/QO4ofJRuF
	 Q47jFvQXzrrnjS3yEPYt8MrBt3JWvvcWeBwU4jGbHDBc8IFRDP3ZlGur6raG+swkTHl94
	 eqmtNzfyJ+vKd0XcZlBLkiCAiBi+r6UYs3FXaGRTZCxJpTX2z21mBzBJ50nLBTJ9lcVeB
	 gYk1ygJRtBY8LGOKyjxLaYbNvlcvTrurIwANsq69aN7RS8Qu2TJZCf5iSBsbHdKrlFOLg
	 hFZvl/9ZpPQyDntDSC2xmiDNTssSoMCrHiSH0zIXp+XIx5yEpCFFbHYUrhFymMvNTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911359;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cn2AKSHNIb2VECaTDnxfWp+KVoM4XmokVvQ56GeIbj8=;
	b=xv3t3oZOUnKWDjpvURMIU8v8VjOKNsSeG2C980P4RMelGMrYskp0zJ3ofVeNbbO7pYUw
	 j2piEyAi+PMtP+Jimvhgv9OPNdKfR9RNNCPpp25tA4R8D6tmpVokVX6lIM/2aZKbvv3FP
	 TCvSMvrYvnchENsvSdDXZh+6JK3zL8L4RiRlp28tkcLyOOBVXa0GzV1RABjRzgKToArOo
	 K2+Q6q0YhlS9v1Df+0UPqDG23ZeYxUKP9c4rmw6STB6YdzGPT/2jr/sDov4hAceItGEYa
	 WxJd3FqbFtxPzwsZNHnAM7Nxq1IPm6cMFZ5Q6sWRQE18VnF+Yh1O0v0P1xWP7PMNDvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CStF3OYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C7E606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CStF3OYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAFB91F00A11
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911358;
	bh=cn2AKSHNIb2VECaTDnxfWp+KVoM4XmokVvQ56GeIbj8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CStF3OYDAitKqoE9TsspWLsFkFCNcGnXWyZyRgCgPB5Mblo3+lc8E9bdF21XST2Xo
	 +HCzDJuL+fuWGlbm1XXCoCiAUpgrkSu5g6BA4a8ojd/YzjK6vfSLrc2BydWM8a6UD9
	 D4nCWFV9SUTD/xG/6P2p8zFcJTcDTH8Uf16Ca+4gt9BaZ2N0RRCcKn1tGbEYw5uEQG
	 ouMA83seG8FbvyNWMaGgyjg1vgyA2xzWzibvIgh++1J8g6zYEKdSdZbBrWIltiGgtc
	 MDLFfOYdRM02B0bHzMlWoHZCeytWXk6J7Y7HOKDc5VOTdSnytVOwKDwn8LnVFGQx/k
	 EcAUZDmg6tmrA==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1739929e87.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:02:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG7NVXQKZl46VJmpIcoUQpkmbYRFCqB5f6agCi7YTwAxSwS9j2E/DLVGjlXTOqIxG5DWrkSsfiTrWx5@vger.kernel.org
X-Gm-Message-State: AB4q+uETchwWcZ/PRHBhcVsGk+yb2wNWcMG/U1IjeZp6lSSgjRHjFOjW
	0YaZtwHmdIRQzqxZuEezEHGRUxHcJ2N9K5/M0Uf3Bjh2Cw12TB2nExy726IX9AYZw7ZPw+CzFK9
	cELx6zKAMOEPeAgeTXxVcmWv4MZXD49k=
X-Received: by 2002:a05:6512:3a8b:b0:5c3:a2dc:172f with SMTP id
 2adb3069b0e04-5c3b4b2c94bmr1521458e87.14.1796911357681; Thu, 10 Dec 2026
 06:02:37 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:02:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
X-Gm-Features: Aa3M54rd61j3slgSDC6dTSS9j9rlG3x1ZREnrrt0YlR02dYGz9Az0XaepC6fni0
Message-ID: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 12:36=E2=80=AFPM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:

> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

I suppose Geert will merge this?

Or does it need to absolutely go in with the rest of the series?

Yours,
Linus Walleij
