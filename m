Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079321;
	b=ULt6w+xeUJTPK49E+8DcBuD5CLosr69a9MtrbvidJqr6U4OW4Jyw4Zz8Do0ujZS4634G
	 UgaZ0803MVEpo8FV+bcpHMOBZ3Lm1mVtLPrr1wS4RLpEwB8cLuCioRCIDXQwXb2OXo7eB
	 TbZknR65O1HJvVE9G8uAET+VJCDnOnnNDcAedZjfg6+8cJ0xt0oMP5PFaYNcotETtpjvN
	 og9pAgRHFsC1hv6yFOryVJ0ZYCAfvUDee5PEKZQSWz+l/spIR42lcf8wjRy8+H1eQMHtI
	 ++7lbT+YZp5XrIsFHkBoexfBZZEHM3TWzxCSlxlA4YC+10Yt8Mbh8ifJVehYNLlp7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
	b=wR5IjEtxVkJC6xMraL0+RsNdboNvXnHUDJxC0mNnILr4BpW2W279s12cVOu3ycigeV4/
	 dgtdygwb75/gsccrRpO8S8u68yQouu6SGDAqkstvZZTih4WFmCwtzIMH5qP6hYDXcIvB0
	 oRKuf29bkESR2NtI4fRRgWIXnuyZ8y9FYgtZ9YWyLkAIASOYhiNXgkfhVHxSFuDf8FoX2
	 YSBW/yA6raKr691GZs3dZmjs9OXEngS+rsNW9h4Dd/0FzaBqUyhb9pKHPLwHmlfBzt8lv
	 P82DtEiBK40WgiuLWv2IB+sSFDpDBf3FjbeI/LE0fSo61r/LTcPqFjpPJ7jYvzUHtVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Sy3/0a6r";
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4329606A329
	for <Devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4329606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Sy3/0a6r
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so106151431fa.1
        for <Devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796079319; x=1796684119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=Sy3/0a6rfIxBWkQ7IYbW4v+JsS9/9aykrSwSiQ9BtIuG6NkSsFDYTfwKCuzw37GaG0
         VLZt2QW2KX4ftDJQlm2wJVJ2vez0gEVdeCkr+MM5EmDr/Yuq1AT//wIxExoVgbvkKwD0
         RbENgGw7eH3+pLC4Zt+rNuOaSD1DEWKg7bgXE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079319; x=1796684119;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=SwrN1eHt5NoeCYn7U3MusO2LhhGLHMA4Kb10eSV1dqcXkuaBVZRc4WHWtDsessjhjf
         aMjq1YgjKwW7lJUHRrFTbQrvl2SRNDumc9ORdH3lTMCzC/BEOA5nSxhC9075R+rqpTQC
         8VXiH5TXn0rml9mOi+vaEL7Ep7LV8TYjJH1O7qJAbbqAcpEzBFNRZb6EAYY9J+5f93DE
         JzpjWBByglqCzQq6z2BkDro0ZcTxd4Sdn9SwhQbuYpxlcE8Cr0yYuQkNMKhyiuwu0HRu
         jHasITxckWQB2/IJ7uW/JP3lPNbS1bRfxJ2WiQBnePhNYbjOh8Vlr5Ib2Th7BfJWsaMY
         bJHw==
X-Forwarded-Encrypted: i=1; AL+hErHtJpFwSYP6rSjYiN9ODyB5xGyFIqaLxX/FP6f0Yo3eH9bkfdhAWsrvnXatgufAqwZL100Vw1QvqQJ8@vger.kernel.org
X-Gm-Message-State: APuU4Z+lqKi/LAtWhi+nmIL4YlVqHm9wyazN73bx4oarhGyq+Vh8qCUo
	yF1ZCzOgDdRHV2zktFY5EhvGPPkRJrOG0kIkYVTDCBQObNKi67j2U6UI/kXvoOqUUcUjfov3PZG
	35Ksusvgy
X-Gm-Gg: AZFdTZf3zkj6AljrwlU14o4a7E2BFPKOjRlA96I/q3gJBfJ6C0iQyvHadUMtBdEXby5
	zgrUIJ71oul4Uwajzn2fIut+mmfSvN1WfDaor/9an48R3rUKMXEmYrffnIFrJGVJ6H4I20vbXm1
	+D4HYoMfw7g6sR6iXcJ4hmPYTJYRF27DSeOJDfSBy+x5qImfDD+uK3hfUNHEH4iB0nXsrq8mjHv
	rFmGDiV48yvRzxE6H2QLs9ivaFK0cRAYBmzxr3oXwClRRgkgZ8rvSysoCcSELq5urRILE8fXNEO
	VLqRrlHm0diDNGafB38sNzwVUaxhPsDFZwSay5BuHCxDnTxPGj4fqjQ2/P7zUrC7J5J8ncWQDeE
	I+cUJ1l9cgFb/vfUh2EtkVZbsLoD5VfdcPrQMNI0wRyUcQgyjiDyd1sA0faKhhtjfaWh1jrzU66
	1CV8qSGrpdfxLquE7T8y4oRZig4qEYslqRfN6KFmfAd2N381so8xqmieUmgekOn2icKOmru4E2c
	Io+WtU1CIh16sY3JW6yn3ZdWazXkvzUJoy2SbRTfQuQXYc1LcEk7LxQZ89vBe2GNyKxDZXiCyRk
	v+Ue+3p8BAYRqzRKUROI2tvkmvOiH3UROV395jpCfpV4vL0Fo7Ld3VWtWfMkoB5avXUo
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937e with SMTP id 2adb3069b0e04-5c338ba9530mr4053964e87.13.1796079318945;
        Mon, 30 Nov 2026 14:55:18 -0800 (PST)
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com. [209.85.167.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff87b0sm8921374e87.26.2026.11.30.14.55.18
        for <Devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:55:18 -0800 (PST)
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so10571968e87.0
        for <Devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:55:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErENE8VphahYX0/aec14QJxjXWQ2HnIU+BiU7952g+l1eDX84iPje3ebirDXfLtQDrb+Uvl/iy8kzv11@vger.kernel.org
X-Received: by 2002:a05:6000:3113:b0:499:527f:ce55 with SMTP id
 ffacd0b85a97d-4aa5ab78750mr87878471f8f.27.1796078911753; Mon, 30 Nov 2026
 14:48:31 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid> <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
In-Reply-To: <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:48:20 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
X-Gm-Features: Aa3M54oVtwFpV1BjmhnosWdZKgkOLNAKOr7D5qThX-H3WY7nrZl05pl_ud2TjQU
Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Michal Simek <michal.simek@amd.com>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Konrad,

On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> > Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> > SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> > FIT image to be built with:
> >
> >   make \
> >     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >     FIT_COMPRESSION=3Dlz4 \
> >     FIT_FACTOR_DTBS=3D1 \
> >     image.fit
> >
> > Having an in-tree `.fitconfig` configuration file for Trogdor produces =
a
> > FIT image matching what downstream ChromeOS build scripts
> > programmatically generate, makes it easy to use `fdtfactor` on the
> > Trogdor kernel image, serves as a template for future Chromebooks (whic=
h
> > could encode board/SKU matching metadata in configuration match subnode=
s
> > rather than combinatorial `compatible` strings), and helps community
> > users building upstream kernels for `sc7180-trogdor` devices.
> >
> > Signed-off-by: Douglas Anderson <dianders@chromium.org>
> > ---
>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for the Ack! One thing I just realized is that I messed up and
totally disregarded Michal's feedback from v1 [1], where he said:

> I would consider in this case to put it to any folder. There are a lot of
> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO b=
etter
> structure.

I don't have a strong opinion either way. Do you? If I put it in a
sub-folder, do you have an opinion of what you'd like it called?

Thanks!


[1] https://lore.kernel.org/r/fed9a5f3-8da5-4755-b75f-5f9ef22b4388@amd.com/
