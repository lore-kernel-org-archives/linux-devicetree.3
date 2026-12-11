Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985957;
	b=TW/RCkKwJJDkgVjgyykW4V2FoBb94BJ3opHiybPrYH3LxvbVewNTZcQGm2wnWaaYBnff
	 r5J2snsk/rcKabBvai4HhM/phdAXV/SX0/yYxhsD2WkIk30LSfSaOS4vF8D4loG+Ia49m
	 8qhSWPlUNH33UtvEBSUZV5nWOwHq+nKjhux7+KYrEOUT8sIYf8OWA4rmMafdNwhv5ZpqT
	 c/QzwEbwQoeN+8KWr2Sqjd0KGcMoWJVRO0aHSVSpkyLE0Os9B8qDsduKyOvF9kSIFnkUV
	 7xZTAcRUHrJypfT+Q3oGnu9kOJ9Gw4adRsm/pjbPuSddZahQZrgBOIaASoGx6v/IzAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985957;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=PMRj9R8qAk7GItDIvvJNEPjX44VNe4gN4CcAPwuSRNM=;
	b=aS9k8JzBKu/O3TzGxGEHC0cDHHtCH5MnGm9KMgA8Sccq1vQ9RaBqOR6yVe6rBkzC+FY/
	 DuFWi2AuNgNBVp9VPMW3erWOsnyUaVD8NwqkiCmQFExR83o5VU+4cMCA/ZePvJ8IOHlSy
	 7P/JsPywDShEhzesZ1jm55z96kJJi3caG38P1aSKethpaMArbWJaOPxmDtc/rl6uIeRcK
	 nHpF8ysb2SZwWPmxEPwAHZ51dzzNTUZZgt2MYiJEQNsz3BaennmrKmeMHQEaLJ9NiOFUO
	 uRr51CD/gPs5vh9CRzAaeDCawSrd+VEsqXMXmu0DEvBLB3X9uVq9O+41gd7mLG+7hcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="KwjTDp/G";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAED5606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAED5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KwjTDp/G
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0D11F4E41968;
	Fri, 11 Dec 2026 10:45:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE4FF60223;
	Fri, 11 Dec 2026 10:45:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 43F9711ED04E6;
	Fri, 11 Dec 2026 11:45:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796985953; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PMRj9R8qAk7GItDIvvJNEPjX44VNe4gN4CcAPwuSRNM=;
	b=KwjTDp/GaoCcjAk0OpscsVd1JvAoMV3yvDuCaIfzh/Kz6+F6AbDDv2O86jSL2d7q7IIlEz
	dTrJp0dSI4q4WqjBch2TA9C4lcfVvgFmla3EbCcdgOTe2AuF5j6kWjuToKpMyI3UNq4bH5
	t7T67LQgtvSpgSBsjoyqVA79l9BVHPB8DpChODYnv4W4vXjHNDA7MHJM61/biyqDGzG1Qm
	igeZaMWswl0Imn/zA2fdIKAzqH+JjrP8nVYMGvZ9iaY/61kzR4EbrJ2L1ytZqEl+ZB0VDa
	XpXf5b3L+JvuLGmybv4cSbe+KUaGTH8PDLsyu4GC2QPu6U/4y8sxpe2Aa/U94A==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <u.kleine-koenig@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jun Chang <jun.chang@metanoia-comm.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Randolph Sheng-Kai =?UTF-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: metanoia: add MT2824 PLL driver
Date: Fri, 11 Dec 2026 11:45:50 +0100
Message-ID: <EeG90nsZR1Kvuq4NIR4epQ@bootlin.com>
In-Reply-To: <axrnIUZ-_x0VtfMG@monoceros>
References:
 <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-3-3b9858947189@bootlin.com>
 <axrnIUZ-_x0VtfMG@monoceros>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Thursday, 10 December 2026 at 18:54:51 CET, Uwe Kleine-K=C3=B6nig wrote:
> On Thu, Dec 10, 2026 at 11:57:34AM +0100, Beno=C3=AEt Monin wrote:
> > +#include <linux/mod_devicetable.h>
> > +#include <linux/platform_device.h>
>=20
> <linux/platform_device.h> already provides struct of_device_id with less
> overhead than <linux/mod_devicetable.h>. So please drop
> <linux/mod_devicetable.h>.
>=20
> Similar for patch 4/4.
>=20
Thanks, will do.

> Best regards
> Uwe
>=20


Best regards,
=2D-=20
Beno=C3=AEt


