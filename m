Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312063;
	b=gUkFKnETqgQp9LAOJiPDGto5pbFG4l2eGfIuz3NiDdCY7MbM8cU8xEcsd/7+MzuGWtnI
	 sxam2tKUcl0GRSzwGiw1N0xNAgOyFpxIAPzjr+mFQttvYG+YZEo4/6nJpjRw97Z/JqILT
	 JK9tWDq1hzOvl0iQtDg5L6wiMTxCJKNKhvLCaP2eJzeDnJYBvdiX5JEkAJCczx+qkIV8a
	 v6Jl+u2BWOvsOAvqcCbgGtx6UNSihkU1nBdUEk/uIRFenQhGz1Tzgakj4yDiadvNS3haS
	 NH+whKSBxSTZEYKAN7yQfMcL6SezacCttSdH/1whF9sw8fQ29zfixM0gUIuUZK0ujmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
	b=S0g35u1PdU6p03CEz1NTH7Tpo4qJ6Ue9tCwQbcJo2Yw5LCbfY90V0ps+vce0aqC3k95I
	 lcKQ6Hkrrwr8pQ62T3MuVmcJd3Kf/gTuY8h89wZKhVcCI8xrOGFFbxs1BXi4+EyOcG9h9
	 pabOgM9JLjYc33SIZIE1zWfQC18FwuuVVQK+YQ5JwUkwZa15+9UWjNG8Aw4AImd9s1xwn
	 xAy1VXyHLdhfKU2i9ZO1eRZlTWU4NRDlM1cTbRg3FpbHnugdHYZL5+52BfsPsPQlD9jeF
	 RlR5fNNqSjiYwfqHosxJtIlq5zqgECE+30hQ5y8XpMkF8WnKAuNhluBVaPxJJ2YYCUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="SzUGx/HC";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D86606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D86606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SzUGx/HC
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b467581b98so133168595e9.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796312062; x=1796916862; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
        b=SzUGx/HCZpfiLt11dNAtdbPDVpakx+WgkkLxSoADVtxKZ8UZyhNH7Xwgg356DDh1di
         pzIVRRp5lHKYtk9SriMAzTXhab6GdnvXz9SPy0NolomO7SntiSRNQHpPZQUYeils8vkx
         Lvk4BEw5Q/7kdzQuUsPRdr3pc3tYF0Wa6ItNeqnuc6nK9t1GKr8Ua+YPUAru/CFMDDB4
         suVwSklyO2plk6RIMxSEhgALiugf/X4or/zsQnCfgacgk8c4hzhH1uEeLurSFaHv49mu
         PDN7ebsfFgFeRrt8LlC3mX/d6cpUhFqgALJr5VwajRhXMTUfCXBQyICSzhin9xytIb81
         CaAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312062; x=1796916862;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
        b=yM3DkxT6iXhHjO8+NMnnKz1v6wvWYo15NBW0ZYYRY8CVXQY2xo+XtURuAq0cMgtApk
         frZ3cTsBE6HzlBUQtaks7WJ0KzsjnS5S6OCP79A9iF9YmlyqY2vddWt4n3p1nRSXoln4
         vlFGmEDmCYecl0u3HKWrokTYUi0D31AMHIK4CWJqvRMR0xVM7IEtVePHW+sL2NjybnZ8
         jl7YaBi9csj/JJ2j4ozN3rSwAPWH9vAL830ge/PgFcsfhM0iq8byxSjwiWHB/JMyZqe1
         xWcnpxEVlUKsTQT0s4dkccA/9z8SfdaSx3f9AXLUE4OV3dvWmUXT0I1cWw0Vgz0JTnm/
         7Ehw==
X-Forwarded-Encrypted: i=1; AL+hErGbfZYJTsXPjpiZqCwh93SgdaV1XD8Mp+wZ6BFwFyiEU8JqlrpyXFJLVNQ6aTbFONzNf93C2fJsm37n@vger.kernel.org
X-Gm-Message-State: APuU4Z8owhVTU8AgOlC5KWj7YKwRjJS0oXg8butckv9rcPykH2gEO3NP
	qbZXVKdS5ijOiCrjrnm+c+IR0WRw2Evb7Fg/Vs7D98Fmi+3Td+f99Q2FP/j3gCT2pM8=
X-Gm-Gg: AZFdTZdkuIG4/F4L7Ke3EyG0J19ukWVvk0rHUQ31cUqH7prU9ZGf2p3+FESXDUzHk49
	C8Hh5en1YtE90smm3ASzHi16ob5d/mEuGNfCKot1r/l2RLrb6CqZEn/7YeSusQbdTh6Uu7Ox0f0
	TVi3yYnspDM3s9ubNAUgprTnjyVljk4FWhuC30/ghHb0mraVEIwYttcQLREQS58KK+5o+j0ju6T
	yuDC435CBKYIWWnK6FaAWT3eQ9jdqnpxWI6QaO+5nSoyVCaCfka6VnYp+64/Wfk6Uj5flUYrFzo
	JIsBWPL/ABq9odhQSvvAa8zC7ZIP3mEzLOuvNW48fY7sLMLWKavW/icDVbVUQLqqQCS7Ce4wZRK
	mFRKm7q1NoHKiIkNmPtJqbizE4FqLQcVrxtM0Xpqni8ej659fgGsUY92jaH9kWiAqM0V6f90R0P
	j+222y3KIsVytM/O+SgxJh0Ikj7Y1pdaIia+UhfWXHNBH4En6qhccVwUHDsOv9mufJ6lxn7wxpv
	KJIjfmghPiuBjVQPOse/bJgP70ye3hgYFlu5Gxf5LDQmKfQQzU8rWYe1Mvd33RtQzw3uvGcenP6
	dqFvUQ+FsKwPWE6j1XQ1S0S71BViUWMblO4a7aoZ2rnIXoGU
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr857013255e9.27.1796312061848;
        Thu, 03 Dec 2026 07:34:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm315742045e9.2.2026.12.03.07.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:34:21 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Jian Hu <jian.hu@amlogic.com>, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <sashiko-outbox-242919@kernel.org>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242919@kernel.org>
Date: Thu, 03 Dec 2026 16:34:19 +0100
Message-Id: <179631205956.3767986.11907283935334249760.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1965; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=7y/yRgq+YKjUyrMRHfuRT81wLu3jMWYNlVyMDV3ihzc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3b+/ykRcfyi3cMUzjyxZm+Co269P3uVWucAYtvvNr
 giJ+WekOkpZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRQHaGf1pbn0cL3XeN271h
 7WlPk9ebZjT93KT7h1P4+IZrQjP8tj5iZJhnbnFIpOLtjakMbvv8Tqb03Z7js1kmd6W5MX/VUrd
 nPVwA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-01 09:10:14+00:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: divider: divider_ro_determine_rate() ignores
>   CLK_DIVIDER_ALLOW_ZERO
> --
> 
> commit 4e759b85217f16d179883cd2a607d512a8a7c0a5
> Author: Jian Hu <jian.hu@amlogic.com>
> 
> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
> 
> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider_recalc_rate()
> returns 0 instead of parent_rate when the decoded divisor is zero, and
> makes divider_ro_determine_rate() return -EINVAL on a zero divisor.
> 
> > diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> > index f68216c65d3df..74ae203e5ff8a 100644
> > --- a/drivers/clk/clk-divider.c
> > +++ b/drivers/clk/clk-divider.c
> > @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
> >  
> >  	div = _get_div(table, val, flags, width);
> >  	if (!div) {
> > +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> > +			return 0;
> > +
> >  		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
> >  			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
> >  			clk_hw_get_name(hw));
> > @@ -380,6 +383,8 @@ int divider_ro_determine_rate(struct clk_hw *hw, struct clk_rate_request *req,
> >  	int div;
> >  
> >  	div = _get_div(table, val, flags, width);
> > +	if (!div)
> > +		return -EINVAL;
> 
> [Severity: Medium]
> Does returning -EINVAL here unconditionally break read-only dividers where
> a zero divisor is a valid divide-by-one bypass (such as those using
> CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO, like DEFINE_SG2044_DIV_RO
> in drivers/clk/sophgo/clk-sg2044.c)?

Looks like a pre-existing issue (that needs fixing).

It would have either ask the parent to round to zero is CLK_SET_PARENT_RATE is set
or divided by zero. Probably need to check for ALLOW_ZERO is _get_div()

-- 
Jerome

