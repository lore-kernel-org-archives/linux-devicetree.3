Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797553194;
	b=UV0Dn4lpQ7/+0ZHxozM23ALeoXCn6jh433oLcuTK2Qc/+TJf8A9jncqMcLmt1V8pSzF8
	 xq6zYB+aZWhXnlG+Ru7udCBAo7qOr7fGTSJYMuySVa+0fPDSIxlqWTdTCj3fLLaN/Jz7Z
	 jGj8l557fHL5aG4K22vCR+vIAnBhdDM9bHWCwxKxWShi/fFEiaeXpTY6m8mmff5/3MeT3
	 dU30KcWcaHOicUIs2piLpRRec/Si4wCwNnjiX+ajcWEOj9AgnvjBs96Bb0tX8+Uo+GB1S
	 tsqiDgfl/iOtfbvaCbDsOoJLpqsirgraXVgMAQgwFwnwDUDNn/I/p+qBZCVV8Apyy7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
	b=5PNjwvRhpawWT13u00pzr9L9LoIbEPqRQrxwmOM6uLTB+Ua/v3iLLUN2oARkFtQYzCg8
	 tMqw56+mIU/ohJNKlCziseU7bXA/uKipL/UBCu+xUCJXUcGRcVjqC/ym+fUw4ngCZVqAT
	 VXG3bZ67XEbdSvX4TREgf5OYpWtEEy8PkRqOgevtADdmz5QtVNul/AzBlchczB0sMvWko
	 8TWXBgNrjhDJtDOH3OQN9v0seSlNVWKRxeT3EYqrbqIZi1ETOSkGNnHw8fdZvc4MMV+Uj
	 i5EF9BuZE8odzhaJOGlsB+Kt1fksCx7B94cynQOKekOAe3TSNsmd1UuEy4nFFTa1tug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjBb7OeS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD5F606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjBb7OeS
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b02426c82cso13017791fa.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797553193; cv=none;
        d=google.com; s=arc-20260327;
        b=WuIvYTOEXMuwKHTIZjUPXmn64ooCG/Zgb3D92VsNfCS2hBgUKp34FC1LtaXpR/s6z7
         +vkymh58EowEvXqyaqFbSB0IIfsw2NeWeCgthJKxQhhgEyqgKpJQdYAmwDuh/FEhnCqr
         PIGqB1FiK9i5zjeJLRxC5Na+aAYoB+zUwurpFPn//xs2V5xw4OvOyCHmNto2I/a/+fIA
         oK4rKhNMqNy0TdfF/mtj65yswPdzD+HCwKYnW56SSQq5IW6aztYt7ry9nTdVuFoOsU78
         fdTKRKPN9a8NK5yRHrNndpRHTy0kgDxztHXE2THVwPtBlLcM4ggDn9TyNm0gid5hnZtd
         01kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        fh=Qdn+LdkScONDnQmL7uhK0aWsAZZwSkh9syUbhMe7eCE=;
        b=VOCUXA5QbnY1fJf0q8uFMYNdSCRhAH1lH3Fi0qrX9nfNpcjrXt7CJ0AqFEBkNZoUN1
         d9S3Ozi7RKlbDzEa2VriKgKq+8Fpmo+d0vzpkZhfVgF/uLLOgYK/SpzcA9nIGzdG2Xfw
         Dk2wQVkumXqFDfcdawta7RrbZ1vaiaHbYp1wRLNPt8U8IpJsLWuJMgbzMLPjgQG+dDRg
         WaiK3m7ivB2e75Wx5mwNtDyaXmHdEG2K7ex06qRPLOdO4+pjaZNvPGkuLDSNbgIxGJIz
         jBLT2mdb0pdbbsNMHOObjoHYzAuZnrt3JVXsK6cyltq4r/dZHHDp1+EFP9NgrRuTIBDi
         MsxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797553193; x=1798157993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=kjBb7OeSY0ONrgsRet6r9IAaj2UeKD4SckhHEWxIz7rNR/n0LYJk+ElElbeSYueb0A
         0lYNgQiIuQdFYiAhhBL25sr0KOJDIpmvYbIb//uZkKa+YcG20xz58QfFvkMu/Rrl89RG
         mdwjxgiMWSfmA+GmZwlev12gQHiS3ckQDnNbOq2c2BpxbOiHDJG4cyl9BD/fa0OkGp0a
         Ghl0WY2bQFg9eJYeHAxT2XQ/nnJWlCbLd+N180qnBhYJVvXZUvQ8k5QscrO5YBiJd6qn
         OyGei5Ua3qCAcUz5jdvHdOuglomhGinXNcSJQK44g5kKJy5+S3zzZHrnpHcX0Ezs3PHc
         Te3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553193; x=1798157993;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=gdvbla1hL3l6GaZcQEzmBVsLpE5CwDX+hLreY2E3+eo1PI14pYYa2rsWPNYlbBJPUB
         GHFrDVAsTfufvG4l0hPAJTGaa676atkXuoEHEtYyMZVYkds6UFDh+r//Vok7L+Kqrhhm
         TbuDAKQIq6OhNdnQjV3a3ne0A86P981vTjfF/G7lhxIX9v3OAQerzUIMFqKpMqHit4kp
         lccjgN3gv49cVIB8iVc+pjVQ647D5tGMVWqOcp8uCn2CeVn+qad3BxtGCnUdaXg9p7Dk
         QAZ4ab94bxRxBpbpNL7RFE2VSeCjKBRICgFJu9bYbrRznoaWc5xyBvNEyETQVABg2tSL
         GC4g==
X-Forwarded-Encrypted: i=1; AL+hErFPO6zs1KIfU3lPMDGumRMOcA/gGt+8TqnkSbEcGOPKcMc5XChRmUFlM3J3Se3VRWqL6GcK6yzKqNlF@vger.kernel.org
X-Gm-Message-State: AB4q+uGmXZ1geNCgBwHdXQZkW9KJqB0TCfGTdp4Q2RjXDwDiXLsO9UTk
	ULbAagC63hST2D9x5KGkMKp91h7pYQVr1Btc4MsuCb0ypPfGABr8tT0AEZIB6MWtlFRN7z0A2XM
	gk+21E9X8N67eitcgCfCZ1V7F94qlvmk=
X-Gm-Gg: AZFdTZdHh5bF74w7Ltw30c0GsubZTseeDeRRWTAqhquU125e2cNQKKTQphDCAHTuvGs
	a9azzfYxE4YQl0oQrX+SVa2OIBYty+ssSI8IYvn0kG0BQ+RmoljHGiuYjjbqYkqN7eqE1GnP3zH
	+Gz3MVSNgMb+XEiuxYBXyVbPG7P4g3b6OzAPZ1k9+a3hMH89Td/J+sH5whmz3PuZr3gqBMFdTnS
	xx0zuh6v12uWZps0JPW9d60eW70vnoUFknvZHBCk8g81aQxCb1kRvZ3+fLg5tAc77Sv8lQM+uEb
	AlJtDqXVLgBnK865B/PExObaJWMHegwe8CFl/Cbo3q3bhYYSQj4JzXAtCRqgFEFFv5XKEvmYElB
	HS6ca5zpgdzCSkB9nnTG2N/3LrS15d9O/b+gl77C+qqnzpu0jk1MMBcROYPCB5EUTuxjLU9+C5D
	5vy5s/pUOMjTsIYVrk4g7PxcVn9/+qUZCaPYNpUGSCQKbsgOM=
X-Received: by 2002:a05:6512:252a:b0:5c0:13f:9b6 with SMTP id
 2adb3069b0e04-5c55af1e6dfmr951616e87.54.1797553192409; Thu, 17 Dec 2026
 16:19:52 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260901193720.1066686-1-Frank.Li@oss.nxp.com>
 <20260902-wonderful-tangible-warthog-d927f3@quoll> <apmmRsFTqSIxvfi3@SMW015318>
In-Reply-To: <apmmRsFTqSIxvfi3@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 21:19:39 -0300
X-Gm-Features: Aa3M54rr0d2V78Fidp90di-6MQGhRmTyuoKyOY-xG_fwDZnS8xoSH8u3xeeuhkc
Message-ID: <CAOMZO5BZjMCGUyxxJ_jbV1Q+FR7MF7VepmxAixLCmszMcDH0-w@mail.gmail.com>
Subject: Re: [PATCH 1/1] dt-bindings: clock: imx5: add assigned-clock* properties
To: Frank Li <Frank.li@oss.nxp.com>, Marek Vasut <marek.vasut@mailbox.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	"open list:NXP i.MX CLOCK DRIVERS" <linux-clk@vger.kernel.org>, 
	"open list:NXP i.MX CLOCK DRIVERS" <imx@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"moderated list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..." <linux-arm-kernel@lists.infradead.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frank,

[Resurrecting this old thread, as the dtbs_check warning is still present]

On Thu, Sep 3, 2026 at 1:54=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:

> > > Without explicit declarations this triggers a dtbs_check error:
> > >   arch/arm/boot/dts/nxp/imx/imx53-m53menlo.dtb: ccm@53fd4000 (fsl,imx=
53-ccm): 'assigned-clock-parents', 'assigned-clock-rates', 'assigned-clocks=
' do not match any of the regexes: '^pinctrl-[0-9]+$'
> > >
> > > Assisted-by: Claude:claude-sonnet-4.6
> > > Signed-off-by: Frank Li <Frank.Li@nxp.com>
> >
> > Then the DTS is wrong. If this device does not have a parent clock
> > input, then assigning clock parents is wrong because it is either
> > contradictory (you said no parents) or misplaced (clock consumer should
> > set it).
>
> Make sense, CLKO may just use for debug to measure one of internal clock.
>
> The boards is too old, not sure if it is really used for some periphal.

I'm adding Marek, who has access to this board and knows the hardware detai=
ls.
