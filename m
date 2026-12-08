Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706555;
	b=t159dqOLuBi4yPMTra7AXJHAv1yRHz6tpe33BXGs+GvF9vWTi3H+bP5m0wZLXPFfpNr+
	 zaJLL9E8LX2ifvC1pjuYz6IEw90IaifKbYlzEFgv7E1WG8M7RuORSbY+C1nVQ9Pm5jx/Y
	 orNz63bhBpCOf2AUKDmWcQTcgdlPjLpG3P5wJ0ufOCcKzAbOoWd3hKqAVKZ5N/rMvEzk3
	 MpLXo9ohKb7MxWs/uWh9L0ckKoHaT7qKzO3LqXocSG0mpduhGYJ2N24gl4BXjutm8A2qx
	 P+oygy37dOuoWAGmmEEwm62ZFqFxrIBuerWD8eBjwXb+gH8/2XOFv8IpxgJCbyhFE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
	b=HBlM8oJgVUcKKlSZMk6hpZLvSLE4EEV8J6D9SQuw9AipkM8PkqI+V1260sO2nVcTS/ml
	 A18LShQ9FjNy9wipbIaey0/LVbyDXXmA987OJjTn8a/eE6aKNkdahYjlQ/tHbB1UWx/eC
	 AIaD3yQK42daMoSDKf6veN39sqE8TEzY/DOcnKHl2QEqf6DtZTc2rviGcU0J2FYXt551E
	 i1thAdBsNLkKnmyjXWliMFXYIqlVmdOnLNS49Cq+NWHwbrvP0DFlvUJG34uULQwwOCELN
	 N9sfVKusv4KFS0C9/NGVszOs5gXqPV2wwy80Bx9CyiaS8i3HZzX05c6P5pZXzIv8VXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15D1606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 05:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15D1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDRcD3223184
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 05:09:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=; b=LCB6TLGTWPCmY9ST
	5TRKU5JI/x10/i8qQ8yFuICmmNYZ2whT34QImpbhjST5WEEB0hzLzb8kFLeiH0Vh
	pnD8YvhvyG+1rV7hwAjaAneXgkdsa6a3dahXy6gA/EIjwpkOerf06R3AE6NEkg+m
	k+pgLf1iJEF+uAy3QHnXK4XpBOWFaTFVfQ3SI/KwpkEW1d80BF+9V6ILHGMZhEkM
	FPLqcoDN60le6q/rAgAIXNhhXIOhnCNDBvetozgjbL1y8H1LK9f9ugSHDkRDbNaE
	8O4u/z9r9ahpgcoOizltFkfM8BQ4i6GWRvYgFZJbw5acA4B7VkCfc90A1KzNNrT8
	6uNNrg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsm9yr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:09:13 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so5043244a91.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 21:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796706553; x=1797311353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=Y7JJOYbbHy3VnmO+rNnvV853Kz8wzKsHDwWMcrZOvTsGujeO6G6rwF0h3ZTqlYl4pm
         BZFxNeMYDQFN+CkRiogxTPP72+uDJVJi68JAYaFqiL3UItrcjwk2aLSO84TamSisxQ64
         wVsfisi3pQ/WWvrf0GNT80glYt3RzG7Cw4mwoAYNuBtcApwiavuSrcowqmYIrsQjXVvx
         aaJuPbxgm9Vs5w5Nz5PJEHkyqt5MBypSwEdvpKxmuNr78O3ZuchXc+CRpjuLVyWggxSk
         6w5qn+wMzoO76b1GRR/XmeMNO9NVJ8wqFBuzYTUgdyDSOggKZzto46O98ZYt9msdNYPj
         X3gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706553; x=1797311353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=IM/ig3LT4V9/1JEK5iO9OMLrX9Uegj0m8zgQZCj1+V1IWL3MkSw3RQXjkTG52zG9xa
         i/T+EURu2gdBWFbZXFQUL/iVifapbDd9hGGV3M2SVmU/ZT1LFxbk4e6ng5pS92Y7/Oaw
         3DNJqr3uVaBb/veljDOYnayrOeseBKJMoYurwum/GlqI9ns9haggzOAjcb6UAZUiXzva
         Ii6dLl9ifd3XllpapPxGOD4Vj9gNgLgpGJw2Q3LVLOEoiPVEsXM1xXsDcoTDKT5n2Hud
         lWerrU28DGHlbcuATIiM/aHacjm7mMtumMwIxLeiXHflYDYIQlb9LvcRA9OHFBzjA0hh
         Sv1A==
X-Forwarded-Encrypted: i=1; AL+hErH4XNIltuRI3xGorwaaLZY55vUVwqN/gQ12bWrtz6ErG4loX+b/j7HsP0Q0OFCaQ7x3QLb1v8HgEGbO@vger.kernel.org
X-Gm-Message-State: AB4q+uEExG+A7eIK6WMeJl+Cl+rbgp0Whb/y/eP30NW9re/a0ofeJT8F
	4/H3EWIXvp7u9U9I/83j/GNe6S5qiRWr9IkUaN3V87gzrYWt77+oIitpsA9poyMNdezewcSrdMa
	hc9QZqiCTMibsFEUWiiiXaQZMAxXJnjfIGpbSBaU0d28T/suD+MkdyDsuaId7FMdf
X-Gm-Gg: AZFdTZeoejZ9Abe8JtUepVylCwem6Umg7HmyxF+opNQy/WUe3X5nI/7++tsFaW62AqW
	vr83XSzhZu+MpXQ6MO/HRomEdjndw8Ij7QciYI2bvO+xWldybmvtn+IE7SScQjIwGDv9ADV1B6F
	lQWk3K5rxhFI/e1EjGdCOQSm+HkaDC+Ajzu/8LCpPui+V7dAR1j0y1ZuMGSoeE2DpKtXVn7nsD1
	UviIjJasODOe2seU31ecKHfheRFiu+GPSDgSu12nCK3wckc805IQ/aWqI0Ef0W5YSfWZnKLM787
	JVmG/MI62pg17F4S+Bglv1VhGlMB4RC//WalMKuXdwWoBuaG0OP7oEl6i+h7znSCQdsJOzQNCaq
	l6VEAfBN0QWbfjmFdoKN4fSwC4Atrt4Gfvdrnl+iLVknVK2FlagzQ0FSNfLtwSTyM/vAl
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951125a91.10.1796706553355;
        Mon, 07 Dec 2026 21:09:13 -0800 (PST)
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951089a91.10.1796706552870;
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Received: from [10.235.8.108] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd21117sm2213416a91.8.2026.12.07.21.09.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Message-ID: <32e51ae4-3c60-4be5-aa01-c8b69abd5b4d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:09:05 +0800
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
Subject: Re: [PATCH v2 1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset
 entries
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
 <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX8NeSJ8B7OxYT
 wdAKafdyvRFg1BcPRk0iW3VbBTzh0MWbJSGAj/JysviOxVgCrppIeVUzEKcvbtziYhC8ywmACPy
 D3efClx95Xza6mx5HCECoDRcFyOXUi8=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b1790fa cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=J7oy1vuObNtVuxo7EB8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: mhsxQOlX-v9oH6w-W9A9R64TEJ_bjWOC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX5PLMQrUgFib1
 vEQ9XElDiNo1LVjKey4aAWd0izrc4pAbgkvtL1RQXFNhPYrlD9H0Z/qkKHVrBixoqjla/QF/DKe
 4z4BbuHC9Lnbrn14uKWpYjFCOyXaoGYrgRqLbA75aOIGbeQ1tt41cjO8Qv7uM260zjUvrQP+ARF
 y4x2DTj3hd7NGZ3yXESj/CsqYSkaArnk76gGxJubRo0JxRthtsISkYWeNwgx/GdJPfiFLftqpfJ
 3lxRuTWc7eYc9BrhLJIwFM/ffIIsQ40t9PZonFGTDim6AeV3LdBoTtYOIIjPXM1teEX+KYc88S0
 O5uveplqmsU5SmUJPpH9Nm5W7hFvfAS7PvHcGfXd27n8wBFoW2Y+YwsT42gCmad3YyGQay24RlP
 zftbguT24T5ZE7i1EjsscI+3Ul69Nfm+NNWNkanRgDCM0VtUj+R3GafumtSt7TlOtzmxEgZNn0B
 C7wtdcaNTtfptxn375A==
X-Proofpoint-GUID: mhsxQOlX-v9oH6w-W9A9R64TEJ_bjWOC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080020



On 12/8/2026 12:48 PM, Kathiravan Thirumoorthy wrote:
> Add reset entries for the UNIPHY0, UNIPHY1, and UNIPHY2 XPCS blocks.
> These resets are required by the NSS block for proper operation.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-ipq5210.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
> index 76adfa8bf2ad..d15bcfff1759 100644
> --- a/drivers/clk/qcom/gcc-ipq5210.c
> +++ b/drivers/clk/qcom/gcc-ipq5210.c
> @@ -2601,6 +2601,9 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
>  	[GCC_USB3PHY_0_PHY_BCR] = { 0x2c070 },
>  	[GCC_USB_BCR] = { 0x2c000 },
>  	[GCC_QDSS_BCR] = { 0x2d000 },
> +	[GCC_UNIPHY0_XPCS_ARES] = { 0x17050, 2 },
> +	[GCC_UNIPHY1_XPCS_ARES] = { 0x17060, 2 },
> +	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
>  };
>  
>  static const struct of_device_id gcc_ipq5210_match_table[] = {
> 

Reviewed-by: Luo Jie <jie.luo@oss.qualcomm.com>
