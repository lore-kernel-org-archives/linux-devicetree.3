Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677939;
	b=TgVaIHWWwVaapNbR0eg3K5oFWBDUu6Jc0hOjKUZNywIK0NxkX4bd5hBPN3nl7RiweSId
	 iWRpgNSwzSYssT8h+YQ3f87LgcS0Sv/o3+4oyudRPoWlc8xCswsv5xxnDGZInqJIUujoE
	 z6e37yhwaqUw+43yRxKhdZrH96O1dmylxiBCgNXKRu/wJ1vC8rKpL7luiygpeq+EXJJL9
	 lCfUlnFGRWACrwIgi9HiTifNbFCXBQenAsTSjKwsqqlftvTY2vLmSzGVHAKtAXRrJskP2
	 jq3Eg0/BU4MvrYC+jIVZm67ZtXi48WnRfGbscPhaQ1aitMER8fLKwRBvU+1nSng0EBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QFVf9Xtj+oqQTw9PO3FcDZzIU9bxES/HFCHQLbIyzjo=;
	b=fUsJ1We9zKb5UBvV/7S6lq6cCAeYPoZ0vNfcefi4iE+DrlMoY+p5eamOoNzy/luxEWyu
	 y+Dg5IGzUfqrmj/2NOdBomlzMbC2TNsiQsKs3uTepwH2NIpAsyH5ENHNiCJuxOTkoQc+w
	 XRP1TmPQGCGoGeB9VdqtjlGVD7cdF1aNJ2EFNodgtNnoG7rW9F1D2S1S1FIMAeDT3jEKI
	 7VTWtSUMJJcHcs+J0+Fpr6JP6775l4qwFb9Tp7BCog+jteX1zyvgQWwV5jg4EOcDU1s1k
	 AyCez5B0MklTJsUdrMeMvQ37iTUnVcQ/Dz9kI4evtt10tWPwTSVdzTdrjeFC2mr+eTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lN/sdzuT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133AC606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 10:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN/sdzuT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B0D1F000D9;
	Sat, 19 Dec 2026 10:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677938;
	bh=QFVf9Xtj+oqQTw9PO3FcDZzIU9bxES/HFCHQLbIyzjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lN/sdzuTRVBnvxvmTlwEGXHcVqFvIJMhoJjmt/aOlRfV+yspLdxdv132KF1KopN+R
	 puZIDTzUdLMrDSpx28GVuhOHJ+YmmsoXgLfzwiS0C19WldS4r1z+jn5T0pS/sUWTms
	 iLB+TEcOGgqT4NAkZOAGpBRqCy1Az5kSZBjQVobGZycJyGDMQ6b6v+D1nyw14xFoAa
	 UK+b835Z3dY90Cq0XxCE31v/ts+KHUiN57+wCAw0Jyix6RrF2m1nRiLnuxCmbrEl1x
	 yrRSJvHlHQ5f9zbJR19/3nnkhPve7egcSfki1c3FimiKObW85E/IRypN/ctxWWyX/+
	 s/lTiQ+hMmuuQ==
Message-ID: <sashiko-outbox-279362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: interrupt-controller:
 amlogic,meson-gpio-intc: Add SC2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-sc2-irqchip-v1-1-597cbd5e5f05@gmail.com>
References: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
 <20261219-sc2-irqchip-v1-1-597cbd5e5f05@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 10:58:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: amlogic: use amlogic,sc2-gpio-intc instead of
  meson-sc2
--

commit 76f7522ffd79972e25525c9342b6fe3aaaaabec5
Author: Mayank Raut <msingh2127@gmail.com>

dt-bindings: interrupt-controller: amlogic,meson-gpio-intc: Add SC2

This commit adds the amlogic,meson-sc2-gpio-intc compatible string to
the Amlogic Meson GPIO interrupt controller binding for the SC2 (S905X4)
SoC.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/amlog=
ic,meson-gpio-intc.yaml b/Documentation/devicetree/bindings/interrupt-contr=
oller/amlogic,meson-gpio-intc.yaml
> index d26671913e895..744fed16ba926 100644
> --- a/Documentation/devicetree/bindings/interrupt-controller/amlogic,meso=
n-gpio-intc.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/amlogic,meso=
n-gpio-intc.yaml
> @@ -35,6 +35,7 @@ properties:
>                - amlogic,meson-sm1-gpio-intc
>                - amlogic,meson-a1-gpio-intc
>                - amlogic,meson-s4-gpio-intc
> +              - amlogic,meson-sc2-gpio-intc
>                - amlogic,a4-gpio-intc
>                - amlogic,a4-gpio-ao-intc
>                - amlogic,a5-gpio-intc

[Severity: Low]
Should this compatible be amlogic,sc2-gpio-intc instead of
amlogic,meson-sc2-gpio-intc?

Every post-S4 SoC in this schema (a4, a5, a9, c3, s6, s7, s7d, t7) and
other post-S4 Amlogic bindings omit the legacy meson- infix, and no
in-tree SC2 bindings require it.  Because DT compatibles are permanent
ABI, this risks a split ABI if later SC2 bindings use amlogic,sc2-*.

Unless meson-sc2 is already required elsewhere, naming it
amlogic,sc2-gpio-intc in alphabetical order between amlogic,s7d-gpio-intc
and amlogic,t7-gpio-intc (along with commit "irqchip/meson-gpio: Add
support for Amlogic SC2") would keep the binding consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-sc2-irqchi=
p-v1-0-597cbd5e5f05@gmail.com?part=3D1
