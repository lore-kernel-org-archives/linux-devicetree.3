Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548050;
	b=FQKIbShJ5vDNru0AMWVL144786PbdujP46f/z43advtLEJ7wIl3lPVIez5SWpf+09gwa
	 hdr4U8qpJ5pswHqmafxB9K7aBqFk6JZdgxYrDh1i2JzZXjiduCM4puo1btPZSec2+ZtWN
	 6nvb3wPTAn+6xzb1T61BT6o9aSBkNkHhDXIVGs4YYoc7rI4L9X5n5VRSw2PySJc2Bali4
	 80TZBsD81I4uBTIDWBcOueXASMmtigmIDbyrRKieQBlAIHMpj69bwXMYf1K1bTvp8NXvm
	 48rLM8ayIeOQFKpduLQGwi08PC8DC2FT09Ffa01dJIstKVj8YO954ou/KMWR71/JcHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
	b=XB6QtklXcFQKcgMewjWnhDxc9JIq9DPPm6jzasB8Z6iFL2j8vBQYx3kOfH5O1IigUCMr
	 ZWCYfJ29SbwjTWGkNkjzCYGssTC/CNJJZUHLcVDS9Rc9NDIcEAWUQPK9UkqkF1aNmp+QR
	 ya6TUd+RzC2EAKuefWDycoLUNigGHRKpl5qN1vXtV816TJSmPmbTgdMD6i7oopaZ0GH9T
	 JwTpCEsbi4gVwWSqYNfcXeSnQ+MQR8FONcgiJwen6TkRN+bmauLXDmUM6oUh3C7da+kjI
	 DizBS/LLc+COcc175JkT50Qega86hm7a/rUsoXq9Ce3VymWM5Od2+yy85X/vjFQ84Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F941606A32D
	for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F941606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso1520194a12.1
        for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:54:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548049; cv=none;
        d=google.com; s=arc-20260327;
        b=FmzU7ZFGuBZap1sJtxlVrxpZDx86IokbfgfG1f62Wi1CkGyXOYGortA2FJAmTt4Dlh
         ICCo+GJ1/2+FEfzIg+oye4qEqaMdMD6j3PKmFRxGbnzRdk78bitpTJhjPDP+BjofjXXP
         l8D+8aRKreVI9lXtiEwi2djCJRNWhdUEz+qyNmh26suU9EBLf/52v5cnXVPLjTCHss74
         C1zD6Xw5gLTbVysMxfWgDt3+9n6I0FVmWucSqu52+IG5cG0tgFpCNfhLq7quFqFnyYn1
         b/yI7KihTs1eJqfZKWJmNFtTg5IvB35RzdMiflbhLnFIwX+naxCOIHniceeSQGw3I2+H
         As1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        fh=wp6748+5w3AOC12bE+zPUK/g2Lfqua+yx4Copb0v2Ws=;
        b=eGrr2OdnoWRqn2bp7m6rfJq/Zy+oGcAOm6xYn4+KBkfiZEzY9yluXP6x3eEK+mlrjA
         3AffgdRfNt2u6oGD/brqyIv1zDu9aravhrD/o/QF9oMmCvwU+9Fioi2tDdMBIjMxiMbv
         SqMq3Rjz6paoWGylwuoi1lTPHDRCyCzTCxWO34PzU06o77fPxYnHmX0qMQ3E1I/wdJFE
         EMFB5IQKtxaQ4ApQBs6o/amS9+nGzY0tfZ4lBFqr2X5+1gIAmJMn2tcZj87mKv554jdr
         nfDaVo/KwVLWCsQInJ/VBxnmhHyzPzr5y7T99udQGLDv3Q43DCMcjb1jyZr9kolmUriC
         PzWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548049; x=1798152849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=i1SLX2IjoBecLAlVnbbodwFD/kaMdM899jXEDEuS9SVrT5as5SWo1MM4NUdVxpU6h+
         YLHvOKWx3b+ybDav7RNXS1TtGkSvuXcn29Jq5Own86srluiSeAUkc0dBhl6KBQtgqwE0
         iHUPEcPGsAxZtvtD5p8mcWcRZnHnTWz+pu6zY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548049; x=1798152849;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=M4IhgaKMjU418icgv1OdZF9ArjFx7EbCkbw2cDb5NnK+5+fhtQ5qeCO0kR8etsF1e/
         JBIZsAt9Tp3YzVBQWiSG4k4AFbXRQ0eQbMAZs3DMl5QZ+A8bMG5A7Jg1j9yTLw1geMUE
         liqiw+1Uz6IBpEdGZlSjc70dAJRRss2sAnsqQP3T1kA2rW5XE2fvdMU3F3myk0TxlF+e
         rDPFJ4XtIja19Y5vC/Nkk/tcudgbAUhiTRUKTZ/zSRBB6PL39GT9EF0O2AqAoktSDbGl
         ZWQzWuXLvuLPZNAxVOAqof0i/m03orp5TSyFbQ59fivyqN8ktfFtwE/EEp5t2vr+jkn6
         w84w==
X-Forwarded-Encrypted: i=1; AL+hErE7UH3gVfiT+JXimYlaCDzn2qFxHS79zNbhGSezmyy3J9yU5K3GIPIC+7HXZoaoyskOuGQn5dEFKwbu@vger.kernel.org
X-Gm-Message-State: AB4q+uFEyZm+f4SjDl26U9WWzXz4SvQstwHysoDU2VjOCX7xxBAmx27T
	AgXdIIG848mEdfZeUB+CRWxkUFv51bLWCs8vmM69IoPwpPYUqi/Q2it3CNneKdnR3fHRqscH+Q8
	Zm0eYBA3CbOBUvTF2atBt3H4rGPcJRPA1TT6SvOno
X-Gm-Gg: AZFdTZeb+V6ADT84ZPIDhzQaTdflTdEElA3X1Zox8VvkYgh7fzTgZuBnN/Y5r5shoIC
	OZerD0kbeMRSYx4Ut3VKtl/+7aTCTdxTYTo9ouF7gdoNKL1vvf+g4KMFJ1K6UYEACEXUoON195v
	9G1DUqrnjuDnLZv10dTCaIsGtHL1JEAZQIAuuDnicodz8ByE8Im7YZuZM9dMY54G7NI8cn1vbnC
	IjajtNpoAF/y5H7R4Z0zWtCOMde/nhYXu64mY7yTm90R8b2JXjtn6r3j0gZCG/1QO2uw+9/0/Tu
	hD1hjyE6q1oPwjWIdsyxiF8Nw3YCXKVFJ4N+yT1XqVOTT6SHWaNECJOs3wCKVX+LLF02XfrFBvu
	yTS+jaQ5h7C+lHIl90ZOYSj0ko7esC+l7bLbbXAG8MORaIdKIEsIrODmnU4WQy569p9FbfiHVxK
	+qTfK4Dyk1Q3ZqNsog
X-Received: by 2002:a05:6402:2115:b0:6ba:7bee:e0b0 with SMTP id
 4fb4d7f45d1cf-6cb340f682amr2141604a12.8.1797548048956; Thu, 17 Dec 2026
 14:54:08 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:07 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:27 -0600
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:07 -0500
X-Gm-Features: Aa3M54q4cYjPw8DIFRpDr4BrbB1-B4YIGRkMjWiN3CoEy_7cHDZQj_oNwlWqN1I
Message-ID: <CAFLszTgjKC1ef3Qbg5FRLgWHn78xe7+-7qg+boSgFo3_beoTZQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: qcom: sc7180: Add sc7180-trogdor.fitconfig FIT config file
>
> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> FIT image to be built with:
>
>   make \
>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>     FIT_COMPRESSION=lz4 \
>     FIT_FACTOR_DTBS=1 \
>     image.fit
>
> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
> FIT image matching what downstream ChromeOS build scripts
> programmatically generate, makes it easy to use `fdtfactor` on the
> Trogdor kernel image, serves as a template for future Chromebooks (which
> could encode board/SKU matching metadata in configuration match subnodes
> rather than combinatorial `compatible` strings), and helps community
> users building upstream kernels for `sc7180-trogdor` devices.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  arch/arm64/boot/dts/qcom/sc7180-trogdor.fitconfig | 49 +++++++++++++++++++++++
>  1 file changed, 49 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
