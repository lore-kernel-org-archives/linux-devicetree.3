Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242551;
	b=ISuVbp3159hYP0VkR2My2kF7sP26MoyNAC7mvWVoagIoZ02kzCEGRPVS8Ak75YTbQdMj
	 q/y6FlrxSlLevMj9jd/AoU7fB2v56+hq25o47dwtfkXjooU/9iM338750HxZrHDeoKa8r
	 GXfbt/uXxZ7SS4YRlhB+PJz6bDS2k7KEQaca0Kjy5eBheqrXqVXpOhEF+LzF2dpb9FhQn
	 BrPfxbn1tG1HGh/MGJ3kGV10LFDFiYzQl5CABcS0WyAmrQ0bwhFQfFgiYwLq2kqF6vWrE
	 cZx3xBxoFd1TgTxoLRHGJlXmjaUPIGDVW+QhmrEWnMwoYaULAWohxYXMqNtXAALyreQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=;
	b=zgKChspVKCkow3XGs4zBKCPzZUdbW/S6cCylmbO7aHOudDBjWAUtcF7fQxr08/7go8rs
	 purZF91h0X1JgNKwN0pNCl6PJ4Ccj0bxH1FkHrUjOCKVsoma5PQepVxvK8izqyo2uYIa3
	 P4tz1hOr4HMMkAzttn2gaIdSywG/6VfImP5Vq+VUT/LzvhR7HTqbXcxv2gb+e77aDvUzk
	 JAshWqCjUZy0yj4CXpSs5xAbZ7JwpdP+ioBo67DvSPRNCBQXd9CdLJxRlO33nKMAR49E1
	 TJrYc6oIPvCRB/j8XVhRBvlq/syVi+Fdq0xchDWD6D12aDiEl6hj0y2J0K6M/Ms7YOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXfXpVsO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nc9KITnY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6E2606A331
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6E2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXfXpVsO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nc9KITnY
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VIPN2269079
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=; b=SXfXpVsOwVDPQ/DW
	chabqXLyj9p5mE5ygs7kdVc9XPGOKZpvv9iZydHBbsmG1lB1nx50LVdA0QwwbmUD
	VjwJKk2R0aErc5UxIUsFO6zB4rTVZjK2Z4WCN2aQ5YATGMZRslLBSi68DWXSiR0D
	031PtOIx0jpfzMKL9Pgpp3YO06E4KCrorB0ysuQUh6yzeW84WJQ8FGjpblVsmBf/
	8x6OsMCtZV1X3+ZC7dquuvIICKtmSSklojayZfKK3cQsZVvYYLCwVMhTwPTP3VlH
	n906PwTGcT6mvklbbEk7iKLMocYVV4+Hd/UzZwrkeU6FR5aCXYA3HnbiZMPd7FTL
	eA8i1g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs0b4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:02:30 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so10990701cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242549; x=1797847349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=;
        b=Nc9KITnYYtYb5to83lf+bhm7L6Kvu8cIHaJ+mstioGaJXhtwJn19ZmDkq6AJm2EzIW
         LbN/DfZjRJuhwJAPIuQKDgBa1D1lfEaKR3E4E1exL6wxrXZrW9PWQwFoU0UdNBiTxXON
         lTKMclcqD/2t0MgCQgHiaDTkgVWOryqW/ko4u6RgHpjK8mhQM2QNVOtY5xF+Ked4FRl1
         cYoOZLNvdnv+YkpmxCWE4syLU++P5dxpOr3itwFtpzruM6BhBG9umuKcRTpA2rj7XBUU
         +cK2kg/Ql6854w/5nicPa7r6lki97p61nM2xUxvUQjSi4VLWNS4Qfu9SCMaRtTjzkGXq
         H96Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242549; x=1797847349;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=;
        b=0OMqHL+k2WMDoqIs9+r34adwWYcyW/9m2eXExC8GC1oNf+3dmvEobnQfBHNEOq1FSD
         95BSCHA8ACEc2MG9ruz4v7TbXRwCCrfG61sbA/0eOIzJTTKLn3yA84qPxKAqflOVYwNm
         5u0fK2Uw7MF5Wxfd8ozv1gX7UtCOPdog/hbAEtIHGt87YWcvg8ohG+pDdWBGExPnT4Iq
         VmlLkvVGzGz9uVQ+f/nO9pXYEGwFyBi/SF0ctonSg9RV0LB4da8cCMkbUOfmxcbcnP+J
         xgF13MvKbuuY0ih7IsWME9PpBNgH0gi5hS5fu0t9bTsJ8VM2rULfb520mtWl/gf23Jdq
         vb5Q==
X-Forwarded-Encrypted: i=1; AL+hErGZopW/w55ULfZ4VSTg5neJo60jpf2BOWPj1G5eLOPjybUHJkVg/X/BKrGq0n7Nk3FlJ5WUCIk4qqUW@vger.kernel.org
X-Gm-Message-State: APuU4Z/ISfcv+qVnZQbWUc7MY7ogm/mkeap9r8G66dB7UOth5KxzfNDl
	imi+0f6SUgLV31i5MbVxMXGuE+qsHRB2mcVZsIcsiWJZ7xiGigSNCXaux8A0//H5H5vxs7m6un/
	vIhNYUZg6QVIAeLRzUYsT96IFmbHZJz7EyhGgNFmIzHpfuE90h5G1Z08F9lllJCJf
X-Gm-Gg: AZFdTZehQG684cFlp47h0H56T3fS/86PR7AqlFNK38zyiXiy9DctZtlUjDbQ+uSA+uH
	sB+F5Dp8sPG2rQJe5A7ihpQpl9k57qX8+xVzBVPALQemjvZ4ewDhrKh2yzTSATWtsZ5+5zw6of9
	lw5sRH3i4R1s88JS4I0B0U5WEGN00L3E2Lo2SdzCJnKTBnMX98eqRv/1v13eRaDZwIhiAr+VMKl
	5Kg9EeNzVtpe2NFyFJO8CwO5BumskHV8pAkvfJan871BfGD+hwn6hKAfrBMU/1PSaBETN77QTey
	u30YugDWPOJ3czilujSQ+KB5caQafsTF03QxaCpC6aZLTdlYSMv4IP1CpGJ+wWlHf3ungwMWXyD
	Y7KwHjxn/jO6tM1gZNmm31PFJbptRUcurDIgQuG4Mdbf//w2Ux5ET1MLDYJoFsPEjxFrU1Pw=
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr87634801cf.2.1797242549444;
        Mon, 14 Dec 2026 02:02:29 -0800 (PST)
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr87633911cf.2.1797242548792;
        Mon, 14 Dec 2026 02:02:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe33bsm160346966b.74.2026.12.14.02.02.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:02:26 -0800 (PST)
Message-ID: <20269823-5068-4004-991c-91e4a5474229@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:02:25 +0100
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
Subject: Re: [PATCH 2/2] interconnect: qcom: Add Camano interconnect provider
 driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
 <20261214-camano-icc-v1-2-c033a3a011a0@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v1-2-c033a3a011a0@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX+5VsqF5/Y6wh
 pigNJGT8ULtw8ojmAkkx1TPSe746K4mS88XJSQizhiLpaqE9T8eTudGh/q1Sg0yILmRrFytf0/H
 HUOSRrP4lUerI+ITFiVU+RMeCgN+MvR+v8cYGO9C/nKqr180g/Gdzf8rzuQ72JTTwrtm320kuqI
 Q3L5R9sFJf0SnaobCaYgt8UPkvPzvG4U773GaNXMhz+8qvjUhOEjO+1FWPvJCeTuqqlRaIu3du8
 UfRBNfBfr7ibj/J4YlCqCd7UNgC0QkuvxHKGHpHnl+jKQrwFoHc5EqoH+6QyJPsaBHoWJyXI2AU
 bnBpuNs2clBPPW027fukqtIztz42zWr17zTkA00ci7cRbW+4wT4tCngzoI7+vwcUosk/g19Jk5U
 TEOt8soluqzt98Mk8ifKExZKSivzhh4x0lQbKELdNrDPNZ75eqat3ebHxBq0z1nT77hu7Qf/iDV
 XF/4UlkdH22VLso660Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX9QLxDxsWsBtI
 4uL2cX24jmwWGpwyhMH4qgVLPbwqvw+3Lf5aRoISRxIE0GZQOEXfN4PyKGREFbgXW2rcvB97Kpl
 Th2gNk9k4j06/uXCk8nsBp3h88+bRB0=
X-Proofpoint-ORIG-GUID: Qrt2YomoSUAjOICze-ujHVxDYNwaZ7wh
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fbeb6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gN-umZZ3Gd26RqN6yI4A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: Qrt2YomoSUAjOICze-ujHVxDYNwaZ7wh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140039

On 12/14/26 8:46 AM, Aditya Choudhury wrote:
> Add driver for the Qualcomm interconnect buses found in Camano based
> platforms. The topology consists of several NoCs that are controlled by
> a remote processor that collects the aggregated bandwidth for each
> master-slave pairs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +static struct qcom_icc_node qhm_qup1;
> +static struct qcom_icc_node xm_sdc1;
> +static struct qcom_icc_node xm_ufs_mem;
> +static struct qcom_icc_node xm_usb3_0;
> +static struct qcom_icc_node qns_a1noc_snoc;
> +static struct qcom_icc_node qhm_qdss_bam;
> +static struct qcom_icc_node qhm_qspi;
> +static struct qcom_icc_node qhm_qup0;
> +static struct qcom_icc_node qnm_cnoc_datapath;

You don't need all these forward-declarations. Check some of the
recent drivers in the same directory.

[...]


> +static const struct qcom_icc_desc camano_system_noc = {
> +	.config = &camano_system_noc_regmap_config,
> +	.nodes = system_noc_nodes,
> +	.num_nodes = ARRAY_SIZE(system_noc_nodes),
> +	.bcms = system_noc_bcms,
> +	.num_bcms = ARRAY_SIZE(system_noc_bcms),
> +};
> +
> +static const struct of_device_id qnoc_of_match[] = {
> +	{ .compatible = "qcom,camano-aggre1-noc",
> +	  .data = &camano_aggre1_noc},

Please unwrap these lines and keep a space before the '}' char

AI findings:
- Missing .qos_requires_clocks = true
- max_register off by one (the value is inclusive)
- qhs_sdc1 is not bound to any BCM - please recheck the downstream
  driver

Konrad
