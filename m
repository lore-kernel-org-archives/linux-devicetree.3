Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320621;
	b=LCYBWpDPiy2YxPiFJwdgs84lufSO38oI7J9qt8Pa9bsK6BrgacUgk6KlYCplqqfSQ/bO
	 +uDTWq2WTAcj0/dXqUUtxO2UJlFrYCdlx/nK2qMRpRqDTTUWVQF4kM4euVPD+oc9hpdEr
	 BuS2s1F/D2g0rXhfXCRqwaKnCvfiAQMnuUvS24CggOuJ23M8eY0jZ5kClg0Q7bRGcDFwh
	 4Yn2Wontr79OgH9hcvg40qB/XnznuDNR+Q96ol2G0KmEHkUNuWIddbTyZfJukkLBO1MST
	 COvp+t/1BsS4p/XuA42B8FGcUt2txwQTgzvjv9j/hylFWZwVk3vQOmxkXm+tWbwmO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320621;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
	b=j9deBX1PqbV2YbzS1htd4eI+ssWsO6FKys1S4iOY4TYd1AOFYYEX7OtQZ6Kb2Ksjp7Uy
	 HH9MeA9kQmklnPEydiAg7J/ZP18BlC0rJjAXTdNqjjrxS5txNawWEpvTU93L5Dze7UEAQ
	 Fpu8qn+I64PivFSWiqnoVzCFe+SPP0DqFSxN7S90cTX6bKC7E04/uXKdphCN2FRjKEnpq
	 uhHYXsIXq/N0KKbdyS18twTmidBuyuZMPNMK8QLwZt/Gc7vzFm6o1yrSrmgK4B/M7HQ1l
	 VNwE3VahDV7j6AaVhDfcLmEEAG5nG8lQgmWkeEj0erSdq4djnzKDVR1UV9wNv5XoYxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULMsK7ia;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hDgDj/Rp";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97F2606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULMsK7ia;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDgDj/Rp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GHho2763029
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:43:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=; b=ULMsK7ia9gh9XngL
	xdJnirwgWp0ioogdCZmw6/MUZ9L6hcldyDqnMsHPtUYhK4ef7l5/I4cLRIUz3hu7
	J3FY1fXWfyd7iQnDe2LiWLUAPSVszmwnafmp6d9aFOpl79c7htCKIlFwhj0jFKjg
	MA3ogi86KgFAgpXAdcZBTtN4oHLNC4BUx6Ipk//59wZhLdM691mfZwMsgWY64CsT
	pft0j1+gaN458wQGj1awSjiLZWqCkxh5BVTZPQ9q/G4GPOEVKmE9ZsoAx7tmHNxr
	EcSBtY7N6U8NuXaQbUPXy4uWgq9hnEIxsAt3HmEUaZyVpFv5OqmBnffKLjgRiDl2
	9QcX+A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa039-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:43:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so501073a91.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320619; x=1797925419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
        b=hDgDj/RpDLxCEqRYbDVCWhrvny0M9l5DkImuFwAFiQhc1zgjWquucIyB5DqA53vfeK
         kO7I9hY09gEeqiCK0RvRnNnbD3IPq9kKmGmjO7yI3X+Jk8C0gSpNKQHNu4EO0jTn/mvy
         POVUVboTvoogiDCgliRLqkDHPLPa/3ZEMcgDG7k884FBEfyl0EXrfcnFOttM8yrd9ZW+
         7p62xzTH5I9tpaJBG4YBNgAvC4AhiNThv8VzkaL7spdrO4GMqnoNYsOJnEaKOathoFd/
         hHBujxicvjhrwgrqDxCkyIBGt8lUsY3xbex8Uj98L3+uLKDZpLD32OVeHlKs8cTYHdRw
         Jpgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320619; x=1797925419;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
        b=a82uXf3OlrruPQxlKz+if+/dGZ2kkLVHRs45EoUcjgZJrgc02To+lcw02hGzAQj/g9
         qG4E41VOSPMOLeps1hfx/gti7mf8X9MBgHd0OG5tYVlwp4xNA7nlgLSYfKE+j1pQZcp7
         86HSIW2JhbM+IO0Y5pujTCu01/jYI0Ibm3PrrM071YJJv4QDlXRThV4YYSFziAaeNdpw
         ETam0SG4tYCZDimYfPCLF87zPDjzsr/9qHdHMKQmZT7bi/jXC+czqiFLDXv5j3409yAB
         UslQKNRR0cM3NEmMNGUhIRDf+Siy7VqPIu624v1Kk2v1M0P80P9IgWKtzCYMpBBQVsBN
         2neg==
X-Forwarded-Encrypted: i=1; AL+hErE7iR9np1KDJSHL1WpL5GMyDxGNRiacFn1hgu8WJVCaZm7UmhYRQJZKFHNp2QZQ8ZT4mmxs7nAmM/WJ@vger.kernel.org
X-Gm-Message-State: AB4q+uF2cpYYHTlpSs34r3CYRBaxQv1TmRi2fBWj7oSlBe7NiOQbC7JH
	mVAcIb+dqQ5BMI69Nwbj5/Cq9Z/5UY3Det5SNnZ82RJtyZ/e2eSLPRZ4JWQuW6J0041VJoaXbV5
	4GYvihbAPcaC9+7VO65bg8duwEimtizLckG7Ec6Odkra+DTn/I61UndkDYdSQuIECXrRhOxpG
X-Gm-Gg: AZFdTZd67iqidrWlDduVMSgQa6nXGx+gsbheyOixi/wE1rmmtOU+N9Yz/A1+jz2MQR+
	xAGvwxRTW+KZdQVobZd8RknpjddvJX8ddDDVmEgGmM+PTbJKShchM0i5OkyA/eJhaA8mm7NK0GF
	Sa9B1yB4ENG/rvQt/uo2MPEX2FT7QmaxtwzpRTgqgAVRxOfklki/X5IrTpf0LacTEPyTaLmBiev
	Yan0GNu1cxINyI3mhRsOv2nG+aZRnr0pAhCKH2pNuPOEHGcq3zDYPd3TJpzd/3jZ+VWQPC7AXFf
	/e2RmESKt7hjSQ5EERYOiIp/MpjGoCCj7yZ7+ogEup4n4xmVWWJ3+DDbWnK8iQ6KsVxX1eFUASO
	gVQgL19c93CKieyYRdcycDf8a7JfIkCCUO0Cq2YM9cCiANuYWeAb6AXEjRQkKRepsXWBCAMgH6+
	U7SmVNhupIA3Wv
X-Received: by 2002:a17:90b:5386:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b931b15db4mr1341531a91.32.1797320618666;
        Mon, 14 Dec 2026 23:43:38 -0800 (PST)
X-Received: by 2002:a17:90b:5386:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b931b15db4mr1341517a91.32.1797320618193;
        Mon, 14 Dec 2026 23:43:38 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm12939283a91.0.2026.12.14.23.43.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:43:37 -0800 (PST)
Message-ID: <a0dabf41-db38-4506-9bbd-708828f01aaa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:13:33 +0530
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
Subject: Re: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg
 values for cdsp
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX4a10dv+p96PC
 545rVVjE8Y4DEDOMk0NQ8RilKdib3PtuTCEw3zJx3ZRlAOM1+ysCH9eBBVsWZ9nk5WY270BpXpF
 SNEhbuvrV9fghl4C7w4wxgH6aB9pfws=
X-Proofpoint-GUID: 2Gw6AvWitEkctDPmGpj2wXn6tSYCn8Pt
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20efab cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r8lwFQxRa0kJsQyWaBYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 2Gw6AvWitEkctDPmGpj2wXn6tSYCn8Pt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX95W5OJgC+Mn9
 p8BDhsBEazbloc7kBLfjBmetijmIOdBlftRcbPeZQcTY52549BfTGkJ676mvt4Rd92ro6aBUEvT
 CTgYt4vzAriJAAMNOsFbkWEkTMX+gbsThAMkU/4TAXmo2aTp/PiL0uTfsWXsnUnyrGmvlUj40Nv
 Skk5fMm+B2yyzSGoB0zhAbpzGAQP1vrw2fteyVzte/oIzWawt4OAupmY+wvI7cy88YCbnTTu3Mj
 NZu5vUbkIeapXYHIHOMfM/5IIEUkDSOrB1RXPVEiPlWYwT9WbFwpT9tNqFhIYfFPWQp9xHbcn6V
 /E2tI5KkZC1DjN0N5I8Dny7FW4zCW9lGPAyKVg6jiycVb9TNKylPU19VXZmdRQFoWGHsv+N58Lk
 jwJsvhkdkDzrFVK2UHViODjCr+oheR3PaQ7Q6wLf/9WuZ7UPSv8jFYcaATgb3yWVUFN3dt5pheW
 g/bQ3WOgBxLae7IKBUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
> compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
> their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.
> 
> Fix the reg values to match the context banks and rename the nodes
> accordingly.
> 
> Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
