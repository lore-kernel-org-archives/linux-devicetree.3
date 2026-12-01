Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135905;
	b=dTQuUIzRWZ4Az16ZPAVFToJHN1rUbCzNCLOZnPQbSVIpMaZufWbaYWfgj67mebJkHEPc
	 KwtZe+vMl8rx3CRFm0oq3CoaDlJBrtzaTRhTK2Ea9LNynTWJ3ZFP1no74HlbGY7uLHKa1
	 QsMOqrCeE1+hdSOz7Z0D3TexBR/k5aYwBvWkOw9q/NhtN34G5/hblz/7Nq61olcNqV/ii
	 gLMbUNszbpk10pkhoZGc8gulPY+AEjDMHN6q5ut8AX/IstOtmKWAYESS/wTYk9dqBSZXd
	 VREEICFrxBYOM8bIB6WdhzPtZWKOVSwL2YMr6yEKiN/hYfU/jv4Q7FEzpgEUIvezT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=;
	b=xwPlanwRAr1Wn4oP8WC+jmBAf7AnVWQ3j0Z2Fkwrv/eZC5hB/3lfC1N8EURZxTogzdUm
	 NjLC5JilEXaHk6iVo4JubpM1vzzhQeTJ47DkAW4SZk5jbJUolv2Hi/ce1PcBZosKCDHNr
	 x5ErXcEmrAkBMXwzRijvKb1/x+xpDVCywU+Ga514dx9tBAKMbI3XjC0Xs34awM2bft5Gd
	 iHTCl6VWT8VwbUhS8g+NVyhl1CKR4Az69/qO8FDiMXlYwCEDHMqIbylOvVqqUmR7m2WhA
	 r+4IeHg+843+QPqQ6sZSnW+Scp4ozPB6sPGTqRlHxYrsYicGDKek1CZzlTNCzmID0Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjA8osEf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIOZ8pss;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1FE606A32D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjA8osEf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIOZ8pss
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1WVI1826093
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 14:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=; b=YjA8osEfkaaOlqmV
	RfkuIYRmuRXQGaCFUbWhrO2uivrDgF4SOluWWNAz1jrLSGBlRnRARzaWrjIScHH5
	jMewUVCSUqFFzGc1d3YvTWenDe3n38d6B9qka1tWkcNkMrvbvU0LkDaUC5gZC0SE
	lhWLe48mLJ7Z3NInHP2O4njdqgWYIMAgbN/yENfqQlEUhKKfAd2UJYrOyvnSq74l
	/FK5YEqluo1h5ygxNgiHJxCX2orZNIyLUB4J5hZl/tgotEVGNhwIrG24gH6EcxKP
	2EolPlOfI3WCtaaA8GWGn7XEbmQnw/8yBLBydTtkZ+3cK0JzZCEzUm8ILwRp4yE2
	ZmpBeg==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tae6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 14:38:23 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4a78d710886so1824445fac.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135902; x=1796740702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=;
        b=ZIOZ8psss76NKQe8xY7m1SSlQLLBxrK+du1Gm8IefK2axITOjwEinoHtuZ8jxk+iii
         ah8GDEc6O3R/7fwXzhNzHg7t1PyEKyQ9DCFXmXNheBKILsoCErqUE3NEbEQdaMVKvV/W
         BuiM8RTM1HCCi+LyFcYTyYO1y5TlhTOr6Vq4PC0HIktC7LHIdiPgteDg0rjBdZhqKX3l
         xU00oPdpsDTkTwfNBASJ8Hrl3roXY4em3SrKmmJ285JGvrfpL1cyxegUQn/qtbA+idFf
         rxQSmAQsVnlsUJirY0v3kU8j11YlbmVJWwhZL/nEwZP29UolFDzVbhZHt+UihtaOtuvP
         xaCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135902; x=1796740702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=;
        b=cDTiwFuacjTrU4/25UuO5Ux/5nxd8KW+g857O883EjSYPnrh+LTTUrrK2a2LWBJQyd
         tEAlUiX82953AuRAiEv3/JGcWUAreEewWKHR4QFQcxwtuDbsBdtAW5OEOaMFdyb89GOI
         h9uc2Rd8wnZkKWK7WgIuwx+Zb3GFL0I3nVrymqNkXNAT+zYOJYzFeTDzV1nPzjKuT72S
         F7xQ/xlhoDxLeKvp0LFmnOI75saXD0M7bIsh/jT6SmYAKQGbirW3Lc49yzeolhNkdRau
         +atO6EfKfepk4Z/IYikwTt3JxgiXsYaRI4T5RkrylmWrS8u0XVIPZvSj6cqY7UNCgiEp
         banQ==
X-Forwarded-Encrypted: i=1; AL+hErFjrCV0PKw5EMemhsqMEFyRp7DdS2F/dSZcehmdgXSUiMFo6+o4xmvdAEpOk3GNWADvK5WQpqJhb9oa@vger.kernel.org
X-Gm-Message-State: APuU4Z/vCS5S8YulnFg8369DpedZiYktEDW+/GnCE1eF9LVc9hx1Cvx9
	Bx9G5WOrME3lZUFaE0aK1HRyrEJc72z9C8goDHCKLs/OeqSnTrx8KJPpXU2y4NClkzIjQgvuiuk
	YCwpi87mHeaoeT+k8jASWlrqLDT9BCQ7zypNXjh81fgjW4ZM4a+cObQ9cGVlIqamc
X-Gm-Gg: AZFdTZdWXW92B8veoG5NwpbMuqTA+NQLiOu+cg4FY5HRy+ubZ8UbYxhV/n4edIuWaVi
	zzB7cUj+3cpVgB0iaQ19V6EQdGq49zjjlwxfYhX331vhr9rgFjvdPbaTEm6DMMb45LolTyvSzc3
	2QSkIGBCUpqgFxf7095FT/f6UZeFAGmZGtzHaR99uFCnQBfjBiETNNefAPA41fnFLUFOR8hYUyr
	P13jBSWvSe36/j5w1rJARErX0D3jkgY4GSkjhehlCu7SXyiK+CCpjGw8EdQTRB33F1iabd0nQia
	andOavqIRLRz0oNNne21MkYvI6g/OoLeDbJWq4UNPbiQYa/GfGFIZpdzqQSeUrc9c7TsWdqEc/D
	ltp/cZXTi4CELgC2xd0QDOBjtc1jkfB1e6l58CCbntdGD8D01tBQsm8+SzmM4P0aqCa4ocA==
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr55771937b6e.6.1796135901753;
        Tue, 01 Dec 2026 06:38:21 -0800 (PST)
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr55771891b6e.6.1796135901311;
        Tue, 01 Dec 2026 06:38:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370cc257sm14579419a12.13.2026.12.01.06.38.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:38:19 -0800 (PST)
Message-ID: <538a0292-2475-4196-9994-91c56c9c4fab@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:38:17 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX2z3jXigVf6AV
 gAwoH8dsuAvjjA4Ie1qGupZWelS0tj6ZvEjgFIlpF2h1zod4yIhoT6eUn84WVygPkNL/p15RGjc
 Fa+yrzpDpekKv2b2laSJH61cwYKFUGV43JD3xuGwHNjYsfghgKkfigxZKiZBRCwU2kweCeV7WS+
 qVVG6fFc/46rJMVNYolWHvtqozNd3nIR8Z+x6hS+GEU2ExiN8vm1lyZ++eoxIQSbAhSJqm2fFrm
 T2ZcBMf+xtgdU/QCl+TWjVTeC3614jbyKd6YUusKt/NQCaxxJz+eAcMQ8s04uq6BH9GXoJCVodg
 NEMFvdEfdGAZvc1LefUIcQpDYCoDXKmHKb3YM6Vt9HOgGYDnzUZGNXZWv9Bo4pAiEyvgv+jOMMJ
 KBo4gLmCdbe8fjwpsDLnab1XIycGW4HZK8tU5ku/83FJRMvlXccoxLerajlfSXTlVA0iY4w4dSN
 XOcouo0rF+bFU+Tpzxw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0edbdf cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=0w4e5_f6ADIoa3HIgFEA:9 a=QEXdDO2ut3YA:10
 a=eBU8X_Hb5SQ8N-bgNfv4:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX+ieWtf2aLr2f
 NxsdvSc26M10FQAXLPPpj59TW6O9z64xtSkQRGrz1JNlsxvqyOjvCdUpLG/JXEtIjpB+zvj+bvG
 y86cU0+TrrwtYbXzG3E/EYnZYIRH8xc=
X-Proofpoint-GUID: rU4cFZh-spIIL-IUjhX-ybnrFm7h__Gp
X-Proofpoint-ORIG-GUID: rU4cFZh-spIIL-IUjhX-ybnrFm7h__Gp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010058

On 12/1/26 12:09 PM, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Found by manual code review. Since in the current camss driver both
> clocks get the same rate set, I don't expect any changes in behavior.
> 
> Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
