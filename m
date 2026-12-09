Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834489;
	b=3QTNTf3P3HfcXsTmpqCqFDC//XDTYaANhDrxEky/OOpFFdVfd0bvILXzJdh5ErHRa/ea
	 uANjx6UUqM43/OYB/2wS888Lga+yn/e/nld2Z0K82cd1iNxNP/Q+wvbP7qOz31V7VD6Kj
	 kKevj+we720HEr/MxlUuj0aHjxeAwRpFslNgG12dogX3tmdh6Wk/A7GrQWJpZVM3x0+CX
	 +ln+axvsLRVYY2STEYCpTg4/FP1/JdjbmbjdSzX4lHSMqfPkPXaltG/D5hZdfI0RmWk+0
	 AGprtJLHCrtx9MxKsJ57MZWFb+D6Qf88J6jys8w62ao80J6l1YcnXPcsDE+hwIvMAZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834489;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qXWixBRXbDaFujgjf0szSWjaJXicb+PmlhI0J/z0Cpw=;
	b=Ae1YKuHtc2EmbRQSmOujw7kr6U0SfMGwPKPRztMLjYROkEVP+OVvyIEK+hjims0AFXYt
	 IfeboK6mmZMoag2hv1KEvvOr5jPVNvGHwUzZIaPAEQgjiSObT0jbxc1aE1Tbl3fsXvOKj
	 +2iuAd/RS9W4QYLMb4Tb6gvGB+EEYrCl/Owcv0TKIjukpydsH3KiAtlPaeMdQOZsvEHny
	 +73bb42GuEf6fV1QeOhrm+AA7OJ3P4rOi4AnO/wD235CuTY+q1kUDA48GennxVOkvqiZT
	 /5GNEwojPlwNei4zuOzfHT0URw8wtDnTJgOJHw3gM08Iu/M7nPSS9vGZOKIilYao9Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9xpWsSn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942C660A3834
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9xpWsSn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370681F00AD7
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834489;
	bh=qXWixBRXbDaFujgjf0szSWjaJXicb+PmlhI0J/z0Cpw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c9xpWsSnp9acF98Wr1QvSmo6RoGYZZfQr9exYQK6/B5SsB+fJH7HIwhkZz0UQLGdd
	 OSswjcSOHmumqa9HRPbTk9CmUakeQ6g+e1Jv9RrLJWOSwFAiP8Wh2rzoxmma46Wzya
	 SY5E6BbQhk2Sq1YQpdbTVcQWfCSNzVk/0xojRJVQiRQkYfk1ZGEySpPX2Tdqxe+EdH
	 hMi02fn+2Pg8pe82DLJwzm9wO1hbzYUyxDoi0M13zWhF+1TdhEbeEt/ZS/TH4JVKH6
	 Nh8aUopqgCG9dF5LKbQlDrTCudZLrqnyFe45sPh34OPYtzHnPK1Z3YVS1zLWgx1IRT
	 YQ//7UY4jvlXQ==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1500843a12.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:41:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG03XcqJT0F2HH93UVFLyPa7tUIUwYekRyMvhQ92MTsYgMDh8BGcm8Ydlu76Vwl1C5ASCINelcZF9zf@vger.kernel.org
X-Gm-Message-State: AB4q+uFXftNo2X1cN4UHmdIJqLNj64j2dG3Ikbp9v0hHOFHmbLzmeVAb
	+Lo0DswQv/jBaj3H3P81tcIq7hfY0C6yiNOmKbUlcRCwqzCXFK/bsQKi5WQNxIDX5+nI1m9m0qb
	i1gr6A4xUyhpB7lghpZVhyosfLgRIyA==
X-Received: by 2002:a05:6402:c4c6:20b0:6bc:9242:fa69 with SMTP id
 4fb4d7f45d1cf-6be65f95e74mr1490904a12.31.1796834487838; Wed, 09 Dec 2026
 08:41:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com> <20261209163901.GA3115511-robh@kernel.org>
In-Reply-To: <20261209163901.GA3115511-robh@kernel.org>
From: Rob Herring <robh@kernel.org>
Date: Wed, 9 Dec 2026 10:41:15 -0600
X-Gmail-Original-Message-ID: <CAL_JsqJOWY2WtVDu6G9QAfKHcMj=KzFfp9jwOdS3LbABzhp3pA@mail.gmail.com>
X-Gm-Features: Aa3M54qD95medveaPUjGFwO6PFiVB8iUvZzV_xQk8PQSuxMX7ObfhBMtjs6nr4Q
Message-ID: <CAL_JsqJOWY2WtVDu6G9QAfKHcMj=KzFfp9jwOdS3LbABzhp3pA@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add
 vdda-refgen and refgen supply properties
To: Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
	Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:39=E2=80=AFAM Rob Herring <robh@kernel.org> wrote=
:
>
> On Wed, Dec 09, 2026 at 03:28:34AM -0800, Qiang Yu wrote:
> > From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> >
> > QCS8300 and SA8775p PCIe PHYs require dedicated vdda-refgen0p9,
> > vdda-refgen1p2 supplies for PHY and refgen supplies for QREF to provide=
 a
> > stable reference clock. Without these supplies, the PCIe PHYs cannot wo=
rk
> > properly. Mark them as required for the affected compatibles even thoug=
h
> > it breaks ABI.
> >
> > vdda-refgen*-supply is required for all three QCS8300 and SA8775p PHY
> > compatibles. refgen-supply is required for QCS8300 only, as a workaroun=
d
> > for a hardware issue where QREF actually depends on refgen3 rather than
> > refgen2 as documented, so the PHY driver votes for refgen3 directly via
> > this supply.
> >
> > Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
> > ---
> > This patch depends on
> > [PATCH v3 1/6] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add qcs830=
0 16 GT/s PHY
> > https://lore.kernel.org/all/20261114-monaco_ep-v3-1-7fe227cdfac0@oss.qu=
alcomm.com/
>
> Also, please ensure this patch is either merged with the .dts changes or
> after the .dts changes are in next. Otherwise, transcient warnings.

Actually, merging together is the only thing that works because it's
new properties added too.

Rob
