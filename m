Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276860;
	b=4s0xJVy1j5OG9QQaiKdebXHkxEMjwtZJ30+Lt+xBEhR1BZpNlluzgknPkxPSR3wJuVlh
	 /+TvzH9gyI+wNDefs9z87B1VsOp57rh6iVIX8bumYoDaX6ELnTewS2Y5LHTTvfq9sXXXy
	 Dme7dlavKywYe2m4QKs+6cf2i7LPibquIL9Fydxjyw392x4oP3tFz56xP4HGRyv2xMoHf
	 spc1V4kB+4QbIjImUPOp2MxK974Ter+tMgaWMWbfybygIHXsSM+FeUahZIcLmUoA1urLQ
	 S5cS7226l+Wx3zeDTdGWMceq5FlGLhEmjMX6nxMTLglbS7q3TO420DrYIoDnIXqMYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
	b=Sbq8WnwQqJmkAMjFtsmskhCeRepyy6rvirVA6prtp2V11q4DB2+LWrhnVu9xexH/CAMN
	 qT1yjBKPbuvXicjq6ZsLr0/YEM3clVHNrQ4lLVDKGkTAViYv2sVIYmcF98XT7U2BLgWvk
	 Bd6y+Y3vYVkQ5DlcUI0vK1XuTriEIyZcR5UVdQQ1QcJUSUJVBM6t15tBhf7Yb8/qGio4V
	 tx+4LImJaGPOzFQlUFHBfayGRiSORFPwZTNlUDEd2ZWzaue91OD5gdTG70a66a0e7BK9S
	 dspTUCt4zMXlzI8WcDmOPNS7OwF7DB2zY5/a0ag8UsTolVPQo1CTHBtTU4OquO6OW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="TD/bdBMG";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E73606A324
	for <Devicetree@vger.kernel.org>; Mon, 14 Dec 2026 19:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E73606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TD/bdBMG
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a574bffso629145766b.3
        for <Devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276858; x=1797881658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
        b=TD/bdBMG4rPH2JdksLJy03LnQJd95Erwrw1apLKux9mWge/ScSEu76Vfn2dIEYrdH5
         3einPCDT/1IkovDqn56bcXWTf0dbFFU33afznR3d2Ta6/7+btFN9UUqtpCJ2/S5SQGfR
         RAXPxSr67gl4yutFdvLSQubczOUgymqari0Kg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276858; x=1797881658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
        b=eAxoUjiEo1b2TVDZ3yL82ZTevkcLILaDoi6b/AtDA/qVObEtW01q9Ep7FSzEW5a47L
         nFurU9ipmtB0+92M99GUQcBOtemC9sCMaVv7uU9x6A++Q0/bbyHgx7g9CI+caMZsPX7D
         3V41yCTC0cBu5NR4txv2bceg0BPg8msyMK36L9gZss8y6P2YkRDLMVdT6xNLSglYT3lz
         NuC90J9eYgfoyBIQDI1aPZL0pvdmUeOqEucax3stjBJv7mb7OYpmcPoCAE4cM+msXwme
         /Xr+nLQbs2AWOfMu52ALqj75gEUH231ci7atwynCY/k+NPms86rjCtAp0hifrHDvGgc+
         Ap4A==
X-Forwarded-Encrypted: i=1; AL+hErG6QN8R3vM1v/XOLoBgV8gKdSftuvKF4yUGE8zf5vBdIJlL4NV9r+rf8lztOSgxEemYVzv+B50tiFbg@vger.kernel.org
X-Gm-Message-State: AB4q+uHYi5UgxBCjLGhDOrUdZldTRcsfiSNqx9nZCx8rXltonqQQaQH3
	b8/aN58uZe3MU4bYStLplsdmswY879v5/BJ5VHQg90ZAqkmpB97hlf2sAU88CC8wpOb6OwHj6g2
	xB9xj73qC
X-Gm-Gg: AZFdTZdIG0YSzRcg/xhIl1CPr984xWx4XNOxXGfybCKha+vCO0rkKurYc1uYt+EPkZJ
	EOGL/Xy9Nu4t/1Aq7re31rT1RoMuEc5nXHDhJihthWWzwzlY1SeaPxA0PfkGhSMfsUrF/rWbLZ4
	Naf6Fxb5a5lSOmg8sQOcTWDA4H/JKIWiASJDoFoD6oGbZMKR0sgdmn5T/I58PPrX/NFuwUmS7ZF
	8DzZKFAhEl52wjJ8S0LESgEO5vmG7fMCbn4T0pD9XQQR5+oixUvpRlakYIKwtYZ9VizgHHm2XqA
	M157Io0skMixKNxFgi6VsP3uZEL/NVj/PvbI7vf55R1OQ3ucWJpoNZj9Bp8Ioz7nPVzAjhHn/2v
	/v1bxg/Ipx8sz/obCpK77UP9+hudoOLg+XzyUUyfLDVT9hI4vuYOX4KrDBVuWXkvAZ1ixUyS4iE
	CqG6pUjl1FoDtaCfJVWkTwdS0QXmjKpzZABdY/8wgmvaKGvRylPVYVz4jJ2lcyUwmvIn1xxfGK5
	/Dxw3GPSTfAiLa2Bx4RqeRM8M3K8Txzby9t3aMh8SSte4YpiFf6zhBFYEQ08SAijVUUCWeGCfEQ
	0oOUytiqWa/OyJ4hbMz+xx/bfdsHr6wWIQRa7lbGZ9rrSnfS9v2pby3P744D03Qgt1GVV0epIca
	HmPCV33TtG5uvBg==
X-Received: by 2002:a17:907:86a6:b0:c55:90dd:4ab9 with SMTP id a640c23a62f3a-c55f37b609bmr431985766b.5.1797276858467;
        Mon, 14 Dec 2026 11:34:18 -0800 (PST)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com. [209.85.128.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017be6cdsm213819466b.62.2026.12.14.11.34.16
        for <Devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:34:17 -0800 (PST)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so24701405e9.2
        for <Devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:34:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHruCNnTNZ6fYlXfhnHFPXyS9kTS9xp/CWQkuXJE9O4AHh/11G+9JJ8SLjjRWitmeXIoAv1N4c1oYgW@vger.kernel.org
X-Received: by 2002:a05:600c:3555:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bc368d7d8cmr133315315e9.33.1797276855513; Mon, 14 Dec 2026
 11:34:15 -0800 (PST)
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
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com> <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
In-Reply-To: <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:34:04 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
X-Gm-Features: Aa3M54qLFlXygDDfycul28r4LuP86Th__IWaoE5lGRQZ9LD0MItJYWt3pne2V-M
Message-ID: <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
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

Hi,

On Mon, Dec 14, 2026 at 3:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 11:48 PM, Doug Anderson wrote:
> > Konrad,
> >
> > On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> >>
> >> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> >>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> >>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> >>> FIT image to be built with:
> >>>
> >>>   make \
> >>>     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >>>     FIT_COMPRESSION=3Dlz4 \
> >>>     FIT_FACTOR_DTBS=3D1 \
> >>>     image.fit
> >>>
> >>> Having an in-tree `.fitconfig` configuration file for Trogdor produce=
s a
> >>> FIT image matching what downstream ChromeOS build scripts
> >>> programmatically generate, makes it easy to use `fdtfactor` on the
> >>> Trogdor kernel image, serves as a template for future Chromebooks (wh=
ich
> >>> could encode board/SKU matching metadata in configuration match subno=
des
> >>> rather than combinatorial `compatible` strings), and helps community
> >>> users building upstream kernels for `sc7180-trogdor` devices.
> >>>
> >>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
> >>> ---
> >>
> >> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >
> > Thanks for the Ack! One thing I just realized is that I messed up and
> > totally disregarded Michal's feedback from v1 [1], where he said:
> >
> >> I would consider in this case to put it to any folder. There are a lot=
 of
> >> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMH=
O better
> >> structure.
> >
> > I don't have a strong opinion either way. Do you? If I put it in a
> > sub-folder, do you have an opinion of what you'd like it called?
>
> I'm not quite sure what's the subfolder supposed to do here - just
> hold the ITS file?

I think so? Maybe Michal would want to clarify?

-Doug
