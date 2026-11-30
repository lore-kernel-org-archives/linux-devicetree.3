Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022977;
	b=LannHWaHvp7J8U1zGqSeY8qyX+cGfeYpnFh4KF0h7mMEBUjE8hBWNNZJkL6a+str3qzu
	 Yf1znkK5K9RSSWLXyxbn23x6Q4LuiBour0IdEA8FG7Qrjd8pTPLqIAkhuHnnNP0EsKAKJ
	 SpnEBj5xSr4y7hEWZZJFWsEI7SsLq937oehWud5TK+jPSwsIbMgtLOwalGunMTk55H6XI
	 BgAW80jTecZPb5BT5j/XpbPypclhw1NzhXlmSpu0Fi6EbWR+wDeXsH+FagQkI8DCJx7cE
	 bjPvOeOcy0njEAIy6npOjb4pRvVLaU4Z3+dh0DMRubOR9M0JYep8iMn0nMLcmMISaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CzwlUGWZZVK4IVvDEVG9jb89r9mWfU0gpbyFuYGc9IU=;
	b=JbqxNAmSUxSMX2vHvcVyVKYlveExXp+/9+UDuxv5OJaR55/PZywEzy6aJWVJuxiYO4/6
	 ZVqUywjQA7YVkmUfkAeF9mA0iiRyM3Hjq01WoTj7y8jO06Q8CahODj4xcpl3S6vOvhp9z
	 LZtl1z4ZbqPg/DRlTyrB7gzHaruIcb7ZWqta3zbOBU2qdglLDSi6KLMLo5KcLqyjHvgG8
	 VC9Xd+dRB+YRz8EZq2LazqOhP74gsU7HtJdcRQ64v3Z9W7RzkcltSxWYUt67L7zk604tg
	 iHUyvjHdrAW4KxsfohDar2ABA1/IlR4GshsZVvkYSGQxvXCRHiDPQnw5ZA4UuQ5sRUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kei6jyZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpIJnfel;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4607606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4607606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kei6jyZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpIJnfel
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GMHI2653352
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:16:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CzwlUGWZZVK4IVvDEVG9jb89r9mWfU0gpbyFuYGc9IU=; b=kei6jyZ7vggChH/f
	jd4BA2OvhCcqX/A72Ij8BxHalyNN1dkgmsE7rNaBeeeoyhBWz90btb6EHG9ldOh0
	wVkNJGVrdLBHVhYlx8td4k9ylNkgucQC3pyYpTfokyMijK5zyehHfBCwIaiZg4WN
	1+n4T89D4U0Gyi+fW/m7uXzm3JURUTIhj4n0+Q0XkpNR2ytH4e6y2uvsfv+5PFt+
	WIfiQ7cxud6NiOe79P7gntwK/RU5XAbwtwCsfpxadmySxgQw0b+p+R2E9mtj9bzP
	cE+ElMzzKPrwvgFv4HVQ8vGk29XaVHW9Zh9HmoBVWhxe+iLmsqY5oEbNFD2nq7eJ
	yruZxQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnene4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:16:16 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so9522908a91.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 23:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022975; x=1796627775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CzwlUGWZZVK4IVvDEVG9jb89r9mWfU0gpbyFuYGc9IU=;
        b=FpIJnfelGWkf29b+pYLUMeCa0SJOf0m0UNOeRxBFayU47bOI+Cy1dWq12bQpWzh4Lo
         /l3JScSyqeeDhHTXdumZcm9EbIUEJ14uu4j/2vb1/Lt8qtZag81EIoK2KMIT/tPY1PNQ
         e/hA5TxCF+pCqRwBlzgDyZTt0GIOOYclahzM0qZSEIITFjSwjr5kPkMh0LA+MvJcJhpf
         BhTLVoEyjUIavFkO2RI4ngmIHzAM00o0fdhXXc8RAwt+j9sqDyof/XMrDDO7zzqSviKl
         BI1+RC56Aqx1ZFbE5PBiUi+AGUuqBgEKXUQtdUrsu++WGcy3B2501yFocz38hQxzkr7a
         7RjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022975; x=1796627775;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzwlUGWZZVK4IVvDEVG9jb89r9mWfU0gpbyFuYGc9IU=;
        b=BE208NltEexXLUNmhGST69j3lBnv0gAqYEcpiH/4QlFff03NtQAhbg8lEq33xwmjRb
         BKi8nDtmOd/EVRLgPbSONAjEoIK9hHulLc8Aj9ZziGKSb4UtSZBVc10y2D0EhfZgnotO
         8KjkssRdiXxFhBAq/i3QZshnIXWedvL8GhdfTmRByWqf1v+r6Py/wMAeumXsYdjbHrlB
         I6HViQawpM4ZQOalyQwX/wsHTmTAMysUxQql643KQZVNviKu/Q26lALy3XeCaLs4eBRf
         s5fuZyI5lbeTWlrnVTYqWO0axyMg4ZeRCsMbZqFFARnxUz4vPm12FFRYMLYJ8PUV1kMO
         XpYQ==
X-Gm-Message-State: APuU4Z9OO7HxltLj8AkQxxTvornYqkoeUto4KzZO6y9wwdBCNQYp4bf6
	W6YMaWEFBfXLFD3ktDG2VVbGsYWgPsbYnaLvllDZNnGvXWQOG47vgxLReBtVEZax5MnNFSykWh6
	GUdOpuH3GlYahC4ZypPiK7/vQuIeYJy/mL/aSHF222i/G1jzaelTt2Q7FuV6Hucyv
X-Gm-Gg: AZFdTZfs0Tt7DRJ0rcv63avtBhi0HUVtRE+3dv0dJiknC1XdBZYYz+xX65HvDFpDiVi
	rj7u+jCjfwZlF6EniArRPrI4h/Ybk1X1KELbHIk/O8kYE4KaXfXffCqiM/dNx2qzHT+FrLb49E3
	1mqIfZVIrctojVrP9IDk8B7k9WwVpn4s14SRyvUPRHh9BSB6G6OFcMEoRh+5AEXb4bAVPV+mLP0
	Q/gwuu9Gk6x4ZgCdwbaM9ljNx71eAbJoaxOSE+6/Cabo9VtBcGehwdkRPXCYPjOp860RoJ6iZRx
	FLdyAQyv+n6GU/NwZlzD8baGzNoqZXHz2PUpnx9o/VgNUJ9G62Bc4yAvssbOFDXk/gwZuyVDvLe
	eerklaAy3v6NMtxO6wx2+VH3YhOCv/VGQZmOqJibNPPGZ26MdEUEcygPYuGRc6QzmcpL6JDFG6A
	8ruPJc
X-Received: by 2002:a17:90b:3c07:b0:3ac:3588:b548 with SMTP id 98e67ed59e1d1-3b41c9b2529mr32404864a91.13.1796022975181;
        Sun, 29 Nov 2026 23:16:15 -0800 (PST)
X-Received: by 2002:a17:90b:3c07:b0:3ac:3588:b548 with SMTP id 98e67ed59e1d1-3b41c9b2529mr32404840a91.13.1796022974676;
        Sun, 29 Nov 2026 23:16:14 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm35644554a91.14.2026.11.29.23.16.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:16:14 -0800 (PST)
Message-ID: <d98707c8-1096-4d76-b204-d225441c2d8b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:46:11 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc
 SMMU mappings
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com>
 <sashiko-outbox-212822@kernel.org>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-212822@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dgOc4X7bfKkri0tINMBFKclZ9S6zE55U
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d22c0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8RXn9NeHe1Km75BPpvgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX09Pd9LnFuV4S
 oc08utjrzpEz2boIPjlKWVBsh/3XLEiLmfbuFuxeorzmE4tEOlDtza5KmJdqvbtblqlPM4LmzaQ
 TzTXFxHcpMfMYpjKSc4t15jF3haRZCUYJMs4857LOOn0eKFB9IKJKuAT49FDCsLXYPBizfIKQ76
 Fm38ixlqROMFVw3iTYU868PuHAGvcrRu1DAq41CUY6qMbzAMiHmCQrtwzMzexDBuKdN+kQLcCDo
 nogDE/vXCoooToqewF5VeWMMHPi3XfLfG3gtUGIm6I7LXkpEkFSWeOo56e+0zMgRhjK8bWKnxDg
 BhMG6fWcJ+/QqhP+HZC0zXC/t3LC9dAZfRrY9Jy7EBgYQp6UhE6EnKNjMo7ESB6z+VkDAxRpO9n
 X+UTrQcan+u93uuPkMYTJbCKwQE+u+81OFrsfwuL/jChRzUdoVqEVE0BdIi9e2lWP4g8jAKS3pq
 6fUTj5hGrIl54tmQYDA==
X-Proofpoint-GUID: dgOc4X7bfKkri0tINMBFKclZ9S6zE55U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX2ObGBORFpy5s
 ZF127I6jKUec82z+KYl6tSM+5xKqg12Arwe/ADz79i92lHb9iebJwCGBnHfI8Y1KHVfNui6D5Ct
 iJTGgJwz4uhEqtAnro1eZPmiMVQ9nqQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028



On 11/13/2026 6:37 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] arm64: dts: qcom: unresolved remoteproc_soccp target in
>    nord-embedded-el2.dtso
> - [High] arm64: dts: qcom: remoteproc_adsp iommus conflicts with
>    early_boot attach
> - [Medium] arm64: dts: qcom: remoteproc_soccp iommus exceeds PAS binding
>    maxItems
> --
> 
> commit 7c3911549648c2c9a04bb237b67646f8107b1680
> Author: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> 
> arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
> 
> This commit adds the nord-embedded-el2.dtso overlay to define IOMMU
> streams for the ADSP, CDSP, and SoCCP remoteprocs when booting Nord
> boards at EL2, and builds -el2.dtb variants for nord-ride-embedded and
> nord-rrd.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
>> new file mode 100644
>> index 0000000000000..50c5057f6683a
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
>> @@ -0,0 +1,32 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/dts-v1/;
>> +/plugin/;
>> +
>> +&remoteproc_adsp {
>> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
>> +};
> 
> [Severity: High]
> Does adding iommus to remoteproc_adsp break ADSP bringup when booting at
> EL2?


   The remoteproc_soccp label is added by "[PATCH v4 0/3] arm64: dts: qcom:
   nord: Enable SoCCP remoteproc support", which is listed as a dependency.
   With that series applied, the overlay applies cleanly.



> 
> In drivers/remoteproc/qcom_q6v5_pas.c, nord_adsp_resource sets
> .early_boot = true, so qcom_pas_probe() sets pas->rproc->state to
> RPROC_DETACHED and rproc_boot() calls rproc_attach() instead of
> rproc_fw_boot().  Because rproc->has_iommu is now true, rproc_attach() ->
> rproc_enable_iommu() attaches an empty IOMMU paging domain to stream
> 0x09e0, while qcom_pas_attach() never calls qcom_pas_map_carveout(),
> causing immediate SMMU translation faults if the bootloader started ADSP.
> If ADSP was not pre-started, qcom_pas_attach() resets state to
> RPROC_OFFLINE and returns -EINVAL, and rproc_boot() exits without falling
> back to rproc_fw_boot().
> 
>> +
>> +&remoteproc_cdsp0 {
>> +	iommus = <&apps_smmu_2 0x0360 0x0>;
>> +};
>> +
>> +&remoteproc_cdsp1 {
>> +	iommus = <&apps_smmu_2 0x0760 0x0>;
>> +};
>> +
>> +&remoteproc_cdsp2 {
>> +	iommus = <&apps_smmu_2 0x0b60 0x0>;
>> +};
>> +
>> +&remoteproc_cdsp3 {
>> +	iommus = <&apps_smmu_2 0x0f60 0x0>;
>> +};
>> +
>> +&remoteproc_soccp {
>> +	iommus = <&apps_smmu_0 0x1960 0x5>,
>> +		 <&apps_smmu_0 0x1966 0x0>;
>> +};
> 
> [Severity: High]
> Does targeting &remoteproc_soccp break the dtbs build when
> CONFIG_ARCH_QCOM is enabled?
> 

   The ADSP is moved to RPROC_DETACHED only when early_boot is set and
   qcom_pas_is_running() returns true. Otherwise it boots through
   rproc_fw_boot(), which maps the carveout, so the "-EINVAL with no
   fallback" case does not happen. On EL2 boot the ADSP is not started
   before Linux, so the attach path is not taken. I will make this clear
   in the commit message in v2.


> Neither nord.dtsi, nord-embedded.dtsi, nord-ride-embedded.dts, nor
> nord-rrd.dts defines a remoteproc_soccp label yet.  When Makefile builds
> nord-ride-embedded-el2.dtb and nord-rrd-el2.dtb, fdtoverlay fails in
> overlay_fixup_phandle() with -FDT_ERR_NOTFOUND because remoteproc_soccp
> is missing from /__symbols__ in the base DTBs.
> 
> [Severity: Medium]
> Does specifying two iommus entries on remoteproc_soccp violate the PAS
> Devicetree binding and driver expectations?
> 

   This is handled by the dependency "[PATCH RFC 0/2] Add binding and fix
   SoCCP carveout for booting Nord devices at EL2". It allows two iommus
   entries for SoCCP and maps the carveout with IOMMU_PRIV. The NordSoCCP
   match entry comes from "[PATCH v2 0/2] Add binding and driver for Nord
   SoCCP".

> Documentation/devicetree/bindings/remoteproc/qcom,pas-common.yaml
> restricts iommus to maxItems: 1, which causes dtbs_check to fail.  In
> addition, qcom_q6v5_pas has no Nord SoCCP match entry yet, and
> qcom_pas_map_carveout() maps carveouts with IOMMU_READ | IOMMU_WRITE
> without the IOMMU_PRIV flag needed for the privileged SoCCP stream.
> 


   Thanks,
   Anurag
