Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850207;
	b=lXX5KihXDxobf/YKKR7u9zSokJxhvHrij6cdAlLwzWpmQX2AEY/ulnCzgdT1o813M7sc
	 7T3XX2BJ4SsbKYYaLKdoVTgQHUdqbER+tO+12wsuSsW9bJrQ7pRrSHaDe6PSZYpJb5JKW
	 hoBCRfkfdAuVvoSWRnKl/vJOpKBs8qCxwZrmTNTK1sijrvcSFQow1rlnqn967Xdz+wJZM
	 5Zz+y40xLOSuGmPnIeCCUfOjapgImTCOGbIeepp5x2UXdT9Z/5WN8FYoH2lpKJ1D/2pOQ
	 +90PzhVyQozr0s8Pw+i0RKD4gDUaTnme1K8AdsInL6nPqMz8BJl7zriz3xqvJdRfDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850207;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:
	 X-CPGSPASS:X-Hop-Count:X-CMS-RootMailID:References;
	bh=CCbGheXDlR7KgxVKhrmVYlnXS+zCTTYwEiK/lzJ5diM=;
	b=lkHJT1Hl1W75GNsYdG6GF9/tTFrQ6rDHbaNelX3GFoNZ63BoW4EGq4RjhpTBrNxdVvLd
	 Av89HA+CqJU0J/3u3wQdsH5sygoLXZpRHYak1yMm7rDxBWvrdikVcPPeYrLuOBKdJIOQx
	 7ms6uJi54afl884oPO4vuK2i+FNtJoeqXNU+Bhi7pFiXr2Dn24WBPrADWioPPjXgLR8WD
	 YgbudOhH7glSM2E0twMFWddt+s9/lRg6r5TFk2xcvS/uoXNU4cQzJc0ksLc7u2pM/4XBZ
	 hNiqQ+6zTa0H48rG42ReVjnlrpjwd/PaBxeNzE3U1fC7z/7mHe4ud8O9sXl9dSXST2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UZP1yIhw;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41054606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41054606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UZP1yIhw
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261221105003epoutp04337f95d6b168f19d1e3c6a84300f6b5c~zPzwD4HAc2971229712epoutp04B
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:50:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261221105003epoutp04337f95d6b168f19d1e3c6a84300f6b5c~zPzwD4HAc2971229712epoutp04B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797850203;
	bh=CCbGheXDlR7KgxVKhrmVYlnXS+zCTTYwEiK/lzJ5diM=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=UZP1yIhwj2Miw7VKK3EGcwgaRICTrfhvZXxBOyTVqIQuHpmS7Ci0vRqbXLoPUESO0
	 wEaIp++cgQzKsJsB+9JKZlTnnqz5yFV7yd6wXUJpVsKOHi69KyddxK8pxC5IWVXg+D
	 0YugxWw+uIfaL69wN1syjIWWt0LrAaPUNX31nzxY=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261221105002epcas5p199e78adfe5a801f27fadf757968ec0cf~zPzvjGKOJ0833608336epcas5p1J;
	Mon, 21 Dec 2026 10:50:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jtFQL4hxhz6B9mB; Mon, 21 Dec
	2026 10:50:02 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261221090848epcas5p33646ed002518e0ffb6327d481de6ffef~zObWajoHO1674516745epcas5p3l;
	Mon, 21 Dec 2026 09:08:48 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip1.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221090846epsmtip14e9662b16b9cfcd52f3e982053b5ede7~zObUVoGOv0890008900epsmtip1e;
	Mon, 21 Dec 2026 09:08:46 +0000 (GMT)
From: "Alim Akhtar" <alim.akhtar@samsung.com>
To: "'Krzysztof Kozlowski'" <krzysztof.kozlowski@oss.qualcomm.com>,
	"'Krzysztof Kozlowski'" <krzk@kernel.org>, "'Sylwester Nawrocki'"
	<s.nawrocki@samsung.com>, "'Chanwoo Choi'" <cw00.choi@samsung.com>, "'Peter
 Griffin'" <peter.griffin@linaro.org>, "'Stephen Boyd'" <sboyd@kernel.org>,
	"'Brian Masney'" <bmasney+clk@redhat.com>, "'Jerome Brunet'"
	<jbrunet+clk@baylibre.com>, "'Rob Herring'" <robh@kernel.org>, "'Conor
 Dooley'" <conor+dt@kernel.org>, "'Sam Protsenko'" <joe.skb7@gmail.com>
Cc: <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-2-daab0fa130a0@oss.qualcomm.com>
Subject: RE: [PATCH 2/4] clk: samsung: exynos7870: Do not define number of
 clocks in bindings
Date: Mon, 21 Dec 2026 14:38:44 +0530
Message-ID: <1653986196.21797850202646.JavaMail.EPCPADP1NEW$@epcpadp1new>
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
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQJYFwzEFvSEndjA32sya5v1NUQbbAEf7uTsAU4uq+i2XrZnoA==
Content-Language: en-us
X-CMS-MailID: 20261221090848epcas5p33646ed002518e0ffb6327d481de6ffef
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261221083603epcas5p45923b762f807b736e757c70dd905d7c1
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
	<CGME20261221083603epcas5p45923b762f807b736e757c70dd905d7c1@epcas5p4.samsung.com>
	<20261221-clk-samsung-nr-clks-v1-2-daab0fa130a0@oss.qualcomm.com>



> -----Original Message-----
> From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Sent: Monday, December 21, 2026 2:06 PM
> To: Krzysztof Kozlowski <krzk@kernel.org>; Sylwester Nawrocki
> <s.nawrocki@samsung.com>; Chanwoo Choi <cw00.choi@samsung.com>;
> Peter Griffin <peter.griffin@linaro.org>; Alim Akhtar
> <alim.akhtar@samsung.com>; Stephen Boyd <sboyd@kernel.org>; Brian
> Masney <bmasney+clk@redhat.com>; Jerome Brunet
> <jbrunet+clk@baylibre.com>; Rob Herring <robh@kernel.org>; Conor
> Dooley <conor+dt@kernel.org>; Sam Protsenko <joe.skb7@gmail.com>
> Cc: linux-samsung-soc@vger.kernel.org; linux-clk@vger.kernel.org; linux-
> arm-kernel@lists.infradead.org; devicetree@vger.kernel.org; Krzysztof
> Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Subject: [PATCH 2/4] clk: samsung: exynos7870: Do not define number of
> clocks in bindings
>=20
> Number of clocks supported by Linux drivers might vary - sometimes we add
> new clocks, not exposed previously.  Therefore these numbers of clocks
> should not be in the bindings, as that prevents changing them.
>=20
> Define number of clocks per each clock controller inside the driver direc=
tly.
>=20
> Signed-off-by: Krzysztof Kozlowski
> <krzysztof.kozlowski@oss.qualcomm.com>
> ---
Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>



