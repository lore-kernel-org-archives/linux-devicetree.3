Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421520;
	b=sR9KpWNMb3fjQhOaXDW50wUux9EnWms2vNAaurZGwXX29OqocFi9ZjYjefACg+11eSuj
	 EaUcUap08Em+aD+e8eck6FjrN2vSnlw9bsc3LmkmzENGfM7ChthtsCOsHsw22+aFfvnjR
	 0CxmYRpvv7uItr/Klo2IE0n7AEevoc9OUUWSkjCDO5XruZvtliy02t86dn7Jaqe5VGSFL
	 W6GcW2RqDZmrjOft1pFlWq566mHOZJ5jiWnRRs4nJZ/k9qjW+C8RYhC2JldTuDwGNc7aY
	 6UNR7wpa56eSzoQCAlUeC9J0T4j9Ekaal1N4JNvMKP6P6eas1a26xfpDEfKtwtz5OiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
	b=S97xEEJ1kCV5tfF8cLbY9cT7Ov6SOxhQkDJomlrt+t1Zu3iCzrqmB/PYplIbb4M4rVb3
	 R5U/p5YMs33R3wKHnIXwwbvZr8ycqXfgQhTOCVM5LgMyLCvyQL1jBiNvDghM7EuVNvZmd
	 cJRL8zZZA+pU5kUKV2A5GFuxN/wwWi/Xa2K9ybKTrEVtqDKOJFsbRiuftYlbLclqobHnM
	 i2/t3yE51Ural/Smy8ZjaJuy+qFD6BTpIMGwopt/B5pKcZXj/9CFagxD/lEMuDynEHx16
	 eTl77VN2oPud7ejguwaLB6KDw/uXChgL9bwnMC9OOo+47JPSR4iFFtajAynymRezgHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L6TFe5IE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yq+7tRDd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4D8606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L6TFe5IE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yq+7tRDd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgM4900158
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:45:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=; b=L6TFe5IEip6I5gvA
	52kZQfD5C0wQr1Jc77ZhnGQj1T0PlWBp7p/R0IPdO59vY2tr1fR7b/Cs/n7RmF1Y
	Lfy0xyemWTDAKEF6T03k2+8tmu4yopNszrwzwQGts4mBM5YbjqrfglIUF6pitOQd
	065xx8nX1yuEPhNEOXs/8VfeLzaCnPHysn6S+6pkV6tBT1dncxFlC68QPXfxW3aL
	W1IMAHR6o+2BDL4mzYkMmZRt+ExZRZtvZTPAvjCeRMDj/7phugrrbosgdT+avhkf
	g4tceygFwA/ZohuR9PnnD40FHglUnnJP9gqfFdD9limhtPlkuGnzUzBxMAfJxNgv
	TuUxXQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1smtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:45:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2561481cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421517; x=1798026317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
        b=Yq+7tRDdfzN/IO0+03KWjoc2QMWFh2ZE2EBA3d7R2/vVy7xbUTdnZY6mXoDXToHqiL
         LTTDS66b2Rt64d5Fk5YdcHXFliH+7F0v4uPcaNQ/XK3/r3CWlvGWLLhCMvTQL5niJBhv
         f6BWChR1fG7te4dYGPA/ckOZyS/6hy131avWULHLaVXT8cTOTVniJYL9bZaIBcKILs4T
         Jrl/ju+B/qDErLOMyCHXOpNvWRJ1b2kXU2IUGtn/PkQbdj8xxwlzfIgpuWQhsxsYc02R
         myhPSNA/Z3VFRTuXYMis2hqT7f6pCMTLUWPCro60UTnKTZE1CiS0auXGBztaDgmrMvyh
         c5hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421517; x=1798026317;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
        b=uoDrUaG29XYfF3/2DeEkWVP1muUzGDlIPHVa+21oohR9jO2aAjedA2/fCZHQTQhjHB
         Sd3aRt6WdOodiuvaoEv7qr1obxKwx7WPfqhvYurV1LjTQR7K7c7DLO+eRhScmG9LbWGM
         Ew7bCM3C42BNSxpesHefylRO38LOZds85G/qBHr255A3S+I0nvo7S8UUDd1HgHravB1E
         jqIUSV+c2Eo3+tWn4e3MPrCLytyx9T28egyDkwjzgvalYUsMLM5nRHz4OcxgdWGB4W1t
         7dLFZm6hfiYj7sUO/qCzUEqsZzF22TnG2P48vsPLXewwSVfffq8y7bqzDAlfXh8iYQ+O
         JBqA==
X-Forwarded-Encrypted: i=1; AL+hErF/203af84KFMaQ/l+C8wKRmTnBA0Hdmclvf38JjA164G5Fpkm3TJDL4aV3AxTfFjfD1KLRFdKCcdPk@vger.kernel.org
X-Gm-Message-State: AB4q+uErpV9vaXGmCWLq7otK/TTtJLLwINh+mdqiskbnpxtyttcpoADC
	leNQSxvdPQ/tPhlMgOrGE2j/b4+Enq3o3CjIkhyZ0yu2AeiTn7Ph7q1W9pIhLFJ5g952ExV21+U
	4E9dSuWxaWKRL4o6pAd3MBCaWwJX/wx9yW4C4wfYYYFhImkoldlzC3GGQch/ZCYj6
X-Gm-Gg: AZFdTZeNp2nn5D4flWz3GimSXyOe8LY724X1wySl4xijbrnZp2dYHDMuCNFWg7kxvMY
	MsI8EhvszCcu3j7dlE6/okEGD4HCpSTGc059YKB/KvskpGliid4TBqCgzmg/ZtoLle8aR05E77D
	UP45DVBFnF3H9RYLUi54WnsKqI7p6vV4gDo/zOGbG8Ja/HLWD15+swWOskabGnpjsXcKqkzn+Q3
	zYekh5GzQLZr+DBhxmdS/rHfYuIB1Sgz8APogYxXZcT12tIXc756XV5vs1Dps1C7F9WBRUE5xWU
	HPOL11ak9/bO66GOz/GCKaK1tjEV6dTZdoBEDmzF3ERvt1cbg6gjfgL0bxlyguvNw0E125DD3eK
	4hztIokx38jBFIaGamHo2KGAWj7twVZHCaXxd3ZwWfsrbRN0J3c/CYChj15vWBlwaNQQP9TzEkf
	1XYG6dcQ==
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr44547681cf.1.1797421517054;
        Wed, 16 Dec 2026 03:45:17 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr44547241cf.1.1797421516497;
        Wed, 16 Dec 2026 03:45:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm1655590a12.20.2026.12.16.03.45.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:45:15 -0800 (PST)
Message-ID: <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:45:12 +0100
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
Subject: Re: [PATCH v2 06/10] media: qcom: cam-icc: add the SC7280 data
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX6/gdZhXQrpiR
 meMZ9fp2sQHPW3j0EzNEzEwQFHAk0QtSJc1aJk7OoF3rrNkRRA1rfrwn9jwz/gab48knRVlRrHT
 /jFd4JXsyImSdu1uY9sD9u1Hp9T/BhUBbBQc6G5nWEQ21q/1mHFZQoXAF8mZnQNg/Uvo3/bkU2f
 0NMPTccFPj9Kgr2VlVf89xbQH1pRHdVgkY9kYdbtlbYlxj7dl6GZLULJksC4LDBhk3R7YcD02Iz
 Ybf1G6iq7mBHkcaUNZ2M/qszeyQcea13ybJGCy5DpGIb4kg6wdkeEd9lAwVxcErv6DvzuMxJ5P0
 6anoyb9/eNxeJFGg2zM2kNY7hEICQorLlxVeUwTKxTVOctOBZaZZZH/PbByfOpK/2o0ae+gK9qH
 1k0ju+IY22UDK79EW11MXDK2s9My3Wx+JkEiKzT7Mu4ZJSc0oXo0iAK9UeZoRX1iVguba5hBSn0
 uhGTrR1bCFQRIsWxeCg==
X-Proofpoint-ORIG-GUID: Fjqsu7XDCoigbgYVip8QQlaGC8tUuyA8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX6ZEqa49zn6o+
 cjFrPhvGVIv7N/cQX11l918Z6wJ8ehAdCrbfezATLqlL72BaWJVAk1bmr5hw/rDbSwgJnRevF54
 bxtu3HVTs1WLg5EhoUEs7C1l3/EMubk=
X-Proofpoint-GUID: Fjqsu7XDCoigbgYVip8QQlaGC8tUuyA8
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2279ce cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=avqripbPL9JD1tTPbDYA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/4/26 8:53 AM, Atanas Filipov wrote:
> Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
> error interrupt sources. The port list, the rail levels and the QoS
> values are taken from the downstream camera driver of this SoC.
> 
> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> ---

[...]

> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
> @@ -0,0 +1,134 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/pm_domain.h>
> +
> +#include <dt-bindings/interconnect/qcom,sc7280-cam-icc.h>
> +
> +#include "qcom-cam-icc-core.h"
> +
> +#define SC7280_NRT_NIU_2		0x2600
> +#define SC7280_NRT_NIU_1		0x2a00
> +#define SC7280_NRT_NIU_0		0x2e00
> +#define SC7280_IFE_NIU_2		0x3600
> +#define SC7280_IFE_NIU_0		0x3a00
> +#define SC7280_CDM_NIU			0x4200
> +#define SC7280_IFE_NIU_0_QOSGEN		0x4700
> +#define SC7280_IFE_NIU_2_QOSGEN		0x4800
> +#define SC7280_ERL			0x4f00
> +#define SC7280_IFE_NIU_1_QOSGEN		0x5180
> +#define SC7280_IFE_NIU_1		0x5400

These are file-private, so perhaps REG_xx instead of SC7280_xx

[...]
> +static const struct qcom_cam_icc_sbm sc7280_sbm = {
> +	.enable_reg = 0x2240,

Downstream documents them: SBM_FAULTINEN0_LOW

> +	.status_reg = 0x2248,

SBM_FAULTINSTATUS0_LOW

> +	.clear_reg = 0x2280,

SBM_FLAGOUTCLR0_LOW


> +	.clear_val = 0x2,

= BIT(1), please

Konrad
