Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439071;
	b=MvfuBDzsOp2PxwA8ohGusR8gMOoJIDgYeWLY+MYe5SMGbaAokXNrEpwnOM89gAG1GAid
	 KKQngLkVn4W6U9oI8ek/Vj+g9d+QmtRGpiCFFOqf/vYO+u6DEMnNdiTmqaJ3KDDikdJ39
	 611692qZiBNANUaGfTebd71bFlbjHX4tZwDRVM3WG0ma2vibGYdjG2PnPkfZrbFZUgIit
	 L3Q5+M3RhlR6H5zOHdrUooa8Rim7iAiRQeZw9bXkUTWN/WFVfe2xXAGt5s3BLiGAz1kjc
	 pzyHqqkkCM+zvH1vQqZx5r4xT2BdPM4OMd/cta+QAKuaEQP2vvJm1xlNZUUjdOAtNVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
	b=BjuZ87DvSW5N/oxLv1A4JEUyYZBi2dyV4hMH+TedHcGofcWL8ject61QX/Pl8GHazPC/
	 ORKLWSxxd3/rP410RWgzsTZPojg0YKhbj5fnZPF1CLdLp6hQAgjf+fYzxi/9qsyn96qCN
	 cENWVlq3fMWYfhG6yAgm/HiuzA9hUKidU+ralq+/8w6uguHDbJBsENUrYbFuUhZ0PDzDX
	 13giM2qrIxy1JmQk2kqqaJUMIGVER737QYFigPjaMnAZ1zGSBJ5IT+j1j9Ls0muFAY/w1
	 4JIbBhofNirvav5SERSEadXkQzxZqSF3d+EN8+QwypK62b1EguvGsQGsUD+pk5kMpkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeXhzd58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB05606A32F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB05606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeXhzd58
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5604006459aso7190441cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:37:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439070; cv=none;
        d=google.com; s=arc-20260327;
        b=KEAo6gXktx2sx3KGgkO/owhcdQiKB3bWEcG3an7hi1JcVwb/MKx2LoYOtld8kwjsuT
         7z0UlAXD6/NNTVStv+S69ZfYKo9Ooyh9zHJftSqE+ndG1dhM5XZeE5WXl/R7znUMFqV1
         mh/tvWCtdUD8nooaG5EPt0eQ576MyUPOupmaiplPNikmmQT7kq+uusM6/yms6dqjUTY3
         Lm/+7aghj2UAfxEhnO36I+NG1KqsNWpj7105ob/F5xjBbD+frwED5+Lw73JVMMjhBD+x
         icXpaJjqVXqzQllC0gpX4Qoy3X8xS1humvgTkqSZwQyb3I4KPVXUB8rs9DSM7kbD5d/l
         CF+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        fh=OK9hCJik0kiyD4DFuWroWLp4Lvcg1/Vxpvac2Yopzcw=;
        b=O1t461OmNBt3Z0WYMWRDIeG2iTQKPXq6UofAorb4H7wo8SVeh9Aczl/ObEoQ0ATmv9
         qHvhzyoInVAlu8LbLaV5wa0DTdUrQPWwJ+VZE51iEeXjKEQHSGDwGMFJE+9Zj+Y9N1eE
         bocmHwYJACSTZPfDorSfJcXANnIeWva57cXKImjZKMCdm/339BHbnt30OPfPsOOCBOy9
         3S77nYmaRwhoSeo2dNCiEv5KJW8fJS1roCbLfUy7IpTAXGYrwb0sdtsF1dy2EmK1tw+f
         Yk26aJV+8a5bQrR8HosFIlsRrjbKy389CAP3CPAIRKM5oRk9f1IlMOe+YeBVc90+zHvM
         4PYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439070; x=1798043870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=JeXhzd58dMidR4VMZtdPgz3OoHx9+Pd/m2UZLrjxZd/u5PtpHBQLc+Bcji8tlMu7gn
         7OEHZJYPkQ4rlmEDZYdZoruoKjJasM/SQJCsj/HaSZA49Lxo3dGujhvfYjJBwew6HEJk
         1p5hrLrXEmLrOT2uddkaOzpAiDhVy+zSugQVtrYzH+E0iir3j74TWIGHMa8V8mOxMBoS
         6qRQnavJollfB1jNKiX2AE8/dw2BGGeH0r9ivWuM7ubWakiQ513+la/j1Gv95vOCjt6A
         ERMOTGT258e/r1USR9m+WqbOmbEoUpAIiBGPH8qFAxp0rO4DeTvuyEESWoQ8heJDICH/
         Ebnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439070; x=1798043870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=VeBaMyAbRi/WcdVI3yx8syOcyOD/gkV64VbtX5MEwF6rVMFl0317MWdUyZDb02ziXD
         e+P6OmUsC0C8EYsHPqNtH9yj6BPmHm5c1m3kR8rcwg1rP7GZTMMKCGrMiMipGHnxVRI1
         qBfCB0MjH9iF79M9bYdPGHLDbfYO7Q/M+t0NvspNUD5dXVTSqbXHR19TftpYJumFIPfp
         2T5nzPBtMK0MsgJiG15jOBD73ShwmpzX3pamcS/MDpLdxczYBCuPAd0OgzeuMKfnHo9N
         4fXE2US5flImOd4YUZO4bWgOJ7ehFlR+NFmcy9hPadck22GK9t9qWxLbDhMmJRdDJsII
         52IA==
X-Forwarded-Encrypted: i=1; AL+hErE4joI47MPGi0yXa5avUQnaEvj5Q/tT73CahLwVuQBkABMqgTfrcLAu70B4y+789ndA+SDN7kdLwX80@vger.kernel.org
X-Gm-Message-State: AB4q+uGRVDEiejFTq87fAfkoGw2IyEgPrKqC3lGKBR99FaccUIf8N7I/
	MfcL42CiMcoZ45796GL8fp5ZAWGKegbk4FQ+reT9etDGnas/QpxIOrlm6ofy72YvHmCYPqfZ9aN
	zOv4Kzkux+F633utKdAt1Gk3/WEzyg/Q=
X-Gm-Gg: AZFdTZe6DJJD7zpcnfryuoj/iioP9Hi5FzjCzEyrns+5h1MKGRQTsOptYqLV7zAjaUa
	WCr4Uu9kCX1JNXiaToddGE+rAabP9gwBAtgVlLnO3cslh1zLIk9PjycrV4cvbbHcHlISwgAJaxz
	q5bDvbK+tMfNHN85QrzJcpQVlMt36QralycinVl9lEsNeSdAiXvdSYHGSJ1aGCgJ4K03dZQdOhD
	DewgWjqfaLLLdZlDllaeQVZcbC/V+kX8uxdp3XswgsJLvuyBE2UVySb6IrA6ZCnjSyT3lRVSmpp
	PFO1+pTkllW21ho9WQ0IKGMPUFO/+GMvrhcZTOnRGpo+JNpSNdBJslThNHKe15lR1O60ycXF5Jr
	vk8RC+Z/ccLH8XJsPnH41N4/oh4kfJWb+vVhAD05WNXwEiPdsUFktna4rUkOJ/2l3TAxsuHWDMQ
	s=
X-Received: by 2002:a05:622a:1790:b0:536:24e4:d8ab with SMTP id
 d75a77b69052e-5603ff78c2cmr43660981cf.55.1797439070058; Wed, 16 Dec 2026
 08:37:50 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com> <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 01:37:39 +0900
X-Gm-Features: Aa3M54oqCCX9ZDMnN48oGLN68iGc_UrtfykpGodCSevoWBvmFaQgs_0XPxIBUPI
Message-ID: <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
Subject: Re: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Venkat,

On Thu, Dec 17, 2026 at 1:04=E2=80=AFAM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>
> Add a machine driver for MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output, which expect four 32 bit slots at
> 48 kHz, and analog microphones on an MT6338 codec.
>
> The capture links are only added when the board describes the ADDA_IN_BE
> link.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  sound/soc/mediatek/Kconfig               |  11 ++
>  sound/soc/mediatek/mt8192/Makefile       |   1 +
>  sound/soc/mediatek/mt8192/mt6983-sound.c | 227 +++++++++++++++++++++++++=
++++++
>  3 files changed, 239 insertions(+)
>
> diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
> index b294f8548737..fb581aff669c 100644
> --- a/sound/soc/mediatek/Kconfig
> +++ b/sound/soc/mediatek/Kconfig

> +config SND_SOC_MT6983_SOUND
> +       tristate "ASoC Audio driver for MT6983 boards with TDM speaker am=
plifiers"
> +       depends on SND_SOC_MT8192 && I2C
> +       select SND_SOC_MT6338
> +       select SND_SOC_TFA9865
> +       help
> +         This adds the ASoC machine driver for MediaTek MT6983 boards
> +         with speaker amplifiers on the enhanced TDM output.
> +         Select Y if you have such device.
> +         If unsure select "N".
> +

Does the MT6983 sound hardware itself really depend on the MT6338 and TFA98=
xx?
These are external, board-specific components, and I don't think the
MT6983 audio hardware block or driver inherently depends on either of them.
I think the patches for each driver should be sent as separate series,
and the MT6983 driver should not select SND_SOC_MT6338 and SND_SOC_TFA9865.

Best regard,
Akari
