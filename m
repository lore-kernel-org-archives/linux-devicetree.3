Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886966;
	b=YBSMQzw6d7r2/1d+vNuRfp1FI7LwJfSpm3ZZa9Yd7A3PQe5Cc6RdUEnzXYtQ/eu2Ysx4
	 bcZxJVWrsMsiTUQTYpS20XdQqDI/8OKH2Xk5rcMxFq46ODanUxsEsunDHp67yB3u0eijD
	 cWEjdZ1o6pYEFVguaxGb1hc2Gd80J3pdBfOXdJyvLOjS7/VXq7UKgQ5sTHuKsT70T0ajU
	 BKcvKv/w9UjyOqmAjC6udzCxYlnI21nXm9j7nhz1aV1vPi+OROUKg0d80nrs7SYPSIV2h
	 Xgc+RVddJKr0zpOpHx+V2rKg92XzYBoG9MlD0A8VyQSpJizEaIfF5xQmOyfrAg3NGPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=;
	b=zL4yeIuWtlzQ66hfC6epb9F5rUIjrbp49fPHojTvHkWz84mhWIIlE+2CuK13oapPlf5v
	 ElUDjNbJnn14gT8LI0uEel0iNtIPvfzrDcAQVGKhCz8TMYK+whEZu9FS7eO1m7LUnOHa1
	 PbKPpA9LtW1PH5WyoXsQ868tMcqKS/vbE6fTpikuOqoo9vHmEEVknjM2G52yEe/DLhmlm
	 3OoVzyWw7AkdnGj7ekPSXCfJNSM5lA7tV5oLWWQ8WR/bMj6qsaCwPOfRDo6RUHqq4Bpkk
	 mGrjWICz13cnjiroi4gcBLdmNZlo2SReUur6vCypSOW3qTmVXrdRsnYNUPFjwECpaaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IbxQg3ju;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C0ozWG/M";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADF5606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IbxQg3ju;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0ozWG/M
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA692oE4012926
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:16:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=; b=IbxQg3juyP19h2W7
	4/8TNkj3bKplvmdm4dIMQ5FShwTVIHTc4nBWDnLpkYmjZmeOSAL8501oZDuLvdzo
	Jh+BNx3uaRsRiDzk7QwodCD5sTplZH9ogn5VXnxmoXeWBdOUtAzfYlI/rpKAsRJS
	9ddrWLa5zizbsnwrutIetVy1QESuTIRAYsFKW13w7j1yQfVlVOrFpcUfAW5espaR
	Ul7nhFpQltUI42IZH0Y5PNfjuppOzDZFu1VOnLqPDOxyUbyguRupHNP0KAtnotMY
	ulxaU+5tCZkb+kd/3Q2O+DQ7CpHlpg6EULmaseCTRHAauw45RaXsKn2QdTSFzF5f
	aAqq6Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje87gm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:16:04 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso1821845a91.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 23:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796886964; x=1797491764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=;
        b=C0ozWG/MN+/Pw0QZFR+Og+glpfhQKC9/bLWA/AQXIHn7ZjQqP4o+WK/6USynLB9e9r
         GCI+T4m/6J8EyVxOpWD4Me1H2W2porcQutiUpgsMB79ZYXv4i882jT1yj/ScAXq+p9fW
         R4Jr3O3VJv1XgWMyMgDbS3Acw9P1NntmkYtL1dORICYxYjr/Pn7b29ayQAeS7QveHEpq
         QjN3eJEnp4F2UGWMKzmuFQ5Lbu1kECODz/F4ZALtWlHPDekm+mJY2rVdMKJbcCzmkBcU
         11/fYVUpRV90Q7sgRFClobuOYx7gJU5+Lw1XYhuu70iFaSo0fJDmR+ReVdqafOOnmvcm
         nXSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886964; x=1797491764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=;
        b=sAvJ6eqSjwsIBX5WGd4bdv0AXkbuPwZzxv7pmP+uitil8Y0wYFO25NzAvb3g9iad4L
         8CDIhv2CsY6E84ggrNymGfl51IF8aMkwEZ8UssGmZ2yqoj7Bt7BsM4MAlV5ixkFZq8DB
         ngwAnt/RZBuZqjjAqQk620FAi6SdBdadCybH6ZBxcrK6ofkgw69BJD3E9owA9v+Haycb
         fIOOe2eiDpwB8/+nxNiyyabPMYA5lYw1pZmW70bF7BZR28qqsKhnCn3r7hg6hkHnxcVI
         PHTCpb9npDFgjEioGTcpnkyJDuaB06D7mK81TiE+FcpmWY39lP5VHWB65/qvNVVY0218
         Ew1A==
X-Forwarded-Encrypted: i=1; AL+hErHpMnxI6iAIX3FTqqC5TNB4kYwuEczPL5W4RPFDME+ajKV70HHVwmY+173Q7AcGFVvrmOhvXxv5qZgS@vger.kernel.org
X-Gm-Message-State: AB4q+uESfyOxp96CJNZw1bAzYnSwkXy/gp35Zyr+7iRYHllUim1Y/AXj
	D2HfehWeZoxSCgV6X7yq6zbIWg8an1y8hmPNJEZqADi3GSh5C22QSLZczq5KkiwSgFhCa2p+Alg
	HcLw7YKsQk9Ds2IbivHkgNVOWCptEow+Hm2ri+YUVOCJkxAZPwDyn5Hlz+5T2AQx7
X-Gm-Gg: AZFdTZcJJbBSzdkeAQjiAheopxj6UqztKIMfaP5p0ldSErxZKFLsTaZ+OxR7ja5afOv
	ctRHr/0PL/z046kWEOsVcf4CcBbgcJQOoNcWCp9IBZun+XAeTgUfo+bm4nJ14p0LvAGZKyhDZR7
	8p2hscZ0euJ1fv+7nJ3aCpZYAlR1nYoaeRBSRLtovEPxn9EMLJrRhXrORSArxu11ZaqzBSbHdcc
	4eui5LFNa6mU8fmIq7E4nyAo/HNbtmto014r+n5k7cXn/FahIpljhlDVDvVwA6XttrKJWWhidCJ
	Fg3VX/c1uRCqXNfpVa5I1U1gejZTc3KZ+bOrW/HmssjmdaWnSv/x8dPAcUScV7vm9K/yP+iK0Wu
	RRd0NCQpVKxUCGyU5O7r/OAtytRHphoVsgZZL8t/dAKW7lvYgoUKt82XgbHLnXs0i0r/3NAWh2x
	JsfYcD0U+P4Wwjp2ZkvIs0af3fgzA6z44P2GwO9LKEm8pmfa7BNcmrqEybHibvFQ==
X-Received: by 2002:a17:90b:54d0:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b86f3cca57mr4918838a91.30.1796886963833;
        Wed, 09 Dec 2026 23:16:03 -0800 (PST)
X-Received: by 2002:a17:90b:54d0:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b86f3cca57mr4918809a91.30.1796886963251;
        Wed, 09 Dec 2026 23:16:03 -0800 (PST)
Received: from [10.149.122.146] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f91e126sm1183998a91.3.2026.12.09.23.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:16:02 -0800 (PST)
Message-ID: <857a0f5d-8df8-43a6-b9aa-9103cc0aea66@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:45:57 +0530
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
Subject: Re: [PATCH v4 2/4] remoteproc: qcom: pas: Support secondary images
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261126-oob-support-glymur-v4-2-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261209181952.stoozpxahkltf7j3@hu-mojha-hyd.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <20261209181952.stoozpxahkltf7j3@hu-mojha-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a51b4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2MLY1pMsTCD8lrIXf04A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: zAHPkCA8aZl-WMhW4yAbwpDZywoWGj6x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX6qz06PJcVDKw
 0nso7BR8iOnyv/Jep4COgiRoPL5MZ2Ytt+d76vvw15t548tO0Zv+oqBSk/HmaeOsAx45Mw5pSNF
 8tClDhh3vwDMFzdD6nmz6jF7dJlHyfNp0F6ZXAe7n70DSTqPYJrPmftVA4fSqTI5BZOVmrGnXQH
 GmOBAxAyuFupd50Qs2IyzMow9OHz0Pha45jN6/5zLDpYBZGqoGTOI90eOyiuJN3YsehO9UOPXzs
 pEAenvp197kO86oZSAcP/o7haDVC44aKdetxwQE8dZy77hSyPngSkdEVhOO69/D1j7llZIUWrJQ
 M/bqsy6rb+hVUK1QNA9uEgu8xTHC0r0PsxajEB/5wshtzEJCPe4cn0InIrMsWljN9Lvy9i5Ld8C
 1NYcxA1Sphhac9qhyqAXURNgIVjcrpwVeri/ZoGMZaJjjOvKXwOvdGzgkFfBGkwnapmoyDq3J6u
 7d0mBNTVTjPEEFZ0mmQ==
X-Proofpoint-GUID: zAHPkCA8aZl-WMhW4yAbwpDZywoWGj6x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX8rOFXRqtxJtP
 6dyqNfaqQz78wqzbqbBCCYTnSLV1Hic10QrQ5aPEvf5L31sfEOV7oS1azSwg425UV1o5k/fc+Z/
 HVrPwmxAn1cL4K8fFOCNAAZRIyIH5Z0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100028



On 12/9/2026 11:49 PM, Mukesh Ojha wrote:
> On Thu, Nov 26, 2026 at 12:43:55PM +0530, Anvesh Jain P wrote:
>> The Out-of-Band Management Subsystem (OOBMSS) is managed by a common
>> remote processor and consists of two Zephyr subsystems:
>>
>> +----------------------------------------------------------+
>> |                         OOBMSS                           |
>> |                                                          |
>> |  +------------------------+  +------------------------+  |
>> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
>> |  | Primary processor      |  | Auxiliary processor    |  |
>> |  | Primary image and DTB  |  | Secondary image and DTB|  |
>> |  +------------------------+  +------------------------+  |
>> +----------------------------------------------------------+
>>
>> The primary processor is the Out-of-Band Trusted Execution Environment
>> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
>> that depends on the primary processor and cannot function independently.
>>
>> The PAS remoteproc driver currently supports one primary image and its
>> optional DTB. OOBMSS additionally requires the secondary image and DTB
>> to be loaded, authenticated, mapped, shut down, and released through
>> their own PAS identifiers and carveouts.
>>
>> Add generic PAS support for loading, authenticating, and mapping a
>> secondary image and its DTB, then shutting down and releasing both while
>> keeping the existing primary-image lifecycle unchanged.
>>
>> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
>>  drivers/remoteproc/qcom_q6v5_pas.c | 264 +++++++++++++++++++++++++++++++++----
>>  1 file changed, 235 insertions(+), 29 deletions(-)
>>
>> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
>> index e7dfad27e526..1e51371e445f 100644
>> --- a/drivers/remoteproc/qcom_q6v5_pas.c
>> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
>> @@ -56,8 +56,12 @@ struct qcom_pas_data {
>>  	int crash_reason_smem;
>>  	const char *firmware_name;
>>  	const char *dtb_firmware_name;
>> +	const char *secondary_firmware_name;
>> +	const char *secondary_dtb_firmware_name;
>>  	int pas_id;
>>  	int dtb_pas_id;
>> +	int secondary_pas_id;
>> +	int secondary_dtb_pas_id;
>>  	int lite_pas_id;
>>  	int lite_dtb_pas_id;
>>  	unsigned int minidump_id;
>> @@ -104,8 +108,12 @@ struct qcom_pas {
>>  	int proxy_pd_count;
>>  
>>  	const char *dtb_firmware_name;
>> +	const char *secondary_firmware_name;
>> +	const char *secondary_dtb_firmware_name;
>>  	int pas_id;
>>  	int dtb_pas_id;
>> +	int secondary_pas_id;
>> +	int secondary_dtb_pas_id;
>>  	int lite_pas_id;
>>  	int lite_dtb_pas_id;
>>  	unsigned int minidump_id;
>> @@ -116,17 +124,25 @@ struct qcom_pas {
>>  
>>  	const struct firmware *firmware;
>>  	const struct firmware *dtb_firmware;
>> +	const struct firmware *secondary_firmware;
>> +	const struct firmware *secondary_dtb_firmware;
>>  
>>  	phys_addr_t mem_phys;
>>  	phys_addr_t dtb_mem_phys;
>> +	phys_addr_t secondary_mem_phys;
>> +	phys_addr_t secondary_dtb_mem_phys;
>>  	phys_addr_t mem_reloc;
>>  	phys_addr_t dtb_mem_reloc;
>> +	phys_addr_t secondary_mem_reloc;
>> +	phys_addr_t secondary_dtb_mem_reloc;
>>  	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
>>  
>>  	void __iomem *mem_region;
>>  
>>  	size_t mem_size;
>>  	size_t dtb_mem_size;
>> +	size_t secondary_mem_size;
>> +	size_t secondary_dtb_mem_size;
>>  	size_t region_assign_size[MAX_ASSIGN_COUNT];
>>  
>>  	int region_assign_idx;
>> @@ -144,6 +160,8 @@ struct qcom_pas {
>>  
>>  	struct qcom_pas_context *pas_ctx;
>>  	struct qcom_pas_context *dtb_pas_ctx;
>> +	struct qcom_pas_context *secondary_pas_ctx;
>> +	struct qcom_pas_context *secondary_dtb_pas_ctx;
>>  
>>  	struct qmi_tmd_client *tmd_inst;
>>  };
>> @@ -226,19 +244,37 @@ static void qcom_pas_pds_disable(struct qcom_pas *pas, struct device **pds,
>>  	}
>>  }
>>  
>> -static int qcom_pas_shutdown_poll_decrypt(struct qcom_pas *pas)
>> +static int qcom_pas_shutdown_poll_decrypt(int pas_id)
>>  {
>>  	unsigned int retry_num = 50;
>>  	int ret;
>>  
>>  	do {
>>  		msleep(QCOM_PAS_DECRYPT_SHUTDOWN_DELAY_MS);
>> -		ret = qcom_pas_shutdown(pas->pas_id);
>> +		ret = qcom_pas_shutdown(pas_id);
>>  	} while (ret == -EINVAL && --retry_num);
>>  
>>  	return ret;
>>  }
>>  
>> +static void qcom_pas_release_firmware(struct qcom_pas *pas)
>> +{
>> +	if (pas->dtb_firmware) {
>> +		release_firmware(pas->dtb_firmware);
>> +		pas->dtb_firmware = NULL;
>> +	}
>> +
>> +	if (pas->secondary_firmware) {
>> +		release_firmware(pas->secondary_firmware);
>> +		pas->secondary_firmware = NULL;
>> +	}
>> +
>> +	if (pas->secondary_dtb_firmware) {
>> +		release_firmware(pas->secondary_dtb_firmware);
>> +		pas->secondary_dtb_firmware = NULL;
>> +	}
>> +}
>> +
>>  static int qcom_pas_unprepare(struct rproc *rproc)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> @@ -252,6 +288,10 @@ static int qcom_pas_unprepare(struct rproc *rproc)
>>  	qcom_pas_metadata_release(pas->pas_ctx);
>>  	if (pas->dtb_pas_id)
>>  		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>>  
>>  	return 0;
>>  }
>> @@ -269,19 +309,29 @@ static int qcom_pas_load(struct rproc *rproc, const struct firmware *fw)
>>  	if (pas->lite_dtb_pas_id)
>>  		qcom_pas_shutdown(pas->lite_dtb_pas_id);
>>  
>> -	if (pas->dtb_pas_id) {
>> -		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name, pas->dev);
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = request_firmware(&pas->secondary_dtb_firmware,
>> +				       pas->secondary_dtb_firmware_name, pas->dev);
>> +		if (ret) {
>> +			qcom_pas_release_firmware(pas);
>> +			return ret;
>> +		}
>> +	}
>> +
>> +	if (pas->secondary_pas_id) {
>> +		ret = request_firmware(&pas->secondary_firmware,
>> +				       pas->secondary_firmware_name, pas->dev);
>>  		if (ret) {
>> -			dev_err(pas->dev, "request_firmware failed for %s: %d\n",
>> -				pas->dtb_firmware_name, ret);
>> +			qcom_pas_release_firmware(pas);
>>  			return ret;
>>  		}
>> +	}
>>  
>> -		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
>> -					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
>> +	if (pas->dtb_pas_id) {
>> +		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name,
>> +				       pas->dev);
>>  		if (ret) {
>> -			qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> -			release_firmware(pas->dtb_firmware);
>> +			qcom_pas_release_firmware(pas);
>>  			return ret;
>>  		}
>>  	}
>> @@ -338,10 +388,51 @@ static int qcom_pas_start(struct rproc *rproc)
>>  			goto disable_cx_supply;
>>  	}
>>  
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = qcom_mdt_pas_load(pas->secondary_dtb_pas_ctx,
>> +					pas->secondary_dtb_firmware,
>> +					pas->secondary_dtb_firmware_name,
>> +					&pas->secondary_dtb_mem_reloc);
>> +		if (ret)
>> +			goto release_secondary_dtb_metadata;
>> +
>> +		ret = qcom_pas_map_carveout(rproc, pas->secondary_dtb_mem_phys,
>> +					    pas->secondary_dtb_mem_size);
>> +		if (ret)
>> +			goto release_secondary_dtb_metadata;
>> +
>> +		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_dtb_pas_ctx);
>> +		if (ret)
>> +			goto unmap_secondary_dtb_carveout;
>> +	}
>> +
>> +	if (pas->secondary_pas_id) {
>> +		ret = qcom_mdt_pas_load(pas->secondary_pas_ctx,
>> +					pas->secondary_firmware,
>> +					pas->secondary_firmware_name,
>> +					&pas->secondary_mem_reloc);
>> +		if (ret)
>> +			goto release_secondary_metadata;
>> +
>> +		ret = qcom_pas_map_carveout(rproc, pas->secondary_mem_phys,
>> +					    pas->secondary_mem_size);
>> +		if (ret)
>> +			goto release_secondary_metadata;
>> +
>> +		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_pas_ctx);
>> +		if (ret)
>> +			goto unmap_secondary_carveout;
>> +	}
>> +
>>  	if (pas->dtb_pas_id) {
>> +		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
>> +					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
>> +		if (ret)
>> +			goto release_dtb_metadata;
>> +
>>  		ret = qcom_pas_map_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
>>  		if (ret)
>> -			goto disable_px_supply;
>> +			goto release_dtb_metadata;
>>  
>>  		ret = qcom_pas_prepare_and_auth_reset(pas->dtb_pas_ctx);
>>  		if (ret) {
>> @@ -379,6 +470,11 @@ static int qcom_pas_start(struct rproc *rproc)
>>  	qcom_pas_metadata_release(pas->pas_ctx);
>>  	if (pas->dtb_pas_id)
>>  		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>> +	qcom_pas_release_firmware(pas);
>>  
>>  	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
>>  	pas->firmware = NULL;
>> @@ -390,12 +486,32 @@ static int qcom_pas_start(struct rproc *rproc)
>>  release_pas_metadata:
>>  	qcom_pas_metadata_release(pas->pas_ctx);
>>  	if (pas->dtb_pas_id)
>> -		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> -
>> +		qcom_pas_shutdown(pas->dtb_pas_id);
>>  unmap_dtb_carveout:
>>  	if (pas->dtb_pas_id)
>> -		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
>> -disable_px_supply:
>> +		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys,
>> +					pas->dtb_mem_size);
>> +release_dtb_metadata:
>> +	if (pas->dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_shutdown(pas->secondary_pas_id);
>> +unmap_secondary_carveout:
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
>> +					pas->secondary_mem_size);
>> +release_secondary_metadata:
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_shutdown(pas->secondary_dtb_pas_id);
>> +unmap_secondary_dtb_carveout:
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
>> +					pas->secondary_dtb_mem_size);
>> +release_secondary_dtb_metadata:
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>>  	if (pas->px_supply)
>>  		regulator_disable(pas->px_supply);
>>  disable_cx_supply:
>> @@ -409,6 +525,7 @@ static int qcom_pas_start(struct rproc *rproc)
>>  	qcom_pas_pds_disable(pas, pas->proxy_pds, pas->proxy_pd_count);
>>  disable_irqs:
>>  	qcom_q6v5_unprepare(&pas->q6v5);
>> +	qcom_pas_release_firmware(pas);
>>  
>>  	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
>>  	pas->firmware = NULL;
>> @@ -440,9 +557,30 @@ static int qcom_pas_stop(struct rproc *rproc)
>>  	if (ret == -ETIMEDOUT)
>>  		dev_err(pas->dev, "timed out on wait\n");
>>  
>> +	if (pas->secondary_pas_id) {
>> +		ret = qcom_pas_shutdown(pas->secondary_pas_id);
>> +		if (ret && pas->decrypt_shutdown)
>> +			ret = qcom_pas_shutdown_poll_decrypt(pas->secondary_pas_id);
>> +		if (ret)
>> +			dev_err(pas->dev, "failed to shutdown secondary: %d\n", ret);
>> +
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
>> +					pas->secondary_mem_size);
>> +	}
>> +
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = qcom_pas_shutdown(pas->secondary_dtb_pas_id);
> 
> The return value is overridden here. Check how it is done in `pas_id` and
> `dtb_pas_id`.
> 
> It was also reported in Sasiko.
> 
> The other Sasiko error partly solved with [1].  Base your changes on
> it and mention that your change depends on it and do the change
> for secondary dtb firmware accordingly.
> 
> [1]
> https://lore.kernel.org/lkml/20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com/
> 
>

Thanks, I was planning to fix it in a separate series. Since the partial
fix for this is already present, I will also include the fix for
secondary images in the next series, along with the shutdown
error-propagation fix. I will base the secondary-DTB firmware fix on [1]
and note the dependency.

>> +		if (ret)
>> +			dev_err(pas->dev,
>> +				"failed to shutdown secondary dtb: %d\n", ret);
>> +
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
>> +					pas->secondary_dtb_mem_size);
>> +	}
>> +
>>  	ret = qcom_pas_shutdown(pas->pas_id);
>>  	if (ret && pas->decrypt_shutdown)
>> -		ret = qcom_pas_shutdown_poll_decrypt(pas);
>> +		ret = qcom_pas_shutdown_poll_decrypt(pas->pas_id);
>>  
>>  	if (ret)
>>  		dev_err(pas->dev, "failed to shutdown: %d\n", ret);
>> @@ -752,23 +890,59 @@ static int qcom_pas_alloc_memory_region(struct qcom_pas *pas)
>>  	if (IS_ERR(pas->pas_ctx))
>>  		return PTR_ERR(pas->pas_ctx);
>>  
>> -	if (!pas->dtb_pas_id)
>> -		return 0;
>> +	if (pas->dtb_pas_id) {
>> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
>> +		if (ret) {
>> +			dev_err(pas->dev, "unable to resolve dtb memory-region\n");
>> +			return ret;
>> +		}
>>  
>> -	ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
>> -	if (ret) {
>> -		dev_err(pas->dev, "unable to resolve dtb memory-region\n");
>> -		return ret;
>> +		pas->dtb_mem_phys = res.start;
>> +		pas->dtb_mem_reloc = res.start;
>> +		pas->dtb_mem_size = resource_size(&res);
>> +
>> +		pas->dtb_pas_ctx =
>> +			devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
>> +						    pas->dtb_mem_phys,
>> +						    pas->dtb_mem_size);
>> +		if (IS_ERR(pas->dtb_pas_ctx))
>> +			return PTR_ERR(pas->dtb_pas_ctx);
>>  	}
>>  
>> -	pas->dtb_mem_phys = pas->dtb_mem_reloc = res.start;
>> -	pas->dtb_mem_size = resource_size(&res);
>> +	if (pas->secondary_pas_id) {
>> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 2, &res);
>> +		if (ret)
>> +			return ret;
>> +
>> +		pas->secondary_mem_phys = res.start;
>> +		pas->secondary_mem_reloc = res.start;
>> +		pas->secondary_mem_size = resource_size(&res);
>> +
>> +		pas->secondary_pas_ctx =
>> +			devm_qcom_pas_context_alloc(pas->dev, pas->secondary_pas_id,
>> +						    pas->secondary_mem_phys,
>> +						    pas->secondary_mem_size);
>> +		if (IS_ERR(pas->secondary_pas_ctx))
>> +			return PTR_ERR(pas->secondary_pas_ctx);
>> +	}
>>  
>> -	pas->dtb_pas_ctx = devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
>> -						       pas->dtb_mem_phys,
>> -						       pas->dtb_mem_size);
>> -	if (IS_ERR(pas->dtb_pas_ctx))
>> -		return PTR_ERR(pas->dtb_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 3, &res);
>> +		if (ret)
>> +			return ret;
>> +
>> +		pas->secondary_dtb_mem_phys = res.start;
>> +		pas->secondary_dtb_mem_reloc = res.start;
>> +		pas->secondary_dtb_mem_size = resource_size(&res);
>> +
>> +		pas->secondary_dtb_pas_ctx =
>> +			devm_qcom_pas_context_alloc(pas->dev,
>> +						    pas->secondary_dtb_pas_id,
>> +						    pas->secondary_dtb_mem_phys,
>> +						    pas->secondary_dtb_mem_size);
>> +		if (IS_ERR(pas->secondary_dtb_pas_ctx))
>> +			return PTR_ERR(pas->secondary_dtb_pas_ctx);
>> +	}
>>  
>>  	return 0;
>>  }
>> @@ -910,6 +1084,8 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  	struct rproc *rproc;
>>  	struct device_node *node;
>>  	const char *fw_name, *dtb_fw_name = NULL;
>> +	const char *secondary_fw_name = NULL;
>> +	const char *secondary_dtb_fw_name = NULL;
>>  	const struct rproc_ops *ops = &qcom_pas_ops;
>>  	int ret;
>>  
>> @@ -934,6 +1110,24 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  			return ret;
>>  	}
>>  
>> +	if (desc->secondary_firmware_name) {
>> +		secondary_fw_name = desc->secondary_firmware_name;
>> +		ret = of_property_read_string_index(pdev->dev.of_node,
>> +						    "firmware-name", 2,
>> +						    &secondary_fw_name);
>> +		if (ret < 0 && ret != -EINVAL)
>> +			return ret;
>> +	}
>> +
>> +	if (desc->secondary_dtb_firmware_name) {
>> +		secondary_dtb_fw_name = desc->secondary_dtb_firmware_name;
>> +		ret = of_property_read_string_index(pdev->dev.of_node,
>> +						    "firmware-name", 3,
>> +						    &secondary_dtb_fw_name);
>> +		if (ret < 0 && ret != -EINVAL)
>> +			return ret;
>> +	}
>> +
>>  	if (desc->minidump_id)
>>  		ops = &qcom_pas_minidump_ops;
>>  
>> @@ -967,6 +1161,14 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  		pas->dtb_firmware_name = dtb_fw_name;
>>  		pas->dtb_pas_id = desc->dtb_pas_id;
>>  	}
>> +	if (secondary_fw_name) {
>> +		pas->secondary_firmware_name = secondary_fw_name;
>> +		pas->secondary_pas_id = desc->secondary_pas_id;
>> +	}
>> +	if (secondary_dtb_fw_name) {
>> +		pas->secondary_dtb_firmware_name = secondary_dtb_fw_name;
>> +		pas->secondary_dtb_pas_id = desc->secondary_dtb_pas_id;
>> +	}
>>  	platform_set_drvdata(pdev, pas);
>>  
>>  	ret = device_init_wakeup(pas->dev, true);
>> @@ -1022,6 +1224,10 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>>  	if (pas->dtb_pas_id)
>>  		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>> +	if (pas->secondary_pas_id)
>> +		pas->secondary_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>> +	if (pas->secondary_dtb_pas_id)
>> +		pas->secondary_dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>>  
>>  	if (desc->early_boot)
>>  		pas->rproc->state = RPROC_DETACHED;
>>
>> -- 
>> 2.34.1
>>
> 

-- 
Best Regards,
Anvesh

