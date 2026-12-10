Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916817;
	b=B/k0j6Vcolhhy3fCClFUfB4Q9843wQtaVB1Zvy5yCnhEzH3lDdR1Zkzs+EdDWrbv5mXo
	 xH+wt8DYeUHH4FcowCh0N2v6I3ty54MYHbyIOEGWmKrfpIGWIU9nLGz4pshUqRAWC65gu
	 ecmX9Y9Estx5HhIuX8no2HQDTngZ7h04lhVALLqDpKYwT1U6XhUkPxoTeuDJ5mx4VuwC6
	 p+sPnyFR0fUGNXl4Ysbe/nQ/N8WzZ+PRat59cateYQo4TC/kuzVlEsMyt+NnO3iI+Qiev
	 VaW0UjVc1LFsJssGN0tLonlY3xqzH89C3iZF+xSgl7yoAjxBlQF93LKXDUiY2Kt7fkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
	b=cw0V68OTZSCDZWdzx9Egbe6PO0YX3IOfY5Yn8Mz7CPmdoZ+/sMO0WN7G02D6SC3BeGRG
	 C0KuST+SaosCg6ojMHzc7SHVY2W5fuxjlr8Yd3H/xXQMQUktcWVMAM888ZvYbV13ODk2p
	 NJrou7fFR6CEg8/0JesDVUuEZb78ilxVh3SxKsdLb3mGLi/c4G0eaa1+nhru+uPEHbnJz
	 OpDDTxDe77EouyFF8g1sKDUDDYSBqkhvDOZeBHDFYO983tLm/Y0kVLEAvvWk7DGrzCiXR
	 roVJUtVZoBEyq21mQqG0za7r0BOeTR7CZvkSSMDv2qurF6nHAwKlpb7MHAmNBfrc0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwoFhePS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NImr5r4C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600AE606A33F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 600AE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwoFhePS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NImr5r4C
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUaFX2509646
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=; b=gwoFhePS/dMIZP+9
	vPYmmcjxbgcZr3oFCsGur3BWrMy+OHdM7pdqpSAEWuSXagXJPzU19wCpz7FgRfkO
	Fg9lYgWNt9mmbA+xTXbkyoOqmCRcSrE9wQzs7yo2vdpzGAuGxOvqh4ulccow6f7N
	xrl/Ftfq7e23iG9ywgJxDGo3/2cqVww5oO/+MZxLlUpWCyPgEzW81FdfSN8DJMkS
	TJ6weLPlNLAXZU09Fp4gz2johSo7Ppx4ji4wYbTTB+nMUm6T1+R39QO50rLEKXGr
	23yNU9Z0IFtuXbsbJgr70HWr5dBipxStMG0lmM7LCzpp/rJe/iUE2Ze8yDlovSC2
	gwN+aA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1egh63-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:36 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0383c90f9so30631e0c.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916816; x=1797521616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
        b=NImr5r4CagyQF9OTKNVT8REUVgkNjWLbhRe3F0NxWSDUFAXDx8TcafnsuhrKRxNUBt
         avk0dDjF6RYDm8i2GDoysKqbOMN4dUK7H95vL6wPH5E7nJg7k0DkFPAWL7+qPMlPDxY/
         7Y8EiDeDjWfLhWwod13f3VMj1nCPoofecRvtjTQsfl6OQ6SfEuDbXAELi2Q5eKEh16hQ
         u8rSGHY11b9HZkXa4QdbUjehHvsJxQDyEqGJfzRRsKtK+uQEXCN+44Xoo48PawHNaRPF
         zJMDzLN+wdgDMl5e5mYvbwBdbbVHsiycujYEo5Lq2d3+mIi8Zf2w4MOHEC56LW3ci4Ls
         RHCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916816; x=1797521616;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reBZHxhqgd0+Je0EdDaozF8oPLwlgJAo6u02XvyJ5Qc=;
        b=UbHqOg0B8JFLdAQbIrn85AsYt2T0hAOwE4eYCzGHuZCuRGRAV6GOHcby4CdM4lAKiJ
         hMF3Ep9W1O8KmoniA+lmPCEEZWP39vOoHj0MqEKMB9HpwwRf6uO8clRQALAc4w0MQ2ES
         t+5Wwb6miHxASZh3NA/iLuvTmaiNvb23RQxRWbrKrhVPe6AIXY2cle4glrJbmveb+Mo/
         J/mGyu5I1CNDpIjz/SAlEy28cWAzx/nmxWpp/gd5OWo0oV6N9793p2TCQhM7yftQUhc9
         orAmV4kf+VToMWqOrbtTD6BjtQpmX/+pO3o+YZgelb2PXwVuk5raLPak7qSmr5xBGWAE
         Yh4g==
X-Forwarded-Encrypted: i=1; AL+hErER1GpMDcCAFGSbi99NNiOQPLxHkHCR1uk2VRCs8NIBHhv9x97VYOEu3xOtEAVaSr6C2AjcMpbv3YCI@vger.kernel.org
X-Gm-Message-State: AB4q+uHWff1G7/YkCsk5r53zttvCMB1m4/MkEdE/n+i+8CQaZFPjYlv5
	2/FxPcFgdyl6JOnCJ7YQ2vYG6zs/P0MtP1KhRhgnv7A0X9ZrYCy5sx6zNAaTdkO+TZpLTdmht00
	FnSrGLraSPandwK0ynNaibrFM4XozwBaOFK3pHIv2mp1MKaxa8P/YHtMrztsHiPYHhmWJd5AU
X-Gm-Gg: AZFdTZfYPb79MeofHK+sRYuAivY9/BLps6/5a+18QnKUycbiv00Vxlx5Ar56TpX+Krr
	/wVvEpxpEtgilSJNOXqmE8yzExhi++3TjYgjg7AwtNyWrtYM4nziscA4obn5YngwARJK0sqsaPF
	uTF6E5cHEAI/vlMv+Jtm940kr2VC3b2CaNgjIh5Ru0e0Sw1x9AksWhqYSXRpAFBCYheOoxyiH6V
	GR+ukXkDyM5lVhvebsZnu8dLFT0Yj7Qt0F1avdEGvxmdY25Ok6A85LJ+Yo22iQvC+UTV2GaPh0d
	mvEKfHSiblWp8tN4uFBp6od32JyIGXcjZLqcRxkOmPvV5KoOgRuiQ6AJZm9U/u/4uSIRl2mDyCp
	XsEYryudFql78r27XZJYkzhpmqxT4g3V0GVAsUgNO1Xa1vU/U/IXdxoqqoJs6CwQ0W3fmEBk=
X-Received: by 2002:a05:6122:4a51:10b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f0566b1bb4mr3175830e0c.5.1796916815639;
        Thu, 10 Dec 2026 07:33:35 -0800 (PST)
X-Received: by 2002:a05:6122:4a51:10b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f0566b1bb4mr3175781e0c.5.1796916815078;
        Thu, 10 Dec 2026 07:33:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11437sm201182066b.53.2026.12.10.07.33.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:34 -0800 (PST)
Message-ID: <0ab6d8fd-4282-4224-bed2-2b63e3f974ad@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:30 +0100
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
Subject: Re: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ac650 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=RgBw9RmQAAAA:8 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=umpqHTVMvhUjaaF0bewA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXwCBH+YWUTs5p
 8FYbBeO3pB0wXjUSZ9wmP92Y26pL5EZtQExU5BB+Of73WfKRA//4T7Dt4LrsYqhLA3S3CnTJWhJ
 bjy0jKxf0J/tzbrS8mLgM4Xc04/MFNE=
X-Proofpoint-ORIG-GUID: iwBpt82Gts_WXuzfqMmcqi8L0scdDJMw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXys2u4qY4+VHY
 dIY/qNbIi5ufajrM1tb3oZEij2OVkzLPPxDIJL9kyaMCUbAZWWXCkZekym1okuWfg/fxBP6M26g
 H3tIxHnqUMFD223xUYS7T/VkkR4UBt9B5F4DlAndxLPkU/xh93poEP3TVGHgwYEN2Ah2CPtfVeE
 RnJn4KoHbxXr9MNT8VBeAy/SieB6QVrXTs446Fr2u5kmn3U7/ZaWSraEiWcLXJS8YsZU7sFn4BX
 aqUI6J0q1J4vHw4tAf8Zwinvj/Tf/thDTzN/p9LxV1hF12JRB+LAynPyFMF6jy0rKMbXG9gm0w4
 WwQ7nn8sykqZoCJf0JoBhO8meB544auvJnYCDDIMmb81D1NGCe7nvFqMpQwplQkl40KrfrYbcZS
 J434ZTwrb1wDj8OAhNAr/AoeaTnBpKAbVOyHPTdYOUdOWTrxXF+bbVD4aGGiKHPd/x1GlopJG6C
 hTxce1sRib6Yix0fHYw==
X-Proofpoint-GUID: iwBpt82Gts_WXuzfqMmcqi8L0scdDJMw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> SM7125 uses the same protection domains as SC7180. Add it to the list of
> supported platforms.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
