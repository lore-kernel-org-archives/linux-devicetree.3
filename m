Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130973;
	b=iKf5Otxjqt14kdr/khGpGxHXUgWquA3zuhf1f7/lpeHWPD858zuruHlZ+xnx/zTpKfb3
	 yN11sFMMXmNd8Woi9LrAcFN9QMqFXjyOrmik4twA2s1zwArvcRV0VlkKNFQK1INa9dQcg
	 m/uKWNneZ0JewTHRNJlawVRRCvc7t6XBX5Y81Njc3uej3cP5GyCGXYkOUMZjr2cixn+A0
	 6PeY++j04i6HCkVrLD/qLLDlAqKMcLxVNJU4DpMRCNp0ZQwohkuL3fjUZ0IIxEu26KABy
	 fhfl5xS6GoPxW0sxqANLeb143guCcNI5e42X4K8xFJ7nFEJjbtmZk2123QL5CNQRnNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Oue6WrLNY+1atY0uh9AFbKFcmTMgvmyazSPVBJoBKBQ=;
	b=n4iTBlKizVsKLssDyki92EYwNQnmIlHmUtkZjVMPKtMbaQpO3nxB3oBglxEus2IHIa7O
	 YAqVDQtYNfNUixML1hmD9cKjyXR3ERsJhbWbfH9UyLGmWVH7NFXNPc5j4dCDHQg4irWMc
	 ggZUf7by+k35aXqBXqNlQbIahamqMV456TVMoCy1KYivWIr8Dq5uqXGeWJSt8e0YO3i+Y
	 auYgglNkP55dC8FbjqsNCc4jLmowGwTWYcaLF493mp0iRKcjEhljv3pEAmuAtoG0e5EBq
	 tPYqf+R30KzimQy9MqmkzJ/lunevU8Wm6MIAcGbN5pq+4gxVXsmPiazC9cc3uKbFhWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XKshC+NE;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C361606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C361606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XKshC+NE
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso83685045e9.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796130970; x=1796735770; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Oue6WrLNY+1atY0uh9AFbKFcmTMgvmyazSPVBJoBKBQ=;
        b=XKshC+NEGtdo3RV4ME0wjwxtE2IgsmNAIUbF+lagGqJaxT9uFzq1zntDl6c5YvXj6h
         QBMOPfQa47oCCe9hpPxGT48388mIAmVBxwAV0nEtEgPnQUMUpIKZmEs381D+gZ+uMPul
         mn9pM+gVCkcQD5N+DF1wttl8kz4DbduG04Yhr/nsJGtAVeglmqnSev6Of/dgUAkLrhUU
         NChbOkkcCZ/LdN7rxBPkpKe1AjH22d/0kbVEceIPFkU6GPJYMJlGgF7ANV3z6v2QkXgc
         t8NXUGKvUzaRsRjDAPY2gtvLicdQY6eDQJqfKP6RoeXHFak5JbokK/fJ9Cq/6a9CM/hh
         e1Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130970; x=1796735770;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oue6WrLNY+1atY0uh9AFbKFcmTMgvmyazSPVBJoBKBQ=;
        b=aseK9maor33bsVEsv5sWwybFpWvCgblirB4cUCKqC20elu1ctSuW51mw92LOK1KdJv
         8Kooy1YU4QaTchrJDOhPSo3Az3O4Kh2fvFrk8cDmzcVi5/Mszy4zxkT/a0kp834YFE1g
         qy6z33IwVoMxjiruHBM+n7Obv9j43JdCxGymyWnLr15ZnXv54GJ5EtoCQsCUNH5z5K4N
         9/PDAQHxBbOt/vsj3lU45rkvw9AWUk7u2DrUuw5EpfbyLhtz/d5ZeGa0vCNxCJFgX857
         qbfaBH35pgmhN1yz/x0nrcyomFIQXxaVopmNay3dquomLMy5L7A+iko+9BIMtpuhdieT
         d+EQ==
X-Forwarded-Encrypted: i=1; AL+hErFJg4BivR1ofakfjxQH2nxmWedmNRCprmkQDcJWMmU+GCkf+OSwa8GIb8HSONyRlVv8er0YDEQEgz0W@vger.kernel.org
X-Gm-Message-State: APuU4Z/mtfI8/8+8PkbATN3HWMOl3EKUNCnas11ASX0MaB3zM91ZoPTb
	8DF//32e/3aCoeBR4Nal/W6hFb1M5AKr1RGJHx8+CEfGUWM2ThnuZ2yd/sH2FJ2HiVY=
X-Gm-Gg: AZFdTZdBcrsxSWLBxdcN7cOh4OhM2zEIwqG3xCgfXTCIOmI4XbHGiln0b9YTHyg/+9p
	aQ2SoXmS1yJhiKylTMh4SwLOrasCrPXYDO/8nNJGPY0EJuuLpNEOgInoEYo/jiVoOCKf1ZUxb38
	sQLNplBLi3UN4+N2kfxJrD6FGD72ahKBSle3VJoEK5/OwCG+oiBI3OW3fOa7tgAa1a5XgCqEA8u
	solut5j1B5rwe0GZAmSpzOgFooRY9VhOI0OnCCtAo9SOAH5t0CAlC5/ffk5uw/oRLm4wv23OaPa
	OJEGJ8tfTT/pvwlfcHa8DAXk/AwjKxZDUiOzNroEg6j0bkCFlaSiPXV3iUdR28jLP9eTOz9A0KB
	yjnHdUdiTEBOarGhyYy3vgoJU40oE72dQZxu3gfTkhCXvdILU7RirkB+10T/pUs7+GfCfkxoTyy
	gRQhXAxNyvKgNEYF44vREfwOAWF6TT9Cra29pYAV4tfHtSP4Nv6R0JZ6FO/pTLPaP2Qv9tQeM+X
	f31t27XHlZ6Z0eUrHL1d8Z+6q7T8bAm74Z1X8hocLcjjVm4VtTZ8sBzlmdxTnVeqzMonjrTN1pL
	yesqVa/f+Apf+b9eaLcp0Ws216nPOYwVEGylDQdcxPNlLgKvMZ2Zr5tbVlQC0KASVZ2ckITZnmd
	+QZFl+naclK0=
X-Received: by 2002:a05:600c:19d0:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbc483edc0mr131237525e9.4.1796130970401;
        Tue, 01 Dec 2026 05:16:10 -0800 (PST)
Received: from macbook (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1058738525e9.3.2026.12.01.05.16.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:16:09 -0800 (PST)
Date: Tue, 1 Dec 2026 14:16:06 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: jian.hu@amlogic.com
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH RFC RFT v3 13/13] clk: meson: pll: Remove the dedicated n
 parameter
Message-ID: <aw7E7eNBSLZiezDu@macbook>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-13-f85a4460fd80@amlogic.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-meson_refactor_n-v3-13-f85a4460fd80@amlogic.com>

On Tue, Dec 01, 2026 at 16:56:26 +0100, Jian Hu via B4 Relay wrote:
> From: Jian Hu <jian.hu@amlogic.com>

Hi Jian,

> The Meson PLL framework models the PLL pre-divider (N) using a dedicated
> field in struct meson_clk_pll_data. Since the common clock framework
> already provides a generic divider implementation, there is no need to
> keep PLL-specific support for it.
> 
> Remove the dedicated n parameter from the framework and simplify the PLL
> rate calculation accordingly.
> 
> The parent rate is now negotiated on every rate request: the middle of the
> multiplier range is tried first, then the boundary the computed multiplier
> overflowed, and the request is rejected if the multiplier still does not fit.
> 
> The PLL tables are arrays of struct pll_params_table entries, which only
> carry a multiplier now that the pre-divider is gone. Replace them with
> 0-terminated arrays of unsigned int.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/axg.c     |  10 +-
>  drivers/clk/meson/clk-pll.c | 241 +++++++++++++++++++++++++-------------------
>  drivers/clk/meson/clk-pll.h |  14 +--
>  drivers/clk/meson/g12a.c    |   7 +-
>  drivers/clk/meson/meson8b.c |  58 ++---------
>  5 files changed, 150 insertions(+), 180 deletions(-)
> 

[...]
> +	/*
> +	 * The pre-divider is a regular clock now, so the parent rate must be
> +	 * negotiated. Aim for the middle of the multiplier range first, so a
> +	 * divider parent, which can only round down, still leaves the
> +	 * multiplier within [m_min, m_max].
> +	 */
> +	ret = meson_clk_get_pll_parent_rate(req,
> +					    DIV_ROUND_UP(m_min + m_max, 2),
> +					    &parent_rate, &m, pll);
>  	if (ret)
>  		return ret;
>  
> -	round = __pll_params_to_rate(req->best_parent_rate, m, n, 0, pll);
> +	/* Parent rounded too far: retry from the other end of the range */
> +	if (m > m_max)
> +		ret = meson_clk_get_pll_parent_rate(req, m_min, &parent_rate,
> +						    &m, pll);
> +	else if (!m || m < m_min)
> +		ret = meson_clk_get_pll_parent_rate(req, m_max, &parent_rate,
> +						    &m, pll);
> +	if (ret)
> +		return ret;
> +
> +	if (!m || m < m_min || m > m_max)
> +		return -EINVAL;
> +

Doesn't the m > m_max check prevent the upper clamp in
meson_clk_get_pll_range() from doing its job?

I'm asking this because on S7 GP0, a 4 GHz VCO request used to round to
3191999909 Hz while with this v3 I get -EINVAL on the board (I have a
test for that since my work on S7).

I think it also affects the output divider because comparing the
callbacks in software an 800 MHz request used to give 797999978 Hz but
now rounds to 0.

The /1 and /2 candidates need a VCO below its minimum and /4 asks
for 3.2 GHz which previously got clamped. With this v3 none of the
candidates work and the same happens at 400 and 1600 MHz.

In theory (and on my tests on S7) dropping just m > m_max restores the
old results in the fixed-parent cases I checked. I'd keep the lower
check because removing it makes an S7 GP0 VCO request of 1 GHz succeed
at 1608 MHz whereas it used to fail.

> +	/*
> +	 * -ENODATA only means the multiplier was clamped to one of the range
> +	 * boundaries, which is a usable setting.
> +	 */
> +	ret = meson_clk_get_pll_mult(req->rate, parent_rate, &m, pll);
> +	if (ret && ret != -ENODATA)
> +		return ret;
> +
> +	req->best_parent_rate = parent_rate;
> +	round = __pll_params_to_rate(parent_rate, m, 0, pll);
>  
>  	if (!MESON_PARM_APPLICABLE(&pll->frac) || req->rate == round) {
>  		req->rate = round;
> @@ -270,8 +305,8 @@ static int meson_clk_pll_determine_rate(struct clk_hw *hw,
>  	 * The rate provided by the setting is not an exact match, let's
>  	 * try to improve the result using the fractional parameter
>  	 */
> -	frac = __pll_params_with_frac(req->rate, req->best_parent_rate, m, n, pll);
> -	req->rate = __pll_params_to_rate(req->best_parent_rate, m, n, frac, pll);
> +	frac = __pll_params_with_frac(req->rate, parent_rate, m, pll);
> +	req->rate = __pll_params_to_rate(parent_rate, m, frac, pll);
>  
>  	return 0;
>  }
 
Ciao,

--
Carlo Caione
