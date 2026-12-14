Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239921;
	b=xVw/Ud6J8w9ovXjsKq4T/q30eJW1ngLDl4jNp6FFPbOpDSCgyV7l2AClFt6zslsOEH8q
	 o5fDnODpFWlZuJLPJzAHLmXUA1oa8I4kj8HnpC0aPPjjm4E6Ak+7p0c24VkkOD+QzeTGU
	 WsHS8ATgBOZA6HZWaPv3EmBovUMNlACiGbz97UPp+1jw/xPvc4UW74QRoWjkyCfdVlSa+
	 wydZdlzKGUNS0Ce2s48YMS5jSOOBUGAY0JJhTUEcNfaDAZPSW2KZKewCt9Piwz6EAELFZ
	 e6chfSR6NcjZbQnDSRwYPnDpLXOAZHV5W5q+iLwyfK+PvaBzxGMPYSqOpd8vfncX67g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
	b=MGKt/n++Q+CQPheVdg7GrgAW012ON7TV6gN6iooXeR0L29A58YU0XFrIwDZuoXKy+Dcf
	 Dhh/tnqHd+DcNuLZ4Ejo99/EMDjdbv1QliZxy0RSWyJxNjcSPWX3861sjOa/yb19peSos
	 f5heAlNDmDFa3WPokfBLsq+KT1g8utT7xwFdrrrMMgxYkf3VtTr7KvT0RBIWDQzvCt27Y
	 Czkcwmp07ZpaZqQt9cHsFEjsFCNtr0jtrZBZfcS7EwZMsWA1rVLKH/PKbQ3wBD4GwN9Tl
	 k1LIv3HZkotAkp1FhwTnHqXFVfQxmQJMYV1JA6QYXotGNdOIO5BWfqn7a+jqQpcIvZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1LuXug+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HicB1G/M";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6613B606C81D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6613B606C81D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1LuXug+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HicB1G/M
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8Q6o0410239
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=; b=L1LuXug+f8nAHcDJ
	wuS0qy8jHgOsOVrz2ch0zb1yge6Ap+mOsQe5DhKjdujB3JYsktIadIFg6tv7gRNV
	pgIYSbWrrWyLLcjD9mU5J3ry6lLlp3IM1IdIzay+NK3eAAO8js/6lw2cFOX6F0Ii
	r/FUjiNSBFm1F2VEF1tOSUJ/GrIK715q0WK7XtN7zK9RZHSpIz9IVNTkvcigzqcW
	9TKBWXJoInPMV6zVodSC3TJiP8LAso9qNWi7jT+Xi6hihTbGgIFyCnV/tFOYs95E
	CJyhMp+kvRdexAiHCRHFhMj6jrkzwMSw8ezgteohVXwzsJPo4CXHxAzh9wH+q+O0
	NstWUg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpg69w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso4915581cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239920; x=1797844720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
        b=HicB1G/MIJm25b2ABV+972ZvZ5x114NDx8B2HjboTta7A3xoNJXQbNaovDIQky6lDr
         ant1bcEhyAh5peGei0o0ci42BQeMxwrq3UZKV05nn40KlatHtmugcU+CdNaHMzvCoAlC
         xazIYxE+NH/4oBxB7g4f+eEUYHd/2IuXZtAIevKmvi/ohNvgsPrWs8MqjVm+CNkVEkfo
         7w8BbRUWNJqLHmsU9CDwBb+qgn9QWiC1EZTgQRYUufZVMOTEXgxBE1M4YJI5L52uPJc2
         feKGP5Q1zq9C3/zqQAe+4osLdD+Gjdgun2mze4ZVquRIhiui8o/LZA1lifTPYLD9p12R
         T9PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239920; x=1797844720;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
        b=aEVGw9D3XbExtzgsdaAzDb2q9U43cNMi2PENWH06yOHoychB+nc7iaJOfwtYllhhOj
         iiyjcyU9g1iKmevKDXlFKweAy+E8LYvZ3Ii/pQVXyKtuUGFSCnxgpmDEfbOI6cDzIKoa
         9ghJuFnoJZcYbo0VrHn5g/WLX1eDGpSZm+8ZYrb79pbMAw7nWA4YK7MPb5DyI+d/gPRn
         agu7VWsCgZtIFvuon3muhCJcv4X4QYA05YUksIOye1KrKfbYgQhdWu9hk26b98vWou29
         JLjlhiCSG92vNigV758vX4QfdUh1Yq3K/FKSenc2sdCQXiXE2GBwOssOilBiDOP4Iewf
         TRRg==
X-Forwarded-Encrypted: i=1; AL+hErEQGOI4bIWqjGboLMqvg0AhDyFtC2Mi2Gj74NIimNlwz3/f2gsERC65wQg3xUevapq6z9DGXHt2MAj8@vger.kernel.org
X-Gm-Message-State: APuU4Z8FhALHhLptCmOI/A/xrGD/Ra/r6AG9k9//qU/KbGsDu0Hi008c
	0pbiIXHYRavxWzHq9hi92Gmkp7M90iLXcCinp0GWBmBoLlI3oCdTs7DOnK4w9JSyi+CedvawzgD
	6OpyYZFKVbV1q1EPPoZB6Uy8Qym9o8Jq/W45uVhwK+fkQhhuGp9nFvBVfFJJbQz1D
X-Gm-Gg: AZFdTZflBAcd1iXUxXrMWHPpjF3cReW1r7GfeQB5FshDzJm4G1vn+2RPVKwxUhBAk7n
	R/2T7G4/lib7LPiOiICpvtQCBWVkdHKZJeLDAFP5C6R4buIIWn5sl0XmYRrnfzik8gXcJRrLxN/
	AzctZPirk8eTHu1/w3rcIg1WQF2U94owUhxT+AZMQm1dj0aKK1vBA3wWFENtkASirYNAnT6Ej3E
	Jvlz3jT9QilzOB9LGXDmfvcJCcMSFujDMWvWrGjWNMmeeN+RS3e58MJ2jAlYX9HVIeXkujAX8Z/
	ahYcyg85mOKahM4PDJab7OE/f2hmLoqZ+ze8Unn9moj6GXvVa704RN+h5hj+HgTOO9QWmP37FE9
	HShOPnMBucc+YiDJh33ASkhDrrsXqnGQoFtUTkHrJK+/vOQv8MLhmhBxRwsYOcdEKEumCaoo=
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr108329411cf.3.1797239919660;
        Mon, 14 Dec 2026 01:18:39 -0800 (PST)
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr108329111cf.3.1797239919196;
        Mon, 14 Dec 2026 01:18:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm159064366b.52.2026.12.14.01.18.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:18:38 -0800 (PST)
Message-ID: <96bcc996-e43f-463e-a8fd-b99121bafba4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:18:36 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Enlarge CDSP memory
 region to 9 MiB
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX9kP0V1BcNx3q
 VoNPXcxeA0X4+K2Q0mqXXrkD3cxpWgWatNHmaC2u6r3shy3CFpg8LjVV93qQMinyxvL+MhyjIuH
 MxxeVo9IG6kAPhyuo8XJaM6O5RVYGFMRqo9Wn0esqK/QRdPEgsmDDFdCyxwbcAcgQdj2PHw7vEK
 HpcgUYwcWIxKoyCc+ZhqqM8LhB2YwNU2UlAdgxwf7dzlHeY6kRM6vc0nY4FYhlBsz84d1Y3KZM/
 NIUhPg0RzYdMUGapSs1h5xuBjloyf+oZ9qU5SCoY+UG6GRAASdHPF2CcMAS0LpYB5Fed0E4/A/t
 6kjCbuD9vxLdWOjMvtoTdwRoxUVUq+LOy4P+VyAEMbifGl5jscpivJ7+qokH88TgyjwxCh66QJD
 bJeE13VdJEglxz56YUCVMKO5e6wA1RXpc2IAs8GypaiQ6hQvUPK9TJ8IUFUlCkhMw5vKl1HeG8c
 pJH2gqf15CE7xTZWCFA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fb470 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2i8-H42JEvHh9WZyvNoA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 9gf-apcjN75qAGIxImk5Nd7YkLQ77RRI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX90CI4NkC/D+s
 9leWQOh78I6bn7JRyk67hLPV1zTpCKr1wGEGgrVKVM4z4LdrphSLbATU0nqdC1zRvu5zgjkbh87
 /7fqvnPH/R2g7mKjt3IkoW29yGL6LYc=
X-Proofpoint-GUID: 9gf-apcjN75qAGIxImk5Nd7YkLQ77RRI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036

On 12/13/26 9:36 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The OnePlus 6/6T CDSP firmware (cdsp.mbn) has LOAD segments spanning
> 0x95d00000..0x96600000 (9 MiB), which exceeds the 8 MiB cdsp_mem region
> inherited from sdm845.dtsi and causes CDSP boot to fail with:
> 
>   qcom_q6v5_pas remoteproc-cdsp: segment outside memory range
>   remoteproc remoteproc1: can't start rproc cdsp: -22
> 
> Override cdsp_mem to 9 MiB (0x95d00000..0x96600000) and shift the
> following mba_region (0x96600000), slpi_mem (0x96800000), and spss_mem
> (0x97c00000) regions by 1 MiB to match the downstream OnePlus 6/6T
> reserved-memory layout.
> 
> Fixes: 288ef8a42612 ("arm64: dts: sdm845: add oneplus6/6t devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
