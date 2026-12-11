Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998516;
	b=u1q4nlh17jew9Bah1DubdGX3MANEd+xJ7EGdlwwy2eQRIMGBqO+HdteNczhaGrL6jqNK
	 eBvG0FmIZgcrIUhAlaukwnzLbJoao2ikeMBQkAMJ+3KIvqxDUjEB7ultRkH5fUjklpFN7
	 Yb25zivNjPtblpQ4/GkmxA6zzhUp2cRd0sPmsEqkAiawAky+mphryywvyn6wraHIO+NMb
	 fbZ8VlH+bZmqyfrzlHGlNtOb9L8Fr3sOvzkLWLppwmPgZkgjJeLuYQa7jhawghHpRSrk0
	 Dpc+R9xtBpJHDgBmXMSmZz2iFxn7ffBCqHOz7l7zo+JT1y/v6HkThXDh2pl1ZT+Jm2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998516;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=;
	b=mDsJ8ncPUyJGBwgQx3a7pp0KYmcESGsfOXLIfaELrMP41I9WfUchAhoFh4tbn7FwaAF3
	 NHX1RW2/Xjhdmd/2NUTXFBHbrCHqc8EpOGm5hoTLe+BbvDgDonrnIN5jNH5ghghVG/0NI
	 tXwYvSRj8WeBa0r/fpTcJXcyExDJbYuY84MSmhEH1wE00LRiLxY54ENMAB74SYHRVLoXT
	 ucVtFYSk766pOzWjFGNyRInsKmXMvMCY8x7n8PePxJQ8CNOaNJzgV+VUdakX9txO2N+9Z
	 6IfnE0pK7PtAhhAuTQzLE3kMSF2V5Y1BuzTohM8DqSpFkU24MesQ/iF7rNzm1Drx3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJrdm7xD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D43B606A681
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJrdm7xD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F801F00A1A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998515;
	bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oJrdm7xDo0GCOrW7zLHyXWfaV8pXbRdhiNhOSMvEbSH9JtZZy700nNeepnMiZmKfr
	 nN/tG29IFQle5xq+rZTj4Q7LMpZj2WS6b6Z9HbEPWzwqnaz08E9TyzzaxOMUD/D8bG
	 0Mx8K9yrfEO5t5vbum0JXEYHSLiCloxFv6Z+kD4oHeBUWnxdxUqC9iPGbkKcKRXNKm
	 HCAzUeywhFwPvW78hcpmbEvUIkRbFRQ4MiR3/AtAI3OqeUQQDC2l9++EkJSEluNsMI
	 0pg0u9Rzwonytt7GLljjtF/8c0+VoKYUWkzz25jbfraGfnzJw+zWVvdcnaoKhFzsk/
	 JgdpilAoZz89w==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso668227e87.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:15:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH1PlqLL+krJLGEpJPAtdX+mbm+QClS9AzY+5cGX/MZEuYCUTIFZ6uVRwcbFxgQZxV9I/yn22tSgNPP@vger.kernel.org
X-Gm-Message-State: AB4q+uGMUDRa21N5AXw4fmJhxIBIZjVu3gZyHUZUp4yXuTOUX9kaUY/v
	PZiBhnr6jQE6yxUFQr4Vmom/ryUIcmOdX68kjsZPZhmqgRk2sEDLV6buwojxC/IQdFow+0iy1H6
	0w+f7alXBa35AW+9FkIV/ZtY5B/W5B8I=
X-Received: by 2002:a05:6512:6ca:b0:5bf:c239:71ad with SMTP id
 2adb3069b0e04-5c50552aecfmr682880e87.38.1796998514453; Fri, 11 Dec 2026
 06:15:14 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:15:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
X-Gm-Features: Aa3M54oNBgXLAe1nWBeR_fRAlwtdsorpZCv1N5PY8YcK_U3tS_UsMSi008Vao_M
Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/7] dt-bindings: mmc: arm,pl18x: Require the
 peripheral ID on STM32MP
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:43=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> Without arm,primecell-periphid, AMBA tries to read the peripheral ID
> from the controller register window. STM32MP1 and STM32MP2 need the ID
> to be supplied explicitly. Require it for their SDMMC compatibles.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

DEJA VU!

I feel I have added my review tag on this patch two times already!
Are you missing my mails?

Pick up review/ACK tags in new iterations please.

Yours,
Linus Walleij
