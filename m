Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335203;
	b=MAD8lOoxSw6I3Z65GqedLX1rQxicu4P6XV2VQWBYbunumXOjFZakO6Sy8opm+2FJ7vn3
	 FIrufSh5+r5nCD03v7OeC5zVh4b9vEPeHmj0coonAwD5rhN+y+z8m5qlrLeoGj6tHkL72
	 /C74WI5J5CJh55HU9stsgUIT9kiq/icicFDMntHKu4+52eWBp89wMdY4wDxtbSQrnQYYo
	 HqZ1zFeRmdDBeMe+tusAoLZn7h9u8AHNhKoDiTyZTONAmnRlGjOCXyOptVkhUtfH3mJ49
	 Y3WO/FLzUea9LAD5QWWf985ho0cZnQZXDptMvnxpghEEpmAhCEt69iy3HIpRTiH1AqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
	b=xIuMJWrjVh/80AeAVEIiJnwDqNIbKMjBAIDlCrrq/6AFGWJdlHHRrw3eIWEsa+PPDVZB
	 Z4z/m0RjlWug8ORLAj5ow8k1v6HznzeAz/ZEoEReY/ASfXxaAS6aVX+SbLkyP1m0GtfTW
	 m//qUL+hZgrCDSZcIhs86dhdp34o6AnAWZtvfOU7gcZOmmDtSe1DyJ03F9122yQmmoYpk
	 gb0OUXTcnEqT3dvI4OfJ2DT60T92FqRWhd+l+CvytS3fJZx5GBT+cOhsxzFNWW5n/wthF
	 p/4xJfkdbV3WW05bP/CbykCBr4mOzgYxHjjXNWa38prN7PDBwiq5xOrngr5T6kHQ8Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SO+XC/wo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD418606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 22:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD418606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO+XC/wo
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso1681625e9.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:00:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335201; cv=none;
        d=google.com; s=arc-20260327;
        b=nHSxJxij/dACaxAT9JBlSankmKiaRBAg2EretYBLqoLLn+iKRhxOb0mDirMJm3EWHa
         iLAg6x6G7RwYvAVSPAd2uCuCW63PS2R+iTNGCG8NDEUZzmb0G2GWmJWDI35xlQazYEeX
         xVyVNIS4Os7ofeV0dwbeGSspvzUnVRzCpbJq+Q0mLigsqs7BC1o2BYJ90RTOaOSkYBcP
         HM+vBstxgWNSuFxz2HV718KDZHLoRWmjZyJ5w3zrY48BQowNUlEHjt1fkPCxe1d1i2g1
         b8zDcVcNcCipSxDkqes2lgsA5b67yBeU/eGVMAWN4pnu69QzrTOn/IfhXs40cgvgkVly
         i30Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        fh=5KD6MMjjFywxPKrXbR5HtYP1TIAzETObrgJff6p/yVA=;
        b=UUBhZdOqWhQTaKYTPSOp1DkXD9kb4IzFC6l85BBIHLyXmCfH5earMLhRzUyomhFggh
         BcaUXEIS6UcmdS7SaydSyvQ1HbZ/O1DAiIVPmEaFqQp/nD8ymGfAs65D6rKWgjSvihKY
         47DPaXi+T0PqikyAJSQBordejHYEYDvZtnJW4R7nvCkn5GcoZQOtVHTsA0YDBKp4+y7a
         1PgcxnKLz0dsQ5ydo40SfgiHr2s5Zbiw8PRabCVa7NabCePktwDSbhqbgwtWNkCAhzE6
         neyWAR79hruuf4Ge3/bptrN1ZPgEeiosEzcPkuVRrHXqbGElh+zjzzN9hvZwK2+unI9T
         0mKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335201; x=1796940001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=SO+XC/woz6FPWwQr7o0Rt5US5UU5EePawR9dViqJ7UQVyZiGIzn1NPRCK/ovK7/axa
         yueDpEu6lmbxr2AsAxPRKPrOt08J/bRe+LAFjSJWIUW0m24u9TmeH0HyXWZ7GwXP5Hkh
         oAn/OGHEvyKoDPW9LpF3fmFGzKKR61qDWgmt7hvKUNL7pksM4akxaQLIKgPXzcomzT+W
         u3nQwkE0F48QvhBpcfHFnTSCr9kZM9hf6Qsvyv3z1aQ+Y/wbWFBMrFsachC66b61sRIf
         2coM74c9dc03uu5+ecB5AKAW+reHpDAiEKR71egiCyTaaDl/l/NQfz5xatcD0xPbmeGp
         zlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335201; x=1796940001;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=hyngrtAbinrPL6NJFUQDpgeGjmExCRrI8/P1bicxPXlpNXe0G/2bJQ1uwmhnq3MuV4
         wezirGRCWVCaettUiMHpPk2WwsrzMko5YfBdK9EwfidW68umz50w0F+OWGJtDbD1jT5S
         1z/zPLCuseZGTUsHTXgMEbFVxPXnK7iVoaslQ77YhhUt1YdYlpQtAwNZRGZtiEylTyZo
         XjwEmMvTgi0E9gb0439iEUuUobqoAyX6tqOfA+yopDrFAZTIV7DeFU3MMmleYMgnslWy
         ylEjHehzuqSfBOkneFCYLfeQ/DXn9auXpvxyvVRe9OGH1MggQnW5zIn/Yj4lqvTVE0wr
         TM3w==
X-Forwarded-Encrypted: i=1; AL+hErECqA+9gnb+XFrPx7NBom7jGiiksI8e3txhCu10iDsjzey/T/QN+Mb0x/yV6OqID5qiEh5ULm9eyZ8R@vger.kernel.org
X-Gm-Message-State: APuU4Z9yUvZugSeX/jRcBy0WHC4cbYJ/ylktcLrkM/wwQFgVj0uCXp05
	sIrF6hlv6KOG9lejqrolsZGkGv7ola0ddN0HUa2AfBvDdjPJQXAF7nP/EbHtL73/7PcImV0g0Do
	e/RqlppuGBfDG3bEXdoEqm8oBUETjU5g=
X-Gm-Gg: AZFdTZdcGcquDDWpA7UolNe+u9SS+lYHZrBnO95rWXt3B8DxaOmKyrdKXPACOx4RK6b
	qtfbTEKZnPbKJPzr4TC9kNKAQKby+iRl83pmLmj7CI0AushxBDIqGat0Mi50IrTgUuRNMsFwUPG
	RZ2rhnCjKvQcuT6q9hwH6l1gUY6heTQziWyhjv/wLsA9D2Cljzi9PQdjlbA7efnZokUqEo0tGD1
	G5C0URYxG3lgq3SuOFCUfKgbt1yyodVsWPzVhQCoyHXdZuCESZOgNxyW7wIsWogwKn5EhG9M9XK
	x9ty/nsmYcuG43jdEZB5HIZhZmgOl1LdTINBkwyJxvJLw3FaubQeyOGDJmqIVFDpY0yvnhADucs
	qEidKgt0E8hhFVdnQ9KQPdmUPjrabjw9oTwUufyR8g4x+7rWtEn/cj0G37g8VR8qrii24zPNo/R
	ZgNYFTaZNziUh2l6lUvhhIls5k4fE+V+CFdCsOJbNLkvy4qyKfO8+pEgFKtlQT
X-Received: by 2002:a05:6000:4710:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4d1eb7d82d2mr321856f8f.51.1796335200934; Thu, 03 Dec 2026
 14:00:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 21:59:34 +0000
X-Gm-Features: Aa3M54qD_CxVvmw0AHoZdqUxi5ZLdWdL4ForZva-rvLBDRdNEIXYJknUSofH740
Message-ID: <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>, Guenter Roeck <linux@roeck-us.net>, 
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmail.=
com> wrote:
>
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Hi all,
>
> On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> located in the CPG/MSSR SYS block rather than the watchdog register space=
.
> This series exposes those registers through the CPG/MSSR syscon and updat=
es
> the watchdog driver and device trees to use that interface.
>
> Normal start and stop operations use the syscon regmap. Since the watchdo=
g
> restart handler runs in atomic context, the series also adds a lockless C=
PG
> helper for restarting the counter. Existing device trees using the separa=
te
> WDTDCR register region remain supported.
>
> The device trees for R9A09G077 and R9A09G087 are updated to identify each
> watchdog's WDTDCR through a `renesas,sysc` phandle.
>
Gentle ping.

Cheers,
Prabhakar

> v8->v9:
> - Rebased on -next due to devm_kzalloc_obj change
> - Added RB tag from Guenter for patch #2
> - Dropped WDT driver patches as they are now queued in WDT branch
>
> v7->v8:
> - Dropped patch "watchdog: rzv2h: Drop enabling clocks in the
>   restart handler" addressing Sashiko's comments
>
> v6->v7:
> - Added a new patch to introduce rzt2h_cpg_wdtdcr_count_start() function
> - Added new patch to drop pm_runtime_resume_and_get() &
>   pm_runtime_put_sync() calls while accessing the WDTDCR register.
> - Dropped propagating WDTDCR access errors.
> - Dropped converting WDTDCR handling to regmap as this would require
>   resource address comparison to get WDT index to call
>   rzt2h_cpg_wdtdcr_count_start().
> - Made use of rzt2h_cpg_wdtdcr_count_start() in restart handler
> - Added if regmap is available, use it for WDTDCR access
> - Updated commit message
>
> v5->v6:
> - Used pm_runtime_put_sync() in rzv2h_wdt_stop() function.
> - rebased on top of next-20260922
>
> v4->v5:
> - patch #1 is new addressing Sashiko's comments to avoid potential deadlo=
ck
> - patch #4 is new addressing Sashiko's comments
> - Dropped checking rzt2h_wdt_wdtdcr_count_start() return value in
>   restart path.
> - Handled the regmap locking in the driver and introduced nolock
>   version to be used in the restart path.
> - Added review-by tag.
>
> [0] https://lore.kernel.org/all/20260817192540.423994-1-prabhakar.mahadev=
-lad.rj@bp.renesas.com/
> [1] https://lore.kernel.org/all/20260814191415.2110732-1-prabhakar.mahade=
v-lad.rj@bp.renesas.com/
>
> Cheers,
> Prabhakar
>
> Lad Prabhakar (4):
>   clk: renesas: r9a09g077: Add helper to start WDTDCR counter
>   watchdog: rzv2h_wdt: Add syscon based WDTDCR access
>   arm64: dts: renesas: r9a09g077: Use CPG/MSSR syscon for WDTDCR access
>   arm64: dts: renesas: r9a09g087: Use CPG/MSSR syscon for WDTDCR access
>
>  arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 24 +++----
>  arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 24 +++----
>  drivers/clk/renesas/r9a09g077-cpg.c        | 35 ++++++++--
>  drivers/watchdog/rzv2h_wdt.c               | 77 ++++++++++++++++++++--
>  include/linux/clk/renesas.h                |  6 ++
>  5 files changed, 130 insertions(+), 36 deletions(-)
>
> --
> 2.56.1
>
