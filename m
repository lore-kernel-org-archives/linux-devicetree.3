Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693466;
	b=zFP4n/c4gWYtY9iEOGRbJNPRRVGzDvRAwj/ngmckwlAi78NPsxxIDUk1g9lwQioU+x94
	 lultNjrzcvQ64sMaxTpJ4ZbojupgbpQshiRHLXHL6UDfgkyqgUHbalKPAS2f38QiCu3US
	 SOsDjucDysjhvgGGL81UTYhYTg675Rv1njNEa3kPCpcRImMxQDnSrkE+EbkOfXT1iD2rh
	 24bG687ScryRTzXIvtBBhJDQtWQE8mki+mGuSX6NAH56cC/Qy65LCZM9BjMgsH0NA/BX/
	 /ZtViSwfXphd9bfI0U/YxM/nVI6EtWU5YpYVX+Shh51F9oo1LLyNTOxgTTrCHUCb/og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
	b=K/Dhs+/kZnkh4l4tCHKfc8AKzSVGKZa0qdSN93o7R9M9g3gY/upczD5OLZIaz24/IzMg
	 mXA+jhjbNKbyj3ZcD++0li8u4OEAGeGZ+sFJGmgbtyZ52qprXLKEF84IbazRaZ9nzyXGU
	 DQHlZyD2GtDscRC7It3YryiGyUGgGbEJR/gk889/aYpUsSRH9qgIv3iiK7tTK1PMdUA77
	 dPa4PWIPVai8GpZ58JyNrtzoywltMj4Zg9Kt/O+vYbZ/epX+U7ibVPs1VwZU95+vb/oIw
	 uouIAgs9Ki+f3WEPMM9lSwnXgfHQeIwEzYUYE3/VgC6Pzajl36WOQbEl0c6yrM7Ia2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfL8sHTm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558C3606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 01:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558C3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfL8sHTm
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso4983965a12.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 17:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796693465; cv=none;
        d=google.com; s=arc-20260327;
        b=VVDe9tGsMLHIpVr7hNuCnHeiVkEpmu2XrqCjEs1tueiOe0SiCm/7ywPI4fyanX5/s4
         WAR70SQePiKiVYVKnFpBEBCdVCqCI2emy9D2OY6pxP72/McJscGUFGIMzHxUNSxixE2d
         S6GwJAbzxDkQM+QqSRwSzCzZlwkwcRXKXHe8Pbe/Qsi2+TUj8L7t3mapqyAtVvZPf7zM
         o05bgZV9SPDSdQjUUaAR04Q1kvbTI26xNRFjqu4dSWwIsdPUtGxH0nJNRZv4hqQ+hyBH
         IrQ8GC/uPlFi5npT/L38QCCeLTB0PoKYC+hIilmon6vy0qxJ2pvq3nTyXEzWEfIezfTV
         6hKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
        fh=7CyvEgDjhvYycFVy6DFg0jpA1F9CwTws4GOqXi44FLM=;
        b=Mf0ix9VHKk9PAuqJxKlG8FeGck7o99jJ2rwMLtS5dahDEMNwuIwzSNqexjyveS5y95
         +ZwLNpqDTkNNG/5cVCw/28BVtxRoSKy+BrJ+0qhmmu271v1SQCplAquGCUv9gJJaevRO
         KUiPh3mw3fLOKEpMCvmE0zcrRAZEI+b8pZTxgJQodTPQooD76tdAeJxU3OOiyiNdxLBz
         X87OKdUES1+lKC5GDgtnuYQeGgRMK2S2P/iPhjDgFRN/jkP4H2zWaAw/33L8yuDOOFGv
         FpP7lr3lDL98fk/9AS9cgL2dqq6Dl44IofFQKOxwFhOBYJ8HXEMlrr9pDFTSNxITPgHX
         Q6WA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693465; x=1797298265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
        b=DfL8sHTmCN4LfvPl70kN2FNOOVPmZW1J5RcP2IOIQ1ChiU5Tm/1lj6SmoJICZQZgEE
         4a6erT2q0s0pdPUngNPnCgIFzQiccjVSsGqplIcSIFXD2+zxrGT9YGwcsIB0AoT0LL2A
         p14lRtZ/OMyBVZUNWjP5UL8mw4+TstIIQj/TWef0LoCApjevglkGcma5mT7OjK848SJb
         lYPqZG/UfhLM9n9Ym49IY4lrRef4APKpUjArdYiTrzfkP4R1ALRsWOIfRODbotwvamCW
         iEo8e0AeoKjprnFT/FsxoVy3xCZu8CZ3HFpO0YzFaX3JsmLHSkXrfsNY35cnQG5QUPnz
         o+VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693465; x=1797298265;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QEEsECLoYpu2BRGssvAkCzhjZ5TZyIJnrrCZReHTRJc=;
        b=V2eYGH6LfY4YM3tODLOz38iErrFshxN4xl3LZQeunW842IKQvgBy2bvG1H2sHhsx8J
         ECKRimICJEuLUtPztu6Pln6EWd8Iq55/D2b9t8tXtpPkRmDBMr6s6QtpjM9OwyJFYlDh
         oAozzuoUnFhhH5CQddAQttbWbNskVgjS3r5Mef2UzdEwUtUG8sA/RmOiRmZLRIlTYTwK
         xUOmwF4ndYNSmua5axXYjLqQK1eFvvdFsZBpFzgmL1i9YXfNHIaJ7moA31iCnVolcC+2
         FOeH5pYr4eJVhMNF/ow+0q26sDIoUI4zWPjPynkPuHchkCu+5jT6MpRsNErXRSKzxl+U
         9QeA==
X-Forwarded-Encrypted: i=1; AL+hErFri9OjI1tAPz/aiKA71VJH+6MAx/7qlFDndEtyNI64wKtpbr5TVPMk+1g6bY9ToNIRnzwHMMtZHet6@vger.kernel.org
X-Gm-Message-State: AB4q+uHidKxfcf3tCwLbhfLVzcDRc3VtuRI4eUq9p2QQYxsAzJf7SiBE
	SdMHBZFcsi72uBx3h7WswXR43ABy7dBjgJaYLF/8P4k4usKhZuk1vZv+xSxRJhXwsg+LzX32jvk
	tOR3Oru4Q14FI2tID9v50Qy+lFalLMX8=
X-Gm-Gg: AZFdTZdknfl7oSkzos4ujZnVmKKGOCAhSSzRvOZh9I/8elsPJWFTtwdwgxED2IQmV1S
	HaxdQsiPB135tzD48tbt0Wh/hQc9oXgNjPwp/O5+r5XA+yP+/GxxilyWzkR2BhoGhEIrGLa9xjS
	MFfO7fK+fTwMiTrlCxCHnApWGMYnub3dXV9b6WDdYFOSZcvxDb4EUdx9XzKbnIjfCVYKMyxZ+M0
	G3ONAfY/HWRfJskIgkRlbnxqdTYHZLPgi8t0YYRRxdrwpTU/zKjXEmze9YUEv0fcHD8wr7Al/Sw
	y1n8B6XdLiBnePAmdDDsdtrDPinRzznaXwit28t7tB/H0N1nPrec/77r+4JLVGd8ObVI9vIVAvV
	naDaCUUUbkUKNfv3V13ROICAtdi+nBzBtmc4SkkUhQin1vti1L4d3cP/j3g==
X-Received: by 2002:a05:6402:1f82:b0:6bc:a422:faa5 with SMTP id
 4fb4d7f45d1cf-6bcc125d87bmr7124168a12.42.1796693464457; Mon, 07 Dec 2026
 17:31:04 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796005812.git.zhoubinbin@loongson.cn> <179640966005.164407.8143107641004101651.b4-ty@b4>
In-Reply-To: <179640966005.164407.8143107641004101651.b4-ty@b4>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Tue, 8 Dec 2026 09:30:50 +0800
X-Gm-Features: Aa3M54qw0zlXAHjfE6HNH9x6R5q5rEFO-Vy0vMwouQD2BNkC4pPLUBayAjgO8Js
Message-ID: <CAMpQs4+=KyA6ZW_hbWvYfYb9PZaeApZLQAPMZHuXEYMDZWKjAA@mail.gmail.com>
Subject: Re: [PATCH v2 0/5] spi: loongson: SPI-IO driver for Loongson-2K0300
To: Mark Brown <broonie@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yinbo Zhu <zhuyinbo@loongson.cn>, 
	Huacai Chen <chenhuacai@kernel.org>, Binbin Zhou <zhoubinbin@loongson.cn>, 
	Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-spi@vger.kernel.org, Bingxiong Li <libingxiong@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mark:

On Mon, Dec 7, 2026 at 8:56=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> On Mon, 30 Nov 2026 10:32:59 +0800, Binbin Zhou wrote:
> > spi: loongson: SPI-IO driver for Loongson-2K0300
> >
> > Hi all:
> >
> > This series adds a new SPI controller driver for the Loongson-2K0300
> > SPI-IO blocks (SPI2 / SPI3). On the Loongson-2K0300 these blocks reside
> > in the chip IO address space (0x1610,c000 =E2=80=93 0x1610,ffff) and on=
ly
> > support IO-space access; a separate QSPI controller handles the main
> > SPI pins on the same SoC, so this driver uses the dedicated
> > compatible "loongson,ls2k0300-spi-io".
> >
> > [...]
>
> Applied to
>
>    https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.=
5
>
> Thanks!
>
> [1/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi=
 compatible
>       https://git.kernel.org/broonie/spi/c/95d4f0e78e12
> [2/5] spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi=
-io compatible
>       https://git.kernel.org/broonie/spi/c/ee9f90f47cd2
> [3/5] spi: loongson: Add spi-io interrupt-driven driver
>       https://git.kernel.org/broonie/spi/c/5f826b02881d
> [4/5] spi: loongson: Add DMA support to SPI-IO driver
>       https://git.kernel.org/broonie/spi/c/0ec25ae95f09
> [5/5] MAINTAINERS: Add myself as Loongson SPI maintainer
>       https://git.kernel.org/broonie/spi/c/5745abe3ffe0
>
> All being well this means that it will be integrated into the linux-next
> tree (usually sometime in the next 24 hours) and sent to Linus during
> the next merge window (or sooner if it is a bug fix), however if
> problems are discovered then the patch may be dropped or reverted.
>
> You may get further e-mails resulting from automated or manual testing
> and review of the tree, please engage with people reporting problems and
> send followup patches addressing any issues that are reported if needed.
>
> If any updates are required or you are submitting further changes they
> should be sent as incremental updates against current git, existing
> patches will not be replaced.

Thank you very much for your acceptance of the patchset.

However, this is my V2 from last week; I updated it to V3[1]
yesterday. I believe some of the changes in it are necessary, such as
directly using `ctrl->dma_tx`/`ctrl->dma_rx` and `xfer->tx_sg_mapped`
/
  `xfer->rx_sg_mapped`, and removing the duplicate definitions in `priv`.

Should I submit a new fixed patch based on this, or would you like to
review the V3 patchset again?

[1]: https://lore.kernel.org/all/cover.1796607746.git.zhoubinbin@loongson.c=
n/
>
> Please add any relevant lists and maintainers to the CCs when replying
> to this mail.
>
> Thanks,
> Mark
>

--=20
Thanks.
Binbin
