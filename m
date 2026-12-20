Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783355;
	b=j/yoTHItp65KHvF+gcXssT/cCxlhpIl8hx0eYquDnoRikSZKVT4FoURduzRniXbeIJag
	 cQG+gec8Z6YkZr+piBAN2Fem4yixDUKStOyU/Wcr4hjZNJ87IreBYVtlSMzmLfCAlCO3b
	 KLmCmjsODc1u8e8kiMdi4eQryV3cBiYoZrMsFhAK9YMk7/qbpHG7Xd167z8j4V32S9tQ5
	 Cy4FZ1+EnXnsE7w7UpupqwFPsBe71myPo+OS2k8SkOTbWq8hshA2S+ht+UJN8bVPkBl1Y
	 aLWKv+JHcgBFOwxP8CK7FTBacugUVCmwd4oEbFxSSg7DSJfc7XP+VvopjgMeIRxWrng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
	b=LZkVYK4QlMnrhOe5Ua7a0b/8r3zS1d8eUYULjLHDC8dj4HEai900RjTMuDeXbQOp/Qpz
	 IWiS509p8aCDTnLzYYA/9KFwluimmOD++h9UCuAm/fW550XWFtIuyq32Rv3c70NdKjVse
	 UvetxG8JvDctQisX0VAHtpPgqfI1T4jEeworZi94z2thrUGGZy6oXCT05LB7bb1/TpqFh
	 bhbcKepC38zpZ+S/ZINZMcniFTIhzKZqJApoBxcC/egUxRi+x7ZSFYHiX/kse9uqC/yNr
	 +txMfirLxWo3z4J7swbRCLiOJu1fTb+7Lh6OcblykGev4s8/iGXXifadY8kpthlJoBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+w+hZ8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF87606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF87606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+w+hZ8B
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56070770cafso6370351cf.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:15:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797783354; cv=none;
        d=google.com; s=arc-20260327;
        b=XfIte4u+trBGTqA5PyFhoIOR6k6Y64evEWyO2AXQkhD3Whw7X+UDYvBZUusnCw1Sin
         ehAjZf0UDsENPhaThJ08I96zSoo2V000NInb6S0/iJN5jXQLZbBxbBuBUGgvsiE8mZWE
         /Z5GB4ODGiRLn3fIwlAuQPmfaLBnWsEmi+cOp/3SWqkV6ed9nivA2jcifsAHyDnXKUB4
         wbNW2oh39PoKp9sasrwSeorwDVmhHWcWYoU2ovdr6K0IBCiMOufyIaeeX0PymoMAeYMf
         20Bdlk4uba0+1tHZKuUt1zXQThFOaIiy1ojp23fhV34PhLYK97Z+7bJJjoZ7xk4IY0Zk
         NCPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        fh=ZC+KbKma2TxkxCHog13gToQJR1rHYsGDzphSj6nicNw=;
        b=TiI8Y1EJjf1DxaSjaOmkQn5PbTN5Jr6865hRkUFX/f4MMGJJ8ZDDA8n/RKTlCU0FMs
         pFHGGeS4oqsBZzPD8jnuVOkRv/YneKd4G0ma8LKddIAF9FO2DV12iVGhGwu4bCIhmpiU
         PHgAM7ie9D+DfgNQ7Hqfcxr10XENBq376OJuLBdEgpxUYLz7Tdx1ZH12+PlJeR+8YQ8n
         lTiEAcStNchSxEuW1z5zHaG9o/54VaXRyavX2WMSsJIH7/SMc4wB8e2cgx6QhAQ8QSMX
         fpp+A93YQ4j+/uLr4f/m02y+Gkih/KNBukYzfPejoeLPJaTBNb05QujCBvFaVpQj090N
         0iDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783354; x=1798388154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        b=n+w+hZ8BcQjwsBi1Db6aLUJmrNxMVlZREI8YC1Npwa32J+mTbYRc2gloDmrlKED37B
         hiCUk2CJuGlBfSq//e+YqG+7zqZkxHips3YuhuXJrvbwBVByDTNs5Bh3JEsw+/fAFc0U
         EZsJm3LIE9pQTqM9cKFdALftPFcw45znQBgqfrXO0ZdL8jEP8zinysRdcrZ+GZPklTP4
         am/a0+6j3Y9D71lQ8xka06JQ1EuNGEnxkb8zp7dja+532IcTvuFXqw1tx3OhUOpWy+Cm
         yZNAXidlqH6L6hWXUZNOA7QOUkwRLkAHHF8crrC5uMG2/O5bCpDClK75AYiyL6iEqHEj
         kLZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783354; x=1798388154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Udglsb1nvevxntwqY1oi/f+MSWYSgGKGz711WW77Pqs=;
        b=by9mBYv0OYmNOQj7rthfofZr/4no8SzTWs8Ptmv9dVkHsYcqdOh/l3ZgUPIHmfZCiP
         flYHxhVT2Y85fuINBY/Scnb0pG1XIdnbf9PlFuk3K1t9O0V2WWljzBV4xUNE1AuUnNw2
         A55U6eZ5SoTI+51PWi6kDYAb7G8sWVt13CiU3s1VpnOLmjtWR0yuGAqRICprKgS86e8y
         L/doEReNeY3OPy6rd5RUk3ibf6OK5dDu5a3J3LrwMDNbnCYiuUraHgHp9tqmoT+AZ/A/
         GRdw7obUBkcQRfCSsE9mlw+IsSZlHFSRtq9HeKRVVNtAmNR7lTbRIPQQVMS9VM9r3VNG
         zyyA==
X-Gm-Message-State: AB4q+uFsGFKi0ViG/c9a2CCJWH8xHwVuTdAHEKm3wpr0bEd43tp84dNc
	QwSENKJutkqV3kHuUryXhXMvRRJF1g5ewxUA1+idMZxhSy7DLFylP3RfIMSKCU41P9/liDRAsOY
	kWCbIybQQYdMbHnxF8fl0CI6kPhkGcMY=
X-Gm-Gg: AZFdTZfrCowQ+SbBo1lXkyPRB+nmYYcmWWZ1Brt8NjoOCVCDLOD9sIS6J3PwyMGCgWH
	vQ7hjl9Lkl5Hk/Wuvm0jrfpiHDrpUGD/PltJvUsEt45Bn9M024tWVah84fiKLOvqsINZOMNwZFN
	acuj78UVAVtyfsVaQMEEJDLCu47lbNdN0f2RCSbQ1JptXyuORIBd9YGX2jaTa2WyVnD6+v5Y7Fa
	EM7wK5ht9cseh+jDU1N0aoUSCMlz/VCJdwJSZm3L0NeoSPKgjjSYIRkmo1jYxp+7lNftKVIwbVt
	MRHbTHwBLh7ooW/RFqWkVrn5XClGSCGhop39Cg9RYczOHBOuC+BSz1CkFAC7tcN/E9MqD0eahIy
	Z5WW7NAgf04h/CUwDfEID8YOG1pJrrpn3DD8F4Cxn7BvOpMZuFaxkDQOlHGqgHZfuvSmByDEFwh
	bB5YTrSnpUuLGnGQk=
X-Received: by 2002:ac8:5987:0:b0:560:8014:5167 with SMTP id
 d75a77b69052e-56080145361mr9323701cf.59.1797783353837; Sun, 20 Dec 2026
 08:15:53 -0800 (PST)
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
 <20261218-t2n_bringup-v2-5-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278629@kernel.org>
In-Reply-To: <sashiko-outbox-278629@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 16:15:41 +0000
X-Gm-Features: Aa3M54pWLyk52HRV54593fVCUuiLDwV_e0iXiGGLx6EpQvtSTgRc2-uTby7fUwk
Message-ID: <CADT+UeCf-50UjG+QyEOgSp+sYRNN2uWfxonynEQvC18BBjvJPA@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] clk: renesas: cpg-mssr: Handle RZ/T2H reset
 registers in second bank
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: renesas: zero mrcr_for_rzt2h entries alias SCKCR in MRCR
>   reset ops
> --
>
> commit 5738b54c66bd7f28e16a180940a7aeb997d97b98
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: cpg-mssr: Handle RZ/T2H reset registers in second bank
>
> This commit adds cpg_rzt2h_reg_addr() to select the register bank from th=
e
> RZT2H_MSTPCR() encoding, updates mrcr_for_rzt2h[] to encode the bank for
> each MRCR register, and adds cpg_mrcr_status() so MRCR reset operations
> access the right bank.
>
> > diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renes=
as/renesas-cpg-mssr.c
> > index 42236917a830e..ea593507ad3a7 100644
> > --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> > +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> > @@ -139,19 +139,19 @@ static const u16 srcr_for_gen4[] =3D {
> >  };
> >
> >  static const u16 mrcr_for_rzt2h[] =3D {
> > -     0x240,  /* MRCTLA */
> > -     0x244,  /* Reserved */
> > -     0x248,  /* Reserved */
> > -     0x24C,  /* Reserved */
> > -     0x250,  /* MRCTLE */
> > -     0x254,  /* Reserved */
> > -     0x258,  /* Reserved */
> > -     0x25C,  /* Reserved */
> > -     0x260,  /* MRCTLI */
> > -     0x264,  /* Reserved */
> > -     0x268,  /* Reserved */
> > -     0x26C,  /* Reserved */
> > -     0x270,  /* MRCTLM */
> > +     RZT2H_MSTPCR(0, 0x240), /* MRCTLA */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(0, 0x250), /* MRCTLE */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(1, 0x260), /* MRCTLI */
> > +     0,
> > +     0,
> > +     0,
> > +     RZT2H_MSTPCR(0, 0x270), /* MRCTLM */
> >  };
>
> [Severity: Medium]
> Can the zero entries in mrcr_for_rzt2h[] cause reserved reset indices to
> corrupt SCKCR?
>
> cpg_mssr_reset_xlate() checks the bit range and rcdev->nr_resets, but doe=
s
> not reject zero entries in priv->reset_regs[].  For a reserved reset grou=
p
> such as 100..331, cpg_rzt2h_reg_addr() decodes 0 as priv->pub.base0 + 0x0=
0,
> which is SCKCR on RZ/T2H.
>
> Asserting or deasserting such a reset then performs a read-modify-write o=
n
> SCKCR and corrupts system clock configuration, while cpg_mrcr_status() re=
ads
> SCKCR instead of returning an error.  Rejecting !priv->reset_regs[idx / 3=
2]
> in cpg_mssr_reset_xlate() would prevent reserved indices from aliasing it=
.

ok, will add below check.

@@ -886,6 +886,12 @@ static int cpg_mssr_reset_xlate(struct
reset_controller_dev *rcdev,
  return -EINVAL;
  }

+ /* Zero entries are reserved groups, which would alias SCKCR at offset 0 =
*/
+ if (priv->reg_layout =3D=3D CLK_REG_LAYOUT_RZ_T2H &&
!priv->reset_regs[idx / 32]) {
+ dev_err(priv->dev, "Reserved reset index %u\n", unpacked);
+ return -EINVAL;
+ }

Cheers,
Biju
