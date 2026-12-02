Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196410;
	b=JBfCT8oSVSJASwr3Ar1ehtr+c0wIlWAUaE6dDoEoKZ3V//h9qxEQOsxEtqdLP93F3E9o
	 z3uI8ke5QWbOiU85r0gV1ltjySFm03o2+WUgdpF/VPsIA00KZjQJJejyO/CObS8gVhgV4
	 jD+BmMhHUQsF3/n+pvncaApkLSq9p6uZ0ROvQEWCHSn1tSUF2MBIYI5bI352obkUTFqTh
	 JlVZMvNbIg60CEB1MkSOi4mvt92b8jCXolCAjifUqKy45HAdrZHizDWNNbAav6FRNfFze
	 +YrQGfvCCcpdj7jq6Q+Pb3+XtbiBCMh+lF6TH0shp0y51dSs07lbeINC7PYgiDkq1uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196410;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nKnB7fJvjep0KZ8/vETw3Z4BKI7BN/J9Fixt/0WNCTE=;
	b=1Wg2Qh+oNCHCxY53ybQ4i+aQJUcZJ0+WCwimub8VY9EyqyHE/yO1JG+scXzCDCciUw6C
	 pYIzSQ9EevDvU/j/2W+Api6CyFQUHJGiXy1e56S/uk72bu+OMWUm8Dex56M2dUnRaCQr/
	 YpUIF9od2zhaZsuorifbqu6dfCRKFKkOX0E5nnxckD8SrvbRfioSVu8JNW79WtBfbtso3
	 ycz0VrBRwKoriqZc7blxBuCYWeRhoMinODsAtRyxwGT6AILEX5VVFFZwZVHkiNKglCImd
	 8pgKcznVR0SJ52YNN7zJyEjFG7IBoyzVm5DcZgMkSC2wULbec30sUkcX5M/XyOSYQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcJPLARo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1E9606A330
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcJPLARo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2422F1F00925
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196410;
	bh=nKnB7fJvjep0KZ8/vETw3Z4BKI7BN/J9Fixt/0WNCTE=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=NcJPLARoJPyUiKysf6mtO9hUfB+x8pqf2OJyHf0xF2PNbVoiaVDS1lASmeNMVa98u
	 +UgtexHL1lMidpXGyTXGxnFYPcHyXM8GfuC52kLHNTTJwLkjWSFNIzH+ymTxEUGt78
	 NM9Hp21pUTUdzkE4tAUPBGsnvAN5C9B2JhQfQkxDPs1oZgvZl4MyFvwixktDk1WKMG
	 /imJ7baJIvJGe03etM6jmS8zfpYCb0xk7o1GWyl1ZxS0H5vpsf8likuUxaPwTrWceT
	 H7unz4omF1yBN6/y1ErsfPGPkTGBW6eaNEg4Y+PMzGhTGTF87CHhtVX5r1mKEZmKzP
	 /jMJZA2O/nEjQ==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso95990801fa.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 23:26:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGYT2KVkXt7CeIV8ZUCQ+RBrTrF87uQIyGanr+UyuAHGl3zxwhezTnUEj9FEHa9XcNvXX5Ui7rxHUkG@vger.kernel.org
X-Gm-Message-State: APuU4Z9LZtVPWr57KS2fyg4c3b0z+kkwpsfS3y+FpSbrgc+ocEka8xtj
	vl4uO+mf49bOsse3xMej4ErbP/5vwH9KEPhbbl+NOsuaW9DMlTh5HtS0dxnXhHP9RS75Bv+1HFK
	n7UH28RFG+4MYyDSNn4pNDfrYsH48pnU=
X-Received: by 2002:a05:651c:421c:b0:3ad:f19b:f8e5 with SMTP id
 38308e7fff4ca-3ae7f9f45cdmr91887421fa.17.1796196408598; Tue, 01 Dec 2026
 23:26:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260913145527.18148-1-iuncuim@gmail.com> <20260913145527.18148-2-iuncuim@gmail.com>
 <20260924151758.GA75925-robh@kernel.org> <36bac55b-c7e9-40e3-b376-fb8d163fcd40@gmail.com>
In-Reply-To: <36bac55b-c7e9-40e3-b376-fb8d163fcd40@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 2 Dec 2026 16:26:36 +0900
X-Gmail-Original-Message-ID: <CAGb2v658Yd0pyUV1+=yaY25i30mVVs2kPF32TCRN6Djs-H0wxA@mail.gmail.com>
X-Gm-Features: Aa3M54pwdELyFhgavk2bxvspHbOKEDMkVA9Lkm4BW2BMcAkvn80X5_MaPGh2CEg
Message-ID: <CAGb2v658Yd0pyUV1+=yaY25i30mVVs2kPF32TCRN6Djs-H0wxA@mail.gmail.com>
Subject: Re: [PATCH v6 1/5] dt-bindings: thermal: sun8i: Add A523 THS0/1 controllers
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Vasily Khoruzhick <anarsoul@gmail.com>, 
	Yangtao Li <tiny.windzz@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Philipp Zabel <p.zabel@pengutronix.de>, 
	=?UTF-8?Q?Juan_Manuel_L=C3=B3pez_Carrillo?= <juanmanuellopezcarrillo@gmail.com>, 
	Andre Przywara <andre.przywara@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 1, 2026 at 11:30=E2=80=AFAM Mikhail Kalashnikov <iuncuim@gmail.=
com> wrote:
>
> On 9/24/26 23:17, Rob Herring wrote:
> > On Sun, Sep 13, 2026 at 10:55:23PM +0800, Mikhail Kalashnikov wrote:
> >> From: Mikhail Kalashnikov <iuncuim@gmail.com>
> >>
> >> Add dt-bindings description of the thermal sensors in the A523 process=
or.
> >>
> >> The calibration data for both thermal controllers (THS0, THS1) is spli=
t
> >> across two nvmem cells at different offsets, requiring the two cells
> >> to be read and merged. To maintain backward compatibility, the name of
> >> the old cell remains "calibration" and the new cell is named
> >> "calibration-second-part".
> >>
> >> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> >> ---
> >>   .../thermal/allwinner,sun8i-a83t-ths.yaml     | 34 +++++++++++++++++=
--
> >>   1 file changed, 31 insertions(+), 3 deletions(-)
> >>
> >> diff --git a/Documentation/devicetree/bindings/thermal/allwinner,sun8i=
-a83t-ths.yaml b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-=
a83t-ths.yaml
> >> index 3e61689f6..792081af5 100644
> >> --- a/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-t=
hs.yaml
> >> +++ b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-t=
hs.yaml
> >> @@ -24,6 +24,8 @@ properties:
> >>         - allwinner,sun50i-h5-ths
> >>         - allwinner,sun50i-h6-ths
> >>         - allwinner,sun50i-h616-ths
> >> +      - allwinner,sun55i-a523-ths0
> >> +      - allwinner,sun55i-a523-ths1
> >
> > Why the 2 compatibles? What's the difference between them?
> >
> > Surely this has been asked already, but nothing *in this patch* answers
> > it.
> English isn't my native language, and I don't quite understand what
> you're asking. It would be better if you just said, =E2=80=9CI'd like the=
 commit
> message (or somewhere else) explaining why two compatible string are
> required.=E2=80=9D
> Thank you.>

Any chance you can send a v7 with a revised commit message?

> > Rob
>
