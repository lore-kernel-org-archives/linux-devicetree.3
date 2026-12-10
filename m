Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916807;
	b=iwjDuGki+cUsO/tMpfo3esSVVCXqOJsgYgfsAESsFjibpYLK2EGgionO5wij3WH9G8r9
	 91XxERJJ3O0zWjXRCJncKLFbGN34vEp4i78RhUNqC952bX/eD5jVQ17svzhTvLGpEGcBR
	 uqOG3YY/WNnhysiLXldPUqCdR+C+tZ7Om2wbLeAs5q+7fxio3wBdeS3JCoNpBKKTBXJ/q
	 ses0eypBW7C0kk+RTHXFwiKVxVqgMYKYnAPW7FVSKZbJ+1j4uc/QMNfLToDWIgxVl/sa0
	 X0Gjb91CLwiwJ1cjxAeEkLyLUhJq23/0aZtvXytkw833XCKQdta/2hpHPZiGAG8pGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
	b=qflNwMo5hZE9sd9cjqSL3tp6hoNR3w+8STruDzNnxoD2dpSwBrjkcLqeFpZ129XVAELF
	 E0Ps1VVPZ5TgHJPJkNIEZf2csr2OnGj+/zb6wqCJYrCGcuiIxqYAAAXVNjZ+YqmUVMH/w
	 FCHCVxTa48B6rykAPf8q89DQTNTtlMtGDq2mb2Gelhy1m/PTuEk3zZByL67O6fu8ZCb9G
	 DHr8sU9a8+ONMISIs3g3fvaSFocx2E2bSi25Y9w08Z79nodUHpJeNMMBLkvbVgURBrXf1
	 w4fUzyC430DGE3QsChDGk4y5325B16Y95UkGx19bHZrFMoWllsasO80/qhgZZWcaS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uz6P8DT7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byz3pxxB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBCB606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FBCB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uz6P8DT7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byz3pxxB
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD8sTI3901037
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=; b=Uz6P8DT7oC0b9tKK
	xeVg8GJkMzHmGvqBsy3+Dj4Md909LVoMnWG3KxSuMG5PnyKLWjpTANY7tOR4M/12
	xQRJ8YJ+eFsLBhHUYPLj0oFKTT0lmGPRNk/BTP18sPGlPUFu+6MLEDzIkj7EIxbY
	K3lGzvInPUpfBqQVtti0ex+HAj1lEyMlAFgISOkqp195v081s0wu3WixQzISZGCM
	KpSLzlYu5MdmPTxFlRbu00H/jhh2rF6zTOXHMnXVWqDZ1wjN116HCKNnvdTeq3rB
	QYrmNFCQmg6mQZauR/ItSvFOBV3p7Lf0kKMk4X1WBgG1kROb9OgH+v5CT8RhgmDB
	3ydHGw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjhvwt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:26 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f042bf706eso142803e0c.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916805; x=1797521605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
        b=byz3pxxBZDNlzw03IjEwGJisjIkE4eRf0m79fGuhUkvhYFueCwflI/a9ofgYS4TnCF
         N7wvlMVdHACfmJo6vjFRAUZcnum3t1GTquqwup0/iCZvCVeom0I/CfUrxVasAVpnUEah
         bfRo6zfiROMVuy1tLRgK1BGHHqwOQ8BaNr2PBvpk48dLFTKK/grySb3wMGTo8NXdcx2M
         4iLQ94VsGg5QrzzDIgC7PhnfPxwU3nTYDXlqZnGvnxSM9H8PeRHX058tUvQTggY46ZjE
         7T8/2PzYCUnewNj7THgpo587daxqz+osm57ZViOX/PAywIvo2W8kI63L7pWUIPITSuZl
         50/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916805; x=1797521605;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3OpuYsOS5H1q9iIaIuQ0B6okhdS6gJY16VA6uNjMys=;
        b=iMxwC/XZNQQbbEVTMkKPjYn2fxHirDHtXxYC5c2HfLathVxsGljJQ9Re3e2UGGHq6j
         CI2RHn6YHX3x5R2xaWkyFfc00M2+tCPTUCKE53SuKIzbQitziFPKjv7K2hDzTa5uTg8u
         aII/kW+t3JIS8/AlYJVWK0wqwQUJlcVv1Y4Vgz1iVtySIXl6RqpoyaDiKxU8ZtG0yTl0
         P5wvgcRc8btbOfrx8lEgYEuB4dcH2zOelh+LUpZlzyCPyRopBh3CY+MXu2xZPGoOtHlI
         lrHqDbK9/zUv97dNyuVwM4PGvZ7sy/TpFksEyVZFNAAWvrv/59Ro4cwO14KazusOKUaz
         L2UA==
X-Forwarded-Encrypted: i=1; AL+hErGSoGMpUDHyp7LeOsPGS/kIgvFdq5zGfSCGD+lEn/55FZ2teLo+Mgb0MNcs5kZs9qLaQyelEvIbZm/L@vger.kernel.org
X-Gm-Message-State: AB4q+uFNIlJH3UPrfkTZAIQemvb9YxXP5hxhcnTpkoOONfN18+RxEu9Q
	5XAfPQUvcOennFLY1JK+J1Co3GHSw8fLKo/I9VlRptp5mVFhtN1BSPiqtwmYxFy/JoHhRTFa+Ph
	fVuCxlSMjsYLeILsMAGBAWr3DJaPVuloEyduXYLONPSFsFP8UXCJThpChKtn1AEFE
X-Gm-Gg: AZFdTZc+sgXOeTUhJMGnStGIxCZHfy84HM9HBbKbFWhxojTsS4EW6jNM6Y1NH0BzEEC
	Z+hxcoeg22X0HhXirEPz7OmYaLBBNYBmgmYVEC27SKxrOkvFZaouefDU7tj6QUxGq09bvc3i0rW
	lu4BE3bZ78fDM5db9rfC//sPMoTNP6bwAyCVTOkjLQ7aJm1W7/WgK1/dHrxDV/5PED6F7CYI0C+
	fvfm46aChPVIWDwLaZCWboX0XNTjwCk/JsqI7Vapx+wJwZLB1gqJY4YFiAMkLrkQB94lwwKS3gJ
	1JZ4QjtEgU4jZYjCg3isG51QJWWp8WVyLEnpWRmZc0fGXKByOE3aDQpNLQLSM8ogOMb/dyF+Zbe
	xDZnqPHrEzcih/m2a4wHLKnKrt72vDGadxLAqdWWi8UqeUxV2ChTzpdkCJu/u41tynlJrGns=
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr3913152137.3.1796916805282;
        Thu, 10 Dec 2026 07:33:25 -0800 (PST)
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr3913100137.3.1796916804773;
        Thu, 10 Dec 2026 07:33:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66673e70sm1979029a12.33.2026.12.10.07.33.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:24 -0800 (PST)
Message-ID: <ea8eff76-87f5-4a72-905f-0e6d9d0798c1@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:21 +0100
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
Subject: Re: [PATCH v3 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5icP_AKPIt4-Y6EAiR8m1GnCSfNAZlMe
X-Proofpoint-ORIG-GUID: 5icP_AKPIt4-Y6EAiR8m1GnCSfNAZlMe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX1bVQ7Ay/zPZX
 BrmAnPwH2WFGHcDZtlEGSKpXO79HZCYpNI4rtT7MpyX2O8E8wx+JwbS6tB8faO033BW70RbOmTM
 QyMn+u8XADh9aS9AlzThMMFOmBfZeaY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXywH8734dZUMs
 dMKFHed7QDXvIm3jJTAGEQXYuR0KDarRkTnASuDsE6VAqpd1iJeMmmoCCUT0KGj+qSzarOeYbS3
 //DfbejFT4kH0an9zCyqMg97I8jgOAaj8v00+3Yt0KpZ0FjXNR3B+GgyosRuoBCzk0HNP8G7+tv
 EjKzK57TS7+6PiYKI4Md+0DIAIBfL/VPkwj56KsqzqFcUiSGkhVh1l3o4hoGCZJZayIlIHmbGSK
 V1w4FhLnXj67cxoC4IZs+6/qPtleBHbrJOCERxPICmJXdXtFyu0lRgOAO/ngSA9HUg6uhkngt8G
 h2ppWv4r7Ev420K+KISukDywIybAqEJ3g7FCGoLRPWkotPN6duc/IcC7cN7z8u4rCUY/9QFADJq
 bE2FKDqm8/MeNXbyxeKss5vWQ0AKHlaz3Evg0QK4xURt+fJrCxtR+qPoJDU2W8bFPZuZxOGtrct
 1TuNt1Nau1WTuAbbpDA==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ac646 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YHDNTSqJ_JKDQfqsXdUA:9
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add CDSP protection domain for SC7180.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
