Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589038;
	b=yaGPp/aRxEsNtdadsWc4LVyU3bobbQO0jQXEXxXbZRt7lLN0x5dfTL+44nv0CYGp7CRd
	 DlHk4jyOb0CPe+IVK0MGzgaB5tofuQ/KHurgI+GKPD5dDniWJYEx8pxDNca+RS3VVKfnA
	 PzXS/CqpTGDcp4mFnvGAbnCxm3XA61nyGSUmAMjfMYjocTEuWuiKnAezKR0D8zz7DDTP4
	 F4YIcRbe2+EDdDyJxhFBImXHTBQSWqEKHkBZdYPnhF+sBOV7bhrga700TSfEr/J/ltAN7
	 VijZ7xTh96lx9SMRZsc6rOWr6z6AzOJj9yO3Omv3mh+oWiqlVVkyAjey21GatWvSztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xTmdLeJZfLPMVnhp5eWQFfxVE41k4MZZCGMNXXkiL6k=;
	b=Z/Av6Z54dYl3xNE70SO9XXndg+ok08GsnCleZ4M4u9EVy64ajBVCxOA92g4QNZGx5lrr
	 wW/s2maZseKQvFWHe6XfJhNqtK3U4oIV4H3eCZQf+qO7QRqH1xMtbQrY6iVJ18nm4CJd2
	 UBjbjasKtiWkfXKjjyJP7sR1ceQKeUdAk7f+/xJQzSL6NscH0KwQl7jJcjr3O5CBVvJUz
	 VLFqVuosEcB6Hfg0ZW19GieBSn4nLJTv5IDZuFFKcrA07eMbD25upbkW9XVKg2upIwmAd
	 Ge/9EyYY40Jea8qnIXSD0BX4QlGhtjOdzD13dHIciHDyn+ThXQgxukGB1CPs/3iB0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lh66G0IM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WY96qFy1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1D0606A338
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1D0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lh66G0IM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WY96qFy1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PoE74064034
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xTmdLeJZfLPMVnhp5eWQFfxVE41k4MZZCGMNXXkiL6k=; b=lh66G0IMDo6BVxO5
	WinxOIROB80Nk/Rbp5DiM+AtZzReuMjQ3DN8q8v2WPk1w6OPHAkWeJPcSJg02iMC
	HQeBkBg/OyPLO9MwZneD/7E2RewqShi7ETfRfqoMgtLJ02yvUvEVOitpy8nWgyQP
	q60AGsbRAqxE9uL10Exkj7SjtyyO9iBUq54jOViwWAW5rB4hYCsZrmkECmpZ/p0A
	1g9dP/g5D5FAdQk4VVc6D7a2ksAD5bTIlkw1h/kppIjVweHn8oqF4s5tdlt0cWKd
	Eo3Kr55BYHn6g1gvkebpGS4qvj2vJv2KX/Kojmf4DpU6D4pv/gvDyr5gxOfJ7a7Y
	hPmbMw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9e2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:17:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94fb7740639so22319685a.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589036; x=1798193836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTmdLeJZfLPMVnhp5eWQFfxVE41k4MZZCGMNXXkiL6k=;
        b=WY96qFy1SvVCxAE8IkcUEDmY1ZB5HgQGOnEUC7BXidfbn//ruPL5FJssp9hupYmnnU
         hrqec09tfKvmrZ3n0F2k04GHNC1203KvBmDsbEefXFFKmi2xZzt0+PoPbdYkWaCB+E0j
         csoxpGuTzRmn31NQyeOtSEtt3XhImIInQQc8h4LycZy7OsjLXn4BCoRcqKUDVSZbdGlD
         4UzhFd9yh0Xb5StLvJV/ae5nzha0+HvzJpS3CQnY/FAggItxUqAeYSg9Vp0KrCNRA0Sj
         UssS7eOatN31wiT7zysjmRLLPUXjMa5bG7v80PWh5PkOBVmb8aHW8HoCEc1k7XthS6yy
         0giQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589036; x=1798193836;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTmdLeJZfLPMVnhp5eWQFfxVE41k4MZZCGMNXXkiL6k=;
        b=RWA0uZ6iu38ss42+ZqezOQzVJQfTY5JL94DaZM9QMzYH9fnN6lGjOUhkJCEScgepei
         83B1MDfNca3lutpA//R1e6reEhqzfAspCuwxbDmvRby5bT8XlUQfRtTb6wseGRaNQXLL
         ix01TST41kxndIS6Z0PER1vPRUke9j90DP07gJr3LbpgBn5ohXFO7X02g/qDGwZ1kNNg
         LOwYA1EyaBhaxmyzPlFuABTfb8Ebz6It5rgw1mKs47A4i8LT+CW81sZtFlMHD8ajzyNS
         vf6fPNkS0Ky/BBpBxM75ws4oYzD37OBTxKmhBSJnOwRXJJHc/zXaoi4cLPEzOniw9Gaj
         +ziA==
X-Forwarded-Encrypted: i=1; AL+hErEdI8IS9X+AxBiETUb4e1sfATNLBqZRayg9oPTJfKbf0D+GeRnraKgyZT+R9VRQ4iQDVNJpn+fld0Wq@vger.kernel.org
X-Gm-Message-State: AB4q+uFej9RmnsT3uMGRR0ORYalmhkAnHp83ickQmxgI4qqwvp6EGFim
	EEo3qa30PrgPvGfxYtP/1GX2372EzlM8d37cjPhcHjnSPrQrx4sjdCGkbuaxLhE4LX1jJNuNVlp
	gk/CZUtlUBInTkcuOPBg0wsfUXP3FSPFI2JW19kd/93Jcn/PL5KcppFzOJaeRfUPO
X-Gm-Gg: AZFdTZc+L0g4q7M0ET6inBL3JbnCX5EUndh8Vhrj8sGfpqxW4RuQUczovRPJbKYtKS+
	u1cIONJGuGw743YYED5HAqzk80tpdzOcV6uFwpG5XOev777Njul8FCkd2FAtPfS7uWrfbhcA4/K
	lbwI8hC6+vGSl5CePLuHznumzbw+82O/e60Acn6YLTT5YY3xihiI/1qrqXzkFFrw0QRuSWX/ePJ
	0o9G24HH/1GRHg039mfWEy3A/5VH3tXGqi350ZnQuHWTsEX8gDPcplk1z/eaVr8SOJq8aNeTTxY
	K8Ild0Mt2EJT38mPYRAryR8o/RIWpGT7JTJRIp9PGCKfN8P+kDwHEAt/2ZBrGpTskwz65WsX/Y7
	dy6TqbE48u+SvsifbDPioERTf46LzYnCssY0Hqs6YWSC024PpvqTh8ET1dYUwjkwRK+9EjfOTd1
	syLn1eag==
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr804394485a.6.1797589036077;
        Fri, 18 Dec 2026 02:17:16 -0800 (PST)
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr804391385a.6.1797589035495;
        Fri, 18 Dec 2026 02:17:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm3180462a12.10.2026.12.18.02.17.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:17:14 -0800 (PST)
Message-ID: <cb0e3cb1-b20b-4ab2-ae2a-6a1f1b0e3d95@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:17:12 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8550: fix the L2 cache of CPU2
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        map220v <map220v300@gmail.com>
References: <20261217-sm8550-cache-v1-0-b658b4ce0dfa@gmail.com>
 <20261217-sm8550-cache-v1-1-b658b4ce0dfa@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sm8550-cache-v1-1-b658b4ce0dfa@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8symUTLgYFER
 lzJ0Om3bnsGM0xVlEn2RfJNOzv71+N6e1Gen8JDh3Cpfc9xG5ouRCx8+I8UG8Sw9+y3wummerEl
 pxL40BmOxWS0WYiazT+pf9tdycxsBJA=
X-Proofpoint-GUID: iL_IJs-8792FCZjdzRtxtnoWj-ybUdD4
X-Proofpoint-ORIG-GUID: iL_IJs-8792FCZjdzRtxtnoWj-ybUdD4
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b25082d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=bD2bpH4pfLHMrY9ojBcA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8oFZXNuL4muC
 7IqN+jenoBt+eFPobpLpPM1aL9JlU3efGML8dJr3+kIOElimrYCiFU1vauqoCboH9ENvlKDEFbj
 ftfpgjTSLgPG6G7s4+LUerVDbh+/2kcM6V9VuuKy+kpFrUC5JwaFACm9u1BZ8fsioRMzEUs7s+H
 44svwHhJAVAA5oJyXCcVun1Of7Dju0B26HtRz/W8DOlZHQcyB2I3WZP9J7kijAnz7fOWR7ZOJMu
 0YOwxA9TCRu/CrNzH4gNsy+RhMUqNnUXjRB+RrvWVGeapMlGKeHkaQ22agLIFklRfhUZHafdHiG
 NWLCRcbWqJtBFSEYBqWvsmd9zoOUg4CvBezGkLKrgGYzZ2bqYP+83M3zx2UrE92CC2/rP8QEiPD
 Q1HZ8jIPJ/1q8uPobOkzLO/wNcsB2Svv23cadIvtFcd4fqSSvDjCM3kBl0eNpqZ4f61N9GnOXaR
 mHAfgyoEfJq9/6YVQRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> CPU1 and CPU2 share one 256K L2 cache, CPU2 does not have its own.
> Point CPU2 at the L2 cache of CPU1 and drop the extra node.
> 
> Fixes: ffc50b2d3828 ("arm64: dts: qcom: Add base SM8550 dtsi")
> Suggested-by: map220v <map220v300@gmail.com>

We generally don't take anonymous contributions.. I'm not sure
suggested-by falls under the same rules, but I'd expect it to.

The change itself is correct

Konrad
