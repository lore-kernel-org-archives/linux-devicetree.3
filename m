Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478836;
	b=PHqVOfJW0NBdLm0mIQeFfJ9mXG/GHhJzOJJTPJCekUts+xOTbr7mPShyMP8cEdi5aCOg
	 LFGAOgeJ6VVA9JwgT+rqmxDt928NW+VNsqjyrNOPmjE0MS5Wx8ANH0K4j86cNyZ9XryjS
	 LlHtBSTe14gPM5v52uUrPpYt1/bzVRpFcla+wa3PLu4Ax+m2Q7fI0d8FaQ2qxzwEd1uZm
	 LpEOmPn6ZLjJLOim3lzersy50MW/1ikTCw5e/6dD2BMth+DYE+2/K+0LtE/hjCncirIgb
	 aInfLkubfR/UVYQcb+/h0phQh9GFlsLggWqflzBeX1Z5AzrP0AjgxzIWUkXJuCiiesw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478836;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a9XHZo3Dtd8LKRPkdiL3yFMcc5Cc84jj2N0AfphJl5o=;
	b=dVYUtGoxII8dk2vdcI0u+PHtgI6BQK48Xe3MwKDeJkavKnZVTNe+OsIRTxvWKtia5454
	 bMj7kezNf9qZ2xmkfxFQ2fltc3+8q187hcoSDY+raoJoxLo6ch30Kr5EWirUKvMW4KaAk
	 upevSZdT+YxyBdnG+UcSRQOzJwQY8fzKWsqUTGHVX71uqkEzD5QScgumt2Vrz1sQ6CRoz
	 XamL3exMiH//Ym2Gq8oCoxyhliCa+ePkOyZS2sY/GHZBl66Jhd4cb3140/ITmg+bsaM5w
	 IL9BCUZhGYMNUdc6u8LqGt4m8pypk2QY5luYsWEZA+PuuAl9X1VcKDdzeW56cnrNv3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RCvgqowj;
	arc=none smtp.remote-ip=95.215.58.53
Received: from mta1.migadu.com (out-53.mta1.migadu.com [95.215.58.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEF8606A320
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEF8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RCvgqowj
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1SHOp+fEBwENeipm184tPr/r7LaEbqm6cwmsvHkpXsA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797478833; v=1; x=1798083633;
 b=RCvgqowjVGLKrTghfsSzWdCUcr9vhvZz8MCRs1AKr0PbmGWNg1gzj9wrc5TsSqBkAXwOY/Bl
 f4xKbhxVDsz6BTwMCDkO2eFqKiTnXCce+LWTaDRRp4La6M+j2i2V/oWtEVMf3R5b4/JdZWxttRQ
 EoEvGOMushzPIMf/Z4KhpIYk=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 00244e4f0bcfec7b;
	Thu, 17 Dec 2026 03:40:27 +0000
X-Mizu-Trace-ID: 00244e4f0bcfec7b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 03:40:18 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <20261217034018.GA2022537@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <aacf4b0bcbf9aa91dc6b7348dead329503052c6b.1796958812.git.akhilesh.patil@linux.dev>
 <20261213033753.447c4d9d@jic23-hlaptop>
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
In-Reply-To: <20261213033753.447c4d9d@jic23-hlaptop>

On Sun, Dec 13, 2026 at 03:37:53AM +0000, Jonathan Cameron wrote:
> On Fri, 11 Dec 2026 04:12:31 +0000
> Akhilesh Patil <akhilesh.patil@linux.dev> wrote:
> 
> > Add bindings for acd10 CO2 sensor. This sensor has UART serial interface
> > with 1200 baudrate and can measure CO2 concentrations in the range of 400
> > to 5000 ppm.
> > 
> > Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
> A couple of trivial things.
> 
> I didn't have anything else to add on the driver patch.

Sure. Fixed in v4 patch.

> > ---
> >  .../bindings/iio/chemical/aosong,acd10.yaml   | 36 +++++++++++++++++++
> >  MAINTAINERS                                   |  6 ++++
> >  2 files changed, 42 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> > 
> > diff --git a/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> > new file mode 100644
> > index 000000000000..fd7b762cbb0d
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> > @@ -0,0 +1,36 @@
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
> 
> This line got a bit long. I think bindings are still wrapping to 80 chars in general.

Fixed.

> 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index e8f06145fb54..18da72d2064b 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -3743,6 +3743,12 @@ S:	Supported
> >  W:	http://www.akm.com/
> >  F:	drivers/iio/magnetometer/ak8974.c
> >  
> > +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> > +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> > +L:	linux-iio@vger.kernel.org
> 
> Drop the list.  There is a patch under review that drops all of these
> on basis that scripts will get them from the top level IIO entry anyway.

Sure. Dropped the list.

> 
> > +S:	Maintained
> > +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> > +
> >  AOSONG AGS02MA TVOC SENSOR DRIVER
> >  M:	Anshul Dalal <anshulusr@gmail.com>
> >  L:	linux-iio@vger.kernel.org
> 
