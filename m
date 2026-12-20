Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775521;
	b=qW8RFLSVO9tAfc78a4L18YCqdaMSSqTxwx+qdrI+0b7BKISOu05uiBNg/ZoIBaN24b0i
	 1y62Ha4Yasd2+vubpn5sK+qI6mSjfStPVhevBcMRfTigDFqSuk3fPoW3/RgfxweOyyNbl
	 KqHGOUlwttBHu+e9FgdehP+/ciPAgiwT/F6/EA8C9fn2+Op5hWoSp9OWMkgUirtHAimfF
	 bWki7pGzpUGGtl2hkFhsJ2BjQKTisX4zHA2TR++HtKyOiT1a2zxSZhWsKYCl77mdN2Za3
	 hv4KOpOTH5fRS/1ap6BunnfPuS9ezJr3ZfoVr45E5t9NhRVGPVEwE+Su6QbtZZkqL+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
	b=rVRD5bi4jgQDqj5aHrgxsarO2Vy+he3NPnJg/HN34a8woicAJ/eFnJyn3EmV9cPpUtCv
	 e23YelJwxd9qeF6Lza/qVkqOg4ncFMn+NX7vU1ET3YocNew07iXEn0YisnXbiH0odfGWZ
	 LrliC6suV/UEkrTbZxH1Qc/7KfE67LKD+b8Rt+R8PvVO/3LHMwyoJAve3nydj6goTdACw
	 rlYzx6g4DwOvIRXQ3NpOShJ2IzEKkjEAvPmDX0l+5rg9T/D6UTQu28hxfXeT8f2zFuGrR
	 xEVfIZdvi5IsiHGfvo2VUc6sera3vmHp1aSAtIPFGqkWl5sX5DuQd0y/vtLFLYX/yGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jGk/cABt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8210B606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 14:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8210B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGk/cABt
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56036ab118dso28259521cf.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 06:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775519; cv=none;
        d=google.com; s=arc-20260327;
        b=T4s5ElMaLxBLEi9aBAltjhNhritV138yW6QKfBZurFbf9sW1XE8MbaTphoBqhOKTVD
         fuyYb/0fQ3PHQIYdL8Nf3ISZ6EMyrxdg6ZForjLj7a1W/jVFSCRCDHAuL97CxQCh2+IE
         IrQJ/KvthpzNKqgfKxfc5IpNK5hOF9N5Rae1rsdc59FFidA6aLdADTLtaTig/7muaZoW
         QkVaQdEpSRYNO1JHNcmYWdwlMu/CLlnpwNim5njHvP6q6PRIfTTwnIEajG0lc343iZ1/
         2zevM36D33UehXtLeCnnfuSryvW0SOnGBuPBxsTyYSb3Mj2/3kgwQ2WrzUTsReYsI7tE
         RP6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        fh=ZC+KbKma2TxkxCHog13gToQJR1rHYsGDzphSj6nicNw=;
        b=UfQOlOtEvjoJrccUVtuTxn4+XVAo61XC24PEJ90RjrSthrDbwASTePVvOBGTpvgY8I
         JvRfdM/MVDcjib/D+Z15F0v5gGIO4sEnXAj7Xkz/tnu4IrtZZBINKT2LqXDqBNKhPHRO
         rM/KK4muyKa0CwWhUHksxRX93lCEYZIAuyIMOX/+fq0w3r7DH1OhvmlS8YI19FLc3lGR
         yPlsbtE3M3o3BDqDKb1iStBiQvO1qBKOCCH+alGmLgBZlfOkNplnqWIMQiowLaHlm0xH
         /JddJ9PsNbJx5Z2Kkmpt2rlp7zUPBk+1tLHrhDhE9d/0LTD1SHcNZbnaHTfTdtIKhNzV
         MXjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775519; x=1798380319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        b=jGk/cABt007jMuubHSBR4hGwLlVVz3BemMmnWnFbWE3NnlMgrHI8IHOsre9OeawbG3
         KDGBPgu1d6wUpj4Bj91OZPxYtZTzsb2Jk5SAqintje9LxoxsaN+3Pw9j3T0d6PUOuy4d
         GgQD3bSTz5oB+VjoUMx52ftEUlvBFFgm9TiPtTPoXK71CRMneW0oOQLLyBE9aMcwuSmj
         shAZP1arviRUwBHa+ruHi7avue6RJ0AGUHR8qxdSk4mIQCYF2fQB1W6gaSD6U2OvQ3nH
         MTC8CoiRa4nYsiuANLDzUpuhS99VpLHnZDQDTzCCJExcc7DV/MuCHNo0d7g/4bqmNSzg
         ENpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775519; x=1798380319;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM352N0O3AShdca56X7C/fmrx6nFgY0EE5zzcP3WfAE=;
        b=RSTT7vUHYn0IZWy7QtVUAmP1VrUBVrsr4O1TW3vbFu7aeKGN2ax3zxvxWmfDf9hpgy
         JSYAD6U71DLwJtuDelLqwsgWERWJvyL4u4FTJxSB2q8CNGOKsKHUhnesCe1xWaLlCYOX
         zn4/ugBaRJTyL6Ze6Z/1sCpCbPeAd1xdDBaieqkMLtlheRwo7Fh9ZG0NNYeMDb7QTto3
         SF3Flgf5M6OKtb8Q6tYtKpjTTBe4MhKAgqJE877fUoNmfJqn855gEIwtetS45M0nmhuw
         F5EeMedGxv3LJKf/Q4InXablpE/503pzXtp6gMsNqXuqw9dnaGKHBAnl6YiSIigIwDeR
         LrmQ==
X-Gm-Message-State: AB4q+uGh//bDfkRME8QReW3YMxGwYG5PYI0KZNL52zi/8B52jrXjLFJ6
	ZlTwgwVVFzGHaN/LIFTlzTX9WuNjsQOREH5Qkt7ykpKAPP2JMoOpqxr9BFpRVqCexnfsaMfxd7P
	iMuMhIDFpXPuXnBhLM86y7jzTFY6ZgWs=
X-Gm-Gg: AZFdTZfPCAlh8n9xU/xqsSQYvyaS9rfAOXvoBipO1TEMUQ7/6ivxtY6IG82e1YuNrTD
	uT2apAPyA2Wx5IogGVDYEutVzPBRdrgVobCRPJCtBsiEfftKWv+s+eMzANp+JANlpJjh+3R1MOK
	w+xrd2ipVye4d4DYPnm38wkDL/V0nBrWmBFYelxasVYzwZQ4IepGDurq7Pdj/TY+Jnn7ZrPGbPD
	fJ50akxbncv+sBAU/bkIczvIBxEUh79su8FeAb9AWmlFjHjTR9TLB0H754JonjTml6b+J0agsnA
	2U1FwdM++f6iWN2vcDmwxVNcb4ca3C0Xw6eHQVpNt8m6JPC2Att7aytRbARYj6eGATYBLs0cIcD
	aDAn1ZQrFab620gU3B3r+3zMOV7A7ahJuMIhPMH4Ig/K8t79hN316SItDur7n2Ogk61btex3ab2
	lmcffN+VLb/VnE+Ww=
X-Received: by 2002:a05:622a:4105:b0:560:1f4d:d469 with SMTP id
 d75a77b69052e-56066a01addmr87287091cf.38.1797775519466; Sun, 20 Dec 2026
 06:05:19 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-7-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278631@kernel.org>
In-Reply-To: <sashiko-outbox-278631@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:05:08 +0000
X-Gm-Features: Aa3M54phBK4I13tuXFeoRPUxiKEzeLRYON8y4euEOC9PXQjdmCrRpv2cCDIuLmA
Message-ID: <CADT+UeCv4Han0AqkSqBbzQ-N+4PmvzDWZK5zOkjv5N=kuvzQAQ@mail.gmail.com>
Subject: Re: [PATCH v2 7/9] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:19=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> - [Medium] clk: renesas: cpg-mssr: unvalidated mrcr_for_rzt2h[] slots
>   alias SCKCR
> --
>
> commit 60b214c7b15de4b99d59fb55c0f869736ed0028c
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds clock and module reset support for the Renesas RZ/T2N
> (R9A07G076) SoC, reusing the RZ/T2H register layout and adding the extra
> MSTPCR and MRCTL registers to renesas-cpg-mssr.c.
>
> [ ... ]
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..ec2d8a11404b0
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
> > @@ -0,0 +1,153 @@
>
> [ ... ]
>
> > +/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
> > +static const char * const sel_sciasync[] =3D {
> > +     ".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
> > +};
> > +
> > +static const struct cpg_core_clk r9a07g076_core_clks[] __initconst =3D=
 {
> > +     /* External Clock Inputs */
> > +     DEF_INPUT("extal", CLK_EXTAL),
> > +     DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
> > +     DEF_INPUT("tck", CLK_TCK),
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does the .sci1async mux bypass DT clock-names resolution for sciextclk?
>
> DEF_INPUT("sciextclk", CLK_SCIEXTCLK) resolves the DT input into
> pub->clks[CLK_SCIEXTCLK], but CLK_SCIEXTCLK is never used.  Instead,
> sel_sciasync[] hardcodes the literal string "sciextclk" and
> rzt2h_mux_clk_register() registers the mux with legacy parent_names via
> devm_clk_hw_register_mux(), which leaves parent_data and parent_hws NULL
> and falls back to global clk_core_lookup("sciextclk").
>
> If a board DT supplies sciextclk from a clock provider whose global CCF
> name is not literally "sciextclk", parent 3 fails to resolve and leaves
> .sci1async and pclksci1 orphaned at 0 Hz (or silently binds to a 0 Hz
> placeholder node).  Resolving the parent from pub->clks[CLK_SCIEXTCLK] or
> registering the mux with clk_parent_data (.fw_name =3D "sciextclk") would
> honor DT clock-names.
>
> [ ... ]
>
sciext_clk: sciextclk  is a fixed-clock  node in  r9a07g076*.dtsi .
Boards only override  clock-frequency .
So this is not an issue in practice.

Cheers,
Biju
