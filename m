Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935815;
	b=ZCPVeoo4f7uCfXZDwyRD2UsW3TQoqYUXwfIHlJKS7PNyq9QA0axm5yHqOi1r2L/IElDM
	 M+QFGVDqU/+NZkHg0cdYjRnnffbeHuO0J8rKsxjqVS4c9dxq5FwcE0o9o4Q4KIZJUoYlE
	 ++BjkPfro1NRUBfAjQaXRwRlHz9a29Hv5z4nUnyBM/+4A0AOsxkWLviMsZDge3RJbmGFS
	 Yz5EpWY2tI+WOvING6XiQGEhL2bwBEPDEhRJPmKW3L6BqXXG/eqmLOWYwiQ7V0wLGPdQh
	 OWcKMmffZhPX6SDqiHWayL6FPK9hpN6tsuD2SziuT/PBsk5N0wuht16JmqYlZu92VBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935815;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VgIpzMegeSZcTKLSh+NTWGDu4N/5oWIC0J+6EBq5lhY=;
	b=20gBe1d9ewx6dX95+fhecAoQa+57CjWW+NA3Pmg2pjdPPasbYtPpZorEwdssgoBfTaLe
	 bRm9U8JjK6SdA1vEJSruUH/DILle4ie0VTbF2CfFG918Om1t5725L3jCWOxuUyCchVZuA
	 kjg3Wh6dzgcNwl9kwjrIJ40sV5ThYNOiR8LWV1DRs3t7DJJr5MgXQhrZPT3fWd/bla7Gk
	 FUSXuIqIjbIPJmcJY8m474CwxOLnl7mxpMReyvVnom1eMP4hlOpXo2cTIWqrroYff1/HX
	 3cPvKrMEgQsjWgv35jC5uht6uUKCOh6YsD6vOSIS0t7U2xGPUO76NGIErj3gt497DkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhEezv+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC228606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhEezv+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1621F00A18
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935815;
	bh=VgIpzMegeSZcTKLSh+NTWGDu4N/5oWIC0J+6EBq5lhY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZhEezv+vZTr8n20rQZOSIPAObZ/lhqsWYO2s+Eo9BbJRtdz12gyHlIfRqGxmq1ovL
	 kzoz340RZhenHgUcA5g7OWq2LQbJno8tChkcTVDlsR+DK3jIq2BAcZCUtplhMTq9xH
	 +dgd0W+GUgnaEjhY0a5BzsjUNUCpHu/8iCQAmYhy16FHFkzelk5veLh4LE/Vv9jcRj
	 BW0IBgm8+lw06BxIrsawYmpIE44dBEZOuEVRhmbXyxndzPyCv3kKHFG7Lg7RzrBr7Z
	 BRYdbRo/PYbfpZNOLzcuFLxtt/zjvwGI3PzY34vBj7fCaLrPFaz1Kk5m/GmqmJx+fy
	 Q6Ml2j1o7e9gQ==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b2069b8551so261861fa.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:50:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEWO4CA3iGHnmiuJt4xdatSiBnP/xkhiEkk53neEE0fknejFUCZw4zxu2B5k9f3UvQBhAq6APepsRHO@vger.kernel.org
X-Gm-Message-State: AB4q+uHtO/VY8WxV2VBpVQW8YvO2nbnDWHrs93shny3FyP6cXKxKn6io
	c9xvecljkSEnlXnEiHvHaEKz3pthwigKyIZxvo6qv2sfvi831pWWKqmNl6zszqFpq5ovsiKw0K/
	CX9qFAe9qSDhO4OfrbkRnse2yw1pdDAk=
X-Received: by 2002:a05:6512:31c3:b0:5c3:a1b3:ccb with SMTP id
 2adb3069b0e04-5c5055042demr109985e87.15.1796935814164; Thu, 10 Dec 2026
 12:50:14 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-1-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-1-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 21:50:00 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+U18Sh245HgN_rWRjvkLzb1CB14ySBqgV2XCM3wksFQ@mail.gmail.com>
X-Gm-Features: Aa3M54prYZ6EC3FXrEHuvG7ydlWxf4LQELFaeKMwR8F8R2Jz5MHuJBtnVDIyMuY
Message-ID: <CAD++jLn+U18Sh245HgN_rWRjvkLzb1CB14ySBqgV2XCM3wksFQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/7] dt-bindings: mmc: arm,pl18x: Drop the PrimeCell
 reg size requirement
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

On Thu, Dec 10, 2026 at 5:42=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The SDMMC register window on STM32MP2 SoCs is 0x400 bytes long. These
> devices supply arm,primecell-periphid, so the AMBA bus does not need to
> read the PrimeCell ID registers.
>
> Remove the fixed 4 KiB size requirement from the PL18x reg description.
> The ID-register discovery behavior is common to PrimeCell peripherals
> and does not need to be described in this peripheral-specific binding.
> Keep only the MMCI-specific register-window information.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
