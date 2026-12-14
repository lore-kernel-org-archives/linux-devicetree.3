Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253287;
	b=tKdD6ErrXQWHbap8fD7Hu7PUGLNFWuV68c4bFgrLGNCN6Jn8AId39IDGE2w/zEmu8K+Q
	 ZRMooUwG6p8OYAs/nlt7O5IZEkZonr4a2iya68OAuIdU2HqwnulLU3DN9ICzN9VLZnI0F
	 P+mxaCi5wk+R44vmLsB32oGKWqSTekglsuHmh1hvnrWnn8xjNZuPb39cwQ5mLML96G1Y/
	 So9tvm2o/NXYINskytRuxALa23Qy9uYsgv/ATfjAGMH7p15p+De3ihACk/3LSMIMZTDlC
	 VP9wlwnF7KIbJlEk6BkXRVkuPHiAun7kcstKwjVogIJUY420YFHOR1XCaxDus7v3KPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253287;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
	b=BtkuHNgdHUqs1u5ESZ+JGad4BSB4Aiv1vjaZSUjDE/EfLOwWvgsBX6r7Ea/WCEjkWNwN
	 NdX34N45dDTUwM8G6Cvm8YGZr+czi8fEGGIHBndrRx13lrTb/yIDNhKB42DEMMc4+wRsU
	 zIi8MqbHoa+74NBB5evfUOiX7YxTS1UMTCqhWrHKJyWlY+Opd8Wa1wgxndd/Krq64RNEe
	 afXiEBpphVfFt3SC+6eNoCl+nDZXfIAw72Zmqzkj237PSj0bpKWblCygEohd/d5Ya3A1X
	 GJh8fiZcmsLMd1lsbtuFKV8F4KyprUpF/lLCjnvRtSb7XOvdyql/+10vA6wO4EugMkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n03gkNM9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ck0wwUh/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394B9606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394B9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n03gkNM9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ck0wwUh/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKS71197372
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:01:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XTAJHy/O2WZ97w2OfqZ8YHH4
	sWvI+us5zvNDKe5p58k=; b=n03gkNM9jJ+RN2MxJQguVed1o5tEKwJws0vXFAo/
	+A+2yBHaWgOMc7ppqLAy7jSD6yG5P7vfdXcnhC+mRqRV/fG51yf1Q4AumWldzW9j
	/WN/AhT++ZAdSMoU9igWivcQ9Rp4fw9mgwcGQcyGJPPLsTWDo1h5scttLQOXCHj1
	xrhekGLL64gaL0Yet5UQe8dHNWQyMOHdy7Tqmiltpu/jcsEMZtRLwXuaLWkW65yA
	uCLEKwXX4EMxsDryk9Y/j02zcF7clJHUT4vMUbkkbEkMqM20B3jpD/1lMpdUZ6dp
	xvCh0a74gBJSDuPL9+lWF6EONyl8HpXUtH6bn1L7LG4+ug==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8cqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:01:26 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db1419baffso2903846137.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253285; x=1797858085; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
        b=Ck0wwUh/DbmtaO90bU4SQbmhCi5cSNSIszRYnrR6wZbduK7O0+S8yDkPyCKmqAidA0
         7ifdDH/eUjPq/ARrkEJPj0/y8k6JlyvlnGDSVt/oUDZcgx37BFRuAvngtn1VEFT+gDMo
         paFiWEXyDOG3uo/XwOcMijbZjTX9HDxHta6lhQPjuqdRp19uxHhwzWQlUe7OOXgMpdLf
         4bHQ4uRs+ixD4PLvS0rGwZfP6cDGlo0YeFvvzOYlNquFIi0ylMqdBVCTeaOeC78z8sR5
         tqSn3qAKrUnR7Plv6F35OUltUIZ0Tj5dS3RU+jaZHOuarEPOxxVph4Ks7dShK9XUj5V/
         ZVCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253285; x=1797858085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
        b=UmEAomEUueZmFTb4jdFW6uS3xD8XY41H6NlxTdBExeztAiBWGkib8MxQijOc5Uy9Rq
         VeUo+oyJGs8AEyv0ZPaAz62dPB3kF8tbais1GXvKjg7+1rtjqUjMmlgv72BKl0uer70u
         H49XpFRcFy5fUQmCUzNc1HrO/QebIlEAJKaRTO7rClNEoS40FyVlD5AIhyxd4z6y47sq
         jOX7p7F/ImwH5dZjBQqlOKvkdyrBDcEY3agL+MdzjJuRW9Zg1UnPMEBGvLLu2FdbEbim
         Ox+ahRcrtZU9QJ6uKT9Ey9zQ/sTIiOJhb4Hk9wCaqExD7IE3IzlNx/0BW2x/5z1OmNAp
         jgYQ==
X-Forwarded-Encrypted: i=1; AL+hErFkbD8Gr4qos4NIm3SxaxxNNB9AzS0XfOHiNF/hlMKLheM5YY70J+ypCAIuX9Ohgwbq7f9FujcnljId@vger.kernel.org
X-Gm-Message-State: AB4q+uEWPjq9fCMLXHriYGgt8LXdkyA2LFqnc825xXU9yuSJD4tzFcKm
	EF9dod5JeJ5RiwxgzyCF+k7m8FQQpRIMlVs/VdVcOGHE6yVCJgNNCBUEdcrkSxYrkYcIu24xIZF
	01kN7vJsZHTKMTzYl8uCFgR7334fMuSfIvwA/5EMoPAviaDpFAAx7XjHrFTee+YQj
X-Gm-Gg: AZFdTZfx6XG40OvUAwdpMZkwB7bBPumhjTmhfjdP5ZjtZz/M0gI5r4vf3U3xi9KndT8
	aAkO1hwpBCgy54LK96N+cMEi9kJW5dvHCP+HO32b048lzHfeGvcnoQkOXvjECklmfRjBboef25H
	YElRai3LUZl7YlzWPP4rQq2cHX1M/SrqRix3bc9St+TzLfohYN/UwlmNs8sv+ooLbYV31eheXrB
	BvQh9KnXJF+IZyFL63DAKWXpQ8oR3R98eN6SthdxzcicAAozQICw8J+DTW6aeECPVSQ2b9cwCTO
	z3WG6FWW174jjPDNjK29PIYO41h7ywUDvTkBWD4hPDwoRg1wb/lqCToI0x4E0CwAyhpe6KsSwBo
	GitKjedqwvvlkpY6p42/SyZmu1HbpEynUGZHVyf8Vxts2ZV/rQzuDoeR1jiI8J6WLHV7RbaZ/
X-Received: by 2002:a05:6102:6c7:b0:7cc:226a:f977 with SMTP id ada2fe7eead31-7db8e1b9cd6mr3280315137.36.1797253285118;
        Mon, 14 Dec 2026 05:01:25 -0800 (PST)
X-Received: by 2002:a05:6102:6c7:b0:7cc:226a:f977 with SMTP id ada2fe7eead31-7db8e1b9cd6mr3280236137.36.1797253284539;
        Mon, 14 Dec 2026 05:01:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm260469425e9.10.2026.12.14.05.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:01:23 -0800 (PST)
Date: Mon, 14 Dec 2026 15:01:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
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
In-Reply-To: <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXy12gWl67WToG
 /8F6w10jZpMrz8/Nl2iZi5OiYYrAVTf+mTz8zLZHO36ArnjvCny5W5eRVJw2+Rzv4vq4ab3HDwJ
 oVNjwP5CpGUI/mYXnS2cAz9uFHAeNBYxKOC5Q5oAClZCNgly8SzVC13sGqshwdgWr5s0W7h+LGP
 dy164jlhaIFdTgkdaorFM954cQnl8nrfvS0c6TaZdfsYOxFJ3njkLT0Nq9T7JuY92vn+hbvL9j6
 Ix22ojLf6bgDQR+ku0yZi/lDen3LMpPw6g5O29jPyTSaxM/1tpMkrX0Y/UUbPnptPcOl5xoZfzW
 rgShWvbzwchUsnC3ZoPVUiXaPs30ccYpm7WDpkJOtykG4om/hQef+rFOW3dciVx1WnEWCFN9Zph
 CqabSKKAOu/L5kdX8yHy7N7IzxLb7qFUnt9TrmtFKh5ylkUlnPNZN5ye4rzLaMaDW965CgjeHvR
 4IatjzXOO5ipzTZP7JQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX/x14KeZwZZqc
 SnBiHre0CWaGsH++a9SaTMbQcsUDlTmJQcVcUtlZU8QyUuS9Flnzkb8txbqsKwv6EV+7r/A8Iws
 0EmkcfvQsWD0WU2MnseRrSFP0yXe+og=
X-Proofpoint-ORIG-GUID: CmJngTF85NWczqe8y_uw1Wn-2PdM--UE
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fe8a6 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FgQED-ao8xzG4Paq8bEA:9 a=CjuIK1q_8ugA:10 a=7jBqKnKQzRwA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: CmJngTF85NWczqe8y_uw1Wn-2PdM--UE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051

On 26-12-14 15:17:06, Yuanjie Yang wrote:
> Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
> with the panel ID CHR 0x408c, to the list of known eDP panels so that it
> gets the generic delays instead of the conservative defaults.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

Append the EDID to the commit message, like the latest commits.
