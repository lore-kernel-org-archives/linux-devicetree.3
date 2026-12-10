Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930953;
	b=XMByLWI2r/qtMaz/dQGRI274oB4mdK/WN503Cbb4NrpK8m4ZsN963ZUPMQd7ut0Ug7DR
	 btY/ki1ZOvQCzlgqxQSHNWd3ixdYM34XrUf73ULl2GLQ+wrhPGYHoaphb8t5k8oVJ4HYs
	 /5juSh4Q1i8uZqVC4QDQxTb/w3lEPFFl8pAIpPfHDELY0gVjVh+sXyloYQ/i7cMxN9WRX
	 GKJBITh3BAkIPm+SPIdvl1JT2MVANCVY46XIIDP7cMNJmmzpmb26zJBHN0Qwbzy3jWwta
	 CmQCIw1+IxQ9Xu2p8kWn61C3Tunj2qq4EtLAdQfm/R6sMstXZQ6gd6bIek/4MnmWI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
	b=0CP7R81etVF4QBEsnavCULaqKK88gzOdYVcUjhxWTYUrmkGYTxHUZIlZiHZAJCdifsrh
	 XzGq27rL4k9nksJ4iC+KuIF5H3oxXgJ04Chh1GGS4vaQnW33uYCOBoPpUA9NTQnlagK9J
	 rdaC0D81CaOZBuZomX3y+KCRdi7T4pSQbVPhl9Uoej4RyMGArdo6wjMdJPAaCR0KIHY+b
	 lS23f9/Img9F4YQ7m8Ks0iB8Yeq7QPFMMcCEfzPZdQh17+FDWrR7wCDoTk+kNBO5tbeR7
	 Smo4ILs6FkFimXehRZVEnH5eQqcfusjV7WCG6FmZ0BE7P0wsMOGde3MLOv1x4yHuirQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNQVg9s6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9gbrCiw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317A0606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNQVg9s6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9gbrCiw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAILED41282625
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:29:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=; b=FNQVg9s6p2NLSAKp
	0LwAoKRxh94vh2GeUKWGRk9sal0SNUp/ri6aTLNPkceI3Jc/g6j0HlGpOGNLlV7K
	Y3/OcQT6kJMzH9zAQhZB6+v9EWUCO8oS3Mb85QUwv9NyAtiUnLRj1VC2bzxtIyrI
	wtjRYeMXwpovOl2z3UcgBWxEQai8YtpR21ow/P5m7yJpBvZcXvKaF4OiDZcIJk5H
	uurIf7iXOIL6Pdaufe22ifEzZ3es+9J8zBmVkJNKvX8TgTYnsDRbJQjeQd6THA5x
	jAr2zEd1xHnISsM1LvvQwOivmwFfpzHvvwwE6wTpQ1o8Ix+ZH/qiay0JrKCL9u8D
	wNdjCw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169v71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:29:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so119465eec.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796930951; x=1797535751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
        b=e9gbrCiwM9CKDE5waec9GwD7Nx5cdr25UeCx2CKhFxW3Xegr6sT6x4C06bF9Lz58Zt
         pMKdo5OrmfscVspqO9ht2tchCeUH7tHJe4DtMR/ZCOviZ9pJ0OhtEp6I7fgE/OLU1jh4
         H2I/cERDTEayLQ3GfEbvT3X7tSzDMfa8AVBm4GsGJCUZtepmSPK9mfBniN8PrccW19V5
         8GJSE3Zht6Jr3kfHwFLyzO5GfCcWWne4ga9OigzBxoImQ2uQdkvOU4ecFCauhKR1cU4i
         OqTaYFl55R5IN79GRfMqy4zzev7lUPwmhMvvT2/4U3q8qKLzORJ7VMQg/rrcDsa6/fwX
         542w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930951; x=1797535751;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUXEHHLV5f/ilIXlklRDniv91LoyrDv70/wwAKIwwGU=;
        b=M6pTowxgI+stWuVLrn2QaT6HaPlk8v3dWBwgZjAJqIt90eZsAc0+FS2EfvmvnIlFV2
         7OxvB1DMHQJB8a5gvTvoa4weEjXQSEOdhf1gBPSbjZY6jOO21O12u9QYMA9WOuNj/hkX
         1GjFAM1WWH93thc8q7H+2KpTKeasH2Hg2Rm8opXPYCfx8Txfp7Czs/KLSd81ciZ1B7/z
         +EPdJ4g8URU7cbZlIZdQRzW5JkwAxxbIkJJnxXZFYqfIEL/8LGTYMo1VbDxQBcV1SiSv
         Ne+tv1o0sBTJxXJGefI0JlCM186YrP0ulzqoVMwSunToJObR8HXXGdFbk0jc76SXoJtx
         OiZg==
X-Forwarded-Encrypted: i=1; AL+hErETuQH8i2hy2VD3Y1AP4bEXfLM3oHmd2rTN2RnHVjbfRVikpmjx8wDnxXf8DST1KMHUljyH6ApTS9rp@vger.kernel.org
X-Gm-Message-State: APuU4Z/cjwNvAa7imQrfLLO+LprrQq7h0GvpEjozMpc/9jBW4SSvgUVo
	yqRGZwCZpzFX4EliEtdjTkM1BeAvi2bC3x11ASB2TNe5PT3lQLCOswoffJ2gHS2HhiQLWDqQrEp
	WVhbnOEzvCl8rZIx4Rt/Q0nswLjNzG70NTqCRrcOZJkEIK4BbackdI1dL/oNkFt8s
X-Gm-Gg: AZFdTZcjyYbEcfTcL0JaMeIU846yMCh8iIdwlMvrPSrbvUX+Tto9X0cPOzpFFssZxV6
	m+/WNe4etES+Fr4CISsFwTj9FvezkRSHtiP5BXq241N9JSPHwLVvNttoFibfiHrICYKmCls4ddz
	0N6SlKy4GjHqpXMTdtzSLLaCsRRDUDFOdx+cL8aOfJbHcKIwOpEKS3j4P0jVGi44uKLvjrwpE0m
	JU4Xt01/d7jnCwi5NRVKZy81Zp5We9X5+Q27Ma0Aijsd7lRlscoQxFFfa7TDBz+KkdWt5hXF5Cy
	Xj2Oh+S46q3cLoKVMHJiwWigLMsIATPCB60diezG6XgkZoEQVG1gUAO/ngpp4aEANPmYyDaMcM9
	zq+P7kwbnPABr/DAtufOgTWeY0bMI4H10A20NnhDfJZ1CjPVzSTLfCtcwH6tTKHBh06ySWobuFA
	==
X-Received: by 2002:a05:7023:c012:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b614ddf526mr419994c88.20.1796930950553;
        Thu, 10 Dec 2026 11:29:10 -0800 (PST)
X-Received: by 2002:a05:7023:c012:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b614ddf526mr419967c88.20.1796930950008;
        Thu, 10 Dec 2026 11:29:10 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b615774fcbsm470013c88.14.2026.12.10.11.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:29:09 -0800 (PST)
Date: Thu, 10 Dec 2026 11:29:05 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support
 for MPAM-Fb
Message-ID: <20261210112905.000038a7@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX9un5UJ3oyY9j
 9D4SckSunhTHt5/TNnJA8YC1xzYHXmPEHwUb/lBH8XDnaLrcfvRvlV8rQCi41jud4tEbuGGlZ4G
 Pg/He7JgGf5zFciWYMZvR6nmEIHkKvs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX1mz7vNzP8ZY8
 siCgr/PH7fDBkDwnyC3LpCKrz+kAmlGqC0FQcDaLdwzLUqU9FyHAHp+G8X1LRBoa6ulkuorSrlC
 ot7zoJD8j3AE2ORwooj/EhlVY5vRw9wVmENeG+DdZLDZJTWqh0DEOGY/J5sK53Vjd1K03SYbeOn
 M8L6l5BKXKKPrTAXRCXIVOpvmqunBzZQH6u0h5yWUq8VIzaIuv0ieRGK2b8z7MLMJHu75mkDRJz
 aAUpqBws9WMbNqB2S2266KkZSoTDCvFk9A0xJqKZ1S0PLUd49BWBC1+slcKGyzcWSjEnthkL1pe
 KXk1s1alApI7N46lNHJqkS+B7OpwQPK1h/vcwL9rhqZKUierMc/ozyVvb6y3PczSqiUSWkrtl7G
 jDki/Td0HB47UyDaMiNhg+LfsMU7kGYNJG5LH1/tosxyNOGOfD4tFPTDLqGO+RSFaniLYkiEls2
 tytm8pH9oWCqg7FSHTg==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1afd87 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=WbP_ZxFIo42xTGbIn0YA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: yAF56y_QLtgocIqTjcYPeFm5tzb9JcX8
X-Proofpoint-ORIG-GUID: yAF56y_QLtgocIqTjcYPeFm5tzb9JcX8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077

On Thu, 10 Dec 2026 19:34:18 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> From: James Morse <james.morse@arm.com>
> 
> The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
> protocol to access "Memory System Components" (MSCs) in a "Memory System
> Resource Partitioning And Monitoring" (MPAM) enabled system.
> 
> Add SCMI protocol support for MPAM-Fb MSCs. Implement the
> MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
> access MSC registers through the SCMI channel. Only version 1.x of the
> protocol is supported, as the message layout is only defined for that
> version. The version advertised by the platform is checked, as the core
> falls back to the version supported by the driver when it can't
> negotiate a version with a platform advertising a newer one.
> 
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

This doesn't look like a valid sign off chain to me.  What was
Andre's role in this? Either Andre needs a co-developed or
if they handled the patch on the path to you, the SoB should
come after James' one.


> Signed-off-by: James Morse <james.morse@arm.com>
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
> Huang Yiwei: reworked to provide typed msc_read() and msc_write()
> operations that build the MPAM-Fb payload in the protocol, instead of a
> generic message transfer operation.
Other than that, LGTM
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

