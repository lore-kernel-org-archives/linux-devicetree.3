Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325087;
	b=F4Uddd5NpHgXMG1kEjUNH1EuVaWX4fTONubaENeKfBzqsbfw5GNQzx0KI7ZYxxCyI4UG
	 UFNMsg8bsTmm7uBsSHDuTiIwgbVrlPOIN+A5ZvMQEEzET400MxuN3OM14LFDmGKjWnKj+
	 2ULufMUtRFtk0Qhow9ST+Mdp0isVho6gIeM4hiW8Z6SGi05cPI6CmOCM5tRgPPq8ttFDF
	 AGCX/89ZEHZRdslzMrvcozqqrskBsbDquLa39+ix+rqWocFkdJvF1IwHANgfjbToGfuiv
	 qH9VAuVAsXCqB//rRsps6JtDaWfbZI/m1RpQy6ZaJ6/ZPkwlkxyb1li3KhjkZu/ZnvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
	b=yThNrJr1WtiuMBODKq0uYHPnAxjOsKy+ukxlJVQGBbrlWyAmie01EpMV6potdV0bT7Jx
	 JIhM2J/IgBAGD9mqZqV4fGmZFgeQggBvQ6db+anqW+LPNvVwCt5cZRBZEG/0TnSUB44qt
	 lvZg9G74H9rrapc+UYBy/TtAvk0afL2313Wb3iKe3qctPv4hRUvJp4UOg4gBNkZ9qZEck
	 5l5xcsK+1wJWSyh2IiQkB9oq4zAfOL+GW+JctTLIcWMWcmJtN6r0VzxQpq7eAcDkzbeTE
	 Ioseyfsl/iAMeo2QP9xuEPCn2bojdwc6sETikmYturHr2TpVrhIjtADhM2NXvQheq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8qFzKI0;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17AE606A32D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8qFzKI0
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so3966395e9.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325085; x=1797929885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
        b=G8qFzKI0dpeLgVZTYEygX1W0fcPSwWZ0JysdYQDapWGC2V6FHuv2fY3Ed9AfQ/MKxn
         lXj1dJDNvGi7aMw7Zpn+8xMzFrLvKT85QS4SKz72DEWWl2JhNTF0mX9cRd6kyoUVR8YT
         xbgMBoqH5o3gBndQuhjnMFRPeRZnDcDvhZNwFEt6NoKa3Ad0W62xyA9A+Is+169a8AA7
         Jn1neN4V3fKZnYaEKKxTYxhqowCuUCn8ca5u4t81jb+p/lAjDCQy63hdFy6JP+hkT46v
         l6Bvv7/6vkAdKpgVcYWOOJPkkoAZzXZV8Vr6xA9SvcGK7i3Uod3dFENL3yP9dlXUcdu3
         Eg/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325085; x=1797929885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
        b=eB/VtQqtOW5atIw/5jgUFRGQdjgeMthWGncgfMf416VX8uRQfKfo6OrATXv+5MlVbt
         4Khbgc5DZMmLahWbksg5b3QTSN8oSQGIta3eJVBdzPjQo2v9NoRdglP0iHjNtmZxIirl
         ACL2/xrP/qKPxi/GX6DPaV+kRt0wTpnIZChZtbE80zaRjTjU/qvLh2DMAaflMsouNz4s
         Cwx2L1YSLwWeIz9sb96XQLcy5xxrnXvV+RHVR/83KS3iX2UBAZGoT/DWc4pH58/tWfbJ
         hIy3DHPvIxeOKiSojPY3Y42jHnUBICjV5i6DCMrHoBe8SJh2y6UlDjUfyEEtyWcIxR68
         PnYw==
X-Forwarded-Encrypted: i=1; AL+hErF2HKf4VfPbltK1QKB5qWOfzxRQE/DyJ/4pBveI7lnuA+i2VCWQSN7i/tY55jFiU7R5FxMqdFgevqlE@vger.kernel.org
X-Gm-Message-State: APuU4Z8yUlq+xbqu1HicsRyhMa33exDzKx3F6nTOzI1MSEDyXkCZ4Xup
	e27CyqdPC2IfpcNaG6R0Ch+PpU1AvnjfdhQjoFi3F1VlIublcqWn25s+
X-Gm-Gg: AZFdTZdskpqb2Hi3NTIyOwGGN0oFc9vZGSgMC69irC7IQ6RnornReeykumcV2nuPNiw
	qEhrDk4ImydD3GRHLpi18+HITDQNazKRIAHHgx3I9+OY5y7oFywTFYoganzQquYZuyTKh3nzoq3
	OySSjJY6Kxl9hg+3gAn6WtFQuwaYapWKrBl+qebn4C2MgNbZVTHWnrGajcQwIQAGzzS8mB3IAW4
	3AMDfY1ssCOxJam90b7zOWGj+J5WO5Kmy06vHCJ81zx3oyn+G17tGTdLVDRijiqEJHTTBeKs3zm
	Uwc8Do87scH9dm5k7BU1p07UR1Ow7SxUmXsz5y2wNcwhI6kqdWfN45kFoFQvmAx/irLEnT60gKw
	cGmI1tiJvOfTRV4ZVP5pw8vfJYA85d6ZA3JUhW79finhaQq0B6Z1qXqiVHgrCEOw+uwt70+83mu
	GFg5wH2Fr8dcKTlxsExdDZP+m4EJHAWsy7pkN8TqGwWsJTky6JVwmtMeJhpGxg4+Jc9t/3HuJLq
	mshUXj9yrzpF1UAgIHJXn3oImlHipbsZZ+ohYj9WGBgrwpH4psYJq/8rK0fdtggPGP1mHGb6yRH
	9cIJ1OKA5EcewDPeoi9uBadouDA6/n807BFEerdiFmG5Dk6xsQV4BxGLmDk8nzFqMErKSq6Oj52
	kIZ1Ja88Ql4rvvErsnp9oQBQSDF3UJBYc1eoWL47vLlDyPVs3+OY=
X-Received: by 2002:a05:600c:4f83:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bc368cb864mr151457325e9.23.1797325084807;
        Tue, 15 Dec 2026 00:58:04 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e51e8a1sm2259931f8f.17.2026.12.15.00.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:03 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 08:58:01 +0000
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
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <kfm3rmlpr62yitcwhoh6jqrqpretsbe4u35blb2r6mdbrjwxuv@yzojepsz2mgd>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
 <20261214041146.48b5f226@jic23-hlaptop>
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
In-Reply-To: <20261214041146.48b5f226@jic23-hlaptop>

On 14/12/26 04:11, Jonathan Cameron wrote:
> > +  clocks:
> > +    description:
> > +      LO input clock. The clock rate must represent the actual frequency at
> > +      the LO input pin. If the clock source is divided before reaching the
> > +      device, the divider should be modeled with a fixed-factor-clock node.
> > +      When absent, the LO input is driven by a source that is not described
> > +      as a clock, and its frequency is provided by other means.
> Other means?  How?

Well, it could be a PLL or a DDS output or simply a test instrument. The LO input
could be hopping in frequency as well. Will have this description text adjusted.
 
> > +    maxItems: 1
> > +
> > +  clock-names:
> > +    items:
> > +      - const: lo-input

-- 
Kind regards,

Rodrigo Alencar
