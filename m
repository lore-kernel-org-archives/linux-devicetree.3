Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222683;
	b=LyIyxHLzQ8Vx9zl38CWFO7HnJAmFUizVQUn951QnMVDtMT9dN4xtQHWCs4H8xF6nLnJn
	 ZJO884KJhW+Q0yQevz8+neYlhpJdKDtQhRfRN/Z8KlDnzXFl0dDdA7rwzRG9HxMGGdIHx
	 NCHAbdBTTa5m5IBvz8LZ4Wno0Ai9yMXqSHyz21DzS2L7jVPUfjrebQUwWotBU7hO8HZYd
	 Ue8N/+TegHkVYyxxP3ANh8eZgR+dM1vkDOOiJr5hRhbNCllY4aeqU2dFYOKuAFXnX3EAO
	 AyylvLpBMBrzYwukdAXX0m4WffOUx1k2wCJClBys8yXynZdhk4mZVYa/EcY4K+OaBMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=;
	b=KtQySks8WEoluudM6dWJ/EknAsEsPN55MXR8zT0wIUWVLx+yU5VgePQn5t59MokVpL6y
	 N03CzSTmBznZxbFIvcONudFeKLDOKMFQXXLfMKvwnhKYcWTF0Y+9vwxy/kjdZM93eHBp/
	 n4nG9wihJi6xYO1tLcN5A8WOcjJrW4pnyyjfPN44da1dxBcEFJU43zuUK2mUj/aaByrn7
	 yIZR070J1GJT1/QmyAYgjYoJqwsI8+vAAuXNyYXXrntcMjVGWSfiiwMLAmDypzueG51b8
	 sKfMi9m2Df2IgKqXeuXPiQac2WJPaNSHEsLfZb0bkkxNW4lZrxVccoFlHT172d42vew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fCLojHJ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvMSJ1VJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC861606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC861606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fCLojHJ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvMSJ1VJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQHou3413986
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=; b=fCLojHJ63GNyw3QZ
	Un7vrRRE93Qz3wRnLE8nl9aQJVES7U/yor+br2cTbM/UdOE5FQrwu+HhW11KKUca
	HnZO9N56+WfR9UI8Mps/a0wthfesChfPQPkHZ/8hAqxsbmZcg7YiSeXhX2KcU7uJ
	cItNXLcnc88KJfde1GguacX5ls82DT4OkDmR/96j9wdfq2NkBdFXZL3oPEsBdqSm
	mF9Mv/yQw1tQcbHoEp7UjiFLO/liRKZhtVK8K/ILb59mBqa6kXYvKl2aMxCND4aW
	xgHveNV7r3T5xuMiirRbxj6bxBfi/hpchnk8oEEr3VQg+/eXxDohwxUOORP0MQ7M
	M9wGPw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9egb32-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:44:42 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d659d9d106so534195137.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222681; x=1796827481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=;
        b=IvMSJ1VJMtS8FB3zH2T0mcpSb+fIUXqZG3ur2JW5/rJKjG+Hy17Io6HAlki9+/fSnu
         +6WYXXOP5LUK1SsCGLmsDqQ7aG25w+t2TT+74iQvpiNDgOOYLObjYTgVwTHSiiIjQoes
         edE0MDTVWCkPyoyh55h59rwYt+EsGJuYALvl7SV5PEfp5ATZd37QaPNTY+REwXYNDE2E
         /QwyGMfEE+KqM/yraTJuV+GF2hMVO0rZ8KrOIQgOYY/hjeXHAVMU/TVqeuYig9wcAlSf
         n6OhjmkQIgvuCwaiCJT1D1uJXPuzvz7A20qObr3R+w38IJTDwc9UQKzkx/EqX9CLBMG+
         GEvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222681; x=1796827481;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=;
        b=NZTtYj43a8V826s6D+6UKcUmccQACQpFqAJdeoBmJqGzSWNDMe/6dD+gWLe4ykkxl3
         Fh5cX9JUpY66zAZpLE2uK0uhGOLCY7/qJSaf24LBJlyEawmB6rYWFMS15Lo9Lbnhl7W7
         mGloHGBwPVzxw5WZML3jpIBfHnmJerg6kAWZyRr/EosFpXGhY8897snD5X0z0ZkHm2VX
         2pA98CL3d67yQVlWrF2w9B4YsFtiVp3i5unJBV3LgNIQoItWv2uPXKwe1Rm84amIbLCV
         1lD/+CD7V0itYschalXQXv9VshNF6pRUeT/Az/kBmku3HZ52IvTGxs0bMVLo7geC88fv
         WTmw==
X-Forwarded-Encrypted: i=1; AL+hErFi5Mrn7PQpu3yVgs9fQ7QnQzvit1UKuwdzxkQamsnxKxxum2VuqQ69xGC0oSSApHoDa7AmHt6V9L14@vger.kernel.org
X-Gm-Message-State: APuU4Z8x66VNBxbGdPjF8M4j378GT9RJTOot4CUxw9B0oYzRCazG1eSA
	O7H/MJgIfCpBbRT9UmBVmOWraWm0gy9Axa4usIOs3M+YYMRv+OkEpb1fbJgrZAf72nfdIlDovXk
	IbB5IjDGvi6RMui6WpTPCz1tiwCnV8czQeLZlaMm/+lD/yn5qb3I/WCTqZH6KWkjd
X-Gm-Gg: AZFdTZej5K0kloAwaKGEWeUQH89cB4tw/XrN8RaE4Xl43JWjezWTDRCSYhcPW8RhyG8
	47cBffv0XSZ9SCeeMVJFiHMCH5WMzwFmRMlxRKZT2eOaFQF5rZhVHMVVQWVpMHn2uw9/0FiLQP8
	zwaZ045uZ4S/FLjV+6FCzuKDVXHVzZdfnTykIoVikjnLUx698spaoNqQXgciUfkNV2DW/LottC0
	vbbjKYN7JB1A9SwE8OfF2olMeV5ejqvTb6JgYuTMwKWcBOGW1AiozHVNZQ4xMnifWmf0V5in3nq
	7gy19dq5nu6n4FpgXHqtDhT5gjONTPn5eceX/kb//SK8Wg8MW4FiqInCD1jb4BD63IfM70r8jdP
	b2UX8erPqfGzhAXo1xfYc2OOd7h2WKYJbMwLTXBPijqzU62h5cL7miIQGmUo/959OjdykeA==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr32888837e0c.3.1796222681321;
        Wed, 02 Dec 2026 06:44:41 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr32888799e0c.3.1796222680747;
        Wed, 02 Dec 2026 06:44:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm849412366b.47.2026.12.02.06.44.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:44:40 -0800 (PST)
Message-ID: <4789523e-5b65-49ea-80b6-e485fa10c685@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:44:38 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX4AschNBzfXQX
 3SvV+LSYl+hwgkfh8hLKnRmycqyCXHn2LAw6UMcpHvBtuUkFQMFEYIEM0b2e0K2nqxumKb/93yn
 MHCUyaqntxQ38fxuVSu7SWMfMudh36E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX+f7j5PMz9tqQ
 1MI4KySGtEAdcYlwnFoaIHTX0Tv3+NAOljhCCa7FEZzv0HlMc4IUC8/uHr7S/GkUki6yuXwCcAE
 51TeCTs2gub8pSZ62pVu6KHPtkcfI+dsYq4rirIbfXB3MgiHmDuyxj4zUjVYPjZ63gfxxqj9VQi
 bzjNp/ZnI95p/fWoUDNLZY324pst+fS3KHB446PrDnAUOgxfcRI8V7mwm+pDPPetvOSAJCOKOtI
 UbTKVifmEfGHrATKrLfBAkM1Pvi+pMpiJq+lc+6uY+QI5eYk9IP8i7QRO1OJ2EOqJ22j6FlJEtO
 o9BXNqZHAcYOxLxtpz5xRKvXP5OYj5HzE4lgspBSAYRQTVXhgOT/4W+6aXNoavtRTL3Hz263y5B
 fJPFtvgvgVBN21AkAmFpMu8bCJR4uifUc9LgCxtLjBCqGRroDlqR02Fr11EVjG97kehgDpbrUtK
 SDSwpZ1prmupaqazVSw==
X-Proofpoint-GUID: cdi6K8pmthYDhS3x24sJRZlKDvHzfyX6
X-Proofpoint-ORIG-GUID: cdi6K8pmthYDhS3x24sJRZlKDvHzfyX6
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b102eda cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=G7WNpuDq-IFSHzVXpnkA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:

[...]

> +			cluster_c4: cluster-c4 {

This is a CPU state, let's reuse nord's label here

Konrad
