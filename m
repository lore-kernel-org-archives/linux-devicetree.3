Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412485;
	b=XjfmVXT8yx2y5cNA6ssSp9t6eIPPVoaLg9SKlV39ISHytDYvoX1h7ZSk0ioR/2qhHkdI
	 e9gxdzRcbMB3ZVIJ7QISELhWWk4LsZ0beAX2Z7OOGPjLpctAOQCmNnb6GwtfDmQJ1xCvd
	 8vwLy/B/L28urN/emaKDqNvxHWonOMNuElUbRXyR1u6sMk0IT70D3FmxU3b5zPFKwrcRv
	 lTa7LVppFhc5+KYXEArQ1HzPY5Zoex1TViRBhLVRHobGKCkU2uvUUzcb4chu1X7cJi5dR
	 +FVMrBj01SONeKXlXq9B1K8cHd+iwl5pKPQs8MoX2y7ShUdne/GluByPI+2pa0EhDoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QJnGd73jOelOSdjrKXraQPVBCtUvOJ9O/M3g2n+m5Pk=;
	b=B2w8M2GQYmd8ZEeRRdjoX9I2S+NjtWi80FuCnx61FqYoCto0s4EvxR0e/yDyKURmJvIo
	 QMOaXY9/6RHIi+iTNA09hswiL5KZd3GEQe6RNPCchC295zlztk6rBT+uIPbm7zImR1oFq
	 T2XA7Qv/vxVd5zt8DzOhLuDb6dHSYuDHhnGD0iTzPMYv9U4b1iKo3ryDCqi1GZAExo6Um
	 VVEV6ENqO7v58KczFdOCvW+WlaIaRyvNNSyktCLb5n6bthJcPdlzKu/5ybi+7ZGrNrvdB
	 lsK/GmFnY+Q5cYB4PDQsIHL2sCbWyYI6/EoyKHZaKR3kk9swLQvl9siML0IwgABV08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlTZWOhm;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D06F606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D06F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlTZWOhm
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso1333950f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412483; x=1798017283; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QJnGd73jOelOSdjrKXraQPVBCtUvOJ9O/M3g2n+m5Pk=;
        b=TlTZWOhmZaDPPTmpFMHbTFMfGwPBfh1JSi4btFFgQ0V74f3B9jsywFO3cCVM0QWPXc
         mIq44RO0Yq4GW1jYCYTYJhW4yNGLPHh4vVX1OJGt79VOUfBIcNkBgfCsd4PGSzSa/hua
         AFNOPjiQ1UGTrkdMNiJwLrgf+L4lgzq53d9x+jiT38LH44nt6KpGrDt0EudP6i/hSYR2
         q+3i3xRr/sKLC2jlr2UgFFVY5b5b/OTQ+SGAuhPuOZP3+W37S0ch7nKEzPJSsEKFD3kw
         NLDfHl/+NR7GmYPPmE2za4Ikl62o65q6Ypxkobx4JJEyMtKCMqz+pyyMX75aHDp69GpD
         Yqpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412483; x=1798017283;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QJnGd73jOelOSdjrKXraQPVBCtUvOJ9O/M3g2n+m5Pk=;
        b=FB9G+Ji6UGZ3axjzibI9Gj2kdPnY22TPv4iDmBcI88OgxSA55Q8N3y1Hti3NaZFdO8
         G38cmcttKnojb9iXbwUzPXKvnoncYppRXuI8/eq2Iz/tjJpnVOr4DF5Eflg4CSWmZ9Fe
         NC5zOQ8kosc7qBLwIeC3AjvLrgMJUZaaoQUBRHWQSPdZOpIPUwkBqngl42uO8qE+Op98
         OaVAK8I71Iuv5jwiQaFx3+qg41gnW8B0lQH/IpYnH1AVwYK5AVQmEyLnYHFY5uyzA9NP
         QJiQ6x2S2t+mRdLiu4CA91iPQkA5CGQ5nQzwHw1csFk2o+EjV3qL/Oia6do2QzPwAQHi
         pa+A==
X-Forwarded-Encrypted: i=1; AL+hErHOqaS7UVR92eJGqpg8gUwkEFA1gWZYZOcRc6O2lhgPLuY+TOxsWUqaVqiqy07qTuZZYI197L9Fo8ZH@vger.kernel.org
X-Gm-Message-State: AB4q+uH6k1VB6XUzGFoL8D02pfBQJK1JphHCYyg4VQrUf02y3eqU/7bS
	MH81MeGGoVSrLPU3R9tsR8WYBiO2e/F8ieNaavYj7foVD+/MkgeL55Sb
X-Gm-Gg: AZFdTZcAnKOZnE9sVDfmqZouPT4v0KKU10b1SHTzHZm+aqwFlRLry/NpXj8r9ZBK5SQ
	o7qGElly0LGAJX16+RK74EcoBRyq47QQMi4b7nqHFQ7Xbn25PcuxwQV0M+ZRcjk3QGsyq0XU6dK
	5f+Gc7rLvmmfEgZd3wenH3E3y58b+O8I/n1LRucw4Qx1NCZMO9Yh6m1vuevOPJXT3QSQkJSJqYA
	jXSJKPPIvA9Qxig7MICXIkT+VqjCW9kjXEBKqb0IJ5bQv8+VA+z065OC6TtIfgbt87Im92qIIX5
	l8Z4oYLES+69jm2DRe6VIq43nXgafg9SWKyiu2eGmBcgfGMH75sG8bvvMSesSHMSnBFdjciD4h5
	Ea8+AcpsVdQguHi7S0CnJehxlPSJyK0Z5+LiQPGfUnM7IPfJrT/HYpvA41ZMNV3aauFQd2xEKmF
	zTAPxFNPboXuBpSKY1zz3CQPocW3CHw/69u4G0NEbcba7AflfPwJ7z4/cn7JZ5MdqZtuuuGGzt1
	svuJkWiqUTgR+5DAnTjJag6LtAf8NU5OlC8FTLoK82tBwHKefBBNO1cruzJVPI7qzDbZgyGS/cD
	vFguVo+uptGhXig2RMhd5bDPN8zLpo8crRytrQLj0KGX97nVUI4jITSRGHdtaHAiE01YRqNFiZ5
	hx/3KW6jQH3p0vFTHJUlQGEhg3IEoq4UusWfAY/el+VDDmyFvWxJJvhf2
X-Received: by 2002:a05:6000:41c9:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4ea7e9ed71cmr2683446f8f.30.1797412483180;
        Wed, 16 Dec 2026 01:14:43 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm4274297f8f.11.2026.12.16.01.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:14:42 -0800 (PST)
Date: Wed, 16 Dec 2026 09:14:36 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: 
	Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>, George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <zudeodz6ogp6it7ncnmq3th5qjzbjfil76kusvtrcofoe2cfb6@tqmho56warlu>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214042325.3af02a1e@jic23-hlaptop>
 <ficwz2iu46rb3l24rdzblb65q2rt67yh6ntlaa5mtu6qecnaes@e4llbdsga7yg>
 <20261216002823.51e52fbb@jic23-hlaptop>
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
In-Reply-To: <20261216002823.51e52fbb@jic23-hlaptop>

On 16/12/26 00:28, Jonathan Cameron wrote:
> On Tue, 15 Dec 2026 09:57:16 +0000
> Rodrigo Alencar <455.rodrigo.alencar@gmail.com> wrote:
> 
> > On 14/12/26 04:23, Jonathan Cameron wrote:
> > > On Mon, 07 Dec 2026 20:07:14 -0600
> > > Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:
> > >   
> > > > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> > > > 
> > > > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > > > wideband microwave upconverter.  
> > 
> > ...
> > 
> > > > +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> > > > +	.type = IIO_ALTVOLTAGE,						\
> > > > +	.indexed = 1,							\
> > > > +	.modified = 1,							\
> > > > +	.channel = 0,							\
> > > > +	.channel2 = _mod,						\
> > > > +	.address = _idx,						\
> > > > +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> > > > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> > > > +	.ext_info = admv1355_lo_iq_ext_info,				\
> > > > +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> > > > +}
> > > > +
> > > > +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> > > > +	.type = IIO_ALTVOLTAGE,						\
> > > > +	.indexed = 1,							\
> > > > +	.modified = 1,							\
> > > > +	.channel = 1,							\
> > > > +	.channel2 = _mod,						\
> > > > +	.address = _idx,						\
> > > > +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> > > > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> > > > +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> > > > +}
> > > > +
> > > > +static const struct iio_chan_spec admv1355_channels[] = {
> > > > +	[ADMV1355_CHAN_RF] = {
> > > > +		.type = IIO_ALTVOLTAGE,
> > > > +		.indexed = 1,
> > > > +		.output = 1,
> > > > +		.channel = 0,
> > > > +		.address = ADMV1355_CHAN_RF,
> > > > +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),  
> > > 
> > > It's a voltage channel, so why is hardwaregain appropriate rather than
> > > scale?  
> > 
> > there's no raw value for scale to convert, and the attenuators are configured in dB,
> > which changes the RF signal itself, as in hmc425a, ad8366 and admfm2000. 
> 
> That makes sense. I'd forgotten about that usage of hardwaregain.
> 
> >  
> > > > +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> > > > +		.ext_info = admv1355_rf_ext_info,
> > > > +	},
> > > > +	[ADMV1355_CHAN_LO] = {
> > > > +		.type = IIO_ALTVOLTAGE,
> > > > +		.indexed = 1,
> > > > +		.channel = 0,
> > > > +		.address = ADMV1355_CHAN_LO,
> > > > +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> > > > +		.ext_info = admv1355_lo_ext_info,  
> > > 
> > > So this is the control if we have no clock?  
> > 
> > For frequency, yes. It also configures filter_type and sideband. Other LO control
> > can be found in the child channels.
> You called out in the other thread that it might not be a fixed frequency
> source. It seems a little awkward to have an interface that is kind of fixing
> up that we don't know a clock frequency but isn't able to describe varying signal.
> 
> Mind you I don't have a good idea for an alternative.
> 
> Jonathan

The frequency value is used to key recommended filter settings based on filter_type
value (wideband vs narrowband). Then, yes, the frequency value coming from an attribute
or clock would be static with manual filter switching, mostly used while doing test and
calibration sequences, or in real applications with fixed LO. The varying signal use case
is covered when the filter LUT is used and the preset switching is controlled by external
hardware (e.g. FPGA). When LUT presets are being used, some attributes becomes read-only,
as the part provides some readback registers for effective values. For V2, will consider
returning -EBUSY for read/write on this attr once LUT is enabled (guess I have missed that).

> > 
> > > > +	},
> > > > +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> > > > +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> > > > +	[ADMV1355_CHAN_IF_COMPLEX] = {
> > > > +		.type = IIO_ALTVOLTAGE,
> > > > +		.indexed = 1,
> > > > +		.channel = 1,
> > > > +		.address = ADMV1355_CHAN_IF_COMPLEX,
> > > > +		.ext_info = admv1355_if_complex_ext_info,
> > > > +	},
> > > > +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> > > > +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> > > > +};  
> > 
> > ...
> > 
> 

-- 
Kind regards,

Rodrigo Alencar
