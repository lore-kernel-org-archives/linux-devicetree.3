Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320676;
	b=Ej5WSvM3R/e0sOb4fjV+6whdzur97OXYZnFmCShbW3dylkQ9HgUXhUwJN1e2Ym9GXAGo
	 +9dcznjzn3ohVr9SAX5t5PcLkBqO2mNrnnxwi0mKrBKodvLnK0XTJ3LRarrKAYCvyw1Qn
	 GCBdN2WGSQ6vsvUyYuzc3LPEL8lMlLPkEfiZOR+rqby91RtKF5XhnWVPKFxbVzrHjn1pT
	 hXkPRC+63J0BPE2x+nSqFwM6dqlMXgC6L/BCraDNo7xPHidBBrPDNqhb2N60h8f88FOSr
	 euUtTXEOf4Pal7Hhi4ILfvRdsyscywoIbFZTEN4vmfYa7w18JTc1gVFOoFjCcfNpytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=;
	b=zEUMJJN4D+Y6oAEm737+wUxQRBKUVeKjMJEIc7x2WteUT7sgN1elmWsI8cMVPCYGcIwO
	 7K5rKpg86iaxMMpuq64W+PyatAOEh560lDawkPnQaQ3lJ/qplxqd3VeF7ayRdbmDY3jO1
	 p/XdM7XPgIYdwdRfiiKQbMC4iHjCntyl+Bm9uXgg3uTzlY7necakQGuGJ2FiABUD2BMjB
	 31p++KcLIaLQ9a23M9m0qiRkH/l1YRgl5snz6gjVPfwUF11SeIiueFrBnQuRsKtz4zE+R
	 Yoyjb4XZP34NN0LQ8uEKcoWMRm169vCB2mlHb8RZqD3WfVcFzxsR9dX0OFWcfTV5NtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OR4xhKNo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j55PLGtd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB24606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB24606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OR4xhKNo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j55PLGtd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKxr2763120
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=; b=OR4xhKNoHLd9PwnS
	skQxsGvptGMwBuILg9nbbUdR2YYVgHxpMRNrijB3T9Oy7fZgycoXdATUPBvDH0/c
	2YfonL/E9wbAaXEiq/JMelLso2YnLcofKvIYYaeKCifS7qBa3/P4KT1fGl+4Cza9
	CroQgT3x8i0AdxjOFYnZz7EVPq3w+bmT5GJfrisuLp/DTeEtoD4qxMadEuE27yxq
	rn/ii2xaQqpBn0CODryG80N1kdSnVWO1PKPqYzRw+Y1PSHE69ZXWDDAnZGsXsGx1
	GDov0M4UIyhg+BcD0U8iToHnBwtxMM9eGJugE6bdy3XetfFYQuS39MXwtSfCLsNh
	EddiJA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa07a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:34 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so337562b3a.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320673; x=1797925473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=;
        b=j55PLGtdsQFB37J+VYq+seDyt/zfpYelVRyXoSjVp6NzG16ro/XRlMsG3kbhlP+BiP
         WcI3ZaZnc2k94rGz64wLbbAT6wxloPg6Fv0wCRcGLFB5RXXnWjyp82UI5nR139xqwVzu
         zUiAx5BK9pRzLR580ZvzyX6Z4JFCGhrCc4gSB8dqjpwK93OTDg55/raE0U2s9JkrH6qe
         YRKZw8AYvEfsCMMM7+uQQZa+dTurLGA6CIoEchW5HxyXhJ0mmr95jgZKlHZN9G1cix1X
         Bq5My+p9s6Sz2rYSF3gtHPFKinoBigOgm+6ZP4OplWYNSEE/0d7XFOX7URLB78zp62t3
         peHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320673; x=1797925473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=;
        b=Rd0rW1lkl0+Hya//h5WiKxrQuSeKluzaGYiIbsUdnI80iVroRfxGx7zgmr0cY2D5Hz
         OL2nTqXt1KFuorwC3B/QU16PBmq21Oeod5LkzcyhG2iK5dxdXSy59NTlfkjvEdT7fthX
         +6DtluXVbwjqh1KlMdY/4bLZofhDf0C/yX8OkdTxhJT0EOC1XABR2ekRx7b4u9P8d5NS
         VtnfgQMBpRDt5QVI7veJLMNVJFKWfKS+y0FKeTVjv0vuUkk7Yt8iI2baO+IFX8jPQ2jh
         uNpAfnPmrro8/dqGeFoyHLQ67WTiqpViR+yfaSoCmSS2oNDFxM74aOk9lCaOddRKp5Nk
         UPZg==
X-Forwarded-Encrypted: i=1; AL+hErFwUDU9f37uSbV9tTgR494rDrM71C/VyT7/UgkBxRyUXacijh8BQdXh00apUe8dpA8zkVUTrzIEFOGt@vger.kernel.org
X-Gm-Message-State: AB4q+uGE5cxkA3D0B0x8enJMaG2wIy8A5fA5HEnDf+xp4tKvjFlwgiGK
	JALppxzHGk8J76NSSaUp7wRfPbfVOjcNa0j30plQGRlDSN4+GNxSzJpenVgSObNGrVWL3/9XAa2
	5laHPClsEXsVGZkJoXgXRpmA7QerQfXvDzw8KkDZZNNKI7S6FuhreQPTE4aqyjO3j
X-Gm-Gg: AZFdTZcublGLT0pb4dXp5VyopfoPDzINm17B6fehHuimCQYDh8ZIcYnVzKKiqtjXswo
	2Z6ne1ex41hLIwwQky5UhnZfRFdxJQoKUBzXuQ/uSvtk9lHCAtioxNGBIvSmoD+cS9M+4qC7Tu1
	phA533Yct61XEFakpqAJkC41FnJpCwWscEwtEU4ht5pwFZSwn5S+RFkv4LRRVqOtCfCHBC5p6fZ
	nDA9dJwF7xH1RZcd87HwkgqzGbIoiW/csi1+WcDF0++JzmSbtvT9PTB0TeyIYuUEtwttTRg2cGC
	5wq/3TSPP6F6ghz8LpIWw+4q76CmC9olrDsavwcUBHF/9wU1asiKFafn67V0pT60GiO7iVLyRSM
	Hfwvy9PLtyYhHycP4son/2WnvG4OnhO+9FI1KcaoCHQooH7IFBg7PcvJHz5iwNM/MFVT5zdFMj1
	hB7TKerrTkuIJL
X-Received: by 2002:a05:6a00:9505:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8ef5059341emr1258594b3a.50.1797320673576;
        Mon, 14 Dec 2026 23:44:33 -0800 (PST)
X-Received: by 2002:a05:6a00:9505:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8ef5059341emr1258572b3a.50.1797320673080;
        Mon, 14 Dec 2026 23:44:33 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm1128610b3a.2.2026.12.14.23.44.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:44:32 -0800 (PST)
Message-ID: <d1afbc41-df06-4a9c-83da-1432c0f8ecb7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:14:28 +0530
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/14] arm64: dts: qcom: hawi: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX9FhLjc9iarCe
 BHaF0x9HsJmMWBjHoo1mKfj5V8SlB580rGaGIqNOh5BECshy08Gj/kRkgkLQTgsMm2Dl7IwN2Ki
 s8jR1VDLxcrLeeXUA+eje6MR2fw7MJ4=
X-Proofpoint-GUID: W8v2w9bN6JewQbuqMoJtHQNtNrmU1el2
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20efe2 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: W8v2w9bN6JewQbuqMoJtHQNtNrmU1el2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX44Sy3hR6QJUF
 pXtcicJgX6JaI/GHhgJ9gU2cqNQvs/xFYH36iwmDtP1RJy+9sh/h4bR+XFOBuHeIfDALEOUKXoD
 fDl6Ke2WdHgQqH4MT7WlUhPl3fl/QCFIsdRHMKDXWhlxcNNCEiuyFo4fTbuCDuTExsb5oEpjZrE
 TtHtOcmQGZs0hThKaaFrZboRqhbpqI5+GdN24j9LMGMD1lXtbnLpCSLr+HUthQ4V5tzr4BIArq3
 wndeL85FPN0rx/1pLOfBa9FOpiqxqULMTCOPIBWq6hNwtHE7shqe4P9VN2Vbenk8wERoaSgi95X
 zDO/xs1j83YYV42KDDXJo6frGlOEn/EBcnrZT8NywC8KL1+eMZcri0Yvg/WKzqz4JKoG5pg5CD5
 n2DVrqQY5nC0az+7IfaNUjvTK1AZr2acZ0zWjB32Xl7pQ4cmCt8DRestHC8Zb3jrunlCGNsXyUG
 35tVl+qaF8s8TEKwQLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
