Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495684;
	b=b90GuRcmk4QTW1Olp1unF/9k4Rm29rjzpipsdhUFsX26SSis2YGBYLIOk+YTt/ljgAyV
	 lxWtmVgewL3kPkYs3h1o1f78/zL5ExTFZPfugLudWaqh9cQukBKoOjEZmdY+Po8xW21+U
	 EaxjsZfrqAVoKhwQYtaNFOjWo2scnpJDpXgMSPGcN6bK1jEqNtOJNnz8mFH9Hg8w3kYqY
	 LefyJ9leN2QD3UVaPYb/ft1nJSZSA6nKujohszEgoid/SkucW/CMisXYWj/3wsyBcqzH+
	 d6IiZJ8qC9qFS+8o8URMehiMAhzo4e2Dxv8aAdrgFstzXa0Z0M6CeqYnbPlIqQzz6rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
	b=JrZVombh4+FXNX1y01CDhiORzMZkK1mp/HPA8fo/PGivbeh+Cw116cdvEFkWGnhvsslE
	 07UVR3eApNUBqzfG58BwnU+IiASpG9+5q3tvD0Vu664T0x7ZFK4cT0Cb773C2qdn1afVc
	 kMAPVI7phxszgeFl5PjSZwmc5dkQlYLo/Nieiv5yk2ftasjvzHU+K4bPpJXYmJsyig433
	 6Du8Z7bm/el21H1dSOvwaBn//xjnXGUSEVO7mheIRmUMIpm+r3P5x6q5F2qapGErPRvI9
	 VaaMqE1LazIydhrhaM7l1zI/+v5h53rayDJM6ZjSfUZaD1RoK/8A2tH4swrMdUgKCUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VI2/xRDZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29382606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 18:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29382606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VI2/xRDZ
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e31e33b00so20785811cf.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 10:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796495683; cv=none;
        d=google.com; s=arc-20260327;
        b=JMzUcLexK0CKhRId6lizJdY0vI1015CM7VQ9Y7BBjXOouAdFeQRjUG8gVuT8GZ10Ej
         5T2vvarO1Uv1dJnMF/bsqzUjZvpUaZ+V93xQVFF6s1Let5M6ILKWeWpWdEHzXDwl5reb
         opiNiU0RckQDKtDnJ4pdr+l+5lT8zpX3g/fGk5punE2Q4ZPaHpsg3oFF7bfJpiFfVduq
         raUMIKYF+2hs9gm2tSK/IMcfmnhKAFtqfbM8HgWR4uTB7YMScIHJEzaZbl8oZStOVjOF
         PlFQEDwFbksN+tRKm6EuWBEIQ2NKlKraXV/P8ruovVw8NhSshbA+2H832qfnuR14OPE0
         vNxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        fh=VcjenPEVG11Mogd5XDNQSrCOgfuKXvnC8iGAuxJzCig=;
        b=m4tlqrlAYOMYiuwgm4XkZqyeIkKKErMZU7vJNu7MOhXGRpNPk2JuzNGeNpUAKxskxE
         h5tccEN+w5Uk8sLwge3xTFbs6afieG+eY19SRoD5mv2izsepTD6CDnkJx8SX+yhnKR/T
         0FXE3r/aQtrh8isanpDFl81lNEtxBqHRw+LqW8oTu6GgOzCdfx7+LVUAFrDmSLYSPLQw
         /uVhwbBUlanZzGSHjas23fRbXi64bKuzSCcvsxlgQcZN/AVokTX0RIuBPtQPIDH0IYmQ
         mkK2IEHx6mkt4kDXiJRg3UbGKiSyCGF4rN196Csp+NMeJ/T1tMftaYOwj/sKTVqhl9E1
         sWAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796495683; x=1797100483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        b=VI2/xRDZq4VW89prEmH4BPAwwsk6TMNO9xD5U6hA7e1J+47D6F2rjptk3GVnGhT5Ax
         4uUf9mFuyIMoQ86+tRdIiJibFHnTOf3jbGtBjx5fcX5LB/r5QTl86e2/ca2G8l/2UUDT
         j/QM1zcM/KpFmSOiAwkVKQiQPL+l9XAjauUSuhAbnmH6DI1Gmvu5yFEFXUEKjhx2MU4k
         9zAbx1+HX2P2aXVjbil6XhQNL5OoVuy6oXSqXDea1WUYErrdsPk1m2l9vfXa294W6H4k
         I3sDjxaDRIDCwaTW3TQX5ugNCn8Qf7tjRa7+sOX85LlRHe3QAZ5Rl/UAoNWb88EfzZs0
         nvcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796495683; x=1797100483;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        b=e0Fu9s0DhdPCJo9zEq2PTLlxRgc8/oPLwgHT9k+KkSXkpQXtTkfNjFqohDiZ9b+ZKC
         fgJ80stiTyvB/9Shy/3Dc7pNQh+/IbAnN0ZRZph0YB4U3eLwgMdYn3FEoj9NdGp+ZVn0
         voCMVqxM2/aZGiSZjtNVdkaAZHEUaBgREQzmRyfJCV2S/wgqianFaqw0JZC0P8JFLFId
         qHf33eqfKbzBS5uF46E+pkyt4zScBc7cIiyS97QniwHtmTBeNkarAmvV//gICdH181el
         2G03daud+oil/UA/iLwCEfW6yMjBZaPA1Kelp7pC7smq0ZypbuzWrX11gdvaeBANeLal
         4jUQ==
X-Forwarded-Encrypted: i=1; AL+hErEPKuXkP8Zl5g3JWd4y0LvYFidUKjKwI0FeIyU6R+Cc373p6/w6ok96OJjut3SSJCF8PQ3eo2fHqqzJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8MZOY9fUMuIEPoyGvJ8Em6dp3Qjre0PQrynFeYptphbwVFNtom
	B3tV3FT/sUmX88vA1QCUclWm93U3aczonqULpHnmVEcNNihyoxSJj1iggwLFEd/Vj8AJ9AyjUSR
	7fbHCFcQJLcrO/WFSXI4luQr0OCQrDIN60Bc4
X-Gm-Gg: AZFdTZftzHW2Zvos0BkRGhT1hHMEUogzNRebUxK4R6ynMANuHh1FfQ+nmtyJTb4lQlD
	YOlo9DGQ7EcSqt6025e74JRCune8srSDDNJYZ1ikMSRC+2GAiPAtbjNQ4T+UdQLQRTOSRG2tS1F
	yJJ1CEXyDjW/xEVq+S0o2SoiECmUEbL6eoNj9HBVuf795gqy334UykIK44/y4qnUgttwmRZFiWg
	i/RognFd+z0OZcpRdEEdv7VndTUyIH97WdJ7pZDVYKAXMWfevTOVp9o8H1YdTXuGu+fB/+lQQIY
	lE/M5G26OZsr9Zz4LxjCAobyEZtuyNrxLpY7AHuIDSVrEeKlZMKbthmadYeyNFt7PQn+OHUn2f+
	9a5HtNS6qUM0Dux60RYfdv3lwj+teWOeWq+5aP5KuQNrr/F9jhC077uO9/7D0Cm8Ojl0ENq3MSA
	REapKpFIKXVpzLI3SNHROGnX/+/mM=
X-Received: by 2002:a05:622a:1f09:b0:55d:1944:a2a8 with SMTP id
 d75a77b69052e-55e38d78f9bmr77303131cf.50.1796495683159; Sat, 05 Dec 2026
 10:34:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com> <sashiko-outbox-251754@kernel.org>
In-Reply-To: <sashiko-outbox-251754@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 5 Dec 2026 18:34:31 +0000
X-Gm-Features: Aa3M54qjep_P83JbsqRHWt0NXQl-zvNNE5dmcs7qLrMTiWaRRN_uCEYzvl4gtzs
Message-ID: <CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=ttLaaM2+gPD2d-jw@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: serial: RZ/T2N compatible rationale contradicts
>   RZ/T2H schema
> --
>
> commit 6726688cff01b759b63a07dc6671eeb693fb433f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: serial: renesas,rsci: Document RZ/T2N support
>
> This commit adds the renesas,r9a07g076-rsci compatible string for the
> Renesas RZ/T2N SoC to the RSCI serial binding and applies the existing
> RZ/T2H property constraints to it.
>
> > diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml=
 b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > index 85ebb3056066f..4fc9a7b0a9e89 100644
> > --- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > +++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > @@ -14,6 +14,7 @@ properties:
> >    compatible:
> >      oneOf:
> >        - enum:
> > +          - renesas,r9a07g076-rsci # RZ/T2N
> >            - renesas,r9a08g046-rsci # RZ/G3L
> >            - renesas,r9a09g047-rsci # RZ/G3E
> >            - renesas,r9a09g077-rsci # RZ/T2H
> > @@ -102,7 +103,9 @@ allOf:
> >        properties:
> >          compatible:
> >            contains:
> > -            const: renesas,r9a09g077-rsci
> > +            enum:
> > +              - renesas,r9a07g076-rsci
> > +              - renesas,r9a09g077-rsci
> >      then:
> >        properties:
> >          interrupts:
>
> [Severity: Medium]
> Should renesas,r9a07g076-rsci declare renesas,r9a09g077-rsci as a fallbac=
k
> compatible like renesas,r9a09g087-rsci (RZ/N2H), or are RZ/T2N's clock
> differences missing from the schema?
>
> The commit message justifies a standalone compatible by claiming SCK on
> RZ/T2N is fed by a CPG mux rather than a fixed bus clock as on RZ/T2H.
> In fact, RZ/T2H already defines operation, bus, and optional external sck=
,
> with r9a09g077-cpg.c driving sci0fck from CLK_SCI0ASYNC and bus from PCLK=
M.
>
> Meanwhile, this allOf block applies the exact same interrupts, clocks,
> clock-names, and resets constraints to RZ/T2N as to RZ/T2H.  The follow-u=
p
> commit "serial: sh-sci: Add support for RZ/T2N RSCI" also binds
> renesas,r9a07g076-rsci directly to of_rsci_rzt2h_data with no clock chang=
es.
>
> Because Devicetree bindings define a permanent ABI, omitting a fallback
> breaks compatibility with existing RZ/T2H drivers if only the upstream CP=
G
> mux differs.  If RZ/T2N instead has distinct RSCI clock inputs or IP
> differences, the schema should constrain them and the changelog explain w=
hy.


RZ/T2H hardware manual does not mention about External clk connected to CPG=
.

From the clk frequency driver needs to distinguish External serial clk
for RZ/T2N
and program the  serial register. Currently the driver does not support ext=
ernal
clock as we don't have a board with external serial clk to validate
the  feature.
Binding describes hardware.

Cheers,
Biju

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-t2n_seri=
al_bindings-v1-0-7d98125dce02@bp.renesas.com?part=3D1
