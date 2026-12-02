Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228573;
	b=4FrdOohUq5NKz4jQcghB0Vdu1b55eY7pKljy8ne5Lhe2Pj6H/CGoJ8+53wXliIOUl8YV
	 F3d5rVOUMsDtpD8rgB4oQ/XtKvH1m+4W8dfEsgJDsJMMDp5YWwCFoLGxCNP9pahulXbs2
	 EXob4qVYTPS3WIHEY4XhXNjWMAekrCigZkPGlrj2jDJ9YlJlewFLQkNOAqPH/FWY38Gk1
	 drBJhKNbbgXtrOyE9BqdCWZPgJ0+bvcCFCy/7QmH7slD+RHs+Ndi/Xpr3msmMMA9ixDlB
	 uCXCFq0k8tc+HosnhyjojewcPafOxFxtvJgaGwkYDhOPI5n7agIio20GSZYbkUaQE3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
	b=OlFNnxKi4Psn6xXdjY8lFdK6EEZlVW+PRQ7uqYfQhJJ65Ld9hWb5FoY+p0S4MJO1qmi3
	 0o9LQk0oDTvdQQL/NMf3+BId7ZBGlvZAQxVWrF3/foVcmRvfzUKwkl5EZxYTDJPegrVhB
	 ElZDqhUxPCQUlXSVxsVeJSEAGKY9HtvY/SXf6QX+asWIFWQwTBPG/coEGufCl1qIO8No2
	 +Th8qMBc1SOUOmZRezzGLChRuroyfFOOJ8wqZDoKd04b91OHIUl+zoIVuOHbz6vk3NHkE
	 8ly/Qai88Dz83AK+35ThcPd7SDahC+mefa0QsksBIdEPlF2G01zWN7iUS/mdLDdsTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTpNpQCN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="P/Dnyoh4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BD2606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BD2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTpNpQCN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P/Dnyoh4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ6AH038418
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 16:22:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=; b=XTpNpQCNNpRKShGj
	ZTrOzhE71KWd03i6BbIpD/EWAkwKZAib3ZQTGgitcsjlXwGBy8IKufPPvpIiFzir
	aDf1ync/nZ1pFo6Co4oVmUelelx5FM/tlO7C2RBLKjGpsrK+8BFLsEdQwYTf+Sav
	QsMEvH4Rr9cBRcrr56S/knDlMCeBqHHAFyWQs7qrNEODz+jPcWyAF7zT7HoVgJ/3
	W0A8O0hJ3Ub9MdNbDyvBrhq4DemRAQNiSV2WMOhUgEsSSWFjLepLdjGCwX1Sm/t3
	Fgqd0QU2KvL2bmUGIx5aqp6So/kZjxkd/FKoLT60gZWhRnp0WmgYY3OncZ5ijTjG
	alqizA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1hbx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:22:51 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso737685e0c.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228570; x=1796833370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
        b=P/Dnyoh4SFqElC9oUL/c3T9lkeuL5lug9/WQ80ftdEgQXcPS7hu2mprtxOhZplUudH
         JphnXBp+GznJT4LLN+YQlAYXHbHzqdmYrfDgEjCfb20tWMe1Tco3DFNd5WyZg42qn8pn
         M+nF4CMRKXOZx2Hs9Cw0hRD1N2zjuN1QGDT8jwLL+dS43WwQ2RsB/bx1CNb0/bY97ihD
         Gyy9xHLcIJPvMaNQrvDLeij0jBdi4N+ff+FgYT3tAGYlMnoaknHBg7jyosBP1U5Z+0xT
         GDxjukZzTqgo2eBxm/wsyl//a3DWejAVzCn9Fh3oUblHxhK3VnK10qpHx2XH6R8cJXp/
         oUCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228570; x=1796833370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
        b=q80Sr4kXmZ1psEUUgWzVlPbDTc76ufW1152migjZSKgMjgX4eEaCeD8ON2QcOdjWIP
         OaabZJBY6q0GTIImb7FwfI1TYT3RADWF6KYL4K8/n7356KBgPIvdCqMvZpXF/lIk4mgt
         P+S8ETib5p01ixoQwwQkjEUo9nAWxykHVLqYdAO0huvt2WKrxlP0WmfFFZquMNuz8HJG
         kYMkao4nWnluOwYzqDwLY5nGRA9GZDaMOZ6HzH4SWp4mmoivM9WHw1lyiP06SYlU6vSp
         auli1bwwhNHgm7awi/6YTXrzPrkaPg5yGeRvgDAzmrvJtBpcd6NL5Bq0nAP896FXfcGn
         xdFw==
X-Forwarded-Encrypted: i=1; AL+hErGDtyzAofjX2567OAdhyQNUSobggIlLcPLpkpDETcaSxDR/F9tH4VfeyroA9Bql9wbXUmXYgAwqUwQU@vger.kernel.org
X-Gm-Message-State: APuU4Z8WIAocv/D7vJfOPl4+1HxxVBGL1KLK92+Ed+wgzlX1kGb5U4qr
	lXKdgVIVPnaM2cMESTzB3lpYMvhb0CyFEQn/zfxhHq7iKn5cWTaX9AweqpoqHJa/BQ64lcq2i+h
	E5fLra/rg+VhKifc6F9kvLLPzGo8nM9fvDtP8OhmEb0MmLNu89DCh6fAXTUXMDstSfg3Cp75y
X-Gm-Gg: AZFdTZf5crfdHPsOgpig2trmG2nIqnD+saJe2QbC7wofgA1bVSSjbsbf+Wb8xNTpE5m
	ChDGaykDfCqNUx/AwTziMbjDHEweWPAHLkuPp64Jf1mNJGQdgFBNRw5+8EyyfZ0pmcgospvJeCL
	fvMEz29qxy7zTvWLVKsDQXZ4Dwox2qtfRytgNTVIrodEG5vo0sT/x0Que2mAKJYLlleWnCwLlw7
	3uDAbHqE/7NZBzwSo2RTnaGmTR4JpmWZ1C1oogKbpkUFlnY+JvXQZNufsBj2XEsIh0A9ScWSKj6
	YsCY7wapl6miGYCOscw0yAuD2OOOW/nhtd7B6a2QPgKQZVdtzixeoHhLNbNA8xmsVhwK+Pg9ggv
	6wMI8eFtLs+8lqWj/RfuSEUx6xLLtlqPn3/SZyd/EME6SQR1pAA0azNXR06TIMMajXC6piA==
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15992663e0c.0.1796228570546;
        Wed, 02 Dec 2026 08:22:50 -0800 (PST)
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15992628e0c.0.1796228570047;
        Wed, 02 Dec 2026 08:22:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109c58sm16106660a12.33.2026.12.02.08.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:22:48 -0800 (PST)
Message-ID: <0e5d12e2-2c96-4684-b876-2b12ef33f292@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:22:46 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: msm8937: Fix CPU4 thermal trip
 point type
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dang Huynh <danct12@riseup.net>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b1045db cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=a6sXKgqrZAVWfV7ot34A:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: Lcknc0_xvm7yIIzufP_L8iYrs7bt2Bok
X-Proofpoint-ORIG-GUID: Lcknc0_xvm7yIIzufP_L8iYrs7bt2Bok
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX77u5bn2wDYM8
 oeCSBS+g3lOghmEUARb7a3Veya64D6zlzCgDHrg1bzMjMj7ozQg7NL8XT+XhiMsSNZseElEaoNj
 p/jyHwV07BHi8xX2zRMoEwuU49n3Wk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX9BslPvPXe2Ya
 nV41nUvVbW2Nb83vNtuTkQJA2T2bx2dChJjHjFdj3w/fjDJCGNHNn0TC9TIYCPnZnn8TWZhK5uk
 2jieQXdx2BzGP15HAtYxozBOpcChc8tM8KtNRaobao5YV2QYI3gZT+Dm4tYeo2EF+ugCI+B7AwG
 SKLZdVO/Kt8IgEcOFwrxww4uXIVLfjnbGANbzBnwyNUki12uu3FttdzJv5lNbKOjNIhB6meonCA
 AURhSZdh4I14UC5MKT7cKLetK761IhyBZFiv9U7LrurdoZ8sPjI2Ldmwh0c+sBHt3TLmIujeAMA
 j1EIRVKgCJP+o856g5CJG2Jn/2UURXbOzocWBjJSkjwNscL+869uarE3Hcn33foUwmUB/8aMCww
 ARDO9teZyLPhtEuUPAxa/ENNrYnimbqsf8AdD88/Vw8+PLc49bGssVKYnNTABjljkvPKECBytWQ
 rtS6UwZXdI8TQhnErQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020065

On 11/6/26 6:37 PM, Krzysztof Kozlowski wrote:
> CPU4 thermal zone, unlike the rest CPU5-7, has reversed types for
> 75 and 85 *C trips: the "passive", not "hot" should be used for alert
> triggering cooling device.  Wrong types could cause missing thermal
> throttling of CPU4.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-3ae74c01-648b-445f-9a65-114b2d3b2ac6
> Fixes: a829f6f2e8a7 ("arm64: dts: qcom: Add initial support for MSM8937")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
