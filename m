Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976363;
	b=M6IBIdwWElvJtnkiu6OZ8vw298gz5V1yA9eO+OnyBRgYTuB5Z1pznCRVjiHgUALX5uF3
	 sFb+e+DdO7EXJGuUlrsgj0p38eMQsi1RV8PLIwZU5ZJBgf20r427WtlTT/zOZSEyPppYm
	 9nqsO1e+WQ/Vu2j0V3te1TebtF/6Ws1RdGq4zDFGpx2YZos6vPJz18rNfWeMrDVYdKOHb
	 EINgurkJJtSTy10qGcRbqtlsHOVErGaWTV1xzG5qmXjCsIOi/7YsNLakzzgHoHgnaICFd
	 9Oqua1iVtNcBenRJp9ZWWjK9lkWarGpbcR2sWl4zs2ByuZq//5Ez/B6zyJOnli8HMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976363;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=93qDsgZsVMnwmpFDz39nPUH0HMdI+HtXlcZNHpcC2eA=;
	b=NVk76ssGD1WXbF+d/xX0YjHrCxVUdDa0UaFMY6oRAK2QRyk/7AISXrDFlq9xhUl7y9h5
	 i/An4+ZU1KGyM0n8K1N53nuxYmXTbc7ZmpojM+y8hW9uzAkiZoB4bo4MEo1uTAO75wcBZ
	 eKyrJjxLidUA52rjlMbBwjUXg+CcA4MTuLZFHl5idRk4J7A/YU0OkgARMbNhPeOYA2qGH
	 g98UO24Px+whC0E5eDuRC5Vmc0j25zIBdAiD5KB/J2oYHA99s7+OUFW7OCst0asuoA/lD
	 8MlEXIujZnYvD4oxpka6VJkdr1thoxvcayvrKTH6OfdidZ8Em3OdmAbYb9ljcb/ttkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=U0bM2D8k;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C222606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C222606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=U0bM2D8k
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id g1oSxh79vX1kwg7mexlFp5; Tue, 22 Dec 2026 21:52:36 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id g7mexU3WahDA5g7mexIPWM; Tue, 22 Dec 2026 21:52:36 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b2af124
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=KKAkSRfTAAAA:8
 a=A28nrgJ7nHenuIUtve4A:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=cvBusfyB2V15izCimMoJ:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=93qDsgZsVMnwmpFDz39nPUH0HMdI+HtXlcZNHpcC2eA=; b=U0bM2D8kFb3t
	vFi9XAe+hfrizjwXcfmkes9WH9x2ZZWz77pAQXS06MvNft8cv8uNHun9wyhqPxvRQkW77vkHk72tm
	i+ihkIOU+ndR40yOVB4ItOwARUjiN3O8Mo60jOx/TYHevI44caSXF1gNwwq1BjkeCLqTs9uAnO2IN
	LDUQ7aGwyxa7q7e6b09eNUn5mqQiprSmPHYwT7EBy+QipcyEUhjCQeOcYOwbKzt5/S+ad8MQtqnCb
	GH3OIaTbEBXAS5zM7jZzsYg68SqJkr4s6t6qgUGjaqTc/NPeolC9C0jYJkRAED9/RdBikXKcbRsjL
	YykadjktU9j4gs3r4clq8A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33170 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xg7mb-00000000NTD-047Q;
	Wed, 23 Dec 2026 03:22:33 +0530
Date: Tue, 22 Dec 2026 13:52:31 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
	mfd@lists.linux.dev, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
Message-ID: <5caf8346-dfc4-4020-892b-3f8118d91d2e@roeck-us.net>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261220182029.64e4080f@jic23-hlaptop>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261220182029.64e4080f@jic23-hlaptop>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xg7mb-00000000NTD-047Q
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33170
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 11
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfE+dDhVJJpJWwT5nHcjSNn1BeE5l1JJ32iIgk90DlPsYgP6ibU9w2aXuDfthzv6jirxJlGnlC92tfd55GlxPd1e3IvG5bUk6CpJH0Ollz28wxnzTXxnu
 ZCLuJ4LF3tW1s5JcVaNAY6GbFVrKgpY+sRtyHwt1zo1E3G8UbaAGq3QqtXaxiepNT/plBtrx+y1GsuvEfWwcmZxDXsNBZgNCgOPdzlrhDlA7WoYO7SP0IDDH

On Sun, Dec 20, 2026 at 06:20:29PM +0000, Jonathan Cameron wrote:
> On Thu, 17 Dec 2026 22:34:01 +0000
> André Draszik <andre.draszik@linaro.org> wrote:
> 
> > The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
> > and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
> > measures the power or current of up to eight of its buck converter and
> > LDO outputs, and of three external rails sensed across shunt resistors,
> > using a multiplexed 12-bit ADC, and accumulates the power samples.
> > 
> > This series adds DT bindings, an IIO driver, and Pixel DT support for
> > the power meters, providing:
> >   * single-shot power and current readings for all regulator outputs
> >     and the external rails described in DT, the voltage of the external
> >     rails, and the battery voltage;
> >   * a triggered buffer with up to eight inputs and the accumulated
> >     energy of each buffered rail;
> >   * hwmon support through iio-hwmon nodes in the Pixel DT.
> 
> There are some hints at possible reasons in here, but in general for
> a device that is clearly meant for hardware monitoring, please add
> some description of why an IIO driver makes more sense than a HWMON one.
> 
> Also, please +CC Hmwon list and maintainers. It is good to make sure
> they are aware and accept the reasoning.  A few times we've made what
> with hindsight were somewhat dubious decisions on this!
> 
> +CC Guenter.
> 

I gave up arguing about this. In my experience, anyone who wants to
implement an IIO driver will insist to do so, and nothing will convince
them otherwise. That the iio-hwmon interface is broken (it was not one
of my best ideas) will most definitely not be accepted. On top of that,
nowadays you can simply ask some AI "give me arguments for implementing
support for this chip as IIO driver and not as hwmon driver", and it will
provide you with a large number of compelling sounding arguments.

Guenter
