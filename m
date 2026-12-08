Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749959;
	b=yAHTNZGC0gPO73ttFARxxEegv6BPNPQjjFvxq8JPzU7SMNv42BiZeu2nPXGUnioNz5hK
	 6/XeqDGiMwdBcrr5ul/pD75sK5QzSv13PEtlkLjw/ZrzUUukz/rRo8zFP4ek6JqnXhDPN
	 CZLNKET1il9D5Bfqg6yAcwrZBaWGOniKj+6d/ND0KGK5rJugkn/XQfFTAOOJOsRwo1RA3
	 mU/ZI2z2Ye075XP0wvHib+G7Xp6i/cIoTeeGd7dyxU5gDsF+KVRThGJk1aIlz9MMWRxUD
	 fYeEK3boQrOo58ByNJtl7U7Vih3kr59J55NZgNkv11QnEJJnxakjf74NuNxWtoRr9vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3XAjhM2MSJFFzMTvtR7rrKE67fw/am85UjmdJevqKnc=;
	b=ydzxeeJJdHiL3Fcn73jXKeA4akn7kfwpfPb0cSH7WzXDkUIW4MBkWj6iKM5gCJhdDwhC
	 cP7ZV1GUvH4Ry7ODoqbTE5AL9kwMijVd29d4pArZfYK8wOA3IWFwaZWohLxJpukQbJzxw
	 GecT8nL5V1BUh7LKkTml0+7a9/lYN8QAHUgn8IeVxlVL80W3Jj7/o3SxwifLBb9OLqG4a
	 S1k8dT2PWMOKJQjCivIWw+FIlrZ937KpAVWMaSSONM15W+lXI+bscnAyNRoO5FNhId5ux
	 dkIe+8AONFuUNT3UmNMNZsN7NMKYUkEh9BNfNYy5b+1Q8TMhY05ZLBluIFmhmMaPx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O262hTHO;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA06606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA06606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O262hTHO
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b10d24345dso988647b3.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749958; x=1797354758; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3XAjhM2MSJFFzMTvtR7rrKE67fw/am85UjmdJevqKnc=;
        b=O262hTHOmECA8DyqUhIUIl7KRlyFd4EzElIn1RdRpGIRitYGs7e0fi+NS+6KqE6/tv
         iJjzIZLpIjOoCxqq+0NgFCCQ9VU5xgsHxAOdIjq90xFb7uMFfCGO72hJEn19RkVl5F8S
         kx3EtNfIVepMdWsHYWoWgyquE8KkZhw0dmfKB9B1ZAQJpkj6aNoPmPAkCTFFeL52Qdnr
         wqYReacV6umiisrgaVgzOwMOImWbByv0NmrK+yyVlMp0J2ew41/W6AmOsrOYAXznLjyf
         GPdhiddnWRETIhkM+/MT3NM9OSScMj4/KpYukJD4OgwhEa288X0OVUoxjln0jSyd5F9U
         nFfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749958; x=1797354758;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3XAjhM2MSJFFzMTvtR7rrKE67fw/am85UjmdJevqKnc=;
        b=fvtWzMGAh7yFfeHhytb8pjC7rgANMt/5w7ETE8Oz5tjjj2nbBNANS2W7mTB43Glszn
         IY4cxK6T+hPmH5OUu3g2MdRYorPX4zKVAPnExw1DE/+nu3LkqM1XmpdTTpw+95vFBZ8s
         TEgzCpv8+MFSTCzYkdrzHh8l0o98uorersqDHZo4FvC1bNKCO4RC4TX4ZlnhvKHndiAr
         fepIpYtWPGDWwQC3qvbLY18v3yY6kKNVHIz+0W8Z93iFU54jZgoz0xhAxfKsN3PDw62y
         pwaTiJOFSq4lLumGLDcFnxa0CE+D5Zu2MjReqYdcmZOuGDPpYEfLskn0oUSZo/Qdl/4g
         NGug==
X-Forwarded-Encrypted: i=1; AL+hErF3sxtoo5lND4rSpmhXgRm0Lf4T7deMVZ5kFBcV7GAXUxRUrpZrlkW4Yddf5Qz3NlKADtzAPC7OjW1V@vger.kernel.org
X-Gm-Message-State: AB4q+uEZRYnglU2Ni0fERz9g4KL3XNf53nSne8dtejKfF6PTN0ZxOeAr
	F6Qm1RrRDOMeGuTgjjBeNqaUImGo0pzOkQh1gjDU+JDDb7HTQpBl4bYP
X-Gm-Gg: AZFdTZeMmlcEy4LTXHCoGATK5sa0jTJGPX2c+3q6WghPFI8gFjTXjXil/nq+MpKGlWJ
	xMk6CjPKjzOehEsajwDgY7zHKL0oxEZROygtfLbqzkxz4f4Toc4fyEB2Ytxzf2xPkm2wKGPL0IC
	Ozw0w42J7XG5EO/vgXHFEnqrRVU8c/tcgZhvfVxLRpQqXh/mu3dB3k7i6Ks5/ZWKU5ORAGJbQK7
	IuRwNREOs8nnT9sDXnp+ZW1oXRojt2mPXks4q/S++gheiE0D8oxzyvcr/W2KwvR1C0bAibmUVin
	HcjOhHS0jKMgZY3sCoWzTrnTnoPUh/noSsySbUb8nE9LQRgSuZqtatN1oOXbAvXeQ/O9BuWdySj
	vjQhCGx+XMohCNWBybzkVXpG1qJNBTHRKJGHqN8KTAqHEOwswTFZW/v8afQ6OcyoLvalEDASQY8
	Zcx94a2BjuKwr8FKmD6JkxITPQdrNNfXYAhqz41GONhkjPPdWmupoymWkY7gi5q+TIqrMfk7ydX
	mZLt851adm1rHb6uL4TrJlzdhoB0Rskt2gQOF5we3IIOEP9V9zJflIxg85LyZZCkxMq+LPOyQty
	2M2cDcE9nM+OWDPmj1osQQa9jCgnPwXpH6lpBPTVwJbt2Xjxwj6YPDJp1Yb8KEkNZAOD//UXLdB
	teRCgeAabK655MULjr3LKnn3kkBPuNhgXN4opkSCDcdEs6U0=
X-Received: by 2002:a05:690c:58f:b0:8a8:5c3d:903 with SMTP id 00721157ae682-8b660df8fa6mr60685977b3.62.1796749957930;
        Tue, 08 Dec 2026 09:12:37 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (162.10.166.86.netskope-rdns.com. [162.10.166.86])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d85f8esm63093947b3.27.2026.12.08.09.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:12:37 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 8 Dec 2026 11:12:28 -0600
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 00/11] iio: frequency: add support for the ADMV1355
 upconverter
Message-ID: <nt3vmbqlwm7hp6ojhxnvpl7nycdn7obdyqbbosfcqweynfdxqb@mt3yckprtt4j>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <axe-4wL5EUjIg81y@ashevche-desk.local>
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
In-Reply-To: <axe-4wL5EUjIg81y@ashevche-desk.local>

On 08/12/26 10:25, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 08:07:12PM -0600, Rodrigo Alencar via B4 Relay wrote:
> > The ADMV1355 is a 17.7 GHz to 55 GHz wideband microwave upconverter,
> > with baseband I/Q, complex IF and IF hybrid mixer inputs, an LO chain
> > with tunable filters and I/Q phase/offset trims, low and high band RF
> > chains with filters and attenuators, a temperature sensor, and two
> > lookup tables (LUTs) for fast switching of its settings.
> 
> Why a brand new driver?

I assume that you refer to the existing ADMV1013 driver. They don't really share
anything in common (except that they are microwave upconverters).
- SPI interface: the ADMV1013 uses 24-bit frames with a 6-bit address and 16-bit data.
The ADMV1355 uses the standard ADI SPI interface: 16-bit addresses, 8-bit registers.
- Register map: the ADMV1013 has about 10 registers. The ADMV1355 has a different map,
with NVM, LUTs, an ADC and temperature sensor, automatic LO nulling, dual RF chains,
RF filters.

> 
> > The channels follow the signal chain: the RF output (out_altvoltage0),
> > the LO input (in_altvoltage0) with I/Q children for the phase trims and
> > nulling offsets, the temperature sensor (in_temp0), and the complex IF
> > input (in_altvoltage1) with I/Q children for the IF attenuators. The
> > input is selected by the adi,input-mode property, and the IF channels
> > are left out with the baseband input. Existing ABI is used where it
> > fits: hardwaregain for the attenuators, calibphase and calibbias for
> > the LO trims, and filter_type, extended with "narrowband", for the LO
> > filters.
> > 
> > What is left custom, documented in generic terms in
> > sysfs-bus-iio-frequency-admv1355:
> > 
> > - band (low/high), on the RF output and the complex IF input: the
> >   chains overlap in frequency, so the selection cannot be derived from
> >   a frequency attribute.
> > - sideband (lower/upper), on the LO input: it depends on the IF
> >   frequency plan, unknown to the driver.
> > - calibbias_calibration, on the LO input: runs the automatic LO
> >   nulling. The temperature sensor shares its ADC, so the nulling runs
> >   again after a temperature read.
> > - filter_low_pass_raw and filter_high_pass_raw, on the RF output: the
> >   datasheet gives no cutoff frequencies for the RF filters.
> > - filter_preset and hardwaregain_preset, for the LUT entries.
> > 
> > The LUT contents and configuration are loaded through the firmware
> > upload framework, as iio:deviceX:filter_lut and
> > iio:deviceX:hardwaregain_lut. Each LUT entry is a preset: writing
> > filter_preset (0 to 63) or hardwaregain_preset (0 to 66) applies it and
> > enables the LUT, and writing -1 disables it. While a LUT is enabled,
> > the settings it controls read back the applied values, and writing them
> > returns -EBUSY, except for the RF filters, whose bypass overrides the
> > LUT until the next filter preset.
> > 
> > The LO input clock is optional, as the LO source is not always a clock
> > provider. Without it, userspace writes the LO frequency, used to set the
> > LO filters. On 32-bit platforms, the LO rate does not fit an unsigned
> > long clock rate, so the LO frequency has to be written there.
> > 
> > Documentation/iio/admv1355.rst describes all the attributes and the LUT
> > blob format. Feedback on the ABI is welcome, as I am not entirely happy
> > with it!

-- 
Kind regards,

Rodrigo Alencar
