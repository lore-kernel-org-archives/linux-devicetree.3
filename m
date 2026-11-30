Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061933;
	b=aEbMRD0AZs4T3u/jMpHeMFF/E19BDhS4it9j80ys+idhE5MchDodV76/1jg3eYXnUnYW
	 J96F1IOBKeH3fiQ/fNVyVjjmoARFDnOdtY6Ng2P68sDGtFicCIlELpJ9sn6oHKOmDAfka
	 SJJsmznF52BbWOJoYGm9UTGD8e4oMOqlrMUXL/c82f2zZy3eov2fTW9VZe9qkWTRJHMSb
	 ZgY4XkQankD3Su4xxTh7xkQF0juEAhdILrC4zz7O8pPUnXONui9nM7KueBQRHryC41DBE
	 HfvjB04kZTo/PDknWW/O+ZAxizUyr9YEIfnX9hge/eybWgAjn9Geian0ILreJCB3A7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+XbaaJGvsWcj4Zmz2rhDDNRFKDL2Pgu/C1YiixtK8Ws=;
	b=XhmUVDwF+5TCTcp3tmEnIWGiTYm1mjU/14eCCuT6cN9MppqT7nlCa+60QF3McQ8u0jvd
	 jxt66XPmuMoIW2clokvr9zEIA6/P/38WbX1g3A4Un/qViVl9aqB+5Ki5XNH8MQF5yScRL
	 EXdzkmcMHINgiALXj1QQHeqODK0k3BavWY0A3jQ20KFI0XO+cmzl0lQqOYyCHqpZJsEUn
	 gH8HojXPv5KeWv2Y0pQtixY+PPbzIcmt9a8oqX2YES+eajhIylsK9SxfiKn3g3GiXut2V
	 TrV6bc2wu4emgpgOX0YtuxRHYWW7zHdfhX1Cn1SycNXIGoU34b7gYpFQVazYBOecNwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUCBjhjC;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F13F606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F13F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUCBjhjC
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7358724f8f.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061931; x=1796666731; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+XbaaJGvsWcj4Zmz2rhDDNRFKDL2Pgu/C1YiixtK8Ws=;
        b=jUCBjhjCzM+oMfs/Q/zg3eb1kSnOiOttQN0qMvwVZZnHm6LF+H9RVSP2ZKqSo99aiC
         FwM4EHTbxCzOaf0ZGFfgDAfi3RzFv/pVyAnbb8BWFfGXDJcxazoUfrEjUNr91Z/y/9LO
         o1IAKeTZ7avtZFm9F4CyYOiBEOWaLf3Ea5wX8Mp5coF+1cKXzqYFR668pAyXKQJq64Lk
         ghQ3fYVDRs+MoeKIaKPu60NW3TUTuMqG0or1dFbNicuSPJCqxXIUkw6n8heUxazNyTxA
         5koCVM+QVSuD9C3biHso+J1Je8oV2kB7O5+360aIxfViaGTNXURmLRszYK7nx8QdyGJ8
         05dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061931; x=1796666731;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+XbaaJGvsWcj4Zmz2rhDDNRFKDL2Pgu/C1YiixtK8Ws=;
        b=Tmpd6YAFh99M2Ug0TJ0so3Zvu0A5gdb8xIhg2rrJf6JLRj60I1/wQwSxO1PfFOD6k7
         o6P9ST7Ct78V0aAjC4YKhpDpyG8teu8n4gmzc9M5nsncIjAfEvr6R+Q78GOYJZR1pR7m
         IXyXHAmjvMEmwyv7k4k14mLylwFhH/0zs7iqoiiidlsteX4dVNrYOJlmowwgTntEChnh
         XXNssmsWkqdsvX/l7YIKaTgP39OeZmualinfMXbmEdsBPQmkmqERvCH/omHPrNJBalSK
         kzOG7rYWcUMZ/ztFZAV5AiSgG2L9z9VuETATzdoV98ebv6vP7+zmfQ/IJYnW1W7YVj8y
         rFyA==
X-Forwarded-Encrypted: i=1; AL+hErFF30ftPPXvHSSs2bFfpKfcGAIpn6c/LInKuORqvr25rFWti8k5Fa9xawbO7TNJbUpmJrxhKevJu+6f@vger.kernel.org
X-Gm-Message-State: APuU4Z8P+kJ1NpzNf0Ny+4J8r3ymWfN2alKl5c5Dg7JX30mS/DEnk2pP
	bW/sgfCu1GSiaXqL2QtHICAER+xosg2dp2yBPf8I+UmPVN3QPeHmSldzB+Bm5Q==
X-Gm-Gg: AZFdTZeRHwoZySVrRqAYKVIZDh2hRlOfAJYCcWkPT3KeATyDFStkYi5X1xDrYf2AKYH
	2IjzYnOMSwXvwLHawS8PVL3HMTB0lX6OuYe05GjekKf+2vjd/NV7JyCPqCXnTmieg4Q1+t3lxpS
	otvRqjp/PvegibVOQ0YZKgGYf4vH0roeUqiKRFk8mF0Cbf1QMgwL3RjQ2yRkKLkfKDNgxWZXQz6
	p/1C68hValUrCZfUuobTrarhVItMiQbBFG9rpmRMDNJJX7NHqx2ToEURHnOaZ7qh0kwTrWIOG6R
	WTr46cJwaB1oymZsoXxQDNcP3nn6zrDGNnpHAvdyfZOz/GsjAnymBd/XpaFt28lNDyjb64+2PQ6
	CP8ObGpO495zBjPWUHysAAxf/Nm3oLxlMrPfdrcEzKuQnvJuOh4uEZg6O+m4pARFVn2Oh4K5HRR
	aP+1okHCcndHpyqA7q6MEFpyWjQzzuRmoYOeoFESlMqblulTR7X7U4dLZ313jw0i+fbrqvoIQl+
	h4iB9ENb+7i6HOw+Pkqs4LmaVxryX+gnRA3LBvh85XBaJQwyLgs/rk3XUqo2tCoXs3xTHhIn9Bh
	QkQR9k//SG/rKFuKBVyhQbUiWu3x/5+Pzo94Sr/xS+WWx7+SALgvKDhPMiFYVzJuJE3PpY71FPN
	ViqONnc8y995G6jqL
X-Received: by 2002:a05:6000:2990:20b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4abb400bb25mr51069272f8f.36.1796061930718;
        Mon, 30 Nov 2026 10:05:30 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b8e564e39asm30082997f8f.57.2026.11.30.10.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:05:30 -0800 (PST)
Message-ID: <6b0dbaea.5aca4ead.21b531.be65@mx.google.com>
X-Google-Original-Message-ID: <aw265iqLmnig_6Uu@Ansuel-XPS.>
Date: Mon, 30 Nov 2026 19:05:26 +0100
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
Subject: Re: [PATCH v16 8/8] clk: en7523: add support for Airoha AN7583 clock
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
 <20261130012507.660547-9-ansuelsmth@gmail.com>
 <179606185862.326272.7277880566063492121.b4-review@b4>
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
In-Reply-To: <179606185862.326272.7277880566063492121.b4-review@b4>

On Mon, Nov 30, 2026 at 01:04:18PM -0500, Brian Masney wrote:
> Hi Christian,
> 
> > Add support for Airoha AN7583 clock and reset.
> > 
> > Airoha AN7583 SoC have the same register address of EN7581 but implement
> > different bits and additional base clocks. Also reset are different with
> > the introduction of 2 dedicated MDIO line and drop of some reset lines.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> > +static int an7583_clk_hw_init(struct platform_device *pdev,
> > +			      struct clk_hw_onecell_data *clk_data)
> > +{
> > +	struct en_clk_priv *priv = platform_get_drvdata(pdev);
> > +	struct device *dev = &pdev->dev;
> > +	struct regmap *map;
> > +	void __iomem *base;
> > +	u32 val;
> > +	int ret;
> > +
> > +	map = syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,chip-scu");
> > +	if (IS_ERR(map))
> > +		return PTR_ERR(map);
> > +
> > +	base = devm_platform_ioremap_resource(pdev, 0);
> > +	if (IS_ERR(base))
> > +		return PTR_ERR(base);
> > +
> > +	priv->base = base;
> > +
> > +	en7581_register_clocks(dev, clk_data, map, base);
> 
> The feedback from Sashiko is valid about the missing return check here.
> I looked through the other commits and everything else looks good.
> 

Thanks for the quick feedback. I was waiting just that so send the last
revision. I'm already on it and I will push in the next few minutes.

-- 
	Ansuel
