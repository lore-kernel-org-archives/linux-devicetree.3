Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993312;
	b=R3Kd57QCAv4LnArCGY14ca+gSvOSNmo0OSigdp+smlbHdgyTmGRyYtnRr+8kIcARKpPW
	 C4B9hyyDk6vjlT6Q9Ekx9+/ikcLKL+/mLq+ER+D/gBy0hO6zFDjiKhRge24CDnW7zFPVS
	 +T3bv0+SSska8bDaLO/NqGOW4TWjJ8WnDezRlMSWGse+C5JLwrosPhu5xvcqv5tKJXIXb
	 LCKpEOMV8A76XWb2aGu8HE+SSZuSRf3x5Y0IF3rFZaxv6RQ2tyjcjFS55uYejuFUCv/Eo
	 DmkU4xaWw3zDSisPVPN2PJMXEIRu4pHgUYhmZIkfzdPzBeiLSmvIzORobvvLRIpaOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993312;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailer:Content-Language:
	 Thread-Index:X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:
	 X-CPGSPASS:X-Hop-Count:X-CMS-RootMailID:References;
	bh=UEUienKTSYRRXA3cLKu1UcAJT9BvSUU+xWw+TWZ5Evo=;
	b=ztZ6NqdlA9dCeEtRYH2y+a9AGDfwK2PWMspFTB/wisNMxqKw5wACxdZXh6YlyxlF16Mk
	 NcHpDBUTiBJPXqwCCt6S9rW5yX1S5Phn8WZIKji809b+NErTVNqAtvpvYNEb+Gcwxb+eL
	 xXHS908quhOLawIZNVxb6NVwJnL2tzOV06BcZzbZUOurSXhXc0LSPMjgC2kcOgCCAri2h
	 F30ItXVlBcerU+pWXJMXQXjksj9NaaOqxR3vqMyztKCjFmFbLI4jvH0M7CJ62ICkoDHz/
	 tf42B5ReEGSxRUsQT0ImRFR7LnEQ13PCCpM6N5ZmCSAIJBnpHl0Qca/YnjDHDGVbT1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=YvrA+TDZ;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B679606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 02:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B679606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=YvrA+TDZ
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261223023503epoutp0426936d027acf03d620e5bc41e89172db~zwWIRDSFg0665906659epoutp04a
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 02:35:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261223023503epoutp0426936d027acf03d620e5bc41e89172db~zwWIRDSFg0665906659epoutp04a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797993303;
	bh=UEUienKTSYRRXA3cLKu1UcAJT9BvSUU+xWw+TWZ5Evo=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=YvrA+TDZArESZEWinNQNDh8TTXoG3lCrZaEbCMhlmyNKsNhMPFecSGDNXcHzIoovW
	 IUfCtis+sTzW3k5YOzp1G2v7r2L8kpNe4+fJ5SaM4FOOj/g1QxAoahUg1+GH4/Dsu4
	 9KkOkI6zlV+/P4jWqyTfDl0W4hB/CAuuS7p43q4E=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261223023502epcas5p1b22bf4e36b229c4ce8dc9dccf6d57fe6~zwWH3xpks1590215902epcas5p1O;
	Wed, 23 Dec 2026 02:35:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jvGLG5B0Rz2SSKZ; Wed, 23 Dec
	2026 02:35:02 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261222162726epcas5p35e583de9b492694200fa3712df50ca65~zoDnsrsFU1154811548epcas5p3J;
	Tue, 22 Dec 2026 16:27:26 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261222162724epsmtip2f36f6e7b653364b8f0d0d29d586213b3~zoDlYfOrT0071500715epsmtip2h;
	Tue, 22 Dec 2026 16:27:24 +0000 (GMT)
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
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>
Subject: RE: [PATCH v2 4/5] dt-bindings: clock: samsung,exynos7870-cmu:
 Remove define with number of clocks
Date: Tue, 22 Dec 2026 21:57:23 +0530
Message-ID: <1653986196.21797993302714.JavaMail.EPCPADP1NEW$@epcpadp1new>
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
Content-Language: en-us
Thread-Index: AQHnxMsk7f9b8rUkG9pH/MSnx70lNgJCfLD0AmkYUJu3L3wpQA==
X-CMS-MailID: 20261222162726epcas5p35e583de9b492694200fa3712df50ca65
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261222151833epcas5p1f638b6bd5b8c45ce975fea1564f07e4a
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
	<CGME20261222151833epcas5p1f638b6bd5b8c45ce975fea1564f07e4a@epcas5p1.samsung.com>
	<20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>



> -----Original Message-----
> From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Sent: Tuesday, December 22, 2026 8:48 PM
> To: Krzysztof Kozlowski <krzk@kernel.org>; Sylwester Nawrocki
> <s.nawrocki@samsung.com>; Chanwoo Choi <cw00.choi@samsung.com>;
> Peter Griffin <peter.griffin@linaro.org>; Alim Akhtar
> <alim.akhtar@samsung.com>; Stephen Boyd <sboyd@kernel.org>; Brian
> Masney <bmasney+clk@redhat.com>; Jerome Brunet
> <jbrunet+clk@baylibre.com>; Rob Herring <robh@kernel.org>; Conor Dooley
> <conor+dt@kernel.org>; Sam Protsenko <joe.skb7@gmail.com>
> Cc: linux-samsung-soc@vger.kernel.org; linux-clk@vger.kernel.org; linux-a=
rm-
> kernel@lists.infradead.org; devicetree@vger.kernel.org; Krzysztof Kozlows=
ki
> <krzysztof.kozlowski@oss.qualcomm.com>
> Subject: [PATCH v2 4/5] dt-bindings: clock: samsung,exynos7870-cmu: Remov=
e
> define with number of clocks
>=20
> Number of clocks supported by Linux drivers might vary - sometimes we add
> new clocks, not exposed previously.  Therefore these numbers of clocks sh=
ould
> not be in the bindings, as that prevents changing them.
> Remove it entirely from the bindings, once Linux drivers stopped using th=
em.
>=20
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>


