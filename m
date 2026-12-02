Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204893;
	b=N6ybeW66g6gdo6RbrCixmjrRfFL10ffP8YVn+GsLzVYqAmbzpL29LH4BgUKmeTcSvLPX
	 vf4AgyrntMIFohkvR4kSUwxI2z+7gpBJGAU2Mqde+WQ74zpkc3qyosqcgg1h6C/EFv051
	 0D2Drwlftj8r9mvrRcSXCQ2K5IdYURTehcHbBmansdY8c8jrSP0U1wIfuXYAOkITpJpej
	 2pQYG3gGGn7dKIsASX34kQb63KTqJf92SN0I3P8GZevOjjYCcaBQ6SmbxFXYmFwGimYzQ
	 9oWhg+ArSK2SiEgUsu2UY2/LiCiInaUQqvHWafY1X59KtZkwt8iZcM09Pu2kEKUaZig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=;
	b=oNUz8kvrFd+F5y6JcJER19k/KLQ1hFRuhJ0ZZjZSOwbMbUk/X02AOTmUgjBnvfJx4hDl
	 cRQeh4LoA9ohu+TPABgVnrrfKOsZo/Sh05RBqFGNUJr0Q3izKAjGrsIQQUoEa7ffmdnDO
	 Hm9yJ+vmE3IdAtSEnx6hSpUAzv4aYeCl7z5TsQ8W5ryAJi0msRo4c4rIgyizODaNhoeQN
	 IBAkfdd6vb4YQ8+zONimgxgWclsyklL+IjLjJoMw8MJ15/u1jRZVEBnWZxJJXzyyrlYcK
	 rGkanSxhgatX7ff/lmiHn7tyDCkov5XZVaAAfOOF9sQ/dEjhs2Arvju8uXnWwgASZug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d7x5zgDI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNYuT7f1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE74606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE74606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d7x5zgDI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNYuT7f1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26osH7267536
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 09:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=; b=d7x5zgDIZBBufYuc
	OwnEIlwQAdEiZrCr0JIa1LbRkhzw1AoF6FzfZWplluG9vFAgi3fr9wvhAPNS1GJQ
	NDlc50iH42C6TndvxQFlY3dzlBDDhVXnbgvZ8QKwvHqC1Dk4Nn5+5RfhstnUfKE5
	DdPU7moLeJ9CePVv4bpPh9nuL3zfOSrVVaOD5GPZtcmI5Go4pV2XtKA217ghZdM/
	5Q1eWkGZLChy3prFVw4xaIjCxWWetYSTOh4ADzfUWnf5BGG4/AmbExHgzpJTVJqe
	i3Rvhc5v5tnUonck4Y7GldWZiyO/9NvaqbGMNbQhfZ0c4jcHvgn/eQRTLrR8R2nY
	h4eZKQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3aku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:48:12 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so29311671cf.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204891; x=1796809691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=;
        b=XNYuT7f1PjIoALOZnj2g4cfnzLEL/RERy+WoDhOyn6iTmJldRu6VtlOlApXT009sQB
         JxWhYysolvWAtwAputyJKUe8WP2WXvtk2JZ/cjBLeyKoqQ/IIvwOA2f/sgMAVc0uhzOB
         3gGZTGI30tcLRNeXpsPsZ4vyFbmy2+yHxGRpQNKE52dZu5iSabWvibBTMKU4tMqW32Q3
         g6UWVdQtYWFSy5WbXtLolzqeL8tM3vKRFGt9JGIDfUzKbv3bQh3+8ncWcBNk1JahSIAQ
         AKdyQeFEJ05+UbnWddnfHf1HySbT5CxbCRzSGqDRN0GFXF7NqiMzITx5ilj7oNWGUyFk
         t/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204891; x=1796809691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=;
        b=J1A8tuUg+Ln7aQyWcFt532xZ7dpg01w7voUss4JtJHK204DbGZ43GGwJYbzBeEtxiR
         rbeF3QWUunffB/zZOXGHFhb8nN0Cb2T1hBtQ38VjCjBD5gaRwsnQtanWBJ9OH6iMEFOA
         rJmaVj2R9LNtNSEcUd/OGMDr6CnjhZgRwgdxSn36+el22fTcvKCreXX3ZmvLzbbzZYlZ
         s872t9/qtN95kCobZw7CRIzvfI2jLS3plmUgzRLDZBULisXmq/5SKqlphGoIDCb9sSjl
         rnc5/ya36aTFtyy7oPJsUrcTUM7kwsiXBWXLcnr8rcXnm6KtcfkbOR8xW8ai/zLhHqlc
         J5Qw==
X-Forwarded-Encrypted: i=1; AL+hErHyE0b35+VxqzOyW+cAG4wtz8Ehap2e2dR4+x4olkRoeTcptJwuTmODHmDMPelx8dLjXAvsOp/cETNc@vger.kernel.org
X-Gm-Message-State: APuU4Z8d5q4U/Ni6l+MHO5rXCJHiGJL8E1LRd+lp6LsdAFJX3zoGwR21
	HL37JlQIaQSOZ/nAXvHMqv37nIql68H+y0ku/CA7Ox/bOXQdj8i8Hxz42rlGW9J/NVzO1Vfv5xz
	2gzUY5JHDj577pp2RG5VADAI7/EEc3YoCFqSMw64WpCunWJFY6yyPSqcm5/hjN3sI
X-Gm-Gg: AZFdTZe7vaVLxVINHcVprx6qn6ROq3mwKuJkPw6g67N+DVLNSkn/dvVao/Q3ulafXZH
	xEsHTlEd8nAHJaU1CfyvAN/vW3+mjVlp9T2vcIYclqXPrFNr0EGzWQwON/5ws5eqVwUPqT9OmdV
	Ylono00e9RHj/GpNCGeoDquYJjHbmpCWNDXYYs+9YR+Mf9u1rzz4qNAlJ2QDxxthKV5h+cTaByZ
	ShkQZ9KiJ72jUo7kaIp2rz4GQPphV61QVAbG0WsnQuq2YLa6mPFQki6ZPPQebv25Ly0H3XLqID/
	BtDByKlXyvO+ajAOvvVFUZMr+8WPiuOJfHf28JY24GD0YGskPcoQ+WteciVmlImGAlxwqUU3EnD
	TIGFZCj4rfYY1Pa9znJwx8TSv+0UElTWVU3VKQhhPTDNBx/KVyoGV8FGUbhFhdtZ/8VvyUg==
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr702927191cf.5.1796204891416;
        Wed, 02 Dec 2026 01:48:11 -0800 (PST)
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr702927011cf.5.1796204890989;
        Wed, 02 Dec 2026 01:48:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:10 -0800 (PST)
Message-ID: <db2e6a18-fd18-4ada-836b-31fb5f318a62@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:08 +0100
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
Subject: Re: [PATCH 4/8] pinctrl: qcom: hawi: Add gp_mn pin function
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak
 <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-4-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-4-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX824uRhoWlL/R
 rYF+rM1jABG9nKNbOpTmIIMbW/YrqyQu0mX9tfdnLoHAu7BYXYuDWXuejBV6kq1Z8dDaHEQ7F6M
 6pb3zMjLdwoIrkVuO+VGpqRFWCTvhWQ=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fe95c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=xDbrD9B8qli-8xHKDEMA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: fi3NDUCpIelQMD-2GmUMuTMA-e9O0QCU
X-Proofpoint-ORIG-GUID: fi3NDUCpIelQMD-2GmUMuTMA-e9O0QCU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX3GaVIjcAB6SR
 DRe7kQDKSDvvdAp+rMAJJnCMPd3FbVwOS7r7cAMq4MofsTypONxWxnkMDno3pEgVpvX/wkqlvtu
 BjdGPn4ZmceSBRqs0pNPkZvixgdf2ZZk3xjWm4VSYdn1GQcIaZKPP8kGXxfwNcw6PDZ42Az/uDG
 1bnM8qNVJtKUZjS0JLPgCK5F9d1soW1HlOi57nMi90gwY8VzROS3zzqUeqzo9U2wYf2xnRorzqe
 UvOLviwVCb3K5hN8VVI6DcWahq0uHApurlI0k9V5r1BgdL5PSLAHhr4ib+n2p0ElKKaF6Ydy/Fg
 d0IPa+u0DCcuqquqahLLchyXyHbRyDlefjJPPdM8+5q1/ZLGT/0hAP7w9CIb+ySdLDMpEMxj4JL
 XAi48K+vjHnTaDZNZfcXGbLVlJVVzOnLVKmcbKltSJHm12Lyelb14YmiiFdykO/ZdQIcWCuWe6A
 AoFmK3V38OOviJkAbWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 2) on the Qualcomm Hawi SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
