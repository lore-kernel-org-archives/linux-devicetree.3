Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841534;
	b=CeweuDoZsF+Yn/P6IC+1WCu/k+hl2I5f6MLjhsCMjZoUxvPsYjnSRFy7TU2ifJ+S7/YM
	 9ya2PM49UhjizLRjXNLoKUGKf1JK1CAoJ+l8f80OE1VYkegFXk3nHdpHG2NryrkFRbicb
	 NXugknRaPsGV5zOSr5rrl3no+vHph2PZnkQ8H1NBYllMVBFMmj7J8z1XgY/zKHgLT7/HL
	 p0wc+DS7pVfiAaVV8SEvVOPlvkpKhHqHx7rXJ5QaUL5dFLrnG60LKnJnbABor8Iy9HdMv
	 shQRgiYoFdqGvRLwjtOSS5O8xgy3QSpj6aAtKF9FPSvhrXSmJTQwxM4h0scIh2DWDtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FW6dK7jISUfkakUW5OwIiGGz8lNMMIpexn+i4cGLJKA=;
	b=QeyZTJjSZ8mHV2FbdMZ2szH7YSz3LogjaZ7xab9JpsFPJIumUTGj4PlhPMx2EAC/0WMB
	 XobsMxIImmrU9239bYPWXm3UmQaLd9NPLjrWKWFGCGrDk2fpciZ5sWcwozjCgTNKISKUa
	 p+3vWbtUQZ99MWaD6oFowJzTgyJNnhs6DIUJMPayiSlBjhLibBkXe/tLrFZtFubOX9HEk
	 H+tG4QxqXO6DWkU9b3HrDTJ2KgE0HaPlPkc7bpzuDC3RoCFxkHY/0g5oqi+2tRwGM4D0Y
	 29hmPMSsOWDRRy32JPW+7K5gef/Oe7Iz52PjZIW8kt8uXQFyKM4eyyzNIOicu20RDuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WHt0e9/J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IhI7fjBx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4496606A323
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 18:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4496606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WHt0e9/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IhI7fjBx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FgJ2b1114471
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 18:38:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FW6dK7jISUfkakUW5OwIiGGz
	8lNMMIpexn+i4cGLJKA=; b=WHt0e9/JGe4WigZfvWmA9l2rtQwvFEnFh0yXlbzm
	BDd9ISQ4R9lXEdOWQGqrYcO7aFOsiUNj24TylZtNRXRJ1z1YF/6y2qmreZv4lL6i
	BirlMNKR3FDMv9sJW2BH99Etb1BNZFC7eJ0lcVp/teX+MwCr7xb8mWoGdG0UEShL
	o2HJuahCmzZsMYXIbXJQx7d/pIURp2VNrDH+xaVJyuaZiRhIvB0UC2t1RBATmLq7
	XI7VXkSNgVfJIlWunDNrrybDYe0YmbqhmPBbQqucmvF/1bV8lWsaSSzJGjpx6IMH
	qK1A0DbnE4cQoIc4M9VNFEP+LybB2SrqlA17iVOSrW3CFA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr98fb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 18:38:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38751f8cc15so1777422eec.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841532; x=1797446332; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FW6dK7jISUfkakUW5OwIiGGz8lNMMIpexn+i4cGLJKA=;
        b=IhI7fjBxVmW+kJxURUhMjqxihhNLpCqgbXr9dTN3H0ilCJe87y2TsYSZkrfFRcBuU6
         zwwwZVwrzbCDKVCdFfKvihDPrHZM6TgspQkf5MufayZj8xuzw2s2k3EVQzvYNkT9oWfZ
         br78nzmxrnq/ttaOllXWgCIfTXP6i9ghhoDweG4I6qv+GFc641U/3V7dUqO9dPGiTGNU
         cMz4xFW8PRjeyLjprek2A1PZLua1PFybtxdcb3+FJNBWI3ip31sDpDXpri3H0kByDI/s
         UbEZrA7JFIsCqEmpfk8dk885lieEugD1vItMWFax6QzSptadogleffIP/FgL1q2JCXl0
         kwjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841532; x=1797446332;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW6dK7jISUfkakUW5OwIiGGz8lNMMIpexn+i4cGLJKA=;
        b=kznJti8D1C6BTB3sqNrvz51KEvCV8CnRepB9RnRx2SR9W+R+JWABi0wHJX5cZQ0Sdh
         9Q+hnGfVUHHLLcL0ZXCQVhbGtyw5uPkt+YN0QvnDBH5B4claUsG4nlCW2d7A+4EO13Zh
         Z2o53yuoUwIMkdyMDzxGrdqkfWO0WoT8A9t2FbFckOzJoKQjlOVa/1uUVNuuDsHh2bBA
         lyjDHqHqHbNwjiwMFXYpYjPAjsC8LUix8v0ZXlivfNZnVu66aRQZvWBsVN5QV7hVUl4M
         DGWRhLR7GOWZStPpH/3gpE1OPpETClZvXx1nAfumSqZMbaN+rm7sxZnsANocA7w2KLOo
         GizQ==
X-Forwarded-Encrypted: i=1; AL+hErF3VWoeIgtgS6D/DRC57ycgvPvwFsNYsgVJY7qAV2wlJpG/XXf/dkjrheKKQsLOvcnbEKh1Cb146rxJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGivIA5Gt0FAkKLJ/Ib5VivRGvSVza0cvmlB032gQWxcUEnCu3P
	GlilVOxQePvgWX+Gtj0xi+174JQJBONf9V6LNRgj1h/g6TCSv9r4nisum9C7cTfAFikDtabicZh
	G45lxeeCufee7inOz+JvNU6ldgSKfuZxSZqKTm3N9J7nqf1DhgaTSHj9ntzVLqKmS
X-Gm-Gg: AZFdTZfWSxvVg9cd/WdoYE2taPvwU9v5gF5rVLeQzSeoZRyJpuWoP3K0FleT5uG+lZB
	oAQRKPAKkfmuCxF6YSaHsBnz0lv2XYPKwZLUfFamnjE7DE0/2O6hGyi5sjnl7uSqpMIDVdePyTI
	szGxqcTWt6bBkfGA5HKPXlkTCTf5yobWzFH8c5l/gi20kTav0Qek/CC/3yZM1hAea/cgfg21GWA
	hM8iPvVNjoJI7ttxDt7cbgSycdXq/oQy7sUr8vh4rlwY6F3JBOiDxWNVBhFZYMreyB6I1byHLFo
	/Nrvbdb/SjS4h7pQHGgtmH2CqwOepOv0fGifZn5s/1V5tb4jUonHfQ9fzMtgwOLVfaJJB9xVLe9
	AWyAxY2sEh/Hg2+2NlJ/3nf2xSi9Y+RfSYMBDpGNuXOd4gVvqS6f6ztqUGUVWLg+9neRAMCXRXZ
	dK
X-Received: by 2002:a05:693c:41cc:10b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-389bc4fc8cemr3222511eec.10.1796841531979;
        Wed, 09 Dec 2026 10:38:51 -0800 (PST)
X-Received: by 2002:a05:693c:41cc:10b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-389bc4fc8cemr3222483eec.10.1796841531296;
        Wed, 09 Dec 2026 10:38:51 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm10787695eec.10.2026.12.09.10.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:38:50 -0800 (PST)
Date: Thu, 10 Dec 2026 00:08:44 +0530
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] remoteproc: qcom: pas: Add coredump support for
 secondary processors
Message-ID: <20261209183844.wvms2kngmtcaca64@hu-mojha-hyd.qualcomm.com>
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261126-oob-support-glymur-v4-3-ad4ec5dd4b0a@oss.qualcomm.com>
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
In-Reply-To: <20261126-oob-support-glymur-v4-3-ad4ec5dd4b0a@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: st1w0KlFUeulh5NXrZUj26stMwsd_qMr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX1JRKzUj1mfZ9
 kEEHb9ppkPEdjKsV+yHm/zsF4YqYE9h1kt6h5oRfC4JJrvOU/POpvLIXdS1TB0TYBenKeBUGlul
 ONqrvZxmpklkby0gGAQP5KQcz8aMoYQ=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b19a03c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=5Ls8hqKRO3h5Cs9CrFYA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: st1w0KlFUeulh5NXrZUj26stMwsd_qMr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfXyMiR/NEneHjZ
 PhjRaC/idLXeOq0x3ntPFpiiXv9JbkQosePS+TBFJcnTgxrrFFbiEP/1bJueakU9LEZ+cUl8A1E
 bI9wkeXygGAyNyo3B6KjJUWwYwEJMjbHzRPrPT5xvtFog7UnEAKcV7ecr2tUmXVvy3O3rZ8RJ16
 0G2GMVLlhUWWXMtQ3CXxSrNyuDPZEA7flYNnQW8E3OJURvQSYmw5Jr42L0P7gQHZZ/10bhZOsP3
 yBJVy38tkjnIHpEWbfEZT7lnv4/8/HfSI+410x9Dx/v+xnhcXUNv118B/B8W3Sbt8ZvZfL12GB9
 T6GJin6DG9uybAKAPRjaGy9am/6udnJY344YBKuigi3Vp9uf8Gwxw2vwl+wwQfSwM6XBcR9colg
 B7om6qUhMcYep5alOo6S1oIhbnkjSrMMX3ue6bfj0zlYu2w9+MO3VbgoaUB5fUTcBhJEhTMkQ4t
 KBQ1ES1N7uLpcrRM1Bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

On Thu, Nov 26, 2026 at 12:43:56PM +0530, Anvesh Jain P wrote:
> Add coredump support for PAS remoteproc instances with a secondary
> processor by registering dump segments for both PAS firmware images and
> temporarily mapping their carveouts during collection. This is for debug
> dump collection and does not provide operational device recovery.
> 
> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
> ---
>  drivers/remoteproc/qcom_q6v5_pas.c | 81 +++++++++++++++++++++++++++++++++++---
>  1 file changed, 75 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
> index 1e51371e445f..1e55b00357c8 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
> @@ -138,6 +138,7 @@ struct qcom_pas {
>  	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
>  
>  	void __iomem *mem_region;
> +	void __iomem *secondary_mem_region;
>  
>  	size_t mem_size;
>  	size_t dtb_mem_size;
> @@ -185,6 +186,11 @@ static void qcom_pas_segment_dump(struct rproc *rproc,
>  	memcpy_fromio(dest, pas->mem_region + total_offset, size);
>  }
>  
> +static bool qcom_pas_has_secondary(const struct qcom_pas *pas)
> +{
> +	return pas->secondary_pas_id && pas->secondary_dtb_pas_id;
> +}
> +
>  static void qcom_pas_minidump(struct rproc *rproc)
>  {
>  	struct qcom_pas *pas = rproc->priv;
> @@ -611,21 +617,44 @@ static int qcom_pas_stop(struct rproc *rproc)
>  static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem)
>  {
>  	struct qcom_pas *pas = rproc->priv;
> -	int offset;
> +	phys_addr_t base;
> +	void __iomem *region;
> +
> +	if (da >= pas->mem_reloc && len <= pas->mem_size &&
> +	    da - pas->mem_reloc <= pas->mem_size - len) {
> +		base = pas->mem_reloc;
> +		region = pas->mem_region;
> +	} else if (da >= pas->mem_phys && len <= pas->mem_size &&
> +		   da - pas->mem_phys <= pas->mem_size - len) {
> +		base = pas->mem_phys;
> +		region = pas->mem_region;
> +	} else if (da >= pas->secondary_mem_reloc &&
> +		   len <= pas->secondary_mem_size &&
> +		   da - pas->secondary_mem_reloc <= pas->secondary_mem_size - len) {
> +		base = pas->secondary_mem_reloc;
> +		region = pas->secondary_mem_region;
> +	} else if (da >= pas->secondary_mem_phys &&
> +		   len <= pas->secondary_mem_size &&
> +		   da - pas->secondary_mem_phys <= pas->secondary_mem_size - len) {
> +		base = pas->secondary_mem_phys;
> +		region = pas->secondary_mem_region;
> +	} else {
> +		return NULL;
> +	}
>  
> -	offset = da - pas->mem_reloc;
> -	if (offset < 0 || offset + len > pas->mem_size)


I would have preferred the older way of checking via offset.

You may need a secondary_pas_id check before doing the range check
for secondary memory range check.



> +	if (!region)
>  		return NULL;
>  
>  	if (is_iomem)
>  		*is_iomem = true;
>  
> -	return (__force void *)pas->mem_region + offset;
> +	return (__force void *)region + (da - base);
>  }
>  
>  static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *fw)
>  {
>  	struct qcom_pas *pas = rproc->priv;
> +	const struct firmware *secondary_fw;
>  	struct resource_table *table = NULL;
>  	size_t output_rt_size;
>  	void *output_rt;
> @@ -635,7 +664,25 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>  	ret = qcom_register_dump_segments(rproc, fw);
>  	if (ret) {
>  		dev_err(pas->dev, "Error in registering dump segments\n");
> -		return ret;
> +		goto cleanup_dump_segments;
> +	}
> +
> +	if (pas->secondary_pas_id) {
> +		ret = request_firmware(&secondary_fw,
> +				       pas->secondary_firmware_name, pas->dev);
> +		if (ret) {
> +			dev_err(pas->dev, "failed to request secondary firmware: %d\n",
> +				ret);
> +			goto cleanup_dump_segments;
> +		}
> +
> +		ret = qcom_register_dump_segments(rproc, secondary_fw);
> +		release_firmware(secondary_fw);
> +		if (ret) {
> +			dev_err(pas->dev,
> +				"failed to register secondary dump segments: %d\n", ret);
> +			goto cleanup_dump_segments;
> +		}
>  	}
>  
>  	if (!rproc->has_iommu)
> @@ -667,7 +714,7 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>  	ret = IS_ERR(output_rt) ? PTR_ERR(output_rt) : 0;
>  	if (ret) {
>  		dev_err(pas->dev, "Error in getting resource table: %d\n", ret);
> -		return ret;
> +		goto cleanup_dump_segments;
>  	}
>  
>  	kfree(rproc->cached_table);
> @@ -676,6 +723,11 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>  	rproc->table_sz = output_rt_size;
>  
>  	return ret;
> +
> +cleanup_dump_segments:
> +	/* rproc_fw_boot() skips resource cleanup when firmware parsing fails. */
> +	rproc_coredump_cleanup(rproc);
> +	return ret;
>  }
>  
>  static unsigned long qcom_pas_panic(struct rproc *rproc)
> @@ -748,11 +800,27 @@ static void qcom_pas_coredump(struct rproc *rproc)
>  {
>  	struct qcom_pas *pas = rproc->priv;
>  
> +	if (list_empty(&rproc->dump_segments))
> +		return;
> +
>  	pas->mem_region = qcom_pas_ctx_map(pas->pas_ctx);
>  	if (!pas->mem_region)
>  		return;
>  
> +	if (qcom_pas_has_secondary(pas) && !pas->secondary_mem_region) {
> +		pas->secondary_mem_region =
> +			qcom_pas_ctx_map(pas->secondary_pas_ctx);

nit: wrap this in previous line..

> +		if (!pas->secondary_mem_region)
> +			dev_err(pas->dev, "unable to map secondary memory for coredump\n");

this is redundant.


> +	}
> +
>  	rproc_coredump(rproc);
> +
> +	if (pas->secondary_mem_region) {
> +		iounmap(pas->secondary_mem_region);
> +		pas->secondary_mem_region = NULL;
> +	}
> +
>  	iounmap(pas->mem_region);
>  	pas->mem_region = NULL;
>  }
> @@ -1276,6 +1344,7 @@ static void qcom_pas_remove(struct platform_device *pdev)
>  		of_platform_device_destroy(&pas->bam_dmux->dev, NULL);
>  
>  	rproc_del(pas->rproc);
> +	rproc_coredump_cleanup(pas->rproc);
>  
>  	if (pas->tmd_inst)
>  		qmi_tmd_exit(pas->tmd_inst);
> 
> -- 
> 2.34.1
> 

-- 
-Mukesh Ojha
