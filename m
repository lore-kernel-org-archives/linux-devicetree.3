Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305955;
	b=d4HP/v/E2zl3EsZz0iDELZN8lncVJvDzA8j4yfAp3VGeWvxoQh/LXS10V9vtB2Hy6urZ
	 movs5hqY67p/XFq7RhU5T21yN3rmqHLxsDlT1Lonzugx4tzW1K6K627wly94+d5AffV2C
	 +/bhMZ47nScrElwBsXRjsBoBuziPgPpJLPFV0nJbHwJ7XugvTy6/jxycNWJ3pCGDujr4q
	 bP5rw78Agcsimu65LZbQaChTmRBkmXbs3rjyqrMhpdGFBueqqA8fi7hYl52v35rojf5/M
	 aXyXZgoDbFAu9uRhGdgEYjf1MeNd4YxFu5XgpmQeRFDFc39S4DaEWFezy5gB8WSa9yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bu+vyEvz+dFGawI2S2A1RsOgUhEf5zYtgg8TIphuW3I=;
	b=q7oHJgzwWfLUhS0v9mQsTiSlK5Ui4uBS73CWDNDu3Y0cqvUiSroM5L2vLIeqjEiVVAOg
	 RpOD/4RnxKceliF9oslH4oh2mGX/4+llflnLldawfmvUSucJ1V0uycklnd8prZrUZyCwz
	 /GLq/pnpX1WHOwOVErsbq2thQkqcbaOsh+4AgNWPyP9msoNPHOu+z8d+JXPTNo+qRzEp/
	 cnYJkEk9GYfpt7Li0P8hiPvnD0R84GSTWbT5FzkZ4Yyb9H65UCE7LhZbA5fwue1gyzlr9
	 RaoUF0SlHt3n2Bwx10Ku+loMi+znGIe0WEB3wXfbrIOsb5OoecMLlF7hHKOtF1mGRXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fUj3KQzI;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9799E606A33B
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9799E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fUj3KQzI
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10922823f8f.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305953; x=1796910753; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bu+vyEvz+dFGawI2S2A1RsOgUhEf5zYtgg8TIphuW3I=;
        b=fUj3KQzIEXitaIGTIpwJiFw4/C/hywD5BwiMOniwXlCA3fscgSeiTvjAezFSi3YdYr
         l5gTJ6WMw+SZsebcAkAce60f57AhubViOpHl5wLeptSDKXIiVEVAXddwLlIoXzrYH7WY
         A4uiYWyYEoeSjGrQdcn26vuavT2EPkK+Yk8+qBpmMLeYqfXL+5eR247LDftKjJJvNKeA
         wQvtfub7/DzWsm4xWvsTIwGBXAnuMGuggIU+98UCsRLr4k4clbthcemvAFACi7DYAXeE
         yYGosU8LiL7ZfaX1MO1328J8XU5xtw03+rgrhqXsFjVbPWRBtXXdtiqKP0LMlK2x7b/b
         Waiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305953; x=1796910753;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu+vyEvz+dFGawI2S2A1RsOgUhEf5zYtgg8TIphuW3I=;
        b=D1fJ1yFZNgCO4yBx6Vmk6MpEHCOwtqw1DHlkWCVEU1+pon7Mhbo63p2bHFIx/DBLJV
         Q0u5PkDjWjJft674Qjf/8X1L4iKcqaGXEePwlJWGkbbGF7deaLu7Z0EghkTZ0VGhfNXG
         FwJwUwFWN1+FQya71aVTsoazXlFshiehXvmrrLAQ9gE+uwOpeUf9irK0xQgzRf2cmWe1
         7FdLsLM9Vb2Bbn6k6oIWfRaHUmkd0kNXW+5yZS+FZ9htVeD/meeh+5W7VraOf1WOkOz+
         Vt1zUcuHFUwL7UnYsh9cQz2WhxXjQtaPyhk6FTPe8gvkiNhlHaVDP1czCnZhRKeWQG5l
         f00w==
X-Forwarded-Encrypted: i=1; AL+hErFJzh/3a9nSc3M8jn0EK8EZiNU7h1IAzrw/fe9th8GMyNEUJ32USqTw7mHAxvLojT/FjgP+pJ/qf6bZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8e+H29sxbnRZSSMPoGqoNOgE44u7vpEhCpD1y1dQYJDdnD+d61
	ywLuZSr+EwI47l1TKdDRqxeQfV+gE6LK7Ue6hWZ76I3HYfWcwoDC+vYJEQEZhVi5wow=
X-Gm-Gg: AZFdTZexnuhyxAQZaL6XPFwlACo3nTK4iDwtj/G22iZk50/delnxPC9fwLXCygLLiTs
	z3MByjlRO8tJim5tZZswlwaZGneLgRzgAcWY+HWqdnQfSWMXkBwnydA+REN15BruoiI0fYwHfic
	AhSwew713cSSuLzjFewiOLr/+a0B6PSDXlbYnlBipmh56SVRX+dNg+91VD5HpnoH39lT4orvYKD
	A5NsTKwotZAWsX0Ue4ExTvgpKeSpy2QA79kDAQN0J3/7Lp3NDHTQGdXKWdg7c/J5fAZSMowNS55
	xRnxfTW5SXqvO6bgCTyJPMb8CPePq/A0otSkqd6ppGZvly67o4rpPP8VyTWCTrIsC2b5USavyj0
	klUzM/WH/c8Ma8a7AOMPjb6bF2YsTomsKlbSijTOWMd+7ygCY7cArXQGtiEN78mF9+iBsOEP0tO
	H+UCVCXZ8PDLnIgNaUshG46XuPSu4AydI3HJrFk+XKbaXU799rudaelANmEtBqWcAPtHm//xW3B
	NKw/uuDpEyelWN/4YMOG4ISTtlfk4b5lDaQXuNMOt/hbXd4YJNNBvGabSV90bdfjope1Ke2Tc9r
	cV0OLQVtshqEbw58LFnLeP7oHON5dq0Fz+2jn8M65uShzZndrc4oNU0caLfxrRma5cw5Ew==
X-Received: by 2002:a5d:4d4a:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4abb5fa133amr61218583f8f.57.1796305952966;
        Thu, 03 Dec 2026 05:52:32 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm15750607f8f.32.2026.12.03.05.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:52:32 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 0/4] clk: tc9564: introduce clock and reset drivers
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
 alexandre.torgue@foss.st.com, marex@nabladev.com, 
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261201160810.2422466-1-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
Date: Thu, 03 Dec 2026 14:52:29 +0100
Message-Id: <179630594987.3767986.1784199712519828196.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2478; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=DtolJeWlk9Lunkw01cH073D+itgJKjkE1SWbh1+6FtY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCJfJFzqyme0r0Nv2yuX/FjyNgNYvoTlmPwp4ZfqtkO
 j4nGM/rKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQW7GVk2J+R+nnLyeh7B9Ic
 +KNeZMaulJ4458Ks2JXpeTZOxZ1unQz/y7mZxDzTbl2c/3PVEdcWH6kdua2zpgombH1/Jmvl/6C
 1bAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> This series introduces a devicetree binding for a clock and reset
> controller, along with a clock driver and an auxiliary reset driver,
> to support the clock and reset components present within the Toshiba
> TC9564 chip.
> 
> The Toshiba TC9564 is an SoC that attaches to a host system via PCIe.
> It includes a PCIe switch with three downstream ports.  To one of
> these ports an embedded PCIe endpoint is attached, and that implements
> two PCI functions.  BAR 4 for both PCI functions provides access to
> registers controlling blocks within the SoC, including the clock and
> reset controllers supported by this series.
> 
> This version of the series addresses feedback received on version 3.
> It includes adding an "imply" statement in the Kconfig for the PCI
> driver (located under drivers/misc).
> 
> 					-Alex
> 
> Version 3 is available here:
>   https://lore.kernel.org/all/20261125202141.1288493-1-elder@riscstar.com/
> 
> Between version 3 and version 4:
>   - The reset driver functionality has been separated from the clock
>     platform driver source code, into its own auxiliary device driver.
>   - The clock driver now creates an auxiliary device representing the
>     reset controller.
>   - A few definitions are placed in an existing common header file,
>     to define the interface between the clock and reset drivers.
>   - Reset IDs are defined in a header file separate from the clock IDs.
>   - The three clock types implemented by the clock driver (PLL, fixed
>     rate, and gate) now have distinct zero-based identifiers, and are
>     no longer represented within a single clk_hw_onecell_data->clk_hw[]
>     array.
>   - Clock and reset ID symbols now have a "TC9564_" prefix.
>   - The function that formats clock names using kasprintf() now has the
>     suffix "_alloc", to make it more obvious the caller must free the
>     returned pointer.
>   - The clock driver no longer *depends on* the TC9564_PCI config option
>     (for the TC9564 PCI driver).  Instead, the PCI driver *implies* the
>     clock driver config option.
>   - The clock driver no longer specifies that it prefers asynchronous
>     probing.
>   - The reset and clock drivers have separate Kconfig options, and the
>     reset driver config option is *implied* by the clock driver.

It needs to come before the clock patch is the series then, for the Kconfig
symbol to exist before you reference it

-- 
Jerome

