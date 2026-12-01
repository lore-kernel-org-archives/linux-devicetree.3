Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140460;
	b=d6eiKCTq1GeUj+k7mCRFBTLULjG+vrHSdrY0WV1gx7xrCWferFe8cTI8JDQcgQI3nSqj
	 d73ORdUm7eCI2Vh6axTkynqIheCR/5I4lFkzDRP9xk51JW3EfuCPhl5wR/K167YhFPx2Z
	 F0OzNkj90IoEXxAajIw9DBe0Ai+TZL0W/6IGj8FTbyANJVGJtrrkjdg3hPSKfhMaEolxc
	 +LOtklDJ0uGoR0uVa1OU6PRz3/mJOFbRqpUYGSA9oaSFhaPFLPUA4YQXhYfPNpTVenTTp
	 9o5uhZAVJAgnFkHoUvObt3IbZpUSB7WBVj+tD6kttdMnbjuKIQD0B2SUjSSVW/+S8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=;
	b=R5OM8vS0W3XZjZFF0d3kSwTvZc6EQNn1ZhvN1gCZoF0DzOOLtwfxSiQ2e3eg+b3GHf56
	 hCkASlCtgincbZHoUc/U6f3T5bKsCVslBjhaUsDW80/M/hFzHBsZEsKY15/ln8/xG0pDo
	 0xZGxoWM633Km2gOYRdug3FmKFFptQVXGIsKy/KS9KsM4nari+1HWY9FmjuZZKDoJ/YjV
	 +LoTS/e/kNSfYSvv3ivR3zxKgC3T/x4eE1XKnVaJ0WVb25gkGM7ui86+tGR13ditAh3ju
	 D+NmEcQkHBSC6XpxLxtEV3Nc9pHxOzcJgfLPWY+hbaxHmxzm9XXreJugWJx7hi1eT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ea+hMmwb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4uLiDI9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16487606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16487606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ea+hMmwb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4uLiDI9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F77Ow2101213
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:54:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=; b=Ea+hMmwbLIaSfPkB
	zhhrBsnyV6O7SYrxTiZHIUHX0sm3e7dWBQZBsZgLAfKpSpMCKY5ZLwaq0LHgrsHt
	OZdcRcqiTIbgp1JQyHp8tFgsT8pfnIVMIiZBDKbC8X864f0MLKsUGIIqRzRIyqvW
	Qy5tOTFIe76DRXr7buSCb/fa/RbWW2PVlJ9Ouj/iNnRoxJcxxvScK8yqHhryN53U
	Jrg2HNHJEIXfBRCWckwlFQucM/teicZq9hNy4D7Qb8q1fXiWOtHonpKHthjSiYp6
	BcJ0pOk0uiL681hd2BW7buM96o193vO79DzMbD9XfVZ8TBSGNFTtHvRfDWwlhqEi
	t1WwOw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tnb4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:54:18 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eab0ea26afso501571e0c.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140457; x=1796745257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=;
        b=P4uLiDI9O+sos0S0URyew3OlDhZa76cV2HT0Lww9FziSAnVkKkNajHfMcq8YqT6ids
         AKMklCyJhu5zk3UYSRt0lKNb3dawMN4K6orbL/nnKNXj3kSkja1WX42Nutyxuw231fE5
         UhL+6dAMyRURERswB6ZtfhEdWcJ5YhOn5hoT1JhfQHXcO6lHtdZgfIG6Ph6ZcY6ohXjX
         J9AJ/LDDbwC58FniYEB9jtDoSkSIiphdd77qJAbb/aGSw/HaZTgn/9l1l7puWZqZb+Im
         MbxylfhBvn4fXuoTxcuuK7TZ3BtjLkWYaZgEgDhGS3VPJ+eov0MgbagCxsbxUsbuGnpk
         v3pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140457; x=1796745257;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=;
        b=P/c7zmlRDUkbjw2YhzWjdVSSup6HrrB9XTeGkNwPTWLP7P85DoOAnys22nnMwTmkNi
         sb6/EMXCum+HU9yCBrF2enJ3PKKldiJhrOBGC+p/JXKexsCkddf1K8Pj26FBGA8sWiIA
         JmqmSb4WJmgE+VRRuMcYRmG4A/AbVlaZNxXR2DKjWTYd82YwiSeCRqWcjOw2aJoNlWqB
         JCA+4bvDwMqXG+F6RMb2qrmhh23+688xcgU/GziyeextmC7I5PM0sFNVcp4hybg2iDt4
         4YdDWw4ONXLlQrp1wI4JtXzcFckQGkxeI9EdqBeNXfZGTdzBZT1cKvXzOimDYJerlIrK
         oxUw==
X-Forwarded-Encrypted: i=1; AL+hErHpPyhrQURajIgJXZXm+YH7pVvcQ5gire8/Pk7TgSDOiHSgfrrIlCRrh7huaSpwNz55F6V7vldIvuo1@vger.kernel.org
X-Gm-Message-State: APuU4Z8p3NOsUozFoSesmrteAP1L9JB+d7Ov3dXeVQD3C8oSjE3xr6vs
	ikNTdW1lYnL39deJVmWphusueDt0sqx8jd3NM3GVVAIpjP0hIa9/67a93/18vZovqL9Fq17Rjaq
	VEfVhDdRMlRbehNvwYpfxpaJDvhFub4BV5/gioaiyZXWO3eCYG4ChdP+7GR+oLTDB
X-Gm-Gg: AZFdTZeXeXqkuwIRRKR8TZcYQR1SOk7/+i0nOfkw+zd36oljzqzwB4JE5AwJWTWNG0L
	krf76qARn3tpmvc9vAKqDQUAYUvGq0iguPFWgTUtbX9CgyEgb9xUVTe28NfYZJzYqRrL5WQujHB
	MhjG80azBaSPWe2BqO46WTME4FuVtrY0RaST7HZnqbt7l8vcTzbV2r4lcNopZaYMwrPTHqQeABJ
	cOl87VkW7xlEB0z8uct0xZCQ1jm/sxgVVQDGiZ6qfu40wP7cmWl51t9nxm3ZKrFPTtzmD6hMHDv
	9Dp1xodG/ycPgXd4X6X22K/FUQ13cXQlraE8QKZy0JHd4Lwr2QMRU8kHtodZm25h27veLaLjx2J
	lEBMVQJ85WRMbB9iKybK4EAaVkuzOSFDn0XnKnk/mKJ+GoMNf2YvWYySPvAdWo7wALMABTQ==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29834134e0c.3.1796140457473;
        Tue, 01 Dec 2026 07:54:17 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29834055e0c.3.1796140456901;
        Tue, 01 Dec 2026 07:54:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc02a36522sm2044990a12.12.2026.12.01.07.54.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:54:15 -0800 (PST)
Message-ID: <92ded902-51c4-4ee8-8157-daa67793a8e2@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:54:13 +0100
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
Subject: Re: [PATCH 6/7] dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the
 pins pattern range
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-6-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-6-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX7SFHPkZNV6g+
 uzJcTg/SCNW0DTOJzw0Lz2z46Nz4gWXp9Mb4q6gWG4Uo9OO21QzMEt+rgJBfv1D6fYYSuqAZD8i
 D5fYsRNUTvg7KK0mDN+o3SnOS44V/l+QjqWTRbv5Ld08dx3Qj408vZq7TfLkS9FZdb2kUDST9rr
 fyz0K2YMOWuOV328U/HuYiibk7Pn2ojN7aZ0+XngWyYPgqhndyod555EsV+n534NZDz4ncgLBkG
 +XGKHMlQ7VXH/AO+6Ef12toNy9OfOCokhyBiviSCBDeOzKWdYAxbH4KxefAuq141gTcEcFm2LjC
 2HC48REAXATmG7KcZ4PdiPpNW+UrIRIijHXDKqeqcWvO5uEfj2VhLvcYEgBNlH78LlKpAzglmby
 my3vOxuDOD9adtFFxOiUu7rT3xiNuo74DbaS3EdKS/ImcO/uYfgyu3Vh4hyv2ud9v6VDUYMAGZT
 hrKD2qwA6nvPVfBia2A==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eedaa cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Qy--tIpWSD4LXBOp-1cA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX4YN0MR4grev5
 A/HwHCY4anyScaBALFAqyXigZ4Jl3tUbM6A/aIVYhXqJtaZSJ2/wwRw3HtP/8P3sNAGxFLM4zNo
 uvZzxxvnMGp2uEyKUza6acOM9PLjN7U=
X-Proofpoint-GUID: RVU2SiapzyMuYoC1b9GzWQxeFv9cSbf4
X-Proofpoint-ORIG-GUID: RVU2SiapzyMuYoC1b9GzWQxeFv9cSbf4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The SM8350 LPASS LPI has 15 GPIOs but the pins pattern accepts gpio0 to
> gpio22. Limit the pattern to gpio14.
> 
> Fixes: 2b4e7a87276e ("dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: add SM8350 LPASS TLMM")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
