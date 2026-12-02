Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198118;
	b=WkdwjjsboykyfT2XgbyaAZEnGVxo1SFc7/dQN//pYl2MMn2CRtTc6KUt5DNRqF4F7H2J
	 Ggsq0eO9AEZsuDaRPLezU4Q83GQiQPTeoENtsFG0djBUWs3IbHNUDbz0J+u94y4kwOyWF
	 cIVoS+cL+YLpV69Zj/XmVJ3G9X5zOnayeKEK3+N/ZCo7XEQIx5gbzJpxX01DT05dW4Yza
	 8s5M+xLVljcHtp/zr5jOVyzDefZhg1uHjXNXNpSfXpxblG6PU6vFT9sl1R/SY9m/XXtgz
	 DOz8FNMAjuu1yGxsnVJMiya1CIyNAeZfQqifU5uGICVEOQBNmu5rvz+jTLIV1AWyLeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198118;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
	b=z9hPsdAGtw7CdKHJfjiI01HbmXqKiMdEC1QF9z+ywWf5uTV9oNRRBtMWtz60xAAfKAMs
	 nsat+/aGctTN9eP1Xi9exRjEcA1dOjMn4n89k7t9on2lqlxT2BCdBelSSPFbCKGqOm3Ag
	 9yS78R2ZlvK7fj2UMPzokCZKAzBUHboIS05ZANjWqUQR1vwiFhX9xiGBkqnoG2k/NE/BB
	 UUG6syi4NN+Xr9+cd9YzP+sAPX3XOKyiIGfUZuqI3PAexTzmSkHdFeOh5ba+LaqReuFzJ
	 KFPwMqDQGEsdkFNsWTql7A04Ezhy48sZW6au80qdIE/oLOqCIRFtpFE5ukc5sVLOKmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237D1606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso4175032241.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 23:55:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198116; x=1796802916;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
        b=bo3rQSWvbaSuWUtRmv2v5TuTB2lcIpuCkxwfstt61vO0/oiJZ4SnH02Iidn+h+HFiU
         UuRVY/ecitfjhEXuGqoukQkYC12rPS5kYOCZJHzO1ol2ugt7fOIRs32RQdDldAt3y76z
         ePZgZOIKGFy/5Ef3q57grFGOezgrhMUDbQwum/OAwqHLLawGIev0e5pWSBq+4s+eumZL
         KQ6kPnToZD4l8GfkevyFI42CaoTx+v+oXa6jIWYtN52nhgx92oVer0VF4wjzJeK1AED4
         G65CcwOK/LFcl40XqYuxcCyfM8XeHiLiACF6G5v+bbk42MTJkaCqimhg1H3YkBZSD4ti
         9Wdw==
X-Forwarded-Encrypted: i=1; AL+hErEnm2+IOQBVNXaACuD9KkVnus+qEw4Ima7ZaeRCsAIhq0C3P48oKU0O1xX+iKiCHJqC8j1GD8vmTGzY@vger.kernel.org
X-Gm-Message-State: APuU4Z+GG9cLCbQPu/hZLY6gh7x4YX7rwSPXJ+aFGJaq7NjIJn3d1eVc
	sEBVxzWypf2YWi+lkImjx/w6Uxjkt9qbOl+vtQVOFGnWUmkug+R7IOaBV6ii3Oi/
X-Gm-Gg: AZFdTZdxdclZchF5YCM5bp6SqEkPOx7/YYnq17+An6E76DxkxlPLpG3Gwdx+yKN3dGD
	FISTsJGPKTHcsB1ESizhSjN0RF2s/dHtui4I8Ozm9CcqjJ+AB9XisUVieIhqa4WIFIssc19HF1m
	dOxSS8nNyRgftCwWEYeTt/N25QIZZ5/cBJseHdMzyYWf6aGYumK7bEkVnoWGAP3UyRh1IrhPKK0
	fFggarHU4ipU4B6lTXzrnuWY56uy7UFfsh1UF6Uo2A4+lroIG+qPfoW45ul7uKDnqjynEUSxnbU
	W4xOGyQP1BIgdcqPgB9qOQKuJdD9HhYFvO2P2eG2R7gFv8Ri9l1fj2pqJHuf/KIcH7oyGCbzaWG
	cwuqHjA2c/iu6M970XeN4hJHj4ywNqMt1E52UQ80MMylfm1mDSVFMEdiUuRdKYDj+aFohv4vo9T
	1hJJ8K6ETR4+XOXV1Vq9YwaZhjHA6y2RcbNcBNE1FT52DIiiXqLuXXCz7YRkGvKtJE8Wont7QRd
	Hs3WPUYWgPI+YBZjCWSKZjr/q0/lyV4ft1uuBFXXymyDSCpLtffjWfZweMS1N2iChWraaYjuGuA
	jn6hPAXkmiFkK8OQws1gV1NBxPCHP5/Pkxb/sb8YzjQ6iqRaDtC7SenaiGXFB+VUlA==
X-Received: by 2002:a05:6122:d91:b0:5ea:b1f5:a657 with SMTP id 71dfb90a1353d-5ee8aeb4a46mr26572315e0c.7.1796198115881;
        Tue, 01 Dec 2026 23:55:15 -0800 (PST)
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com. [209.85.222.53])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b4335e1sm40035816e0c.1.2026.12.01.23.55.15
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:55:15 -0800 (PST)
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99e145569c6so2978217241.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 23:55:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEvUVXr4Z9xnHnLNN2ISjAVmtJ0doKqhrn0T4BaDJCU+nHDgPLjLE6F70ob3XfGvx6hNhA6hSTw6UYs@vger.kernel.org
X-Received: by 2002:a05:6102:374c:b0:7c1:75c5:c4c with SMTP id
 ada2fe7eead31-7d739570939mr23187905137.25.1796198115011; Tue, 01 Dec 2026
 23:55:15 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVeX=6DCLv5GZo1UFU2Nn1Y4zGxCMovxyQGefO+JpuZ8w@mail.gmail.com> <20261202022652.GA372687@killaraus.ideasonboard.com>
In-Reply-To: <20261202022652.GA372687@killaraus.ideasonboard.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 08:55:03 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
X-Gm-Features: Aa3M54pL7IFZRuvhqLJsMOP67ofSpFMM75sedAKRQJa5CoFs3Cv0mlTLf6YJLjY
Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
Subject: Re: [PATCH v4 00/13] media: rcar-fcp, vsp1: Enable on R-Car X5H
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Paul Elder <paul.elder+renesas@ideasonboard.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-media@vger.kernel.org, Phong Hoang <phong.hoang.wz@renesas.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Laurent,

On Wed, 2 Dec 2026 at 03:27, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
> On Thu, Nov 12, 2026 at 02:37:46PM +0100, Geert Uytterhoeven wrote:
> > On Mon, 9 Nov 2026 at 14:34, Paul Elder wrote:
> > > This series is based on Geert's
> > > "topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased" branch [0].
> > > A branch including this series is available here [1].
> > >
> > > This series enables the FCPV{B,I,D} and the VSP{B,I,D} blocks on the Renesas
> > > R-Car X5H SoC.
> > >
> > > This has been tested on an Ironhide with the vsp-tests test suite [2].
> > >
> > > Full summary:
> > > /dev/media0 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media1 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media10 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media11 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media12 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media13 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media14 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media15 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media16 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media17 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media18 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media2 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media3 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media4 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media5 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media6 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media7 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media8 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media9 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > >
> > > The last patch checks the device revision and prints it, which is useful
> > > for debugging but is unnecessary processing for driver operation so it
> > > is marked as DNI as well.
> > >
> > > In v3, most of the patches have become DNI because they depend on wip
> > > cpg and mdlc driver work. The non-DNI patches are targets for immediate
> > > upstreaming though.
> > >
> > > In v4, thanks to Geert's new rebased branch, all the clocks and power
> > > domains that were in DNI limbo have now graduated from DNI status.
> > >
> > > [0] https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git/log/?h=topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased
> > > [1] https://git.ideasonboard.com/epaul/linux/src/branch/epaul/v7.4-rc1/x5h/vsp/fcp
> > > [2] https://git.ideasonboard.com/renesas/vsp-tests/src/branch/epaul/fix
> > >
> > > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
> >
> > Thanks for the update!
> >
> > > Changes in v4:
> > > - Change the clocks in the dt nodes to use SGD1 instead of SGD4. (see
> > >   patch 1 for details)
> > > - Removed "clk: renesas: r8a78000: Add clock for FCPV and VSP for SCP FW SDKv4.36"
> >
> > And it still works without providing these clocks because the fcpv
> > and vsp2 drivers do not manage clocks, right?
>
> That patch added the SGD4 clocks as fixed clocks.
>
> On X5H, the FCPV uses both the SGD1 and SGD4 clocks. The documentation
> doesn't tell what each clock is used for, but the FCPC documentation
> indicates that SGD1 is the AXI clock and SGD2 (FCPC uses SGD2 while FCPV
> uses SGD4) the APB clock. I assume SGD1 is the AXI clock for FCPV as
> well, and SGD4 the APB clock (for register acceess).
>
> On previous generations, we only listed the MSTP clock in DT, as
> documentation didn't mention any other clock. It may be that the
> functional clock was used for both AXI and APB, but it may also be that
> the APB interface used a different clock that can't be gated separately
> from the AXI clock.
>
> So for X5H, we decided to keep a single clock in DT, and list the SGD1
> (AXI) clock there. SGD1 and SGD4 can't be controlled separately, so
> listing both SGD1 and SGD4 would create complexity for no gain (as far
> as I can tell). It would also cause failures with current SCP firmware,
> which reference-counts those clocks separately. The SGD4 clock is
> therefore not used in DT any more.

How can it cause failures if no driver actually manages the
clock(s)? ;-)
This is now purely (unused) hardware description in DTS.

> The situation is similar for VSP.
>
> What's your opinion on this design ?

OK.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
