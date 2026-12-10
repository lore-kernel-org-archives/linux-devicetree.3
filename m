Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935862;
	b=DJfdFv7e/V9c/aZdXS6eTBgaxN8QP9c7zl4acU85AB9CHwp3axW024Zxkr+gJMmaGcWE
	 5//2C6blvSJqzBruRimzy+aP2NM5pXh9qB6JdEzOlRhiM1a68LENMMjVXKW2fQ8HiK7Lz
	 K8TrXyQCRaeJOWP6XySwUcUeG2ju+5m+YZuJ/giY10CY7qWM/eCNdlJ3KoNmDZ/Yrmato
	 NMh92FoFeQ++WZqqY9FB2L8LcWvQcxrhoMn9t64weAsmX0vVKdFBHhkTnu2YMyq9ih/eA
	 DOONasULjOO24beY5zTp/yt25BaSsnstGX6j3g3cdU/R5f3+LtILK9M5NXZ4ZBjiNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935862;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z8y40MwRr2dTNFBDcUcwrkGfjrnz0TmbEcxUGlW3AY8=;
	b=MMTODxXMlOUKMlbt9Z3hm7xRs4YzG+u5FWwIv1mTzhgOCi2r0cUL7/XqO7+ZFFVIQVP5
	 H3r+ySSVPMAwuzC9/6ajhQUEl2fQbS0ulj2i9/Qt+sz5NEJIOyl9FmZuk5bPdz0zGovbj
	 bnEaSnhurKQGxekSciYqrApEatKXyfaqLDeigg30gBUR9pZ08+WTx8uUz8vi2YIsK446O
	 WCOWhc58pwh4SCoVBx3yU/2Uqap0kDu381bIzBYI0S+qUaEclOK3+SVVq7mqhhHl+kE/Z
	 02KC4B5SUWknyoQX0fPRmoqx+k3HXfl2P6vUSwc5/h2Ayc0L+cc6gOg4IrrzYRTZAyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICFlE0iF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D577606A32E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICFlE0iF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035491F00A06
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935862;
	bh=z8y40MwRr2dTNFBDcUcwrkGfjrnz0TmbEcxUGlW3AY8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ICFlE0iFsJJM+ZjCdDFv4CRc69kK8ww/cZr/VznBEMwGdCLqM+5hy/1gS38UYnlwc
	 HTWN5Su7fqueqdUuHQXZNG0ME/aoaZwNGoisop019HvbISvWtZvX74/8H7uI4PlLwu
	 g616Yx8TTlFVtEide+lS3SELVK2Dd5E5TYPJnmuvbE/DDlbWTqpTFNrx5aqpko1OTB
	 bl7FI/LNwzg2t9ySE4lFKDYEMgqHYf9o9Wn7Q3JQvh8ZBjZ84ONqaSnPaK3lNT/4ko
	 gQE6X4b49/bRA/3nyLwH2gMe1RWGmDJf1RIdeE84PxnfrDKw+clJ9soHMm3fQ6bBRH
	 WYpX3WT+QKzYw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b040694fe2so2204101fa.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:51:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEHery+UP8W1DBNH/NnMxWMESXxhe7UeBHOanfG0uWgtu1kQOniHVRPoP/Y3ElF8DxGFJbkviXs6zQw@vger.kernel.org
X-Gm-Message-State: AB4q+uHxOR9UvuUhJKQk2hsZ+kO9xyuDFsbxR2iZVyJwSnw3ylxJnyGD
	b8+6wr5d1pxFYU9kKknTLuHqWWMhb0rVZ15bzs32RvHc/qeT4+tKMFaj5yqGKuJGUOwyBPvXmQz
	qrAV/ZcUoFizVyHFVayb/++bqN7CKvik=
X-Received: by 2002:a05:6512:a87:b0:5c3:239d:57aa with SMTP id
 2adb3069b0e04-5c50552ad44mr98800e87.37.1796935860785; Thu, 10 Dec 2026
 12:51:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-5-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-5-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 21:50:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLmjhoDcADPMU=PtHxo-UMYAVJa79ZJfEtUdHfWCw3sAvg@mail.gmail.com>
X-Gm-Features: Aa3M54r1t9myrqfymdeaOCyxUXHNeHlOqRU69w_uPHBKAg3hCp2ASfnl8qiZMvU
Message-ID: <CAD++jLmjhoDcADPMU=PtHxo-UMYAVJa79ZJfEtUdHfWCw3sAvg@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] mmc: mmci: allow variant init to return an error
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

On Thu, Dec 10, 2026 at 5:44=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The variant init callback can't report any error, so a variant has no way
> to abort the probe when a resource it can't work without is missing.
>
> Make it return an error code, and abort the probe when it fails. All the
> variant init functions return 0 for now, so no functional change.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
