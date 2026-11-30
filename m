Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998728;
	b=DL9Bz5d48xQcqRL2C2L+VTVT2IkPDBoclJ9bbQlohM7gKxi6hV49iI77fVnR+H/I3KLM
	 MQRjTWjUwQUFNP5iLs5PvqhoTrz+NjwRxopPvjM6xqu/BSXlCZoo7tIM1cPlg4IDhZ8Ur
	 82egTF1AUvOZ+Hvv1nLjtJN07IOxPjT8dIJXcSW6reHUt34QDgFl+ZqoCfODg6d58veHT
	 nUBa5b/6Lmx+iW2CqtIRXWsThK1xjgvoyzyZ203iglEwlpAV48w1lfcq/gtqAoCyg2Yb8
	 K0clbgf509YTQGcyRRTmZXzWR5Bs9yhAqZBDdWRUhtX+l5dEQfudj3J0Nq25BVPCwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h61+6NXfVzfmubiopTJKKbuKAljTVR7CN8a6TVBpqnc=;
	b=ZzW87/ETWCJo+N8ulfo8dp1+AGn4ziHChf38AJGBQ2MywiAkxSBNPHeX0xYpI0nVdowD
	 jdKzMrstT+80GfTr05d9IgGpSNRYyIxQBSjxtPpVOnTU9ZRAhaBCQJ2Z1gfcvE+cbcy/F
	 D9lckKBy4mYx1S78U2Cyddm8eBftOiACvBHLIeAcB8rCyWwBZie88izOIKYnrmj1yucKC
	 FqYnAAIEjHA+mumeGROS6YkeTwbcBwz2RmLHsrJyIJL5hTol4TZaXVZu0vVq6rUweMh/e
	 mHktpX/0XYC2S4t1iTE03Xqe77vyCDkeNhQ/MvhAAPpAdRrPPRgJezKuYkyB6kMksQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1pHJM+L;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055C4606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055C4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1pHJM+L
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4aa5833c263so9575852f8f.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 16:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795998726; x=1796603526; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h61+6NXfVzfmubiopTJKKbuKAljTVR7CN8a6TVBpqnc=;
        b=e1pHJM+LwqXZJlKjIobsJielQpgTlT7n/SX5vqnqWg17kK7I4kkoYob8QHuVAi2jSG
         IQ8NFk9ki2KPgrOmK4wZGoB7KzuI+ccCLPdiEj53XtBZ8UMoMyiZk1JEG5dyfBgYUavk
         /6pi2DFuI+1CB/mxSltJJqB+fViuTV2KE3/3OgCTowU722+SiCkyZ6ZTjBWtcmKec/Jp
         Rs8U2ObbiNvHm+a7OssV1+h0wWKKi07z9gsqTqE721dB2pzdz9mPR2sTsKD99dkbuN8B
         lTpHKH2r4d5gnrn6hbe1/wtNFhSAxvo93sJQPV7foZINJCNRLSenZbTOFQZYXscFT6AW
         +faw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998726; x=1796603526;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h61+6NXfVzfmubiopTJKKbuKAljTVR7CN8a6TVBpqnc=;
        b=aRHXHRo2YjVtXXYX5d57F+d5JnL0mDYoWfFmVeXcYTHkmGfTloEK2y1sPyDCXAwB84
         MyN1SbXe0PnedFu8FaLsW3pIpmhW2Demn+wsvencTg5aINNv0Vo6PdCIuLzs4GEYvwCk
         Yn2i04/UzZbiIq4jnbEQmwknPTCZ0Yp9O+NwofgU5HEEsyWMGSZybZlUeAfpG2qFOvXB
         g1XgdVbXXvN2lvk/PoEgJBWmznR63LeK/8KZx7PE4NeTxi9+JoW4qVMvvbXMVSX5l/Bo
         96XuDzdmHvrntUawk0RkKRKugF67cXQ5smaxn7BuhuKe5N6lzIknN5qg08/lf/Gb2BG2
         CkZg==
X-Forwarded-Encrypted: i=1; AL+hErEuT7Y+y69YWkYqhuBYxZDMU6Si/j+yO7c3TUldLkKLeF89ubAaiRccVZZWJDU2m5kqTRC2XDTmJKRs@vger.kernel.org
X-Gm-Message-State: APuU4Z+QGxsdGaIGxVjCSXxewrI8sFMxEQD9QXMFpuZnYiQeBIEx+OLg
	W1nlP6TuKb37CXCAZZfyGQ3IQzmpHV79E/KWc7AY31BbLlOK+4PQld4F
X-Gm-Gg: AZFdTZdd7iDr82Cdn+CuX22NsabMUKJAuhiCGsdrcHwUAHrxAiye0FjUOsMSFhNlUTk
	2s047o2y6SI/xAUkniilhWz+vWGa6Yo803MCONyNlZ0l5Q3rZq5qQWz+0XdqONPV0atxM9bM63u
	C7noRZwtoSn8nWRUEhouTwlrh7wScrJBUuPm26xn9YQXg2yJRs1/LQ1ELOqbM5tTRS732ytWwe0
	Zda/6DZdzscGzP6g73PBSSUz4j4Ee/1pKp+9lA+Cf2OqqdsxoKgFGJWDqNNAKhTsB6WYdwH95h1
	tJMVrCEd0Y2rF0HqrVHbgA9H+XdiO2g6FcugR7VoYx/fEIArt51YLif/ClkrevZRMj92s697+DF
	lt1rvnuYO2zy6wI+8v/NSpwRe8GugPpMm49ATSyHfv8sCWdrHkz0ygvVxLaHlESUjQUrUdKtnR/
	JsUgBb/VR1gN58OJjBTCEguxPf7b18iRLUMbvPwqyQ9KKR5v+t2cyqxxHhOZfF+VkhHiUKNyaDS
	NvE8/R5V8eehszEIeqth56tQ6aQ0mQZH0ma5ubxB7kh2+b4DHChkKx3D6Cyg96iw7AK9oal4xXZ
	UnnsyKhgh11XTftndzWR3JM/9X2PWbdTwUQFQzZsMZiDUHb556rS+Lgv4YxJJ05RCuLdfbyJZqa
	82NYo4XS6zc7OOa9d
X-Received: by 2002:a05:6000:27c9:10b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4abb30b85e2mr45905761f8f.30.1795998726215;
        Sun, 29 Nov 2026 16:32:06 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm67021140f8f.59.2026.11.29.16.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:32:05 -0800 (PST)
Message-ID: <6b0cc405.f0979b8b.82d75.69b8@mx.google.com>
X-Google-Original-Message-ID: <awzD87BFOExzRHre@Ansuel-XPS.>
Date: Mon, 30 Nov 2026 01:31:47 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 4/5] clk: en7523: generalize register clocks function
References: <20261121212738.170775-1-ansuelsmth@gmail.com>
 <20261121212738.170775-5-ansuelsmth@gmail.com>
 <179599621643.201962.10048110742781718297.b4-review@b4>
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
In-Reply-To: <179599621643.201962.10048110742781718297.b4-review@b4>

On Sun, Nov 29, 2026 at 06:50:16PM -0500, Brian Masney wrote:
> Hi Christian,
> 
> > Airoha AN7583 SoC will use the same logic used by Airoha EN7581 SoC to
> > register clocks. Generalize it to register clocks defined in soc_data.
> > 
> > Add the clocks definition in EN7581 SoC to support this new implementation.
> > 
> > Rework the .num_clocks value to declare the number of base clocks and
> > increase internally if PCIe OPs is_enabled is defined.
> > 
> > EN751221 is updated to address the new num_clocks meaning.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/clk/clk-en7523.c | 29 +++++++++++++++++++----------
> >  1 file changed, 19 insertions(+), 10 deletions(-)
> >
> > diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
> > index 280918ec25e3..d2cc25f30561 100644
> > --- a/drivers/clk/clk-en7523.c
> > +++ b/drivers/clk/clk-en7523.c
> > @@ -147,6 +147,7 @@ struct en_clk_priv {
> >  
> >  struct en_clk_soc_data {
> >  	u32 num_clocks;
> > +	const struct en_clk_desc *base_clks;
> >  	const struct clk_ops pcie_ops;
> >  	int (*hw_init)(struct platform_device *pdev,
> >  		       struct clk_hw_onecell_data *clk_data);
> > @@ -799,12 +800,15 @@ static int en7523_clk_hw_init(struct platform_device *pdev,
> >  static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
> >  				   struct regmap *map, void __iomem *base)
> >  {
> > +	const struct en_clk_soc_data *soc_data;
> >  	struct clk_hw *hw;
> >  	u32 rate;
> >  	int i;
> >  
> > -	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
> > -		const struct en_clk_desc *desc = &en7581_base_clks[i];
> > +	soc_data = device_get_match_data(dev);
> > +
> > +	for (i = 0; i < soc_data->num_clocks; i++) {
> > +		const struct en_clk_desc *desc = &soc_data->base_clks[i];
> >  		u32 val, reg = desc->div_reg ? desc->div_reg : desc->base_reg;
> >  		int err;
> >  
> > @@ -1246,7 +1250,7 @@ static int en7523_clk_probe(struct platform_device *pdev)
> >  	const struct en_clk_soc_data *soc_data;
> >  	struct clk_hw_onecell_data *clk_data;
> >  	struct en_clk_priv *priv;
> > -	int r;
> > +	int num_clocks, r;
> >  
> >  	soc_data = device_get_match_data(&pdev->dev);
> >  
> > @@ -1256,15 +1260,18 @@ static int en7523_clk_probe(struct platform_device *pdev)
> >  
> >  	spin_lock_init(&priv->lock);
> >  
> > -	clk_data = devm_kzalloc(&pdev->dev,
> > -				struct_size(clk_data, hws, soc_data->num_clocks),
> > -				GFP_KERNEL);
> > +	num_clocks = soc_data->num_clocks;
> > +	/* Num clocks are incremented by 1 if PCIe clock is supported */
> > +	if (soc_data->pcie_ops.is_enabled)
> > +		num_clocks++;
> 
> Why can't soc_data->num_clocks store the actual count? Or in a different
> variable? Below you have to subtract one, and this is very fragile.
> 

I agree it's very fragile.

> > +
> > +	clk_data = devm_kzalloc_flex(&pdev->dev, *clk_data, hws, num_clocks);
> >  	if (!clk_data)
> >  		return -ENOMEM;
> >  
> >  	platform_set_drvdata(pdev, priv);
> >  
> > -	clk_data->num = soc_data->num_clocks;
> > +	clk_data->num = num_clocks;
> >  	r = soc_data->hw_init(pdev, clk_data);
> >  	if (r)
> >  		return r;
> > @@ -1273,7 +1280,7 @@ static int en7523_clk_probe(struct platform_device *pdev)
> >  }
> >  
> >  static const struct en_clk_soc_data en7523_data = {
> > -	.num_clocks = ARRAY_SIZE(en7523_base_clks) + 1,
> > +	.num_clocks = ARRAY_SIZE(en7523_base_clks),
> >  	.pcie_ops = {
> >  		.is_enabled = en7523_pci_is_enabled,
> >  		.prepare = en7523_pci_prepare,
> > @@ -1284,8 +1291,8 @@ static const struct en_clk_soc_data en7523_data = {
> >  };
> >  
> >  static const struct en_clk_soc_data en7581_data = {
> > -	/* We increment num_clocks by 1 to account for additional PCIe clock */
> > -	.num_clocks = ARRAY_SIZE(en7581_base_clks) + 1,
> > +	.base_clks = en7581_base_clks,
> > +	.num_clocks = ARRAY_SIZE(en7581_base_clks),
> >  	.pcie_ops = {
> >  		.is_enabled = en7581_pci_is_enabled,
> >  		.enable = en7581_pci_enable,
> > @@ -1295,7 +1302,8 @@ static const struct en_clk_soc_data en7581_data = {
> >  };
> >  
> >  static const struct en_clk_soc_data en751221_data = {
> > -	.num_clocks = EN751221_MAX_CLKS,
> > +	/* Decrease of one as PCIe is incremented internally with PCIe OPs */
> > +	.num_clocks = EN751221_MAX_CLKS - 1,
> 
> Here's where it's decremented again.
> 

Maybe you can also help here... the main problem is that there is this
special handling for the PCIe clock that is handled outside all the other
clocks... but for EN751221 it's included in the define... it was to not
change the resto of the code to align to the new define meaning...

Seems wasteful to introduce a dedicated variable for all the clocks and one
for only the SCU one.

But up to you what you prefer.

-- 
	Ansuel
