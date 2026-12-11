Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961680;
	b=Z87KvI/fZ50QcLefN5KPgieMPWiqX7pb8AYqT2rYYWnfrNs2bHDPLq6rWj4+pmTM0thL
	 WO3pOsDzwM+tbr3qUjYwFaXzfUoM6XsTNdN4gHxGRHEUujXkQgbG46M64GWF81v6OBiZM
	 ArTqju9gNtqxMer5398j/min9ojI4zekcUUI8STYn5TKYeEJHnx5NESBZnPyZUkSZeKi7
	 R6OTJShiSN1lVOwXpqnw7+4UMhjpfVKe+sSvW/xYXmgecbguNAZ5dPJ0G6K2GNitev7xF
	 X7uFKHImrVKj7Yk6zUp3c4Pwz7U91uhL3Ul2jN3uncTp4SqNwtR/5FH5zkNJPz/r6xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961680;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=zNTnJxv9ShU93bycwT1vQs32bwTOY6nYJ3kO5X0x8C4=;
	b=Yj+AFStZ6TSehqJ1YvZfTBypG8b065ihlj/vFOUFYmlU7ntPRMPmNWjWDHs9G1ddNjYw
	 cobEV+Xn584Xzs/eyoHRUD2HbITctDe4Q08mCIeUHB9rL8ZDcGva++YkeqfCBHRWrSGcy
	 13uWohZfFuRNEprn7HEtpLyHRl5kep2PBpUVkndSv+r2LxSgSNBI7VMTaYeEiTYEl5lmp
	 5TKSMUh4sGeEkKiS43GmI71GLHfWpERav91HIoCvGOV37m0BFtJpzW83fB5lqsyrLPGyA
	 IbLH6TzMec3xmqUFhpbzGIq3d3YCTzUc0IH5roGQgxtP0WQPRs/6ReSXhay6cd+slyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m8YKISxX;
	arc=none smtp.remote-ip=91.218.175.168
Received: from mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479CE606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 479CE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m8YKISxX
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RLWyva8o3C6aF9hyTj6kGYf8Quk95hYKOaYa9NMTbDI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796961678; v=1; x=1797566478;
 b=m8YKISxXuUjLFkcs7RIOqt1Dy7jazpFqHg8jKCvdQUlnj6M3kiiBB8tkdYhoZNAr1+NQEoqr
 sjr7PJP8++kkF3eJI3kHzS/MVxzf2/VpUYX6zE77EjflP0vQGPGuGGNfm2S1ud0INA2817dYUaL
 wfcOsmRzaejKUdwCXfL4FpPw=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6db545ca79774929;
	Fri, 11 Dec 2026 04:01:18 +0000
X-Mizu-Trace-ID: 6db545ca79774929
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 04:01:08 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, maxwell@maxwelld.cc,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v2 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <20261211040108.GC486261@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
 <45372cd111b6f23539227e6b568fd807a0b7cd91.1796211342.git.akhilesh.patil@linux.dev>
 <21A173A6-B3D6-45B2-9210-0ECD8CC8C992@linux.dev>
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
In-Reply-To: <21A173A6-B3D6-45B2-9210-0ECD8CC8C992@linux.dev>

On Mon, Dec 07, 2026 at 09:01:49PM +0600, Siratul Islam wrote:
> 
> 
> > On Dec 2, 2026, at 6:24 PM, Akhilesh Patil <akhilesh.patil@linux.dev> wrote:
> > 
> > Add bindings for acd10 CO2 sensor. This sensor has UART serial interface
> > with 1200 baudrate and can measure CO2 concentrations in the range of 400
> > to 5000 ppm.
> > 
> > Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
> > ---
> ...
> > +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/iio/chemical/aosong,acd10.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: aosong acd10 carbon dioxide sensor
> > +
> > +maintainers:
> > +  - Akhilesh Patil <akhilesh.patil@linux.dev>
> > +
> > +description:
> > +  aosong acd10 is NDIR CO2 sensor with measurement range of 400 to 5000 ppm.
> > +  It provides serial interface over UART communication with fixed baud rate of 1200.
> > +
> > +properties:
> > +  compatible:
> > +    const: aosong,acd10
> > +
> > +  vcc-supply: true
> > +
> > +required:
> > +  - compatible
> Shouldn't vcc-supply be required as well?

Referring to my previous reply on v1:
https://lore.kernel.org/linux-iio/20261202121706.GA698171@u5ce4748bae3b54.ant.amazon.com/#t

===
    2) Missing regulator support in driver --> applicable

    I use fixed 5v supply for sensor on my board, so regulator support is 
    not needed, I have kept that property not mandatory in DT bindings.
    But there is no harm adding devm_regulator_get_enabled() to support 
    driver for boards with power controlled over regulator. Added this in v2 
    patch.
===

But I agree to your point - as bindings describe hardware, this sensor 
does have vcc pin and requires external power, so we should make this 
property mandatory. Boards with fixed supply can use fixed regulator 
here. I will update this in v3.

> > +
> > +additionalProperties: false
> > +
> > +examples:
> > +  - |
> > +    serial {
> > +        co2-sensor {
> > +            compatible = "aosong,acd10";
> Should also specify the supply here in that case.

Yes.

> > +        };
> > +    };
> > +...
> > -- 
> > 2.47.3
> > 
> Also, the MAINTAINERS entry for this file should be introduced with this commit, 
> not the driver commit, as per convention.

In that case, I will split MAINTAINERS update in 2 commits in v3.

Thanks for the review !

Regards,
Akhilesh

> > 
> Best regards,
> Sirat
> 
