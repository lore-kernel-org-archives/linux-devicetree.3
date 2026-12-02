Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225215;
	b=W3CIZAP6BfIOguwpZdybwwYclFw/osBQ+KVWgpDD+hmDelN1a6tfaKII8FWk50CL1eb5
	 XZs/NJno7x3iDRKpRVmlBuGO20Q1IF4bWmy8FAmwnNC50EIOp8Fn5hg5KKGBOU6UZjT9r
	 G36QYl1KtonLhta1bskSnf/sMWyhoR5paaQpkc67zvSznFKSzQSXhGFDkl+mIBlQSzlKz
	 DwlRFum5pi17XVH4H1zbFkXSHfWzhDxYtdg0Os54PAX7XZ2LSmm/SDaCo3GRllcT4UDmi
	 +gZSSxRNgjZgkEWx3gBLwb01xvf3D44eo6SrU3R3h2M+2a7A7VPeDE9KJHxwD2xbsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
	b=xWPxOdTYK01qVPMPbRgeTUPHlkrbC8QQqZRmu1O+qIz/yJE1HxN9ljgJOelrWY//uk9W
	 uOO1o+KHmV817YA2uGX/iXRLW4Cx8/9i2I5V+vpa0b9rIVnJMO9vsbYjNHDriyNTfQP7+
	 xB+R98nZFxcDE+LJOtl9jTwomBZor2mlqLcsVKlPmgE0x9ebdvj0KwZyi/w4/ydeuFRSl
	 5yCBYuSr0aX0WntbB8Fv9aEhid+zRll51X5T8vZU14mR5QLX7uRNzj2LnsKtA6V3eDcgP
	 cjaYYrYU6+2C9ZGUFdI+mSyf092xKWOB5k+RlOjIja84aRAkYXgINf8vx2fpIVsyi6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzXM0Vdi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TheINbPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E3B606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E3B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzXM0Vdi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TheINbPy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQJq81054661
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 15:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=; b=EzXM0Vdi0y8wM/4x
	a20zJNkmCSQAQu/Au4o5KbYKePcxeUtAqtagGD+sycIzsEDgW+HOYMWn6pkpGeyK
	1Vb7FCS/BNuRNYxLMCCcTBrQN2d8z57pa/2o+2sGd7uI/Oa4BqVf3oc4Kni/gk6x
	VuBcMf4LQbJqGEyo7ma3vLarPxLfVk7aUeNNweMADJ64c+61aiibEmHK2R6gfSZD
	mLNS/lj+n158tb8nqGCzwRCKvyFqJH6067WMV7HYcXsiR7vEDq+DYOGKZ5wHDfCN
	dpTicLydxw9pvlzECbrlxjSKfVfYQAe0oV3T3SsdneUmnjLq48P2875SW3STC39+
	rMnzWg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyrg8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:26:54 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso7584732a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225213; x=1796830013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
        b=TheINbPyb0jetEdzC8hBzhWkvDWUzd14q9hBRVZOHzBrYJuV6Go6q4ryGoRLraCEuO
         +zWa8tmpZmZ2h8ibaZHfB4cwO+qlG8VEbw/BOkC8AjIZBdF6ML82YvywVBW6VKXPGyRC
         Wr5Vro6yNEBcoo/oF/W+GHtPufTM/5qCudOS6gA8G31Sr84tOIZ9kjUzc5OA3ww9jf81
         mNoZuZE6uju9LrkS4Hc30yHNlYqM7QmpygeUa1LH+arPi1i8Hh+cgSS0of5DgmF6ukeP
         NWMTyanxA9yLLBdoS1gx2OJwCZG2MWs/pQD/56Subc4yOz3cPoH99IbwBdwO0I+Vbb7a
         Pffg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225213; x=1796830013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
        b=0OwpMOh+KlctWQ2pZiWi4tpl1I2ztBk37IrcZdRwsTF3Uzi9gPQNikA71EuPy6A6yG
         vsPAtWKdQ7JQRDi822uC5swcqPCpTKNLhGJvQiIJR+b2ESp9RvQKEvYZC8TKXIbfo+p+
         LWImYpF9TgYpgjVTRFyKhTjDgADRAoksT4lwtKpIF+K4mMAmruMLW5eHEm95jWBpC1Eg
         C/lToA8o2vKLelSMDqXb9v6Ag41n5P62ocrENb/9VmPPLEde56LXvyJOKjol76HnShtI
         5tc7S6ObnzlABzgPPOECD0yhg0DrqeoelAqjfiXaf8ppt0sO2hmRg6srDX49pIHWQCa8
         bKeQ==
X-Forwarded-Encrypted: i=1; AL+hErGbsH0waOpiH3x5CQPJG6/bB/8LLB75/UvJug9nKX0Xk47vB+8njvq9fbmy1wQxNtJH8RaZishCJoTg@vger.kernel.org
X-Gm-Message-State: APuU4Z+V1paNHaa17C8zNyADIZuQ/cf5fAT8tHIONK7o7bhgnNSgFxhe
	sSdX9/C4iLem2BUEv3P7r7IxDybaKGjZ8fnz2DR/6+S9iLM4TAVLTjSeueYzCOJ/rEZzFy2uabd
	vXGC599beInuYlWMoCS1Ex6xvd7PvGNqEfo3wdSMSsrp7+WeH6/xaaJI2dK3z8IHHJML5mLwD
X-Gm-Gg: AZFdTZeptD4ZjAzp4WphMMN/fFuH7B9ooosjyrXHpgANOacZxCbi+CPPOuyASVNDnWY
	nhx7E49u+QwoZWvLm+5ouuxFIXLGti/ujmZmNmow+oVfeEQoYiWlmibmHDVLadA5kkih/FYY3ou
	3U+fRxSKHgxAGRoZDOVNfmE8uv4loJA+t/sy1K8Kh9r2OavVR4kqPU1Co3HwO7/wu+hxz4xGf8i
	iKOJwjtVRyiNUBKJoG+dLnYUtl0pM1YFy332twp7e1Oa6uRNykJ3SLC6WMbGcdyepTdvVBbPUi2
	Df+ixXNqkqmP7Iw1KiPr13l8FRcXfwTy0MEpykQulHWG1RXURTZX4lzAHYA69OU3AQ3UebysCIk
	vCB/7I8tUpYiHGsVyk8Sbwvq0ZQox1AvfKQag5UGl5Q8JvK+PpEJmYPK/UcTsyK9XG5q2wg==
X-Received: by 2002:a05:6a21:7a8e:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-4014e64fee8mr42920376637.51.1796225213050;
        Wed, 02 Dec 2026 07:26:53 -0800 (PST)
X-Received: by 2002:a05:6a21:7a8e:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-4014e64fee8mr42920340637.51.1796225212571;
        Wed, 02 Dec 2026 07:26:52 -0800 (PST)
Received: from [192.168.1.7] ([171.76.84.208])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8db19a1e4d8sm1978238b3a.46.2026.12.02.07.26.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:26:51 -0800 (PST)
Message-ID: <f95e068b-5399-48c1-8f49-ba78a81638b3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 20:56:45 +0530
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
Subject: Re: [PATCH v4 0/4] Add Glymur OOBMSS support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2isZkfwqaNsI_-ovQw0kwQrY511Y4-uR
X-Proofpoint-ORIG-GUID: 2isZkfwqaNsI_-ovQw0kwQrY511Y4-uR
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b1038be cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=OyzArudPuOgJlSNyNVsO4g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=l1NJMO6dMT_wKzPAuRQA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX+UeEvs8uklsw
 bcKWXulPTKAlbZJB2l1drp9JKWlqqXKH9+RMKiVMGQPBSgA2KrORwFa9LkoErV48HrAjIbLdmS2
 MqHCSe03p/aEMERC0EYCxTxg0L7bSzc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfXy9AV/PWfs4cB
 kk5WZIi2HaW6BcBVur9/RYW5AG6ddg6X3yabo2dXVoBWfsjZ0dVZNVy4cWyBYeT13pfcdh/puGZ
 ISt/GIUa03Fv+F23+cFvgHaf7Y8+urHj+YqX0kqERTeK9QN7NyUmrEFIqP+51ivafC7U1TUiD0+
 Bswm4dbt1ra/zdIeU7F1LaBnKokas4H4EiqZypKkWyluGr7MIDpKu+4DzK0C9H7AfVqzVwQ0ZLm
 md0euqXf2jrFy0LQ1ZL54o9IvSgCXTvg3FeAKdpn+8eJPorXWEzsX7Sr22kkBNWG+x4yk9M89wq
 B9zWO8krBOjr1MQUG2NY38NQLoP1/1rG5xPs4rlHoshK25k9aTn154xKwTze6DPn+UuNyFaYxWz
 Hkdz+UkfCvPX+uAfcGdonLyo3FvjTsjo1TlFq5NRdreIRt1PMFFDFptSLMojor+IysAdp5NbYod
 t9548zG6y2VxRnYwDFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061



On 12/2/2026 5:07 PM, Konrad Dybcio wrote:
> On 11/26/26 8:13 AM, Anvesh Jain P wrote:
>> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
>> processor and consists of two Zephyr subsystems:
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
> 
> Sashiko has some lifetime concerns
> 
> Konrad

Hi Konrad,

Thanks for pointing this out.

As noted in my v3 replies, some of these lifetime and error handling
gaps predate this series, and the secondary image support exposes the
same paths. I have addressed the issues specifically introduced by this
series, including the authentication failure unwind and coredump segment
registration.

We will address all remaining Sashiko findings in separate follow-up
patches, covering firmware cleanup, shutdown error propagation, and
decrypt shutdown polling.

-- 
Best Regards,
Anvesh

