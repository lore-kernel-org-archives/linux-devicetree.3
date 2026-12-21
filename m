Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859218;
	b=bFuo2JCeHHlBRBSPYdVxWjKg6bNJRwZMb15/8XPlRy1X75T01K9OEfi4D04QYprMkLbv
	 QaA4b6DZzAiMI+ylDoaPWHCSF3dDtA1MSWkwJMGYajAnzizAfGSopIIgYKlLeyRIpjelQ
	 7UiAyxCpnU0l/jbBy074WO/mPMYQh1O9XgE1i0o0GJUGToLlAur9xgcdSWl1u4SOS7MNl
	 N9AvY0NysQ9vj2xt2zCN5sei3stKmgv0bNy3n1iNPJLNoN2hh5/3DqdJEppq5v0hIr4PO
	 zZmp7N0NRfBaIpLX4KaLviJE8xOFboN3RftnpYtJhTqesICsbYQwN2T9tYthzHfRHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859218;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lfPdguxfHC3ZQk6+zabPHylo1bpNZ7EUt48xo/+yIww=;
	b=cLHowvgDGgejxz6wZi7pSPhJlFbCtDAjw8NPA4805mTa22jFlCjaQaD+v+SvDjPgOjBY
	 sk2yHErfh3aTOTKPj/fN3v3koUvJVKZw59ntKFBdbdKkohkPd6iBt3uN9fFjjvFnmqGxl
	 60h0N4QX2nIzM9RNQTCyMAVuTsT/soXbyoS81M8Nbiibo2kyu/TPYhPlBafCmpBZX63ZV
	 Cl8YcBuC94FBOFevqUjqEMH1IKI90Nxwk9ovs3/P04nOHYqn0Z6lPnQRiRWFLb1lHwLR2
	 Fc0YoxI806hKdRk+sYy/4njkr4r/qYZCtfIjlVZD4VBJjFAqCM3MBd8964CPElFNMLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JYyKLUvT;
	arc=none smtp.remote-ip=91.218.175.45
Received: from mta0.migadu.com (out-45.mta0.migadu.com [91.218.175.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F4F606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F4F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JYyKLUvT
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gByPG2/MfkTG419avVTyfXv0O3hoI9apmeBL+KwpzWM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797859214; v=1; x=1798464014;
 b=JYyKLUvTfLn2US3PY/QMakqd7CVXqmLNutC9++y0nxgF6RR3Y4hMZRaDhC52hccBF7SDmHLz
 157x0DxCgdfBUFX+I6aGJ6P8I+FJ2VWGY6cZzfilcu9c3wl6yzO3ygRK0T0ziyeTXFitiLvlPld
 L5BLu9rZRqkwmZxMXEsxKP3E=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 60c05abb6c89f308;
	Mon, 21 Dec 2026 13:20:12 +0000
X-Mizu-Trace-ID: 60c05abb6c89f308
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:20:04 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v4 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261221132004.GA3551035@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
 <5f4aba345d31d288ca2ac26354c3cb0e228a4908.1797475662.git.akhilesh.patil@linux.dev>
 <ayQMoO_tAeqsy_HG@ashevche-desk.local>
 <20261221042824.GA2684239@u5ce4748bae3b54.ant.amazon.com>
 <aykGWDlBXrHlcKRV@ashevche-desk.local>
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
In-Reply-To: <aykGWDlBXrHlcKRV@ashevche-desk.local>

On Mon, Dec 21, 2026 at 12:58:32PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 21, 2026 at 04:28:24AM +0000, Akhilesh Patil wrote:
> > On Thu, Dec 17, 2026 at 06:24:00PM +0200, Andy Shevchenko wrote:
> > > On Thu, Dec 17, 2026 at 04:30:18AM +0000, Akhilesh Patil wrote:
> 
> ...
> 
> > > > +CONTEXT_ANALYSIS_acd10.o := y
> > > 
> > > Why?
> > 
> > Well, this comes from Jonathan's review comment on v1:
> > https://lore.kernel.org/linux-iio/20261122192823.6a3430e6@jic23-hlaptop/
> > Where he had suggested to add __must_hold() markings.
> > 
> > Wihout this LLVM does not do context analysis on the driver at compile 
> > time.
> 
> Okay, so somewhere in between this misses the fact that context analysis is
> enabled for the entire IIO subsystem. So, why do you need a specific entry

Ahh. I see the gap now.
Context analysis is enabled for entire IIO as per:
https://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git/commit/?h=togreg&id=0b1f20666ebae9179dba33cec54a402532c362ac

This is on togreg branch on IIO tree and not yet landed in mainline. I 
was not aware about this change.
Usually, I test on latest mainline master, thats why I was observing 
above and needed specific entry for the driver.

> for your driver? What does it give?
> 

You are right, this makefile entry is not needed now, it becomes
redundant.

> ...
> 
> > I have posted v5 with these comments addressed.
> 
> You should wait for the response from me to settle down the above first.
> Do not rush!

Okay.
I will remove this from Makefile and share v6 after few days, along with 
any other review comments if posted.

Regards,
Akhilesh

> 
> -- 
> With Best Regards,
> Andy Shevchenko
> 
> 
