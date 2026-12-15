Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328648;
	b=t5XpnDjZQadmIqGAzu9oWcjKjt/8pnhOlsH/GBWjRZ9ncLBL4K6rRAJcxO2mcLiiqxn9
	 4FSXokRzZdUJjNar6b7paTtKrE7ylDqICBIHKIX+5P2t3s5oWdj8qf1FBBw6TWNzoehv6
	 Vta8SS4VsTqEEhOyeVH+RxfGL3p/S1/JmrBgBLP2BmUg0ehuT2m04xvgFLF0fhpAB7JJg
	 f+oLFb17Pn9g6/jZub/o3yRqj1cW0GKFDhG9fAayYLw44oDrqeZPIXZ+GTst4ykcnxCLW
	 UtwloHWKoDfNLPH2eyGKI4euy8Z6iaN2zcVyZYuLhL044YLV5M9NLWDu8H+vqQAGtTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
	b=iN12oZ23PrqXoyZWKAGillCKZx01iyiIWImZV8vfh3ZfP5ZGuduYtukGzLemWJTVHRP5
	 JgEJUZQtdugPsMl5spJ/jtVyr0uZ0Ku8vQ/2o5qVhZN0wWSi22nskLQlZKLCq2CZ4QQtd
	 UoxfXwDRRE0fOewUQI3WV6hEscmsX9VBdhnaBXVayULUvQTvrrLIP5OTAAWqwZ0yxY53F
	 u8wz7M5QWAw0dEkjcJKfROM8VSRBMTMrlx7I0ZCCbkOpIuAvw22gaG6si0h5JVADhnku7
	 rpXTwhngOC1A2F4uE8embwJiD3YLYUB5Yh28uIDrlkrRxk8Cmp9XOMC8jm0cynYmzgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c764v3Uf;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0BC606A33C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0BC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c764v3Uf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5175325e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328647; x=1797933447; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
        b=c764v3Uf2F1Jtq9FIcqtruqfNEciCCzqcRfxZkqFqVuwwKeKnh1W81smPWPEe+bCtX
         UadqZjS67quM42PegvoZEHC5WZybMVMyhBQJaFoC/FGO8MW7z2BK0A1fiLn9otGlHq6n
         ckxC/fZVgzKcfeH7H3EuG18H3++++DXJ2obI1Jeo1IGS0c/3vOCkUSSne3aeJ62LzM7u
         LzaUSKsVLdl0r87OQy6VgdYyUoksZRYs3Lsb25+XEsGJdFdP/Mr3V3qxO7cY37O8Nxxb
         rrQ41Iu7hfBOiGXAw9UKwXugLTsL/UUoByxcwot/TiT3PK0FX5qILBo34zZ/w8575j2B
         bd4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328647; x=1797933447;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
        b=MOdXf6AXaZyMZgVrLmkr6wlCTRDDRJsr4jIdFk76mV8hViUgb6TUNTAguYzTxlYwlb
         gkQHM8v4hUH0OiGyUj6S+8952m5jco1lwmXZ1dFxo2xIq76jl7+PQ+rRdgXAUmm8Lc5j
         jjHdyfDrDv4L9KpAdyGnonLKbdoW2+ykDOalZCAqmcp3flf9uIripR+fkrJOKqArtQ22
         oWuE7wE9QCv11mxzuyMQWhckGSwpBBOrebmShmW3ulas0fRnaWKqrXMC86zv9BLrQekS
         04QDl066qnV8+GUF9RvF6JTzr/GXl3qQhrtEzdZWW7D0bHwGgYiZysekgkC8LXUdfzpp
         exFA==
X-Forwarded-Encrypted: i=1; AL+hErEGtAm6pgryKVfPX82ZanteAwPgaGsNCDz6YS4f1cyx0NUq4QPieb8sUYkmdmxwVeR7Hn44KVfyakgx@vger.kernel.org
X-Gm-Message-State: APuU4Z9ncgyXukYJFy/ocxH+plbIXk4JkXr5D4UIeuPhJiUefQhq7EIB
	A+nhe8OiGM2OS15KNFSKEuN3X9TicbtHun2eK62EbtJUhJZDnD55m3jk
X-Gm-Gg: AZFdTZfhTnvQoxVhpfi5dHwWU4rTaNG/RO0S9XG/BinPNjUxAPoPn2+EtQ7TVJQv/tB
	sXgZTK4His4d89SaZUcSbVaNPALuTbi1JrfOTGaZ0rGVwiJtUPdIWx7ypOuNVb2yJzeJBasVgam
	9rSsahJEtfsaSI1l+CykPAu3yaoGNYFJc1M0Ve1mHboADZgWUzd59qd7+2lpCjrPV1QbdmYy6eX
	iSgQ+/e9Tv+HX2oSSMBYJPZVjJP0Yyg6wZ2H01tDQqn+UXwaEy8/bjEcz1gxN9TQLNfwsiEFOts
	25vKiYAE6iJMhf9AYjdImNLTdQessX+02MkQzsCz4bJLQegGUzyJqtm7fbiR2ZvHRnMW5pRkKuq
	VBdF8Bc3DquLytxyFNiZC1gOteYJmKHODdgFomw/+FdHlHCquoRtf1KgQCfXFRY/RyhlKsMq8Tx
	4EhNnsZfXCpkY2y4WsNLNpA9W/ZyDPZ76QEYw0y2mUnrP32asW5IUviX8HVq7U2DhodqGyaVb3O
	qTNtqA8Nr6u3b8DXAyMlUj8dR+XHvlum657XLk+tpQIUEa/MmzC23/vS4jgA+C5LSNnX49rV5yg
	ADJpdwHHyL3m2BoNKlNsj3+pBYophxAj0yL6faESEPkyXvtQkOU+dbhcKqqM3ZC6Ey0ZdbzrgYI
	Var1t5ujNNaS4JOUNK8T6ThtamZ/9kMDIx1/jv5NZqhEavq0CMYg=
X-Received: by 2002:a05:600c:858b:b0:4bc:38f2:7015 with SMTP id 5b1f17b1804b1-4bc38f2711fmr116968555e9.4.1797328646758;
        Tue, 15 Dec 2026 01:57:26 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f1a0c06sm2305533f8f.46.2026.12.15.01.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:57:26 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 09:57:16 +0000
To: Jonathan Cameron <jic23@kernel.org>, 
	Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <ficwz2iu46rb3l24rdzblb65q2rt67yh6ntlaa5mtu6qecnaes@e4llbdsga7yg>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214042325.3af02a1e@jic23-hlaptop>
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
In-Reply-To: <20261214042325.3af02a1e@jic23-hlaptop>

On 14/12/26 04:23, Jonathan Cameron wrote:
> On Mon, 07 Dec 2026 20:07:14 -0600
> Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:
> 
> > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> > 
> > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > wideband microwave upconverter.

...

> > +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> > +	.type = IIO_ALTVOLTAGE,						\
> > +	.indexed = 1,							\
> > +	.modified = 1,							\
> > +	.channel = 0,							\
> > +	.channel2 = _mod,						\
> > +	.address = _idx,						\
> > +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> > +	.ext_info = admv1355_lo_iq_ext_info,				\
> > +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> > +}
> > +
> > +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> > +	.type = IIO_ALTVOLTAGE,						\
> > +	.indexed = 1,							\
> > +	.modified = 1,							\
> > +	.channel = 1,							\
> > +	.channel2 = _mod,						\
> > +	.address = _idx,						\
> > +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> > +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> > +}
> > +
> > +static const struct iio_chan_spec admv1355_channels[] = {
> > +	[ADMV1355_CHAN_RF] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.output = 1,
> > +		.channel = 0,
> > +		.address = ADMV1355_CHAN_RF,
> > +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> 
> It's a voltage channel, so why is hardwaregain appropriate rather than
> scale?

there's no raw value for scale to convert, and the attenuators are configured in dB,
which changes the RF signal itself, as in hmc425a, ad8366 and admfm2000. 
 
> > +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> > +		.ext_info = admv1355_rf_ext_info,
> > +	},
> > +	[ADMV1355_CHAN_LO] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.channel = 0,
> > +		.address = ADMV1355_CHAN_LO,
> > +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> > +		.ext_info = admv1355_lo_ext_info,
> 
> So this is the control if we have no clock?

For frequency, yes. It also configures filter_type and sideband. Other LO control
can be found in the child channels.

> > +	},
> > +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> > +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> > +	[ADMV1355_CHAN_IF_COMPLEX] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.channel = 1,
> > +		.address = ADMV1355_CHAN_IF_COMPLEX,
> > +		.ext_info = admv1355_if_complex_ext_info,
> > +	},
> > +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> > +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> > +};

...

-- 
Kind regards,

Rodrigo Alencar
