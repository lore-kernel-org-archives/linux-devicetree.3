Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327989;
	b=T0YQzmgn324L0QU4+qoQTqLJ0OJyEou5oQbkCSsd4YPi1YXQARgxHb9a6jsVyGdJFFS7
	 HpzvMFCd4nEG18AFy+USi7A6SjWQY0MuOe/aWF2s96Om23zZzeIJ9mnxN1xt2EnW+HEfB
	 77b5LUhxKNSj4qHI3NyaVjkXylDuRdebNb1LvRZaF6yVHovDnV1sBfnrpTwrth4k/OaND
	 mm8xFzbmQ9hRbEwmMylvkwgfcYG8gse4yRxD4ZXH8a6EhXZ6gntMLydygX1NjjWnf+j/x
	 y2TKBrZHtWZwbBJw2r6GnsXJiPMRm8HT3hLpoNrGHH21At2BqKxmch+nc2pYszV1leg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Mk8hq5C3KBbAcTCyRv2cS0t2d/fgDvRLdm2nubiIbAE=;
	b=2wMfOHmfmpCIYJaz26bWEhUScsRVvjCYCS4eeJnpEeRMXo5hjtRFu8IJhhlTMNYfO+v5
	 dnWgs9XDNjYPUw1TEzV+y2lkgUT+rtLDwBbbppcIXsoFC1cSS19wsbXZrkPs/h2GziNUo
	 xlNQ780YjZuojUCwrk5Gp6et4Cg8PPb4tvP/R5tJDeraEpynhlYHDzOe9YOjrlbe8Vl4X
	 rpTjmaU6Ojz5JRQDnWC6rzs0k0XgzCOUpxpYbNPoHep5fXY8lhcxF1U3dyNtH0066Kw8W
	 jGtOyyCfPWB1wX2rOK4ip5fWT5zyb2OE1GRxrHnTAIVyVcFdbAFHjegvKKhKa12kOLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phROsmS3;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D47606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phROsmS3
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491971ac844so399179f8f.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797327987; x=1797932787; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mk8hq5C3KBbAcTCyRv2cS0t2d/fgDvRLdm2nubiIbAE=;
        b=phROsmS3sjK2tnPtDioFlmr24KyqNb/FrWq686XeJNkx3TFkHbCfQkYXwTVNM/SXci
         SSs5Wjdb5v2CS+wu6Ow6gSqbieG3qaAVA+iYFw0nh6ig+NAYkHZK1No1CKzCm0eYsTYu
         jNSc0ODPWjOECZ6TW0jfnMLGfShQbntvCYXGfIaIRElon+OkLGfqnGLVMPvEIJ9GEuK9
         Pcj8DIONzoVAJGRczdduqB4hxtzxVZdR9/0TvfPyctKWC8PSjBimaORRrkW9lzjBuagq
         5hbwDkw0Cs+T5ZQzu0SBIfxNoM3ISuJXrn6iXfR1TSc3YAk9d+Yb+wffu/Dq8mtH0oyz
         1/5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327987; x=1797932787;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Mk8hq5C3KBbAcTCyRv2cS0t2d/fgDvRLdm2nubiIbAE=;
        b=X4/BXniFKDtaoo9iaQpzsENsXXN22Jf8r//sGN0GPyc6KhrE+XccSFC2+qd6CcEyOR
         ggaP7v7qhMNj1R/kkmQBUkgi//Zt3sQm17kgzMg7BzjX/GSF2K2Z7d+uVlZVUffBTH+0
         ukKfRyug18c4fqGzIyNUkpxhmGs2a5jExmzlgM6JASSpOoibUwJLJFAJrNqw0Tj8sGzS
         pwgk8R2e9obdgR+w6SiIpGzRymPurMhRc1I1+B8XhYqNB9yjOeYI1Wtz1nboX/ltWoqD
         Zs8bkLRRQJW+OqyDZfMeOrZf/SHyJzRRiuygGdZXx6CZLlwH7fvLrJ6b5cyrDyZ5j5qg
         bQgA==
X-Forwarded-Encrypted: i=1; AL+hErHNI+Js5cypJmksU8pYK5zK2y4kLhafE66S8L8t2dZTt9sWCBTuwM8ETCIMjIHVskMoqWkq916X8RvX@vger.kernel.org
X-Gm-Message-State: AB4q+uG5CXbOcMnKHQRaRnltaBe1m16eIYPASz2rgYR6N2zvqxIpi+Hv
	1GYhpokrrNxUjEdCyGGWDvM9o8P1NE49Kll8JtVGKlC8rLlTBxULW+f5p8w95+lr
X-Gm-Gg: AZFdTZfbALFVw2TlwXnhW3O/ZIKxQlG0o8hxWSSkl0otBOU00w76jkNqEVt5wm0iNSl
	QxO1FtYs/2g0nLvD20/ovFDbgCpWvkGW7YqgnVUfOaJERMn/099H0nZg20QZN80EiZBJBJpbO0Q
	0LGZh5FS7xPD07JBNPOBlyKHTP4Mm6cpd6kM6ZzFZkVoFUc6nZJyFWqhMt6X5SnVRQ9gKZJ1lAQ
	9Aux/te/RtZceiA1UWMqnRT5cXOSOVIakbgnuJrOPA3Jckrlv8zDKuVWDDZ71sGSEEQ+H4n1OvH
	S9TsOKpi9vCGQ4DG8yuqVymGprqKNH3/LLlq+Ul2WEh+yFRMabPZiwwnXcfajk2XfBvTZSKIw0T
	KA8oYpyBV0riFV32pAPYHpmBmJmi1vKojMPvp9QDDpxCWc3uHxtrDELWq2auKWnOZJ32cSXUuor
	5ilQBecgHKh+SKWOCsKS8gAQUr8G5gK+Vo8X6uwhm60f+YkOwxVxuwwu3YxtX/7Ksd3gsqD6zG0
	Mi10UgTLZYFU1R0oynKj0nc+JVomM7lO+6Xn2CVZgZm7Ak0bYZFa3AaLr4Tx2cuLcNfOeTPevJ3
	t4bu7G9QzbJJRrA7KVQcjN/YpgMfip00iZmhsPhuIXQN87p+XySXYx3Oo352mCgOeGVK33CAUU5
	DYqQIiESYlft28c8QfFBlRdsEI41l3IEXHFa/50vqkQQWbz4ImE0=
X-Received: by 2002:a05:6000:420d:b0:4e2:9ee6:1124 with SMTP id ffacd0b85a97d-4e5572ea5a3mr17570505f8f.2.1797327986656;
        Tue, 15 Dec 2026 01:46:26 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2462176f8f.15.2026.12.15.01.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:46:26 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 09:46:20 +0000
To: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Michael Hennerich <Michael.Hennerich@analog.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214183126.d5b222dc3a747a44@analog.com>

On 14/12/26 18:31, Nuno Sá wrote:
> On Mon, 07 Dec 2026 20:07:14 -0600, Rodrigo Alencar via B4 Relay wrote:
> > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> >
> > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > wideband microwave upconverter.

...

> > +static const struct iio_enum admv1355_if_band_enum = {
> > +	.items = admv1355_bands,
> > +	.num_items = ARRAY_SIZE(admv1355_bands),
> > +	.get = admv1355_get_if_band,
> > +	.set = admv1355_set_if_band,
> > +};
> 
> I think Jonathan already mentioned this. IIUC, input mode is DT. So
> maybe lets not expose an interface if we can't handle it.

Yes, IF channels are not exposed, setting num_channels in probe makes
sure of that.

...

> > +static const struct iio_chan_spec_ext_info admv1355_rf_ext_info[] = {
> > +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> > +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> > +	{ }
> > +};
> > +
> > +static const struct iio_chan_spec_ext_info admv1355_if_complex_ext_info[] = {
> > +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_if_band_enum),
> > +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_if_band_enum),
> > +	{ }
> > +};
> > +
> > +static const struct iio_chan_spec_ext_info admv1355_lo_ext_info[] = {
> > +	IIO_ENUM("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> > +	IIO_ENUM_AVAILABLE("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> > +	{ }
> > +};
> > +
> > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > +	{
> > +		.name = "calibphase",
> 
> We already have calibbias and caliboffset so maybe this can be supported
> though the "usual" mechanics? I can see Jonathan wanting at least a
> second user of it though...

admv1013 also has a calibphase attr, but in a differential channel.
Then, maybe I could have it documented under:

	Documentation/ABI/testing/sysfs-bus-iio-frequency
 
> > +		.shared = IIO_SEPARATE,
> > +		.read = admv1355_read_calibphase,
> > +		.write = admv1355_write_calibphase,
> > +	},
> > +	{ }
> > +};
> > +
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
> 
> So with this parent relationship we have:
> 
> in_altvoltage0 and in_altvoltage0_i|q? If so what does the .parent adds
> when compared to just defining the channels to be on the same index
> (being one modified and the others not). Genuine question as I still
> need to get myself up to speed on the parent work you did and what I
> mention (yes, it's an hack) is what I have been doing to express the
> same ABI.

Well, a channel that has a parent can be considered a non-physical sub-channel,
so they influence its parent channel in different ways (e.g. composition,
mode or profile related). in_altvoltage0_i|q are separate channels on their
own, but not exposed externally in the part. Indeed, the modifier with the same index
helps to create a relation between them. Adding a parent makes that explicit.
The existance of parent attr may assist userspace tools to create a
hierarchical/tree representation of the composed channels. The real result is
ABI reuse, where a sub-channel attribute would influence the parent channel
behavior.

> 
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

> > +
> > +static int admv1355_write_lo_rate(struct admv1355_state *st, s64 rate)
> > +{
> > +	int ret;
> > +
> > +	if (rate < 0 || !admv1355_lo_rate_valid(rate))
> > +		return -EINVAL;
> > +
> > +	guard(mutex)(&st->lock);
> > +
> > +	/* With an LO input clock, the frequency follows its rate */
> > +	if (st->lo_clk)
> > +		return -EBUSY;
> 
> Is this also something we know during probe no? So maybe we can just
> tweak the mask and don't expose it at all.

the read operation is still exposed, so the attr would not go away.

> > +
> > +	ret = admv1355_set_lo_filters(st, rate);
> > +	if (ret)
> > +		return ret;
> > +
> > +	st->lo_rate = rate;
> > +
> > +	return 0;
> > +}
> 
> ...
> 
> > +
> > +static int admv1355_probe(struct spi_device *spi)
> > +{
> > +	struct device *dev = &spi->dev;
> > +	struct admv1355_state *st;
> > +	struct iio_dev *indio_dev;
> > +	unsigned long rate;
> > +	struct clk *clk;
> > +	int ret;
> > +
> > +	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
> > +	if (!indio_dev)
> > +		return -ENOMEM;
> > +
> > +	st = iio_priv(indio_dev);
> > +	st->spi = spi;
> > +	st->half_duplex = spi->mode & SPI_3WIRE ||
> > +			  spi->controller->flags & SPI_CONTROLLER_HALF_DUPLEX;
> > +
> > +	ret = admv1355_get_chip_addr(st);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = admv1355_get_input_mode(st);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = devm_mutex_init(dev, &st->lock);
> > +	if (ret)
> > +		return ret;
> > +
> > +	st->regmap = devm_regmap_init(dev, NULL, st, &admv1355_regmap_config);
> > +	if (IS_ERR(st->regmap))
> > +		return dev_err_probe(dev, PTR_ERR(st->regmap),
> > +				     "failed to init regmap\n");
> > +
> > +	/* All logic inputs must stay low until the supplies are stable */
> > +	st->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
> > +	if (IS_ERR(st->reset_gpio))
> > +		return dev_err_probe(dev, PTR_ERR(st->reset_gpio),
> > +				     "failed to get reset GPIO\n");
> > +
> 
> If nothing changed, reset has been the preferred way for the above.
> 
> > +	st->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_LOW);
> > +	if (IS_ERR(st->enable_gpio))
> > +		return dev_err_probe(dev, PTR_ERR(st->enable_gpio),
> > +				     "failed to get enable GPIO\n");
> > +
> > +	ret = devm_regulator_bulk_get_enable(dev,
> > +					     ARRAY_SIZE(admv1355_supply_names),
> > +					     admv1355_supply_names);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to enable regulators\n");
> > +
> > +	ret = devm_add_action_or_reset(dev, admv1355_power_off, st);
> > +	if (ret)
> > +		return ret;
> > +
> > +	clk = devm_clk_get_optional_enabled(dev, "lo-input");
> > +	if (IS_ERR(clk))
> > +		return dev_err_probe(dev, PTR_ERR(clk),
> > +				     "failed to get LO input clock\n");
> > +
> > +	if (clk) {
> > +		/* The LO input rates do not fit in an unsigned long */
> > +		if (!IS_ENABLED(CONFIG_64BIT))
> > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > +					     "LO input clock not supported on 32-bit platforms\n");
> 
> The above is really annoying. Not sure if the clock folks have any
> intention of having it fixed (We already proposed options in the past
> with no feedback). Anyways, we could just make it config dependency. I
> understand 64bit is only needed if the above clock is used but the above
> is also not neat.
> 
> Bah, up to you.
> 
> - Nuno Sá

I agree. Not much to say here. The result from the above is that 32-bit systems
can still include this driver, which is desirable for my testings.

> > +
> > +		rate = clk_get_rate(clk);
> > +		if (!admv1355_lo_rate_valid(rate))
> > +			return dev_err_probe(dev, -EINVAL,
> > +					     "LO input rate %lu Hz out of range\n",
> > +					     rate);
> > +
> > +		st->lo_rate = rate;
> > +		st->lo_clk = true;
> > +	}
> > +
> > +	/* Release reset, then wait for the digital logic to settle (t3) */
> > +	gpiod_set_value_cansleep(st->reset_gpio, 0);
> > +	fsleep(1);
> > +
> > +	ret = admv1355_setup(st);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to set up device\n");
> > +
> > +	/* The RF circuits are enabled only after the initialization (t16) */
> > +	gpiod_set_value_cansleep(st->enable_gpio, 1);
> > +
> > +	if (clk) {
> > +		st->nb.notifier_call = admv1355_lo_clk_notifier;
> > +		ret = devm_clk_notifier_register(dev, clk, &st->nb);
> > +		if (ret)
> > +			return dev_err_probe(dev, ret,
> > +					     "failed to register clock notifier\n");
> > +	}
> > +
> > +	indio_dev->name = "admv1355";
> > +	indio_dev->info = &admv1355_info;
> > +	indio_dev->channels = admv1355_channels;
> > +	/* The baseband input bypasses the IF signal chain */
> > +	if (st->input_mode == ADMV1355_INPUT_BASEBAND)
> > +		indio_dev->num_channels = ADMV1355_CHAN_IF_COMPLEX;

here, IF channels are ignored for when input mode is baseband.

> > +	else
> > +		indio_dev->num_channels = ARRAY_SIZE(admv1355_channels);
> > +
> > +	return devm_iio_device_register(dev, indio_dev);
> > +}

Thanks for review. I would also appreciate comments on the custom ABI!

-- 
Kind regards,

Rodrigo Alencar
