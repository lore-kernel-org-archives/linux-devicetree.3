Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026524;
	b=MKTphCPv1rJLntlXnUgkBp89b6HQylFVtqFWXNri0Nf84H6r7xa/3o8SpR3xWQag2xNr
	 MziXOky9GHKj0+jD+Tl/P3W2CBcVCFYLH6uuHrGuyoh1uwqKw7uuVrBto8etOKOK+LcYu
	 rDFUb10wMYxzP2Cv8jstWbFpt5IMT+hiT1G7X6gaudMYbQO+XTVCIEHpqRU3QgJNphns2
	 PvLjttgaBUF1+6D2rcCO+vLCSoa5aRVH4rBqmtkHo3kJ0ZNZiF07HThjWoYHJxzJ7XG+u
	 9mnJ+Od6W2JiY0APmJP3CDteghU8hKDLZWOH5Wjgs1A0OUJmiO67xSUo4SXJhLQLoIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iDQFIxCggUVyC2vCa2K/RtTMy2FJP2D2fju6lgjSqWo=;
	b=35vZy6Ymm4wW5MtGpceT8N5G/kz2NMzxb/nQpPnev1CV72R31nPlXdQZM/VOgxsIQB90
	 OpHHp5NjXL6T1GgqIovyasQQ+PCOJUJ70ZxtbFq/6KQ34NSUtLOFk/HbLrJHWNPsjWzqb
	 hN6Anhd0R1TiJmvr2rqdTG7pBTjOhNROp2oIIwQnuBrNhuLykPqUSIRL4u056fRRg2Pt3
	 g3+rB2MIMSCY+8m+mU2LfwbF/uYtYiOUi9U5K2FgJvUREc8sKNS7xN6yLx86SAOnvIfiO
	 3JE5UaU4IGUeLp9Ws58kfjcS8etCq8Cg/qqF5uqWhcOZluDTFvZmAecV0otxJSAq3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SA5ytZZC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ADiaafws;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A670D606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A670D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SA5ytZZC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ADiaafws
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6nEEV1640802
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iDQFIxCggUVyC2vCa2K/RtTMy2FJP2D2fju6lgjSqWo=; b=SA5ytZZCmdmml02F
	B9HAEbwdEMtIpYXDhj3v4bgL3DPW1nGoUq4v+/KOdgH9RzdK32j5oYs9VJHpvvYr
	jChdIkW2+aulhjM/eSBsS9r2/x/wp1Nq+tF3qNfJ6o4/QidwigvOh5w9G9U6/Gs7
	71Qh2UWL3J26V4dTtLLjjc7UjWVi6mAGTjZ2MlVC7s/MQMurZlHKuRqvg8baYqZ3
	PEivId+jtuFfqXbtTmNCmaqlv5YqgEAUGcOOFYctWlMRzwMjYD7njevxtmULhlwF
	GMiRTuL9dGWyETLXRM6Iv2P0/z45v9rNAcp2yynl2hElCf8Mvae/swBw/UedCmkl
	MlGe8Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477g9xu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:15:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b45655b428so9601386a91.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026521; x=1796631321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iDQFIxCggUVyC2vCa2K/RtTMy2FJP2D2fju6lgjSqWo=;
        b=ADiaafws32e82wgu8L9j9mPZIRbXS8Dpg9qA+k5U2A2LxvDnZUxQOKkvrFwftHIyqv
         Jx8b1uUj1BNkPyjIVdwSE14SyiIRLAaalNQHEa0iJiT4HPUeyMT0Zjhn5yyuShSFMQM9
         1GSHsJTon+yR12ikw8SfgTPcnIdXoa2sNvn3cMa940cRKTlRcbIcp5nYfV59p5091NrX
         pnDT1X7lHijaRILDMzbVEWJRjIIRsE8zbMuDQIczzWpWN99h1fUTqgRnYYhh2qMCICAC
         0wMVODsYhTE8YcfNKdomzW+xPmT8PRm2ooLQ9L2XimF2pEWaR9PoO+1oKpYUL4SNq2Kr
         oQRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026521; x=1796631321;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iDQFIxCggUVyC2vCa2K/RtTMy2FJP2D2fju6lgjSqWo=;
        b=z+Tuo0BXeoa5j3Pw3cSnMuUIh/tWJ1FFmPvT8ZV+IIWuPuk51QEcuyR7JBBY0yDOUQ
         9YweTyYEm6NoBBPPCNqa122DQLtZpguLLPRW44OY5FyJdKW8ecR+AY0I56KCb1hmhXWX
         Nrc5gQIoCKLonWL8C2nyb01s5r0QXbBUvl55WzRpIaayfLCbZU9vIiCVmGuSCi14Eoiu
         3BexcUCHxIhm3jOqL4CrBjQ+irFFq1wzGVJp0wLyOumDBio/vRfhyWRuchkqYqDOGtBK
         UXJ2RWDyl2WjNNuEbea3Wp/zOSTlB1t7w5tZJkoXzFXDgtAeTfhRY7+YbnB8/5SqF+oD
         usDQ==
X-Gm-Message-State: APuU4Z/M5go1t0BDZvOsp6CozRJw06PQ0QArOPCF2oZaaRAKmDEvR+z7
	Mxs7naul8S69vhBDJK4QIa3Z7ZQ7JUOwNCEzC+2oB9upjvLMigHL9k2VHzXyKwUbevpDDvTiBJ9
	mwxl+BgT8ZjhqG6GDsrdD1SF8EEHd9fsl/3gnznzTrxWhsO4wugXf1IwzNfS/5ooV
X-Gm-Gg: AZFdTZfDRWwpOcOnLYrHlDRQeqAHiBW8rqCB4sIGVCcYvoEJp1s5xGL831JlGMc4e6h
	DxH95/x0aDBVJEVqxB+/wjRSiFu7GQgNpVv0KNx5kiOW/04UX/Znu9NFRD6/DKiSBLIa3p4x2XP
	NuebmrXHCVtCk4jG1sjnfrYtMYpY0m7YWiHvbK07Y1fY1F17scyZk1L8+F+6aoWK8NWtHfF5w9N
	TsWY73pnezIOqDoJyKfGeOK465P9FzaxXZJCWoAeMGA3HN6URjhXXIdI9G1KNZPQu9bKX32JsJ2
	sUrIyNWcVTUE5EJB9vQR6ToIzNFDKpcbTtoRQKLzWhgCUTwgf8fvlvCyp8avjsziF7GkkmHbl9o
	vFGDC113bdT3PyeVn/UvxBbepkLMcMx4I5/bh3NfMQMxRKGMl5AnI/xAXhtbMEgdAc++SsQ2Oi3
	6+IoO2QbcfHpGfL0/+OQobgTmVjP8OFBM2DaqA4w==
X-Received: by 2002:a17:90b:4483:b0:3b4:1877:8d30 with SMTP id 98e67ed59e1d1-3b41cb4fd23mr31370837a91.62.1796026520895;
        Mon, 30 Nov 2026 00:15:20 -0800 (PST)
X-Received: by 2002:a17:90b:4483:b0:3b4:1877:8d30 with SMTP id 98e67ed59e1d1-3b41cb4fd23mr31370805a91.62.1796026520342;
        Mon, 30 Nov 2026 00:15:20 -0800 (PST)
Received: from [10.133.33.220] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b703530sm22964752a91.1.2026.11.30.00.15.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:15:19 -0800 (PST)
Message-ID: <087aac13-4f14-4e33-b670-e59095793b62@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:15:16 +0800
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
Subject: Re: [PATCH v2 8/8] coresight: tmc: add QECP owned TMC driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-8-dff9ae87327b@oss.qualcomm.com>
 <sashiko-outbox-240600@kernel.org>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-240600@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Xt4y5Sy9PE1ZEi7jhu2iiHweeIY99vTv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX1M2Et7GorjmG
 CR59JWgAaQ+UQZMHKktviymAztfRMT1wQvjJ6oHutWKvaTHHHqtItTy3auaklHNZ+R18/NPm8MS
 wrnPkaeXQzsLxL19wW3ePthFgKrGsFM=
X-Proofpoint-GUID: Xt4y5Sy9PE1ZEi7jhu2iiHweeIY99vTv
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d309a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1qvadx73M_pid3ve5u4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX8hP7H07IsENG
 DGeD1maUKfKGzbxyAzWImd0Zj17TbOLBYJkLfObzKRjCRpvLDfbb15ufIxQAVp/cgNpyp/hjAOl
 ivYyl5OO45TDLPzVUx/wBNIUm9zIi8mc10vfAUgERxzzozr8uTpdlmJINInZTKSdeOHv2CKHIcy
 yDHxPNbF7Y63YlOah7UX9wstEhK/yryrXThsJaIWFvBd2YJjBPqxbdHVZXcF53da0KeLuPzVv2u
 +gWCm1vLn9PUtdFalFGxEP/tTOAtUTep8aspHh8F4pvl5Gq1hahxQsVo23lVn6k7kgyycZr7Ag0
 46ZfwKDmTRdgyP3ySO9VSGAIoicV6/p5CdBrIlhKbD1czHWtvvVB2VaTHQpmEoddjbuGX7eWpkd
 v47CqhNyZv72l30hmsmb83aSwQHXQJy0rwBhUi3VplEMEbM8fUseSFLEnuJ+vcrmss86/wsBO7y
 BD4E8HT0Ufw2OC2moJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032



On 11/30/2026 3:33 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] coresight: tmc-qdcp: refcnt leak and ETR resume in
>    tmc_qdcp_etr_disable_sink()
> - [Medium] coresight: tmc-qdcp: missing RWP >= RRP check in
>    tmc_qdcp_etr_hw_state_valid()

Both are valid comments, I will fix them in next version.

Thanks,
Jie

> --
> 
> commit 568910aefc42f8c1badeac3b8f837013fcf6546b
> Author: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> coresight: tmc: add QECP owned TMC driver
> 
> This commit adds a driver for CoreSight TMC ETR devices managed by the
> Qualcomm Embedded Co-Processor (QECP) firmware over the Qualcomm Debug
> Control Protocol (QDCP), and exports common TMC ETR helpers for it.
> 
>> diff --git a/drivers/hwtracing/coresight/coresight-tmc-qdcp.c b/drivers/hwtracing/coresight/coresight-tmc-qdcp.c
>> new file mode 100644
>> index 0000000000000..0c73d2834be28
>> --- /dev/null
>> +++ b/drivers/hwtracing/coresight/coresight-tmc-qdcp.c
> 
> [ ... ]
> 
>> +/*
>> + * The pointers come from the firmware, make sure they are inside a flat
>> + * buffer before using them as offsets. The scatter-gather sync already
>> + * rejects pointers outside of its table.
>> + */
>> +static bool tmc_qdcp_etr_hw_state_valid(struct etr_buf *etr_buf,
>> +					const struct tmc_etr_hw_state *state)
>> +{
>> +	u64 start = etr_buf->hwaddr, end = etr_buf->hwaddr + etr_buf->size;
>> +
>> +	if (etr_buf->mode != ETR_MODE_FLAT)
>> +		return true;
>> +
>> +	return state->rrp >= start && state->rrp < end &&
>> +	       state->rwp >= start && state->rwp < end;
>> +}
> 
> [Severity: Medium]
> Can tmc_qdcp_etr_hw_state_valid() accept state->rwp < state->rrp when
> TMC_STS_FULL is not set in state->sts?
> 
> If the firmware returns start <= state->rwp < state->rrp < end without
> TMC_STS_FULL, tmc_etr_sync_flat_buf() computes a negative etr_buf->len,
> passes the wrap check because etr_buf->offset + etr_buf->len equals
> rwp - etr_buf->hwaddr, and calls dma_sync_single_for_cpu() with a huge
> size_t:
> 
> drivers/hwtracing/coresight/coresight-tmc-etr.c:tmc_etr_sync_flat_buf() {
> 	...
> 	etr_buf->offset = rrp - etr_buf->hwaddr;
> 	if (etr_buf->full)
> 		etr_buf->len = etr_buf->size;
> 	else
> 		etr_buf->len = rwp - rrp;
> 
> 	if (etr_buf->offset + etr_buf->len > etr_buf->size)
> 		dma_sync_single_for_cpu(real_dev, flat_buf->daddr,
> 					etr_buf->size, DMA_FROM_DEVICE);
> 	else
> 		dma_sync_single_for_cpu(real_dev,
> 					flat_buf->daddr + etr_buf->offset,
> 					etr_buf->len, DMA_FROM_DEVICE);
> }
> 
> [ ... ]
> 
>> +static int tmc_qdcp_etr_disable_sink(struct coresight_device *csdev)
>> +{
>> +	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
>> +	struct tmc_qdcp_drvdata *qdata = to_tmc_qdcp(drvdata);
>> +	int ret;
>> +
>> +	mutex_lock(&qdata->lock);
>> +	if (drvdata->reading) {
>> +		mutex_unlock(&qdata->lock);
>> +		return -EBUSY;
>> +	}
>> +
>> +	csdev->refcnt--;
>> +	if (csdev->refcnt) {
>> +		mutex_unlock(&qdata->lock);
>> +		return -EBUSY;
>> +	}
>> +
>> +	/*
>> +	 * The path is torn down whatever is returned here. If the stop is not
>> +	 * confirmed, the buffer stays pinned and the stop is retried on the
>> +	 * next enable, read or removal.
>> +	 */
>> +	ret = tmc_qdcp_etr_disable_hw(qdata);
>> +	drvdata->pid = -1;
>> +	coresight_set_mode(csdev, CS_MODE_DISABLED);
>> +	mutex_unlock(&qdata->lock);
>> +
>> +	if (!ret)
>> +		dev_dbg(&csdev->dev, "TMC-ETR disabled\n");
>> +	return ret;
>> +}
> 
> [Severity: High]
> Does returning -EBUSY when drvdata->reading is true leak csdev->refcnt and
> leave csdev->mode set to CS_MODE_SYSFS?
> 
> When a trace source is disabled while the miscdevice is open for reading,
> coresight_disable_sysfs() ignores the return value from sink_ops->disable()
> and tears down the path.  Because tmc_qdcp_etr_disable_sink() returns before
> decrementing csdev->refcnt or setting csdev->mode to CS_MODE_DISABLED, closing
> the miscdevice in tmc_qdcp_etr_read_unprepare() sees CS_MODE_SYSFS and
> re-enables the ETR in firmware with drvdata->sysfs_buf instead of freeing the
> buffer.
> 

