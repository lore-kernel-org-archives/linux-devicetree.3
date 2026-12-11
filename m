Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005169;
	b=EBYoKVouisR5T4r8f3LKb8BUa58GnXkF3qbwZ7J337QqcLfSHEC9n5f4SupywPa0fBfH
	 Q7b7ul0rFerniVmH8kIgNY0a7pEsdG7QjWLVNUpQAmP1XKS15pggVdtvSddFn5KnkHPQ3
	 A7lpBk9xVBQ++DjQx6+5dWkutzNqXh9eQrswLUkgJgw8KZflWSQqs8QX4+QqnZyv2O3bQ
	 N2CNlpUuxqpDoKQ4FTHMKtOGQMcXMwgXZgF0IflxPoYTpwT9FM5naJ/N0obcbxPAn5Upe
	 yukdNYyLO2E7Zs5B3LgKnje8IQfco6T4oOCjNSD3iVQMLN/qWaWLEyL53+O5s51suCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
	b=w1bnObAsuySi+I1A5uhe7Im629RQHBqSXmoHCEfSRVph3sY5BNZV56GLSzB7PbAdxPBt
	 QBYBVuM5B8LJhIwGjVK9q7AoCIzudqrEmCGskj3DsXpeEs/HY9KzBYZVKjKilXmzsEBrU
	 t6UvI8lz4jNGW2csZbSfQEIPB7iL0cx78J2dHVa+slDfGQk1bYOlit28tNRgjjMD+uZES
	 64DZf+DCAQ14AuQtP0KOoLdMizeliKYImwWVtWfR31HAncKPmcslY9u19xthNQo1v+Yku
	 p8dBBFPCYIBARITnNONsug9mKJJh3aE3veCM/GWzGD293NxI4h1zedUh0K1cE8jvIxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UkTxuhzv;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E0F606A687
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E0F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UkTxuhzv
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559e9bf774so159901966b.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005164; x=1797609964; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
        b=UkTxuhzvYczzXU61FJHecY+Mx89ALogSMpJDg2bDwZzpgdY8YqUgFvFV8aAyg9q2sT
         7wqTD5m17gxK3JUWo5M1otMXZSkeS4kpPO3YpjH+ORQXq23tQbblveZjju9hkqR1YyOP
         pe3JXcVPO+YvbP8axUklNAG37z3rsH8XatIam217lt5UAP/IcaqD1mkVCcgsXxnxr98h
         KnxXrM+dlZ+YHwbBJxcAdEtKt5+NQONAxulwmwhvoxzj2n6f71ahiHp4cQxeHgffX9WX
         c89vhVlj5X+BlsaJjBoHp0SDI+7sTsB5iDG1bCA0wjWYCA8GZ6TSvFtT4cmOq/MXfW1d
         Hk8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005164; x=1797609964;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
        b=GfYVttv9MMPvfR24vT48L1X+zTNDA26Dmuc1oB/wHAvXo5cDAfW83Hy2g9Jx/qWx60
         PbFsf1xdPknsvCwzTHpO2zRL+amX30E6POj7Q6Rj7aSzyHLAaINV2cJMzEXLB9VffCR+
         mX+edCnAqDXfSewbGeywswR8y3/LcFpzOj4IYOt0tpii2m039LR2G6SkyO48l7gS8o+3
         pTIZqQiotPjvC7xRs33BE8LR6DJ6FDL77OI5PlQ+TrZWvr25X42BFMog0gnFAziU2NgK
         vJE2oXC2lIlIgnnOJArdChtUSbVguBpQ2eXbkCP14ncA6Ovi2Qa2uheJyY0KTnA66ZWc
         Q94Q==
X-Forwarded-Encrypted: i=1; AL+hErG16V/N8jjmhK+H8A4biw4UX7tDFQm+8c+1XSlgEVePr4oldtYls2OavUMo0QaInwrgTwf5w1BNwnD+@vger.kernel.org
X-Gm-Message-State: AB4q+uETsfJp7v0PE7WOe/YIb3uWzx7b5pCtshKz+LRu93YUrWxsVEoA
	3bQqYDdUWn7hsK7lfewBRQ+Lwx8+Camjf9epIiVg/Oj8PFqLKdKCUn1uRWbUMlTBcpc=
X-Gm-Gg: AZFdTZeYgXv5nYXSW02ElsCc019s6jfQvBYOnCURlZJuwSnSOTzI4hGezoVkpFoWJkA
	xc0NfL5mI0qlR7LbNxmIO0aFhSX4J6GQ7pZX81sgkn/ok/UC5OP6xMBUzOdIbi622+NlgYKxM6x
	pRIr+LIKtlOeF2wyHvufnoRHDAQ1fNzZvnPjgc96ueT+51QXyMnzNRTlByXAvk49eu+mAq+3Hqy
	4yUa0Nd427drvybe010Tnzz9iq33Ou/+0H/+T54w8CcPfF0RrRiFdf/rvVN/tuTmckv59bbOOoK
	8r4yOapq3/G6fmdyzqTzUfmzIUhhhTABgAZNWiuW6gJ+mfDFS2PUArpww8pP+9e4MiNPNlcop2y
	RrpcPn36R4wUzNj4qB1dq5eYneHk0ih9eQsXvUezeOhLE20P2vLPOGzFASfpCQ8d6vIPY3RqTVK
	Htp4ARJdRfWtwmvdTOL6rWzXF69OR9vHHkTbCO6zkHQ6GWX3tbo1OLxspFxept2BCN0UXbmJNBN
	jvjh6C5MHN8dCogLHhy+fgHS8nEi6I5iHMmJ7lAvAeydfiOpSfQRt2ENNSTIyipPG/xIXfzG0CU
	DTGRG5loO+vztLKIEuQM16iFm/xQ50D1V8VY8j075o7P1e8G
X-Received: by 2002:a17:907:db03:b0:c50:79a1:2a9f with SMTP id a640c23a62f3a-c55d11f18a0mr226047466b.38.1797005164253;
        Fri, 11 Dec 2026 08:06:04 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3496sm6045631f8f.18.2026.12.11.08.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFT v4 02/14] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Jian Hu <jian.hu@amlogic.com>, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <sashiko-outbox-260948@kernel.org>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-2-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260948@kernel.org>
Date: Fri, 11 Dec 2026 17:06:02 +0100
Message-Id: <179700516262.4130260.2312329649953194583.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2436; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=tOa3oVuwdiBkydvmVBXcp8sZarOgKSQfDb06nCFFHv8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lnOt/8orjYTz5suZFH3U3NJ8g+3ssmrP/NNdmF3v
 P9P+rh4RykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbyW5KR4WF1RftkOZkggReG
 7BkrmyKLvl28dNn2yE3tKdNta3QsbjMyPOqeIdl1LmRfkd5RxkW1ITnvv141lX7ZYCrWt7Sh6u5
 SDgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-10 11:50:48+00:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] clk: divider: divide-by-zero in divider_get_val() on zero
>   recalc_rate
> --
> 
> commit 24f67a187b3a43bff680836b43f4d947d5b64bf8
> Author: Jian Hu <jian.hu@amlogic.com>
> 
> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
> 
> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider clocks where
> a zero divisor is invalid return 0 from divider_recalc_rate() and -EINVAL
> from divider_ro_determine_rate().
> 
> > diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> > index 731eb00f7bede..cc9f5cc67d4d3 100644
> > --- a/drivers/clk/clk-divider.c
> > +++ b/drivers/clk/clk-divider.c
> > @@ -152,6 +152,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
> >  
> >  	div = _get_div(table, val, flags, width);
> >  	if (!div) {
> > +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> > +			return 0;
> > +
> >  		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
> >  		     clk_hw_get_name(hw));
> >  		return parent_rate;
> 
> [Severity: High]
> Can returning 0 from divider_recalc_rate() trigger a divide-by-zero in
> divider_get_val()?
> 
> When clk_set_rate() updates an ancestor while a writable divider with
> CLK_DIVIDER_INVALID_ZERO (or a writable divider beneath it) has a zero
> divisor, clk_calc_subtree() stores 0 in child->new_rate and
> clk_change_rate() then calls core->ops->set_rate() with rate == 0.
> 
> clk_divider_set_rate() passes that 0 directly to divider_get_val(), which
> does not guard against a zero rate:
> 
> drivers/clk/clk-divider.c:divider_get_val() {
>     ...
> 	div = DIV_ROUND_UP_ULL((u64)parent_rate, rate);
> 
> 	if (!_is_valid_div(table, div, flags))
> 		return -EINVAL;
>     ...
> }
> 
> On architectures that trap on integer division by zero (or with
> CONFIG_UBSAN_DIV_ZERO), this causes a kernel oops.  On arm64 without UBSAN
> trapping, div evaluates to 0 and _is_valid_div() accepts it when table is
> NULL and CLK_DIVIDER_POWER_OF_TWO is unset, corrupting the divider.
> 
> Returning -EINVAL from divider_get_val() when !rate (or !div) avoids both.

Yes I think this the proper way to deal with this. Make this a separate fix

Fixes: 9d9f78ed9af0 ("clk: basic clock hardware types")

-- 
Jerome

