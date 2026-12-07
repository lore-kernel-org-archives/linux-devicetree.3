Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649486;
	b=pk5ut3B4HAUGtZxfAM99D7ijJgwBwWZFRmyfCjk/zAM6MJEW2nNb616L8561Oir5+W/q
	 pRylWFj0ohg9wNV4UDFZi3MWs/hScOZU7y3bc+WWEPTW0Ayj2aCnMmsN6xtjcMatB+w8C
	 SYaTxorkl5WOYLzd7r3cZGd+mH8Uix09jtxoVR+GzCBgVj2ZE9U9CGGzzHIESNgceHd1B
	 M4iXW/Dkgth6uGwLqSFkgYF6ywE1dEImxKagYB3l7QRxT6HoIH3yKJ3PLzNL43aFtONVY
	 pUSHJvXWbUtt8/6igS9XQWZehb9UKthRPXRDbtjELOkBUZmDgpRxHo1BBlLFlbExDbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
	b=rWYUEd927Z/MJFSTazhb/wFeqPO2NQKe/Q3naWjK3yvoC8jVV/UwEedKgZLF+Px+dTFu
	 HTVkOEEvTead3WxDxBpoEA8+jjcWH8YQa8mMp1KRZQMetnEqJ0xbudjtVw96FMq16iLFT
	 agklvLGDTbTzFW0Dpv5ASK5dhCx2tN8hnoOWG0lN+7L241B+AzZlhK9hVMQecqYDb+gS2
	 qrM2raJd2AEROlYivkvLdQswc8SH56ruLbdCUgixeu+oKSfZ9lExtB7zx6oSUklAV5jAZ
	 wG7YW0vzyb0LGtEwVx6I6Enbk1AJM7eKtPQRlrYoyefFBqYnj1yAQbNy9LtHo5kdH0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfX0kQL0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F98606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfX0kQL0
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b008db1662so28208111fa.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:18:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649484; cv=none;
        d=google.com; s=arc-20260327;
        b=VW4YSPmQPQ6rmWPUSmiTF1a5ox36EnUvyf3CwYTSC5y/9NICPrCfc3mSgXqIu9i26B
         wkEO8XHrLPKe3nOt0tmVYBksurA244DPTb9iDwS5ANBVfYckeDkeDshp5BrcQlLTFQN9
         J97JfwWnZArMqqPtAvAgXhwV6Td5eFLBwobQ56YAl4CkGXFF9x4hei7IHzSXAPJeA9yR
         fQwPAHHaXR3hTrqjJQIiY4o5h4ByE1MU4E8vq7Zgq7AOHd3YM4ZUi/ywRd00PW/ghukd
         1wilyBT4kfgDSppnB3Ab2l/p9Ezzg8lYxYVC12HauiYL4b4rBv/gvuxvcxTiD6+sxjcF
         XlGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
        fh=4btpjHaOW86HULT64p6pRTVes/eijgMTFuKXMpRD13Y=;
        b=hhxnchquTzmlBUSTHJg4tzJl/J1RZ/3cfFjpqarQwl6cBCAOleemLhKZZne7RyFwYW
         Q/M+XY3TDjQROsFOdI9+e0u7jaRrZUU8yn6w6VX7EBf7QFTzoe8B387y4fTDSDGu5MkN
         +OxgXxiC/e7YaNHvaguupdLMJ1SZe4Ac6C8qI30uwgAzilAUtZMA62bj/QtpoTKpiffA
         O4OhIqF2wlBq5/UhC2P6D45/NljHOK/HxTMwR5kGN5t+cN3BfEY74Lm52jrK2XQvyYQb
         xki5LHX9nc0oruax5TtsLbCPxwCXCBoDaye43TmplOSQ21TFhVFTNlwWDxKxG7dDcw9E
         j8eQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649484; x=1797254284; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
        b=zfX0kQL0RaSRe+7368WF3cZ+mgWdDg5drusTbuk92gCpqfIbaosZk/avmzaEblRwRn
         RFHv1bnj5qSzOP9PMaDwRoRpteohUek9B65JX6jFaIIQ7i+ri0WK9DNRhM70ERGo0Y9F
         lXqVuAgGoFyOgu50OVPLO6iKoZs2WblR2VnZyrSlync27kPFRRMLEVgRS8+WHmrxGHwT
         estRfvKJ/WkPwHlKGOkzezd1JvK/RA1wv1To7E2sSzsZhVtgkV10yqaDaWWaC5a2cfPk
         95kA4w0P3x/ZUkez8V4BnO0l7wKDEdDIa8ymacAYfFZiHlCdzItM9pAzwzfOXi4/oXx/
         SFcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649484; x=1797254284;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
        b=ferUbelovQCM4IEeefFio+rzx8cYoTeGe+JLPwjVhdeYFzCXij3UvTe3T2TuAKG5VW
         ylS1TsI6G2Jr6leA5fEu8hDzb2kC9K/3m2+1TzjZiqbK820AnumPPQ7FDkcYcBkRv6rw
         w2Ac9H+be//1JX1x+a+U/zURxdXg3MUxuwIA4bFr1GH3QfbjLBN3+MLO7kQcJpV8Ig4x
         kqnW+qjbtCQ+4OMcHSKbwlyhFejbc3WrXPGFASgPGJDLGFHw6HYbMeU37Ndb1FtC9irM
         LyihG9Xs8E8wbyS5oxcyYSKgvwXCTpo8vzN9dCEXsC36RtXVXYr5n5TsKC7GgWcl+1Ox
         0IAA==
X-Forwarded-Encrypted: i=1; AL+hErH/5/MI5RcQBRsSDQZJbGQKi9H25mH9hbofN9BQW8Pz18cvKTK/ox9kYOCXoOEci9Eq1O+2Fm7zoxS4@vger.kernel.org
X-Gm-Message-State: AB4q+uEz6qUcziMNPPBKj074ezDb5P9we79nc9yItuGfewd3ZTtc/T3I
	oJl/gwKAyQD5SAjK8NcCTraSLhza1nfrQ9HcL/aUfOJoyml3LGMYZ4QStqiF7zpXgOm0XwLeX4W
	tfVUYMaDRaaWaAmkJLj1nGHGXj3PGM0g=
X-Gm-Gg: AZFdTZcdLG6jEnFvsdd6fNQdHLS2cLMHEqbUW6C6L7OlFeRpg2mkEt4nmL95kK6fgtF
	Ft23ExSqQuUFGbddJ7bLPbkM1xNQ481OGQqfU6DW6grngYG+JJVhGQVSDP13d4rfxHguQlVQU15
	rd8KESianioDujuIC4KHPydqn/qK+UJB7QcYkXdXkK3K1TlhfeT4ZjkOz97AGl7fK74foTal/hy
	nO+ewnvOqfzM30tDDjgv0NLDUzmd+D5pCJFhypT0F7vP+uJw2Nt9CARPKCkNWXlxsB7PYQfn0Qh
	RVn/g88QvB4B+fH6ISc0jpQnMuAfUmUVrasdT9jzDUOYTaqmZO7fpbu3WSjpcXNqnp6cQm1OHTQ
	20nM12JDv6uRdQDiTbHX/1Ircxn8z6Q1wLHwAyAF9PYNCh6+uo/a8YRneMR7bovvZGPCWfdPJ5g
	CezsgMzY1SalPuP71G
X-Received: by 2002:a05:651c:1441:b0:3a9:8775:5f11 with SMTP id
 38308e7fff4ca-3aff0e2a017mr29282931fa.4.1796649484282; Mon, 07 Dec 2026
 05:18:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 05:18:03 -0800
In-Reply-To: <5c732d8e-04a1-4127-9e34-1ed2a48e4ac7@oss.qualcomm.com>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
 <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com> <5c732d8e-04a1-4127-9e34-1ed2a48e4ac7@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 7 Dec 2026 05:18:03 -0800
X-Gm-Features: Aa3M54ryIVDqKa31dEs7ZpWsH4i6c8Nb1ZfjYmaAb-Zv0BY0d8kYR_Omr_R4DgQ
Message-ID: <CAPcTEm9FVT18VaLSdej4xzTEbMziJBG=RUzD194otb2D8wDYtA@mail.gmail.com>
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and
 BAM DMA nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-sound@vger.kernel.org, 
	Srinivas Kandagatla <srini@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 12:45:50PM +0100, Konrad Dybcio wrote:
> > +			qcom,controlled-remotely;
> > +			num-channels = <31>;
>
> Please read back base+0x1008 at runtime (BAM_NUM_PIPES)
>
> If it reads back as nonzero, we can drop this property I think

Good catch on the channel count: checking bam_tgt_config / bam_sec_config
for 0x17184000 in SC8180X's qcadsp8180.mbn shows pipe masks 0x0003ffe7
(ADSP EE0) and 0x007c0018 (APSS EE1), i.e. 0x007fffff = 23 pipes (0..22,
reg window 0x2a000, 4 EEs), matching sdm845.dtsi rather than 31.

We still need num-channels (and qcom,num-ees) in DT though: without
bam_clk, bam_dma_probe() rejects a missing num-channels with -EINVAL
before bam_init(), and slimbam can probe before remoteproc_adsp boots and
clocks LPASS (plus qcom,bam-dma.yaml requires both with
qcom,controlled-remotely).

I'll update num-channels = <23>, reg size 0x2a000, qcom,num-ees = <4>, and
the 0x8 SMMU SID mask on both nodes in v2.

Best regards,
Robert
