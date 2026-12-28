Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455646;
	b=m3MhXn8wlwpbWYQckVZA2ca6t3Bd06B4wnZKSSnd8wUeLZjW7sZYHD+WzmoE4hyO6x8l
	 I8+KgI3cCs2qYx7HATYHAIJFYoS9YayVXocZoOK65fR4PKyttyOM8mutVB+Kba1cgnl5E
	 GcYeWOBJGVZXskeIDdRFtRuaFhxlGIF0IOgcI2XS7wqkPVFq/eCdgDOCB7ur+Q7EHEOzO
	 2QEfJB4QJm/qWuLQHpWMpFSEQMVs8TEzCAL/Psy96Qh2GH8zkf2VdGxTT//K7Ji6P0Eit
	 OnNcqW8gzG4oUzz/RiOYjB994xB5u/z/dVXgFjln5Q/MgdaoMXHv4LbmLiqEvIRvTYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
	b=PtGz2n2OyYOPe/nCoQrk23oqb3nwfM0gU896RJwp3fR/0M/OljsfP/VNQzjN449m9t2c
	 JKPk0dHuq4SHRUXqyBnfmZ4cZxGudm83XFm/Y8X0C45WRVH6lEs4iXpiacmRfI+3vvHf4
	 pj90tbjEbgFvbsEyNCbLBS5ghmRbHktyPq+6oLw3/xurK0Fxd1qOvkwn59ovDT8FMNbLi
	 MCWlquoJTOhlsdXPZqzKi9ATY9OEKYH3B/sR5M9k3DilZo1JDavuo1r4X+1aRPvplmleo
	 AvYJyIj6o3Ujfu6uIxLqp1Hr4MIHLr04Q8B2fhF2796slC0d44htkyFrSysqhsrHOkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm8FM5lV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3738A606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3738A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm8FM5lV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pDPR3242511
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:00:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=; b=cbizKO7hirOWb+2S
	wo1oc3r8e2aoHroo7oPs1E4nElpanl7+5zmxZMpVcYIs4YWC+kCMgwUgZnllDVfe
	k/vlkW6VFpAsaliTvRirlXew6aYaTKYDmq7IcbyZyi4Px3z2Uoaod2dgQa+V02Mo
	yFcAem8pA/fYLgNavwywzVIWt3lS40kqsO5XgEVgUBJ8xlbtehJj5RbR6DcZfUgO
	+oQCP9i2gnf0GQQcJifWFrmJvFyawXWryDeq3DSQ1vXXB9Rzo70xpl9eVYT46awg
	zNP5GdEkXXQ6jYffjLPTpOBDnFnOJkEsvLn1UouHIJTcKRkKPu6S0O30M7UiOkmb
	zJcF7Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrn26p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:00:44 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7720c6979so71553555ad.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 03:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455644; x=1799060444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=Bm8FM5lVCAYkZFoRta6Fp67Sd69UqRs1ftPBkJJYM8RDOmGUvtA1CAUSq7v3nmOkv8
         gmKu++iUYMJOgGNITFAglHkV6goBzdM/GIQi9PxPsVvs6rr09mpjtVbgx08hnnfFagNz
         JL0+T7JWogZEy1DfIFJz1H3DjSk5yND1zJpzzllrmQofkVtkiz71clqZsUTt6hJM0SqY
         AVkQz3l76VOLJkyCfJSV0vtSuvyYZRfRhY1r46GsuVDaS0FHTfSJPNs1WztawgTx5Z9u
         NJW9I8wH9WraOP7Mx5l2B1K73gHtD1chm2H+fFNNQ9eHIX1PnRVgLQfevZMaTUwumObM
         a3Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455644; x=1799060444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=yV3d76RxmusGtP/fcQoIby/wy1MZdQGE6rPjgbXFQosoBvtO34ZLc0FgbPZjzR25U+
         mQ3vy2Xtmh/KQLv5odPWthrpl2kTzaOV5T8a+90/fBnzERIQJ0wArnBlU3BhYDgA9mU9
         /kbNHshf9SYVYgsQY+9cfGISOGodlzJWwzbsphIEUdymLQPAWYMSXOEJn6hqmGF8Fu/s
         HmdWzRkoehAW7mBHFttLWa4dG4W1VkvKt1jCpkJpPyuiOva2+JCwtB2OgaNb7sXR77mH
         2gQkr25KX9Fbnt66Q88xV9jABpY4ZfUmTzPUzr42PSAuqbgJjmjfTq7Kx3z3F1uRXnTR
         eEsA==
X-Forwarded-Encrypted: i=1; AL+hErE8DXXmiqITxFV5JaTuB3o0u7+T2Fkz6ToEcPD+7mFvwYZV5EAiO4rg6QI+jIg4W/qioZmoKmz5AXPh@vger.kernel.org
X-Gm-Message-State: AB4q+uEM1KVcUCTo6NlCcIU+u1wdSAX/1AoIICRCbZiMuSIDVJ58GpjA
	AqCJ5afFhD8/qzjCUaFQ+pChWLeaZUE2z5HYtM6RFTCm3eJuRkMLTrjcyIXEkBuPzxZemf4kp47
	I7w7Bj8eMqN+EhTys/MTHpFfOM/vvgyjmjWdHbRMt54eVridYBBzQ2GQEl4gQD6Ex
X-Gm-Gg: AZFdTZcFnqdZHkhMIxSKiRAMFvyeQXwH15oxSnE9Jkv5tP4P9G2oC+Wq88Twt4q6TE5
	cvtv8h9NbMmSHn+Yf9HzSnAnFpZGVsKR2wcVOrlaeZ+ywg70euSKbosMxY0DIunEOJLAbQLYfW8
	FG06n/lgdOiPwfOmci5ziB7N2Spz0DDRX+hXUuMaUfQSwEdbhFd5iesOvvYcsVbT75XkAd+sQVV
	t+zDe2Y4OiIRnvipSSawKTx9ezccqTtErQngXZuyVVQSg3GiK38l3iSZMihvFZweKYjoViz4kQB
	Y7C5pd3XzWV9LAyUBGkmEDsj9hU1+IIsNd2vRuwFPL36FCRGZ/DYhLopnY7x2HEeLqb+DQhN+Mv
	2DhnPSE/kMF2JZuempkA4jT8UYGtsTWGYLzM84pPrtE0FW+iM1dz2XWoEuD56r0NeVySgN+Osiu
	/XiQuoEHDQLn1aBuef
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164922485ad.4.1798455643658;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164921935ad.4.1798455643139;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
Received: from [10.204.100.88] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm150473055ad.74.2026.12.28.03.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:00:42 -0800 (PST)
Message-ID: <9b15c52b-d8cc-4717-ab7b-a8dbb2d91784@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:30:31 +0530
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
Subject: Re: [PATCH v8 0/4] of_iommu: add support for "iommu-ranges"
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel
 <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b32415c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=0P34rZEz5xlu6CPbOlUA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: ru-JQnrldizWDdLC6lIbngtM5Vmv4Q8O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX/zPfuRZ24AGa
 a/uZWEh806QdaezMdig5TsdhK8eMrlylUmD8Z7SAmQkchTUqTkyMsXfX1w0R9MoLLllLz9kGx0u
 iyc9HJsHKxkKMv8oohk6jTc60/KMznY=
X-Proofpoint-ORIG-GUID: ru-JQnrldizWDdLC6lIbngtM5Vmv4Q8O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX2apbKwAMg1RZ
 LrJ/fk9Y/BhahOxN2MkVFzRVX/iYX1QKcP/xi0NFYYGsDFZwJYMlXZCxHnT1PHH+Gcb5hXG3DDM
 MDpiu055k1sALLlKpXU51O0rgPCKVrC9U1NA0oRS/c3gXu590FK35v8nPJNz+9dvLNG/WdQLpCK
 7lk/E0SRfGiMhihJi/KGcFPXnVQbOmVDZbxhWdXjEPrGMM8sPrqrALFmDBVyQDMrkyfTs/A2jDn
 oENpBZUj2b8I6b45LZX42T69g7sz4DyFWRw2vsTsssGoVc3EiWdksvhlZTkTbZq3vcUDBFQmNVf
 HtanOFKvLulL2muAmd4Me0cC751abviwGWMEFQ5h4zBTvnIgcsDrhbPbWyBOM9c+y3Nef6Pdg/I
 RzWVClFb3THnjvqaU77sxSGla6eNgNMW57z/0WDfKbz3qcjfeVNLYD+cfysBTuC2NYeRiZwN6XX
 vR6/JLM7mEMhhql1B2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Hello Will,

On 11/20/2026 4:05 PM, Vikash Garodia wrote:
> Vikash Garodia (4):
>        iommu/dma: Keep reserved regions below the IOVA rbtree anchor
>        iommu: Use resource_size_t for reserved region length
>        iommu/of: Make OF_IOMMU depend on OF_ADDRESS
>        iommu/of: Add support for "iommu-ranges" on a device node
> 
>   drivers/iommu/Kconfig           |   2 +-
>   drivers/iommu/amd/iommu.c       |   2 +-
>   drivers/iommu/dma-iommu.c       |  32 ++++++-----
>   drivers/iommu/intel/iommu.c     |   2 +-
>   drivers/iommu/iommu.c           |   2 +-
>   drivers/iommu/of_iommu.c        | 115 ++++++++++++++++++++++++++++++++++++++--
>   drivers/iommu/virtio-iommu.c    |   2 +-
>   drivers/of/address.c            |   2 +-
>   drivers/vfio/vfio_iommu_type1.c |   2 +-
>   include/linux/iommu.h           |   4 +-
>   include/linux/of_address.h      |   2 +-
>   11 files changed, 140 insertions(+), 27 deletions(-)

I have addressed your review comments from v8 and posted v9. Could you 
please review and provide your comment/RB tag if good to go.

There are multiple media patch series which are waiting/blocked on this, 
and this has been there for a while now.

Regards,
Vikash
