Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639732;
	b=3Xu/qCGs/5WZ6BrnvmACfJrNPiF0Mh314y7pL98thV7g8WePxDjDhVZmkP/k2GCvtLfn
	 j+CPVADnkasrqzKm9NF8A03UAEbws1aiGc72tzuKz0dlwVw29U8OPWmoL6QzrRuQAm7e1
	 FhfaoprdNQjxA70qdJO2MYPJIGdGy1kpnN140VAAQadHIwAw84MQMMf2s9jzPx3gFPF65
	 0poRcDBdUVHKIdcdfHM44Cx/ryZT6vvDLId22wxFCOc2FER2ljNSOUwXrfgzI5FshBugt
	 wtO9grem8GO4RhGJW0ligWWkH9zvekyl1QagMU7kAEoZnxOk37De0wJc+zfLBPy8nmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8nYFa+hbE8gzRGbeDWCRGn1UEGa3I1gzMGN3lp5uN7U=;
	b=pevCb9IXShfxBb1RgzlJXJ8FgxW8gsbxGNx+YvPnsG1LhSmbHOdDID8/Z4VPbmh7Sepr
	 5Yi/Q+pEZUZhfiaBbaUiuJLoM37RXtc5yGICGBzY49FXSS54PH5WVAKFzGC2l44Q3Jwhr
	 M3QimR5i1jG6+UJgHLv/iUlRo//vrvfgv1TkjqI9Gxd2X7mJYyGgYtRWoPJrTL5C1dIO/
	 /rtvZ3lUwLnFVDrhCHg0nLITRLZYCtlGPU0VUTvoNw4tqQ62fkaHx7TbOFVUdtRuWXvUt
	 EjYAwm9xuA20RUAxpyFsyLR+9S2V3w3FXxvaxswlGtDzSCtDkp6KuY4ltOYX6s1NOrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H+35lIXS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LdQctjhj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614D3606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H+35lIXS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LdQctjhj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APvH03779381
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:35:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8nYFa+hbE8gzRGbeDWCRGn1UEGa3I1gzMGN3lp5uN7U=; b=H+35lIXSV1Vet824
	eub7X3YBP4vljtFxWVxEdkTVx6bHrn+aNa5FFFlZLN6xuPJihZ88/Pb+56kaGdhr
	tWtEWEa324oi0o4RnAA0W9kJ6lvkmpTCdYEXRy3f7P/W5kHqMAZeYhbYXJCe2zBH
	6fghrbPYMEYlZ392zHGX8bndNVOoFNpEizYPQyIOWoyFeu9O+VPEjOGK7this0+X
	1jcfrkrpEg7E2NpV96amin/IwdoGOVDUIVEcpXWXpI9kjnohAdVhfbnb9C3tqPVh
	gKFMfttWl33cihZ6BFqhMBj1rjchye/WYqvhI6oFsK1NEqT6P1/qNqTOuadQEuit
	ZsVdZg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4y4m7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:35:31 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-920fc1d3ee1so5181516d6.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:35:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639731; x=1797244531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nYFa+hbE8gzRGbeDWCRGn1UEGa3I1gzMGN3lp5uN7U=;
        b=LdQctjhjEpZOZd/ZeRBqOfbt2aNUhu5s5XQtLZDZQHvV3tYtl+z+ixUB2ci/7F10oQ
         RPF/z3AvO4XHDl7dW+UwAHQcddp7q09fVzSkbaxfXLwvfkvmMJR6/VNGvYHBzFut1XGQ
         bIncZUijaNKjYbTPtWHdW8jpGLLjrmMUs3RJZwkT5SHwFCEAfZD5YGJQCUc0jZanQ1jN
         Cpp6B8wR59XDRZ5Ayhhu/WoZX4e/qlYzJ5oVRhYyzX9d6oPVQrbIAacTQeaXeUFrS6Zf
         w4fuacHldZ7Fv2gp5wRvpAmFhajBtjtzaUR1oOU4Y3TVN00cWVEeiBUbcZJ2nn8TtIxs
         +aVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639731; x=1797244531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nYFa+hbE8gzRGbeDWCRGn1UEGa3I1gzMGN3lp5uN7U=;
        b=qy+Gqwj9JY9HOhn6WxjsQTVHOqyGdv6bd1UHQJNa1tcScbun3RbOmdBbN9w/VZz0Vl
         I8KG3N6HeMDI8nxgEWNe18csApIVBIo7BIx+P/gPp5BVxv+BKO0ctYZb3Uz/SIJLKbQC
         P+hnGd+WoeTc0VZoojFN1Vh/IGddf6UIhqcMw3WwVgKkN8E1wnI2BbejAfsoLq3sdQYL
         rS/OGBPVK3CkXMvpPDURoAT6/IIjW/qHHZJRup5+lF38pKh3YrqYnAQe170idUim1uG8
         xgjGEng4R/l2TMfRjdS8tFdQaSrwtOnK4DcDEj/GZDFYf5DioZJpSFu0CAqwXqGb1f7i
         HFMg==
X-Forwarded-Encrypted: i=1; AL+hErGuq/Ot9SoW3EaGCjMK0ZVlm51RI+jWSNJZdRHulHx7VwOz3bTmxgoU9ITPidT6MRwsrGl00DsInZlR@vger.kernel.org
X-Gm-Message-State: AB4q+uFBKZFjetgMSQIjlS2iXLGjAw7sDzgqMgMa33vk54yiSueTxf3F
	aiaQEH1MAgplp82h4EmnDZvKqPD9dBe7PE2AkrAfUwkxyoFwdGuD7HT27rvwPCfo8GY02yODyJP
	Zf//GfsiS1ApCvbE/A7wiA1B/JhwrVsPADH4gqmYl0Zp/8zknQkXOoUItelGKG1j6h46U06sZ
X-Gm-Gg: AZFdTZcJQJv1GkK2DXrHGrp55B1TzLMcnsjfEX4hM0DUN4YvMOabOYI271tehCzKpkt
	zhAYTCXdAk83RUbJ0V3VxE2xZaPaS4I/kjSFB/TSByXvPW9d4iS8lUbGjMTk0TXEVDmcUJNMd3M
	bSlT9pTSJROEbTgEvMj9Acgv957SCWbQ/U/xKqTexmBvc+Z5IunmDLVWqhZH8iCcV0uUXefRzIG
	Cbn+blajRX4F6D89XX8Y2E2AFa8L71tZgEYcTlVHTpj30wC4q15BaNvyJJV8kW7gYki4ugJ3trL
	qp3MjLJBONbA3JZvZualBR52RS3lZqNUnET60UIfcWg2nt7Cq7ftemzDmRj6YsYiyLAkNPcB2uA
	tf9bulgeZHNZ9ZSwEfNu0Ax/d6rSBCReUOTSzJbiSp8P3ijJWbttmE0X+SxbuQaX86a0GVA==
X-Received: by 2002:a05:6214:5a0b:b0:921:c39c:45a4 with SMTP id 6a1803df08f44-921efcbd43emr147589606d6.2.1796639730843;
        Mon, 07 Dec 2026 02:35:30 -0800 (PST)
X-Received: by 2002:a05:6214:5a0b:b0:921:c39c:45a4 with SMTP id 6a1803df08f44-921efcbd43emr147589186d6.2.1796639730324;
        Mon, 07 Dec 2026 02:35:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe56d8sm2854391a12.21.2026.12.07.02.35.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:35:28 -0800 (PST)
Message-ID: <031f873d-b263-48d0-9fe0-f31bce21f988@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:35:26 +0100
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
Subject: Re: [PATCH 4/4] arm64: dts: qcom: qcs8550-retroidpocket-rp6: Enable
 panel
To: webgeek1234@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
 <20261122-rp-qcs8550-display-v1-4-d513d9819a34@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261122-rp-qcs8550-display-v1-4-d513d9819a34@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ZIH2wixyBpRLSTW0y-gsCWTfeISW4G8Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX6unD1xCyWJ7v
 +V7y0DK9skeQPMAPw4Msj0opQjSqqvJKs1Yo+z59qMZ39ER/7h8Uxeu8v6w2TiKTFymD05oSoNW
 BHaj2QtWJiP36Lb3lboeqSEruJwQYq8=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b168bf3 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=nzrgtnP3axMpPohIfhoA:9 a=QEXdDO2ut3YA:10
 a=J4saplWpJU0A:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: ZIH2wixyBpRLSTW0y-gsCWTfeISW4G8Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXwXBSj39gzS5R
 /0k9cUVOCPczcZDm4zx8MFLjYCMSmAU0oa/frOB16UzTzdWY3lcAXS8qdy8mAn0KeBwqPxi0cXZ
 O9L0eVZzhS6WoS1XC+dss5xMTty1Y6wyFscyfjr5Dp5pXgP9huuRzPoNcNOohCitKZhQn0+FH1v
 4QSvjELkUxGGUHaVaapByosAHGdSlD65MC6KMlGsHGgxfoxgDIepRhAfiLT0U0E/GMGHY2slj6y
 Pv/zr5vV5FhZ19ezeUX1379fpdwLYKIulL7+SoL6bRhlVQaudhmHRhJOHoURkNEtuszfN0llCb5
 iolAtqmZ2gXspv36y4Qj5g9gclpUsiwf0YsfyumpKLKbg2y/adikAJoL9O8OHsDUo3rZg7dV9gD
 4p22EI6Pd+Xd6RgCDQo7io8ggVcK8+UKQeGF4W6zTbTLXho1HTOJ8Kqzklg1vFWq8ilYuLsXpkl
 OXWkD9zt7e4mtyZm/dQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

On 11/22/26 10:46 PM, Aaron Kling via B4 Relay wrote:
> From: Aaron Kling <webgeek1234@gmail.com>
> 
> This is supported by the Visionox vtdr6130 driver.
> 
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
