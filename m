Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430273;
	b=i4L0wF8YFesvkTeYn8nOir51eVue11hTdyfaDXpLbH2gYTAGbzlYLQtqrjmTfODEwS5S
	 vcCOeSWD1ENHjvhQCUY0NggHCHVfj4IwxMfW/L5SLKm+okvNy/zyiROsTNh2HcSuMYVtw
	 9g+SpJl84sYvXJwnJf2ziVEfVKHGl1tiz9O1JpjEUHbWK6ZUtPoWiyG+x9nPdv9EhSxbx
	 00fOrwWMkiXm69c5RaroHDjuIxy76v3PCZenPrnAjC37xEOZAZG8a3de0Alkz9eLOpmFx
	 M51Zl2iPVXNSuJBDfGHavVtGaoJ4Y9o8C3IdsZ8vVrzYURJRcckWYSLtiIBlTWOf5Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
	b=J8D2a4ommb+3rJl36MCv9FWgpjuERl6wAHTjdNCppYE1z0VG9CUzcN5c4qR87b7MCFnc
	 5R1pnav067XOtUT+I5j8GavnJqJztuQ1JV+yqcPg0+PLAee+SichsNE3MCVd+v1dVtMQN
	 hw0Q9dBdUfWfx/ktiubIgn8yytU03PYZMdpebBYW7/sSKt9UpNkSrNZdTBbrgZG/Q5Hn0
	 auXUWHvaKd5HbwU8sxyt6HVThdIoAMYLy5FUUuVnCCrz/glYKdEVe6miXlV3uIMALb4Y5
	 E8X1bPJ9mnzF40hBsOvaP+bqyRDi9IAO/qIJt1x67fOd//qpJPBwA2AoWBDMaPbOqJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yhrb/6xH";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306C7606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhrb/6xH
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1322573f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430271; x=1798035071; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
        b=yhrb/6xH2xdSayyMziRg2/CnrrcbOgVOhxYe8y7hqShk+cHguTZs1NLii4R1QzPufk
         oAdc6z6HFqiw0VgPHcFRjd2PNNtbcVp9KpZEr92bFlwNBtbB3G/VOjt3LTbCE84S3CDg
         zIH1lqADiGBiiMOPJsEe80Pj7eXn2axF+Vy9+wKgwKvOL4nkg7HGJpmOPTS9uLM1Dwrf
         H3fPQaOrivDW0JfUb6Fapm0yxhrtWF2zwwSCyDfvhsdknJ2SU2kAidorcGxPy0jMBr2h
         MTHbH87Jf44wpLtBvyoRDTIRuQbFgY7u5JRzKwsA2IisFGn8z/J4okrTe13+XI3Ye3wm
         2t5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430271; x=1798035071;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
        b=1Kd97pZW4ehBDvRj6IMYXH9goHz0RTfKAEF92E3VJ/G+SKwNAW617muAejMQEHWCgE
         NyiqyUwQcGhD6xnbJSYcYK38st/E1ek0PdXAgui1JijGA/KCz5ddcU71/UWbRDjXBFg6
         iMZkkxyykaW1TjRPZ8fIhgm2OHTbnkyW4pphMFAubHzo7HNe4gC0wEzmmOhkRk4E1CF4
         iCodJrvnSl+2Dcv06UdctqrvIXq7VgeTplfCP3+UvAJMK+6mhV9FHQayzLau2ji1uUeZ
         OpmQDhVm0c+rKUgh+OQzVqDUfnkPzQfTegfsaqGOJUUGqoFhdvoFw9OdJANinmKs759b
         DpBw==
X-Forwarded-Encrypted: i=1; AL+hErEZoZTV5d1z+P7W5ToG/BLqY4XIeY3NXu9Radx6SInFOBMhZ/3k5SQWQ5Or0VzKOlYZ4PogQTck/+2j@vger.kernel.org
X-Gm-Message-State: AB4q+uGZkFVXG4hKx25bLCJBUk2+5NXBTtUBqX1fKhCAmU5wPZHNFTX5
	todF7BfKYJ3Ft/PPk7LzcArHZKIFtioGqQHMzuL5112gFOolUSXG8AOf
X-Gm-Gg: AZFdTZfrFquot5oxBx2C74cKiX2x7B1BTso5EzNIygSmUFACVlnbgYWO8B4wPJmj15o
	H4rZcO9I7SlZbPMDuWBGyF9fatAUrIgxZnBd3sf8nKs9fZaeTHTcBihDELK/RA1Xx3F8BCoEZMS
	iQpEfJEG+JdvYEKYispjjL5s5oiuTuMvcMnNPgx7NLgh4I/a+t90w5gY9wbkhmXe94bm7O7ugdH
	fMSm9KCRR8DInBJ7/auTVmXRXpSDd3WDNER0ufAiRybQVpHTjMLFtakd7UVY6QkhvbY9Z+ICNDe
	JcdhxlQQ3zsPg7TH3pTYe86rIcrB99BZxs+DP5TDRSES8f5OmANGiWeXjCK6iBMCx6wppoemLd0
	wo45rqQdyo2juUcmBNwokxreJq78fxtiDEfTIuDO8ZyN4++IQVQD7PxkZPbjnDyktaW5nlfz9qr
	hbpzSUuUO3c7nV37OutzHFsYBaNty/0Dkvlrnbc0Mao9j7tXL/EqQLnJz9Vh52M2shXMCucPrc1
	UWny9ReZY/dFwKC8QxOtTcBzj8ia+WXv4x19He/paj0I+LCX3Y1ts0PrHJTl1Ta0WAyaSpxJJcp
	I25scGwyVV6SFckYLnHEcYHAlGtnGUAN8E9BhOzHfp4lRqQ2FeaEuVV1xc2LhvajMJEy0aeE5v+
	AwBym2C2x4EqSe8KrDyidx7xSBzdmfzATuIV72Wg3rt7pevdQNKzpLDw=
X-Received: by 2002:a05:6000:2c08:b0:4eb:3bdb:4421 with SMTP id ffacd0b85a97d-4eb3bdb4606mr1725250f8f.39.1797430271374;
        Wed, 16 Dec 2026 06:11:11 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm6117945f8f.40.2026.12.16.06.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:11:10 -0800 (PST)
Date: Wed, 16 Dec 2026 14:11:05 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, linux@analog.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <xp4oxvrr4cqw3oclphzvjlhnttk6nrrehx6wbylxkenoxr6mkv@fl4fnsk2hggs>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
 <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
 <20261216134814.48df5f564e1c8178@analog.com>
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
In-Reply-To: <20261216134814.48df5f564e1c8178@analog.com>

On 16/12/26 13:48, Nuno Sá wrote:
> On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:
> > On 16/12/26 09:51, Rodrigo Alencar wrote:
> > > On 16/12/26 00:47, Jonathan Cameron wrote:
> > > > 
> > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > > +	{
> > > > > > > > +		.name = "calibphase",  
> > > > > > > 
> > > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > > second user of it though...  
> > > > > >
> > > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > > Then, maybe I could have it documented under:
> > > > > >
> > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > > > > 
> > > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > > mask. Up to Jonathan though.
> > > > 
> > > > This one is 'natural' enough that I think that is a good idea.
> > > > However I think we just ran out of space.
> > > > So we'd need to add a new set of info_mask_* and the available
> > > > counter parts.
> > > > 
> > > > I don't have a particularly clean solution for that.
> > > > 
> > > > Can either go u64 for each of them and have to bounce
> > > > them through bitmap_from_u64() to use the iterators or
> > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > quite a while so another 32 bits should take us through
> > > > a few years.  After that we'll have to just add additional
> > > > elements and have some.  So my preference is use u64 and
> > > > have slightly more complex core code and set with BIT_ULL()
> > > > for the upper bits.
> > > > 
> > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > no impact on 64 bit systems.
> > > > 
> > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > it feels a bit mean to make it Rodrigo's problem.
> > > 
> > > I would not bother. However, read_raw() and write_raw() callbacks use:
> > > 
> > > 	long mask
> > > 
> > > as parameter. That would be a massive refactoring, unless new callbacks
> > > are introduced and the old ones deprecated. Maybe that would require a
> > > separate patch series. And I suppose it would need to be done carefully,
> > > for instance, instead of using val and val2, I would have an "union iio_val"
> > > to cover multiple formats in a single type, rather than having this integer
> > > breakdown.
> > > 
> > > With all the above, that might be too much for now.
> >
> > You can ignore my overthinking.
> 
> Which led to my own overthinking in the previous reply :). long info is
> not really an issue

That’s true; I led you into an error, just as I myself was led into error
by the parameter name.

> 
> >
> > I could not help but give it a thought. I suppose that the following scales
> > better:
> >
> > /*
> >  * struct that covers both standard and extended attrs
> >  * (we dont need read/write func pointers for each attr)
> >  */
> > struct iio_chan_attr_info {
> > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
> > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value
> 
> If I'm not missing nothing the above could be a bit tricky. We would
> need to make sure ext_info private value to not clash with typical INFO
> stuff. Or do you mean having combined_attr_info making the distinction?
> If so, not sure it's much better than the dedicated callbacks for
> ext_info attrs.

In fact, 'name' would indicate if it is an extend attr or not.
That might not look nice indeed.

> > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > 	enum iio_shared_by shared;
> > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
> > };
> >
> > struct iio_chan_spec {
> > 	/* ... */
> > 	union {
> > 	        const struct iio_chan_attr_info *attr_info; // new pointer     
> > 	        const struct iio_chan_spec_ext_info *ext_info;
> > 	}
> > 	/* ... */
> > 	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
> > };
> >
> > union iio_val {
> > 	s64 integer64;
> > 	s64 decimal64;
> > 	struct {
> > 		s32 integer;
> > 		s32 fract;
> > 	};
> > 	struct {
> > 		s32 numerator;
> > 		s32 denominator;
> > 	} fractional;
> > 	struct {
> > 		s32 numerator;
> > 		s32 exponent;
> > 	} fractional_log2;
> > 	char character;
> > };
> 
> I do like the above union. But this is kind of a big refactor that is
> not strictly needed for having >= 32 masks so not sure if it should
> depend on it.

You're right, I only went into it because I told myself new read/write
callbacks were needed. =(

That makes Jonathan's proposal the easiest option forward to support
>= 32 masks.

> - Nuno Sá
> 
> >
> > struct iio_info {
> > 	/* ... */
> > 	int (*read_chan_attr)(struct iio_dev *indio_dev,
> > 			      struct iio_chan_spec const *chan,
> > 			      struct iio_chan_attr_info const *info,
> > 			      union iio_val *val);
> >         int (*read_chan_attr_avail)(struct iio_dev *indio_dev,
> > 				    struct iio_chan_spec const *chan,
> > 				    struct iio_chan_attr_info const *info,
> > 				    const union iio_val **vals,
> > 				    size_t *length);
> > 	int (*write_chan_attr)(struct iio_dev *indio_dev,
> > 			       struct iio_chan_spec const *chan,
> > 			       struct iio_chan_attr_info const *info,
> > 			       union iio_val const *val);
> > 	/* ... */
> > };
> >
> > There are trade-offs involved, but all of that should cover every attribute
> > we may have at the moment, plus, it works as an extension without driver
> > refactoring.

-- 
Kind regards,

Rodrigo Alencar
