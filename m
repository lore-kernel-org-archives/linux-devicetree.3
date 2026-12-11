Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002894;
	b=2R1eE069KXXpEVLCESAdcgj8e6DzThRc3b2t4KsjvTtN7iY5HJhJ2231n89z4kuz3bY+
	 AVaLvxlfmd/TGu1f6qmZ1ppAveuod1lGTNJoj8D43HzRQ7VZndPjP42BAmT4xmSpghsoL
	 ABA1iTUETWqSb2QrFlwgdXos+GSH40SC3ZyBZpL7+k4Gp38u+JGblqwJaVYi0xkk+3AB4
	 3ipfne1npA3nIN38JrkTmeAYnuLi4BrjqXL1L0QJ8hvpLQ5NPmQUGcTUbzbbhjqp8a7QP
	 xD+Wai8lw+ANFcEWK1kEVWnoHuWDatbsIACu1PigdVeK1MXOK96mWWjYazvGUBssvwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
	b=ph2xQTMlmPnTqDY3HOQvclLbTSWAz+XrzhS8gO6nrSTc8lUCwaXpVjH1dVYXDVaeCUx4
	 bwE63xUCoRz1C2z4n5jeQTyX4LHWP2jREN0IA+cXoypV3h4YKdDASPMKfHTTmepuz/eae
	 GaGNme/Xc+2i9lIjqTU85vuOhdV0t4TJbJYUlRFsrb/YmmP3oAGmF4eJl9QOFGWstQ4Ot
	 HyrkkCK6avLv4nU/sP4qJr83SzirYBrtwNmUB3Q1O3hr1dBG747gX1796AFw/yCTMJsid
	 iAVnaS57mC47axvCbb2IiRK9vMwBJ2OaI84DpQkc4IddsHrcPTCCyKuf06/sK1GknWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhaYkisf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCoNT9S1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCBD606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCBD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhaYkisf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCoNT9S1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMWx896966
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:28:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=; b=NhaYkisfzeozA8Hu
	SN3unmoJxicj2orAGU1IYH4FZhvl5oWSXMgGq4/nbpv7SGIieamsTslGBgQApfIa
	ZAlMH7NzZkJBptW7gYuP5Y9MugfeXuNqBb5MkGFz8gxT5T4+yjKfuYTcS3gnP1bC
	niolimUpYsSz9zw6kkCZEYxsxo+yQBdSMmfluNYj2i3JEO1Tm3HzdFMfBixG8ixQ
	cpbNPWhBW3qA/7So1qFxsHVErE1Q+tM9dCQYzkF7poGuVYO4h3DAM+YJkfpHfHj3
	DcBfAXwk6M0NoJNY7dpCpiK87kCWFFTYI734x3HoNGjocxVI/9t2C+Y9Bdhg2cvl
	84f9kA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91vff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:28:12 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc01d48a1bso492565137.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:28:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002892; cv=none;
        d=google.com; s=arc-20260327;
        b=TG2Y/6U2vMnbEE1DDjmBDN25gEc0uY5XgYGM+rfMJvzr1S1CvCyWeU2JMjBsxqluPC
         ZnKo4ykCAgQTL1tKxZO/3whlRQwRvNWH9FLe++lseGXtmyTEI2Pj350dbcbawWUXNmwq
         QkdoT1sv+0oUtrUSwc8oxgE3kOO6OLbh2jMt3nuMmGyTYcQMUvcVfeB8owM1qSGnO4PC
         o7KUjssrxdR/AX4l9qvSqLtiCcfDf13z3KVWvcITaVgWB//7vNS4ROaKHjqBohnxzQ34
         cMHaCRjUziKyfiREja/hqHiCxGeQLEFHFHs5vyy+N9lEU5+cz1NklvXFn4vNu37zITaD
         YDhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        fh=dGnfvldyZWvXZ/3Um5V7WTHTWiqZ6qJ2zIsWe635PeE=;
        b=m4slUI4M0oFAYihUqgRyyuXRKHZKDG4i6wA0zT6At+iYkSCOWEeG9jln/bsho35fje
         kjurOQSFaF/3KCciPHm5/OPKVJy7bmOvwYoCSBiE1j+I9zNosceLEPdF2oyUntr/rJla
         fAiPno9qM9k7fGRVThhEUmv7wV5SdETaqk2cJXoyHUadgHXErYxhVdLdytwHw8xh4kkr
         obf9PYoMmJBFoAJbFwU/kJixDeRs7dY3XXv/lOTD4QxwUDcRG6k8si897e4mM2XOE23a
         eTILMAEBG6woLlYHdwpgMQBThDRa7hRtz6LKAVPpzVjp4SenlYNdlAs89xJp6W6wzwzd
         dNFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002892; x=1797607692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=FCoNT9S1mt24NWsxHP9dboVR8FbraDs6f0AoC99kxyIarx791IzN+JYmVwV33GWqvQ
         uFKCc4OWiCHXFc67CQjI0IBx6NT2hOFIbT0qlk48qIYiT6qvbi9OE4/pJYkfhMReVtXU
         Zm+e7stkNRs5viPVQtjNiBKQQtol+6xqFplbdyGOJJZIelr+CW4/4PgOO8qhkT6TjN31
         E+Fe5x8FzjnaoCPMs4PD5EWIIuwxaa9ksmv2n+Nudaw+nZAhqQSMhQdHj9Qh/hfJNgsb
         QCW9V9NqSZH2p37K1ywa8XOwzgUJVY9PavoygTGHOGJqMpgKwdZjRc4ckl8cQYhYW+Sm
         NJKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002892; x=1797607692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=Q0kjcBN9NExx2HS5yhgeTD+SKPwqIwWgasjOlbAFfaGLKCw9Z7gc7g1kmwIrA2emnt
         DuUIORl4ATwqKua25akuGiFa0TMBsOxfe1f/GCOs7savSeTxUz22vdofVWv5KIYFKo61
         WujA6YrK+KrK2VPgJHt9nm49pCDNdnDx0DE+91j+2PzHslTdC1+etiWSQQkNMjJmm3FN
         XLEOxEfAgDRiUQ0MExx8PjXz9uCft0UBlZW74xwutIaRIzZU4g0e80a48Z0E1rog+Ove
         CPpraBFapo1gj0DULKLuR9o/w8mocgn2JlBX8tO1zEQA7FUa96lx7OJx9YeUGgkOQTi2
         kZig==
X-Forwarded-Encrypted: i=1; AL+hErEbDAzp3+oBClN82rRNlbZJryXt54OG26N/vZZZRKQPwuZkaGn0+FzIhPaYfyhuD6QPrUqUPTxHUGwz@vger.kernel.org
X-Gm-Message-State: AB4q+uGfV5ld+IzUArS5MWwahvFfbubLQzOUfmilvqslP+APisD+RZO/
	YAulAv/FAfPlIEkVtS/NEY7ZONe1h0tp1IcP2v4J7nFz33Xd6D3Mfq/yaIkISB8DVlkZ5Tg7HTo
	OHxn2ayZGtk0CoXvPYNTUZ82OKzOmOvDXEGVUtBaGXXlry0nkamhVGuqlgp+k5cpOLYxtjcjm9X
	Yhr/vwn7/rxlhYHQNT+sCNh6lwDQBwX6QQkqpC2A4=
X-Gm-Gg: AZFdTZfK/JPcFT/ZoUtbOZQcn+vH2QYXO91TFP5H3Wel84tXCG51z414SqzLp1anbT5
	QtzBwyBQDfeubo4sivMkYItWWqUA4JH8EBwdhs0AWOrqAMerA59ArY/UYSiwBb7a8OiqvxLAVgu
	E+/u8NBYSK/mo4/yTprqFkXuMW5bkFhT6JL9WXQwQdBfyobcQ/5HgfQbYAR5pNdWAXLMrg
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id ada2fe7eead31-7db77cd686fmr1311169137.19.1797002892241;
        Fri, 11 Dec 2026 07:28:12 -0800 (PST)
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id
 ada2fe7eead31-7db77cd686fmr1311150137.19.1797002891747; Fri, 11 Dec 2026
 07:28:11 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:56 +0100
X-Gm-Features: Aa3M54rU9voWVRueHWhllGub2vdE7fzGEoxUUy7POY8KH9oJ-Smfcnna0RI7ye8
Message-ID: <CAPx+jO8=DHkrvJ=k=7K3tGYHkZdBye8p4u8ENs530Rzp7KuD9w@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: mediatek: Add support for MT8196 Ethernet domains
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
        kernel@collabora.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX2FN+VYZWiMIR
 U17IOSceJb5pRDSulT5+ULLScuPzUSD66VLd8nR33egt1KDkEf33uqM9eZCeM16QThYWLqg49EN
 kbuw0e6T9tTFmPbkW7SYq/01NxrH7Ak=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c168c cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=QX4gbG5DAAAA:8 a=eerWtSv1X-ZjWBu8iXQA:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-GUID: 7ka_WaHxoUYi4mw8Uv8Q5zHf4Cn-iFDK
X-Proofpoint-ORIG-GUID: 7ka_WaHxoUYi4mw8Uv8Q5zHf4Cn-iFDK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX0SwwShW4Pf7W
 MfU9tx0ZAq7z1DOCNrPrnVjoxPhyj0x9UJV2VHvJddcV6tdePLMWOPGBYyUAzrJDmKS18BnO+1a
 yPfyAUsYU9ktCVi1WUEY4leyg5v7ToXWCX/8TmUICDc/tWcw2mx4jVOQMafwy6KDNjsrVs/tGyz
 O4qQBGULyeGNVWAB3L2vdn/J9drYjGgxTHvAV+iuPmShCp+qstCoC7Gx2Bn6PB0RfdvGYL2fMAL
 kQXz2hMxPcx9CfkAW6SXurtw+H6t/ZQNm1cRxVTKWjvTLNCIBrBPHuyQOcN810aP1qO9k7ccQMZ
 fsUSjLUK6Ggi45dPAcMNL0rgBbzdywZxUZPa1bk2E5p8wxEfbqPQwIasjAB/ootyegk/uVRQB3U
 7UJerQetSSPcwc8VGgQN60AgtGmrQ2rvUWVG1f1xZsjexaa5vrRV7uMJ9ag2bz74lJWY9kJ2Yw1
 TM0BWaRHaz3kk1m8oKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Thu, Dec 3, 2026 at 3:37=E2=80=AFPM Arnaud Ferraris
<arnaud.ferraris@collabora.com> wrote:
>
> Add support for the Ethernet-related power domains of the MT8196 SoC.
> Those control the Ethernet MAC and both HSGMII PHY IPs.
>
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
> Arnaud Ferraris (2):
>       dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
>       pmdomain: mediatek: Add support for MT8196 Ethernet domains
>
>  drivers/pmdomain/mediatek/mt8196-pm-domains.h     | 58 +++++++++++++++++=
++++++
>  include/dt-bindings/power/mediatek,mt8196-power.h |  3 ++
>  2 files changed, 61 insertions(+)
> ---
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> change-id: 20261203-mt8196-net-pmdomain-acd08dabce15
>
> Best regards,
> --
> Arnaud Ferraris <arnaud.ferraris@collabora.com>
>

Applied for next, thanks!

Kind regards
Uffe
