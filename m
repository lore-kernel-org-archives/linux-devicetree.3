Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337146;
	b=zcBRX36cjck88y1PiL58F62xf8YshDQVo/nCKG/Ug0HnOfMZfilHkEZGnTiQFD5I7LvQ
	 zgIQB7iKEfCGGuc+1xRLugLgPEbv9SXDKXzuvqkLmN0DurPpHvVakeKikpacP7QuRvdYe
	 z1EXApa/nLdKhTuyGVTnP99cMMcUlJY1k9L8ciKhxpHRzXZ9ye8gqmFbTuoNPgBXKDuG6
	 s+cjY0Y1Vdes7rfIpo15UY8Ozp9KIaFpf51qmzp1LReEeVGpgQKFcQdcrMnEZNkwdVfQI
	 74tq/C9s217Dx2V3TwlyOXZPiP2bnI9AKTCDExaGjJgoPuQ1glf0DiJ3hKdthFVEw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ktNcohSi3ZA5SW+lpH+mMTA7HGWVEjv301lskZv+YKQ=;
	b=obY/JMm4blpYZ2GbPz+l4/wasDJpA7TpCA40elno86Ll76flGsV6kntMDt6cdds+LCEu
	 sTblAwK8NC6M29VA7e7H47d51QIfpCU3n28JRlhM91UkgwEIqn4j+M5SdgUgJJU0HkfYB
	 LnmW2YJPX/6WMM0QkIYnZqKK3moI3wRZP5DtZsUJsI/y9ckpHjORB8odto8VdzxHPJYp/
	 056qVy6jk+4m7SFusGYcvq7/tCM2hS77QyG9tvz31WIokOGN/nU0ZCsBi5BcL2HeWgo3+
	 v2XuhHdcU2Pu63M3bBayFS/s09Bt35ec2q3P3gGkbiiymXjOBbyIrt8NjnjFLsBN0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PGZ/fDBj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elhDtz+0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CB2606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 02:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PGZ/fDBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elhDtz+0
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0kDw83519133
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 02:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ktNcohSi3ZA5SW+lpH+mMTA7
	HGWVEjv301lskZv+YKQ=; b=PGZ/fDBjdwZ5slsejf7JvEgsC8KN+g6nfYncJy0H
	qwNPgl9tdSlDdpUe48tFN+B1qxM9zY00ZB4LRSt6ej1LtuVCwdo2taDQnyiwSIy9
	YlcQiehLz1cXcq1fRhun14RmytANwPrysNsPBwDR67zo5Yf2TOku7RpLh+2Q3GAt
	2vOUhwBIgr/ZSHQqUh0qXVCewL/9a2FPU5/G0vAB9GMjoZyL9FecrYZt9R6syNSW
	rCiV7TsHJsEL+j7lbvJ2DvlH9TO8hqWdXq7YK//azWu9fecTktn8Ex4C9UL1lEci
	5/2QRPawavko7jUIYD/maoomXFwSLEZ3/PBKGQ4+zCSYeg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrhtnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 02:05:45 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso6049676eec.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 18:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798337145; x=1798941945; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ktNcohSi3ZA5SW+lpH+mMTA7HGWVEjv301lskZv+YKQ=;
        b=elhDtz+0QFBqZ3PDXT8lKGKIBn0efbb4+T2lMrqqR9RSFavRXTB1aq3UY0+AmZ+41B
         wthHEWsADu4jjA8O/IunZhcuDCuUEJMPhJZRuLiAkU7VCsNTM6wFr06HQw/Ne7EeyNAC
         YpsK6d/ZYUU9u4Cz4upxkTZ3z7uQzzFU9/goKgexWynEKMOAOthe/ZMLy6M+oD5mzVDv
         lRhKORyo3ou+JNJwnl7+RLTr4WbzMbov/y2dJsDshYNR6uzfqfwR96HmscFX8Mcdanob
         APWL3G5gwC97GLaFxqf7XrgZO+bgUqN0wpoHg85FM7n528jjRxHDeJWaBnRWMzVoNmur
         OHsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798337145; x=1798941945;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ktNcohSi3ZA5SW+lpH+mMTA7HGWVEjv301lskZv+YKQ=;
        b=0iT+KAHfVcBnFnLTTudm2ljb4UNwZbTCYXgC7waK9EY5e0Pvo5jloRY9MGER2xfmJa
         45/KAofbUWNI2SBH9t+iUC+KL9h0Vq9zIqSdoo44WxJCRHl7zxsgTmT2Eawj1g7XQPrz
         MCXJSVWHicGZfLqolE9syALxdnn1JFlMQHubZCJtrECbrd387Y0h5D05Mj5oC+1k4J46
         794bq6oOIHt0L5wTlkxKRNdwDk4qLG98uJdMQ+3NycSGynC/P6nMYMQiiO/hdzOZxlKK
         acdu9BZKVZIhLKRlf9zvf57/ZhDLzunT31GzWDrq/39fLuq/v0NJGLLBiL4e2sPeSp+R
         rB8g==
X-Forwarded-Encrypted: i=1; AL+hErFWv0aO1NdpK2CGKyzPrgog/1TxwIPw4k+8SpzfTsiH0g50P5046mjzT/b5k13lz8XhJHezf8A+l+sT@vger.kernel.org
X-Gm-Message-State: AB4q+uHE9tVFAGR9QCyXHGMIaH3ENP61EtdZCHky3/ljPxJ4bLinbEcc
	Z4J8M1CKCLjZU3tWYbVs7FRBKIjNzUCpDYLP+wKoZ4g78H4H3XF+X7Xudp1tuXz7AQOOdzHZHf5
	eD3qerGKpGnPJBBv7EvFB6jYDOy4RGmySmShqmGbuhxp+/a4aMq7AI24zVOcqSdTp
X-Gm-Gg: AZFdTZeUjDZMkRW2eVtlsDZfAW17R668JneH4xgCDsB7de2WOob3ht1Fxq4J7OSzbGf
	TzXhtqhW0XfmKLe4Gd1R/+j2aBlntu4L5MH0G3sKQycS4tXsJLwK6FpL8X6LznvZodUjd47vKyg
	TaOKl7arbY7/pLgbHqD1imx69mCJVSD9xJecHpUUyQeLceiRiErpwtOQ3lSFiW/YtEGw5/4gQ2O
	XQiyToVWqwTHms/dWZXBAa/VPn/5IUEHeeTzEtGlqu8uwg1cR0z9XZaXSCajtCxF0zML+eWPe/h
	3ksTWv0G0+xmYx1L5qNj1Cx6NTR/FPzYE6GOLhGBYY62l+lM0HfXAQiQuKz6HYG87/AY49Cblmc
	+BBnvE/RisOL3VrlHsWRzqWlPffoWADgL97QM9G71SvntXPAD/fEuddfgS25bBf4nKwzkaPCou4
	H2FL5ESphkLCJKArrLM3/Ll5AhRQE=
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr23271792eec.21.1798337144957;
        Sat, 26 Dec 2026 18:05:44 -0800 (PST)
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr23271762eec.21.1798337144460;
        Sat, 26 Dec 2026 18:05:44 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm13763834eec.18.2026.12.26.18.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:05:44 -0800 (PST)
Date: Sun, 27 Dec 2026 10:05:38 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Message-ID: <azBych4FOoFuohuH@QCOM-aGQu4IUr3Y>
References: <20261221025509.555162-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261221025509.555162-1-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b307279 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=XRi0YwBIyqE_1uh2Q7cA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: zoW8J2GV3QdA9EQeJKwBpHJ0yMVjzIT1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwOCBTYWx0ZWRfX854+0oevr0wN
 B8wO9yB34+1WSer67rK/sdrM0lLo/U3hi2ZgoWoAXYGCUvYGcYKfYPQHzpLU5JflgDrHwRE76P8
 FBRX1H5+Fte4sppM/eJlmN2KvSyZr7A=
X-Proofpoint-ORIG-GUID: zoW8J2GV3QdA9EQeJKwBpHJ0yMVjzIT1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwOCBTYWx0ZWRfX2t370vwkrcz6
 WZJ5D4Ndg2hlepeF7H4owYF5hviZO/fDQk9S7y/PErD6LilgzxGIQTvvgeyTflDgH6HcZC+KEbd
 yN+dbnuoMZe3K98a0azkqMIGgxOM81ucwkKXeAVLOzO71BmrfcIWD0HmoFsw0EiZU0DBF4UM0KW
 b6OeADbTnRiDGaMZZs1Rr33ewK0UG9bTEGe/K1WAJNc6Ccg6Qd6UOz8L4SsYh5D83TsGlxXfITG
 /KxWceHLN7epGueU4GJKa8v81RBFKXRbkg9m7xZQpVDLNJY4DlAZ+JO8h8UyMx+1ojyixhcmaIS
 MVRgbldVckyCDNF8kWT4rFg0fBQhH6DMukRE1Ds0lcKYc3fzBOe76X2/M8ATJcr3ZJ2YrPeAXJE
 tGJr4j1VScfDKzCTJUdePXXWibKjG4ERJkJDu12V1JOmjQStac/NkbIncqSYlZLsL13EnXjZDRB
 HJD2F+rct4wUCiw9lCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270008

On Mon, Dec 21, 2026 at 10:55:09AM +0800, Shawn Guo wrote:

[...]

> diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
> new file mode 100644
> index 000000000000..ca2accfec016
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
> @@ -0,0 +1,7 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include "nord-rrd.dts"
> +#include "nord-sku-ad.dtsi"

The full-feature and SKU-AD DTBs of a board are identical at the root,
e.g. both nord-rrd.dtb and nord-sku-ad-rrd.dtb claim:

  model = "Qualcomm Technologies, Inc. IQ10 RRD";
  compatible = "qcom,iq10-rrd", "qcom,nord";

This breaks loaders that pick a DTB by compatible. For example,
systemd-stub and stubble wrap the kernel with a set of DTBs (.dtbauto
sections) and replace the firmware-installed device tree with the
embedded DTB whose first compatible matches. Since U-Boot selects the
DTB for the board and SKU, the matching itself works, but with
identical compatibles the stub can't tell the two DTBs apart. It
takes whichever comes first, so an AD board may boot the full-feature
DTB and crash on the fused-off NSP2/3, or a full-feature board may
lose NSP2/3. The shared model also means "Machine model:" in the boot
log doesn't show which of the two DTBs was booted.

For v3, I would like to document new board compatibles for the AD
variants, and override the root compatible and model in the AD board DTS
files, e.g. for nord-sku-ad-rrd.dts:

  model = "Qualcomm Technologies, Inc. IQ10 SKU-AD RRD";
  compatible = "qcom,iq10-sku-ad-rrd", "qcom,nord";

Shawn
