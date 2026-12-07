Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643622;
	b=X3Dlx8oS4TUlaWc89v1bOIPUkqXkHGo7xsrrAxAEeDjg6NJObOlYdFePHuxyeOrI5gIR
	 l7vicwfE2+H7+uwr4IaQF+fZsuoAeMariFUa53yITxMgIjylKz3RApUkdTRVblh+rb60g
	 NnK9DK1mEozkmBNjrAdyns5FhYH244j0bl94JLePlp0seSv7VncIpBF29Yh+moIOOZVel
	 fwVTkB59kuamHJjsxtaAQA8qAXbKhRtTqzTI/B5DjAoy6U/lCp2C68Xmi9GDRXZTGiOd4
	 Zt9epZCPS68+lBzMA2mZUjpXK7SPvrcA1XDGE9ZCPuR85hNVV5M+wC+85wiMzSuFCtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=;
	b=FzEJ8yLnznGYt2qGHYGNMciZUHk/rUncEj4bcGKdhGkvmgyYNURGAALC//ui50i/f7PM
	 /la/npTe/d+wgxPk9ig9CM2bH8MfSdPuJU7giTJMcbP+rabszs0PCRRGpMRKLE7MO9WQ9
	 j77pWK6wV21q/fbYO38n7j/cbVxLj1JzspwmibmhzL0supI7yM/5pYe8i6JQNU5AI7H2x
	 PeQ0/pxqp/jLlv/xAEPnWZomDWskU94VQKG8TOVsJn7vXze99LiHMGMoAGymQ9JT3oZIk
	 5gL1kpGn1oMzhmbPKPu3VxOIxsWUl4JTALGoBAyNfE6CCzspoWsp6eer3IwyfbojqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BR72dcW3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBkY2LAx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F05606A69A
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F05606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BR72dcW3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBkY2LAx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsR2a2889646
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 11:40:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=; b=BR72dcW3pAD3BWU1
	co4kdOB9nw2XylXoXMxKFedcYCs2K5iU9+x9mnNSvLdgJW/28gaWi+TDstxiQKmb
	ikucB/PjbZeyiLaVTRRdU2dYz5UlBfVMVxBoBdH/P0lKSQTs+CDIZTyeNTYklFlR
	0iXYVK7IuXZwKqkdXK3zoWt40fzF8ATXrqKBEcY1wBQYz7r2i6lh+wOQCMAlZ9kg
	05xzx8A/cnWQNBLdg0q4UgsCCqk3Oet3Uw13pwrB7Cbv3f6RfiFNfScl3rmBNW6I
	u3c9CBA2/FvwMBY4ww2bHUU158dQWKoI15SfyOao4dBGmIwHnymJ3dqcKDCuCf09
	CHAJMg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf404ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:40:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so5209991cf.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643620; x=1797248420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=;
        b=cBkY2LAxmV2G9UyCp3DYi0az3xOUoJBkGDAIuEpo8LeqPwSR0IfwGgPilKlSwygRn5
         ln46AFKw1iJh0FWs0kmVeoI3xt6sC2K+lB3m4lylVpg7ICtmOj30jylPDILOUhniCOqk
         BZOp9xm6BWRcpJzQv3EbCEOPiSLmYKKARMytSerJStMEtVKF1ZX+9hKnLdU4WRPmS4Gs
         qD3BqXcIv6UEwcFFhvpY9eI2eV/V+vhDGLXJkwVgMc4JRM02r5iCuvEQIH5vwN3tySzb
         UJAguKf3WVoVkZe0+qHbJrcCqLK2SHeF72jeJHLpF5GAqyQUhk40VMSesgUIfwKpYgVb
         AUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643620; x=1797248420;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=;
        b=RTf7M9fEYDQ1ITSSR0sKXExTVtPnWkVHKxC/UvLjlcfD6W14fdeXtynCSh/A2rutgO
         HWWbdmEh/rzfYX5SSfeOevuV9rC6GVLdCt3jdn+xGrFF8vMs4uktu7AvwiIGuuGS7n8a
         SC5m3jVv6AFHp7NwL4V/c9NRreajd/SknMNBvqOOKk1YrBMpiukbz62iB5y9CPwXxRzP
         vOoUFV64qOe3rr63KLAJY2wf7+GZGx05wkR6oV4MwtqX643MgTNCzEJh6rInAEtd2FdH
         YKo9LUr/gz2hPaJ7vt41ewzuSlwjOfAroY0WgSTCqnC1n3Bh/S4X1as7OMucwcZ2TfL7
         aayQ==
X-Forwarded-Encrypted: i=1; AL+hErEX/pVz/3B7wrlWHee3Uz0wLG4Vxn+8RKPsscg3AWo9+Tb/fnNhCuw4n0fnZmSr8rS/AF9UiEsxLt2o@vger.kernel.org
X-Gm-Message-State: APuU4Z+NpYFFhIej/TDeXOrdUdJDKgXnS5LjOGtFwgOhhXVZF87bWIWP
	OE3YV2iFTQ5VM71cFxuu1T4tgxEelz5QKnDTAgMg7ALxmgHWy/FVAL3cx6qoLaC9xe17ClN/Ppx
	JOjUvWdn7Moi2aBk6hIJ2iQMAe4w1A1vGZQ2azLwlrJk3/jp9hKciwaZEO7JL3sNs
X-Gm-Gg: AZFdTZftX7De8MsX3Crvd8t2gIN7PRs2P5MqGo/ir+JD06jrkhVvLzQqCPyPKNA0kby
	HzvQVM9NbBuu4ECL0Doe1Q2GJ3t2XyxSk4IcjS47kLJF1xE+5E1LGRP077l5Ku4bjCrjrLO09l4
	5Cj5vaCvmmBL0Na+0ubqL8JrPYC8rvPD8RXHcvlsZGb+BvVtg/iJgB0Y2j3PWpZCYfDkUHCFmfR
	jgs+ytAb6ouB5Jeds/ptyedrtMVGPn3eNZ4P6hAeVVF0GWMvcRjpuLrQWbKjvgwIf9usvQRmYkF
	3NsnAA1VuSyEa/0ZQrJSZCy7z5X0yJsXoIeiw87yvDSNm959gyXzubqdhxhoBSwF+B5U9z5PowA
	8YcRP6KfdjhBEJmE6xmmiy1N2Bsdt8xC2uwlXT2h9bJ+Y1f0X7AMkWXjp0fSppeTTmoPCXw==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115088021cf.3.1796643620232;
        Mon, 07 Dec 2026 03:40:20 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115087531cf.3.1796643619663;
        Mon, 07 Dec 2026 03:40:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm419595066b.30.2026.12.07.03.40.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:40:18 -0800 (PST)
Message-ID: <92d4a506-d4c2-416f-8920-4a0a2f9e3748@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:40:16 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: Add BWMON nodes
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207090656.158494-1-val@packett.cool>
 <20261207090656.158494-4-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207090656.158494-4-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _ZzPusUF0OeQBll7WbfVLcuuDhsGOBOn
X-Proofpoint-GUID: _ZzPusUF0OeQBll7WbfVLcuuDhsGOBOn
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b169b25 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4ES7SQQCHAAzjnMDieUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX3ykgtdh0PMgb
 Ped2qZT1MP65KM/SschX2/tMmaESWO/Cdy9/yM/gt4RRQ1chzE2SfhTed+pw24QfK7+JoVlzydh
 Mf/C3tqy6eXRTXy49gBZQp+Bmi4dUac=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX66wozSd7nOE8
 riW68G+Wrd/m8ADFoVkUK3LChoUBfVqllgkAPZCvzguTR9qscNw2bEwzQRXuZy+s+50BkkIbfmP
 R4gUVsqTWDw19uHtXTm5b1ly25MMcDleCrrGwfxyOk9zyL5pzKHse68uqPFwVJlRne+wbcXkcxV
 qKrH3dNO+pxXKNslDrhR/JOVQ46NZbR/GqqY71HhQHdLOuvlKBXwX5V25d7wT78M8uz6FUmNz6U
 hegnNNcFEoFGj+NvsjddnHNK+Itvvh1+wl+JpHED0r7ztRV+mqCYePXyfxeX2WaN6YW9MT+Yl0J
 0K017Sv+Jm8j9fdXyJL9lXyhZiFTGVaFS4BqjfidA6vwW7QuEN/VvjZOfLNNK8ApsxXG0k5A0QG
 T0MCnIHSPH0vOJfyJ561uUh8GcU79HEl8O1mZeaNMJhY8sQBtw2C+c/ANe9kuM7RLcNPYV85UHa
 5J9tTbhbVuRgx0rV1Yw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070036

On 12/7/26 10:06 AM, Val Packett wrote:
> Add the CPU and LLC BWMONs (skip the NPU ones for now) on sc8180x.
> 
> The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi
> (which should be identical to sc8180x). Tested on a Surface Pro X.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
