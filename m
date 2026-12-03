Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300312;
	b=Yhy0CF+nuI/mtNkrQ2BSSVhJta3zFnrwceK1ZNFJgqIC87di08IO4ZUKZvRs48IW6agn
	 7I1nt+coCgYWGs2p3wSV6qTqzkCQv97r/B+LCwttCjkq2VCR1ZGcRRHwkMi+cnFsB3B3V
	 IuRbQGp+3gLPF5nTSm9gtJrmqHIWmaX5BYZObRBAKV8yhRNEOVWxI34U6tayqp0XjUQWh
	 retyku3ZuTKIvUMQinFmf75T1UpEtzvewX+OjcIGJxTNT0Wu+21c/S/ComtnkYPA6MvJB
	 C5qHzV2P2iZkDuhsLWzNqv5/+PjcjEBnOIB5SMrJnjpaFlyWB/rOoaVExoGf0OFF5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=;
	b=lCiigTBEtISzGDiYV3wBs2ceiqLlsBZmvRUpBfsHl3Pf+C0rp23qbNmUiiKH0MuvY565
	 NngtW1MQ0v9Ut9Jq4FkedaciEEYO8hp4cBm4WjL+Ch4RKUJufM+hG1h49ojsRqcxNGK/5
	 Z1xrgOno7VE2WwAjB4U2ONOIcViNUIQt/M9rHnlqSYfM0Llu6dxbjI50n6y0kzO5ecQnX
	 77HEvcmlid2TkcnIvV+1CpEBvJ5jsaRwp7dfoXCUyd41HgraV4QSDdv5SDB0VaGrSZ1tI
	 fufLgKU8nXtUaw0ZLkn586iDVI3QB5GZwWXryM4dtoQA/uj/qCXxULpNMxbKuPBalRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOV6cezB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WUCu/aq0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3138606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3138606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOV6cezB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUCu/aq0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGC1d1683744
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:18:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=; b=jOV6cezBRcBozfZ+
	XzQIxUNoc/3bAK9P7rPYZyrIWJLF3e8t+KjmCA7/5mhCA9vkoJWrx5YL/C90qxIW
	Vt5u/NY9KUOX2ICy4P2/OumU4NAT7QjtGN/eDrMJeyI4EQzy5vIxSL9pAfGyRUeJ
	UC1l9gHmorFpMe1IxNXaPWARFETKczcoxvTs/LMXhkGgge1CrPUZxY8O7GfswqQc
	l+0m465gPw02yh+lBHcNyoSGqmk9XaAXqvkASVb0JdYy+CdDCUtJFWqynPhHrUsv
	HhGodg3vYVXx4b59Ny1ewwpbBXaSbxpuMk14VelhsTS97SXQHSz2O3SzvsFPEpZ3
	NG/a+g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durh9f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:18:30 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949664eec1fso202929585a.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300310; x=1796905110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=;
        b=WUCu/aq0UfHZmFwRIeCBYrSRnvkaSOSXIb8alVxTJTmEEo0c1Q0+bJnZAe2GLruYaM
         vBCLkj7PJjw6ozoeOGL/QnxJq4KHhTp3uY7b0xpjlyvR+OKC+ZQWTUvuUZSOkytzZrrx
         4m092j0uPPMyjNeoUVv6PkxXQmfOtaHQekEyYa1b4bVqnAZf/8Mt9E2m8B58xl2stZ9k
         7HuRXDMT8Bue+h642rmN9cjq66hiU9UJofg8LwU1f+jFhsgFB2LqEDkYIZkawJzq5RYI
         fwexuajnpGecdBGrqC0y6f5l6b4HI56Bwzrlr+RCKqzXoKYb2HbCOUQ7EgLlN0c5p9e/
         ukCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300310; x=1796905110;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=;
        b=VXinaXq1Knc85RYn2JzD6XOgl67Cd8kqBgwY0ocXDma1o4oqUtLHW1XhZKlG8gXYHM
         aqHXTzUuRNMkDfh5sS1kcO4fTTCx2qNMb/WEde3cC0ZAItTLOF4/mSWFPxjTJZmPrPaL
         Fx5jBncmpxTTdF1QI73XHDX8QFEbaDYgCAlBdgkFY+0hELYL7GziQ7AvVwE2I+FjAyaS
         +d/73sYO5SQq3JuH0x6/gkGDk939JZsJbd9heAPxD5qBkcx+RTC3zg1uho1D2IAyTBd8
         Kxidpc38V1DhCV1M9psvFl8FwXB3PLglFEk2tjtojriUXUKDkWe1PcTp5Ufu+x8cPR+S
         omKg==
X-Forwarded-Encrypted: i=1; AL+hErHEmZms36Igaru0p0KWFboqbNfWBVZFDdKdn4/j9pRO58Mt8eqGjWfrQN8WI6ep43Q0NQQnVFDJiATA@vger.kernel.org
X-Gm-Message-State: APuU4Z8+Ty4aeM52ZhILK6FXtO9btCvg0rogTRHiYr+w2RMxQq5J75bA
	PNzsloAKy6+jIvierhygPKeTd2BGXxLXlL5Z19Ovi0Ciog/1nkfzYuLaN4jn9DHdFfYzdc5KHZW
	fBOSHQ6aBJiakUeTtWiAocWY/LfHdpyUVWalk3SU87TZcEGlEvsGerkUPZdv+UNtl3c8ihqnc
X-Gm-Gg: AZFdTZd0+sb39qFXG8Y9FdqH2KQXJDMs6Tob1738tifgCgZeo1pnbmvVjqWh+oUOhH1
	Uu6JsRJLMFedNLnUBiVQNB2inNVaMG+IsGJs6IhirZK3SbkAWctDefh4cRBO5c/VJ+2kO+qX8Yd
	3yXWBN31iUDXAh5poFoSRVOfGg8AGIXsVTvrdguPGVzbEbgpGNqfo57Tdyndb/zLN/BRxpPiWuG
	wPudo2PNvbo1gWwGL1kDWC4VDKnVLko7oIlEnoUF2NZRvIKYqsdC722f/DOdSRJl1VxJutkVB5d
	Ki+xGqckaIa48wJJTIMXoKtzHqO1ZC6zkCJEGL+uUt7XfgTSv4IKmaWB+Q0Ag2qOo6ERssRzUUV
	FHZy1NBqbzaIkvbviWafq3cRu74Pu4F4TUTMaYpQLBPp8G+TloxLyJoX9qoHAPlihTVBjKg==
X-Received: by 2002:a05:620a:6a07:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-94a746e25c5mr213206385a.4.1796300309977;
        Thu, 03 Dec 2026 04:18:29 -0800 (PST)
X-Received: by 2002:a05:620a:6a07:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-94a746e25c5mr213203985a.4.1796300309612;
        Thu, 03 Dec 2026 04:18:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1462800466b.29.2026.12.03.04.18.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:18:28 -0800 (PST)
Message-ID: <cca1f132-78b8-41d1-a2b0-92a4a185dea1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:18:27 +0100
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-e919ed1643c1@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XxHQLBzexhIuY8lafHlrzAYIPep1h6kE
X-Proofpoint-ORIG-GUID: XxHQLBzexhIuY8lafHlrzAYIPep1h6kE
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b115e16 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=eaespEtqatY_W6lmoGsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX4+iexjMb7PSD
 VC2t8ascb/r9OxGJoKmj3G7Qjdt+oMMG5ejPTt1rdQEZiXjTIaN755ptY6zM8R86V9mEVMUybcL
 BJACwFEO2QkV6lciqJDDrNysQvYzWkJpXKdHJEzB7jaPTD3GasBaOOHC+KetAsnVZZs6Ni0Pybr
 9ancT3WoXIWO5BNCQ6oLZdH7dD78muj/mOaPGHan7l6/CUfK+XA18wlTGZx515BgEZdV7cQ2/7E
 +W958c8ze5DIZj3upHn+0AETH86GMtEtXbz2T0j6SE9AezuPNAueXruHyqzoiH+Bcw1oZOnh2K9
 5IouRdJhiJedJ4lljkrKUM+5PDVhfWzpyWPRho65mXFcK7DzQbxJkNynCicO/wqfCejuaQ+jJ0o
 Tb5BSs88TPYpQVNWAJpYKBgVA+gVIaCq21O/RwCZmXZQWsN3Xvm9FqX68sc3xs6JflII158AS5A
 Qje/TYplvJ51bzePcLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX0+D8FmkfYM5c
 4xICv+a3t7QBSBCTFfmUd93aPOoViR9T7FRHRp+reIOaQaprirILOuNqta/W98Fh0gM4HntwTiO
 VQStjjY/n4BODTNN1EKePq6I98nKMVg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/26/26 3:10 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the disabled IPA v4.1 (ipa@1e40000) SoC node to sc8180x.dtsi with
> its register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states, and
> IMEM sram reference so board devicetrees can enable IPA with their
> board-specific firmware and reserved memory region.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Actually please also incorporate

2279111cca4b ("arm64: dts: qcom: kodiak: consolidate IPA properties")

Konrad
