Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848294;
	b=5Ab1HHK/XDEYtkPKNl4FC155V1gZRlIhJtwlLDKiEWJTXynTvQruFoqKa9sOIgcZAlk6
	 yGxUGHn6TudrmvAxvT+acZ+XgRicHPfLdD9yh7IgJCxLz33cgdAV4NTRgtZX9URMS2v0s
	 bXPaehJ+gwtw1+CEbNq3AFH+LlMOmAOm/LVjgePkJ+KvIqd3EJPfFHIrbr/mN9bYk4jRb
	 UxkqwpxdW2ep33rVggCHYH1pLAOquc8Bu5uGo8HWQdB1YL0GXfLLqxPy3OhBoYISLg5gQ
	 7i53iNLkZANGpB/SjagP4Ozz0pK218rRYDMz7a0vDTEjRgJF2xxy3kS3Qdic3XOa/2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=;
	b=gfrFElHDW6aH5qcjdJG8/FblLN3wPd5rikyzGnWfYQJHjorcRaEfHQ4L9eppQR70Np1V
	 9iYLyabL1C4kxVdCO/deWepRo7+Tc0qxJEYsx1G7MC3/QhcvaGY8xrrvCxCp9Q0F2dTR+
	 sQXxhaUXMFWRH1wVZyxK93ZmIIic+moQwRREyn9TbE6lyC7SFIoU0BOvdSBB5sakr2DiI
	 I/j/XQy1y2DnWW7jVeMjey7tmjvhElAtrWQ2WfB+IL+KdvCisHzfbYOgAY6gVAt/+VqWU
	 3ZHkrvfQEepkXuoRZ5RirEFJ6+LcrtXChr6Fvpe1tKa32Nbmkiqy/r+AXZtKijO89fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kfVb43tW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a7nGVQkb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854A3606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 854A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kfVb43tW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a7nGVQkb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9ngrO4059776
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=; b=kfVb43tW6/41qmHU
	J73xYrlou8np01sAmG8/gpgBmwlopO+OPIe39VkBvA/xZbjDeJHj0OuDNocrRu1d
	9tDSKqI+wINOC/LrZy15qH3Z7ks50n6uMt3J9H/88aYACcG+7h5jG+r31fH0ViKL
	XgJw7d71J6zQcasIAspkBToZ6nN4Z7mrPbkFuqwvhs9yz9ZpK2qPxoMYN33ByrwW
	NXdyr1P/9ZcvOS91i8OX3W9dm68AGpIuL7iOMjCLtN7ZgboN9GTfHteMZgQ3qPv2
	T9muWSmgEmYxVQmPpsX5DQ3EndMSo+c8RLB4lqu3ljwPnp1HuAMtSCmUjOPxcL/k
	7dNneg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agscd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:18:12 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92492f10849so984856d6.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848292; x=1798453092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=;
        b=a7nGVQkbN2c6Pi+C2G70wp6Op6RAj9QkUC+gV35OxA8MB3EW2SB0GLBIGSkH2YvZA/
         EnF1L6AWHldQkDwgReHUhXWeAl2b8awDo3ctrHV8NYTjNUpCQEhhOShvyN4quxHZDsra
         kSqQcLYgzmg034+0hs/5IyRi8KXiJFK55deQu1kKkmemriBT5e2L7u8L19zKwhzhGKN6
         LPPvMtO3AkYe+ZlpU2G751zvTtvd7dZwWoLAG3d5sFS+AOOZWtNyrX+JEegf2ZfXrWoX
         rf17Odiu8K+cTIeraUmXOd+IC8iqElGafyIk6fr8g7G9AkFxtwG4XrPI9gOyFiAbq2GX
         oAUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848292; x=1798453092;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=;
        b=pLOAgDKWSHqBFlLn+tRhHDaJVF/AU4Umn3+5gGFW6Znwj9YD+GjRdH95aE+O45z8nJ
         AJFtF5QQ5Jiq19aZbGgWdxRq00+3aWgZxvverMPJN/THiKiSelek4tmT42K0mcj9BRpg
         N/KTIScQ9pDw7q/6YLRQJqUMG7O8loSQUg0UF7z5u4G1ePTRJgBlQzKhznV/3il/dbEI
         svtTRmdufW43atDJQ4TlHLcIQ4zetI+X2RG1raIAVIunRe29XR0RwPmU1MB9KfD/GskX
         FdJeFGZF7tg+D1vMavmImrMI2nb7VmgCQD4saSKKyZIkv5yyJe34liNCjj6yAuUpeCm3
         EGxA==
X-Forwarded-Encrypted: i=1; AL+hErERVVzety6v0RkgYYrxEz7rHoIbnNpl9GhGcEL7Bl9vddbjVzyBnQzcJKIit9UDzP8dcCzWTvpNumH4@vger.kernel.org
X-Gm-Message-State: AB4q+uF1zuWlJWRNB38PwiH6JGOO79dUf4EY+1TeZ1RTyUIurGk3kRfN
	YjdXhwi4FJH986xXRfcEuBaJY3obdmL7d2SGgzSS/H2e4D57PiLhja1AdqnkSXfkVud5PeOxwmO
	f56TkOrxz2uMGEfE674M+Uh02DI9S+b5Z+BXOKqGjMNFma4nR39fz6+tSAgH4Zu5I
X-Gm-Gg: AZFdTZd73THx6olv+vW7tukC4GVnWV5VgixhJmUbVAZwcC+RNYyjrWees0m/kMdQLJa
	/9KRW+GicrI9+2Gp/UGr6kiTpSC83Al8MKmFEU8G0/BCtTbRuMzjkneqI2B+djc73IDWn7epskq
	/uTSH1IX3NwCnSjdqJqINef/mo4Lkvb3pu21WmEHziWB7vohM9en1Ek0HtnatHQ9JVHO1t6QCu3
	GYu/EfhQpKRYZ451bMCj8zlUMv1st2KfUnjZf4D9Q0dbOV23Bi9eHWtWS3YpEtXllZlgPWtuq+j
	ZPTum94Sy5X7uNSvHGJYZHI6Xur+2/h9sevxR2XD5vjPdRCwAoaD8rACfjY6MAczFBM78WPD7fy
	1QNzfVtb7q9U+JlOi+Oi6Vtz4NmtMDRhzFVCuI2Q2ILPlI5zuO3878rUGL65eKhtRRBRMxEmuvw
	YK8h0MHg==
X-Received: by 2002:a05:6214:8782:10b0:924:8583:b4c2 with SMTP id 6a1803df08f44-9248583b5d1mr63547096d6.5.1797848291851;
        Mon, 21 Dec 2026 02:18:11 -0800 (PST)
X-Received: by 2002:a05:6214:8782:10b0:924:8583:b4c2 with SMTP id 6a1803df08f44-9248583b5d1mr63546786d6.5.1797848291453;
        Mon, 21 Dec 2026 02:18:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb48fsm160179766b.16.2026.12.21.02.18.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:18:10 -0800 (PST)
Message-ID: <2dda39b4-5484-4208-a72c-c25059193b80@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:18:07 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus
 controller
To: Fabricio Akio <fabricioakio@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org, devicetree@vger.kernel.org
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
 <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX+9qPKgwilkkK
 uCoRf1/pZYHt/rFFOd3eDEQw/o3HsEvpT9AF7t2Ut9IutseTwVBdJGUqWfDnWnXUYpYBmUTWJeJ
 1tRfzi7xgpYMSqpiYZyt6aEnfd2uDc4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXxgOzb/Wzio0t
 gH4z15bBeU0Ayc219WcZ56g4T+aJ3uw8oUQsRMJZ0fsj8lbxdBG9fzY21RjcrvPFXbWbCjiNzb6
 OcJq0nDNfHcfD0VydqceZO7+NMv6f1Jsp3Wu2A1QcNlCQtsvqcHFu9G/h0UuWhr3d2sSQ+R9ccL
 6dPkbwqfc9g/ikyb0MHPQ5O15Ri8rBf2HJIOZAVyxDZcoKIqalIzfsliqtvRXzSx9F6fhhHqXa+
 Q4Kti5pk+ftwtbhLrCtI+u70uJXPB26r87/LkJnLWLiAiVlDzE2mAzQ6/htFJeUKWVfeOHc14DO
 p41x8AxYxwG5toSd0slX3MlGdXVlU6yC+5GO9i6PD2N1w0je/qaQndAY2aF8JVI25ywC5BtnZ9i
 nuwOljerNm7C+mVEQsREzKKvB6g/AZMRRxq8Q7y2l+TADZPoOZBntHBfCY0ZYLgddlnWMN3YWaV
 3sXnuVqE7HfNkaSDpTw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28fce4 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=2ULS8RthMweg63cI0nQA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: nyb_bafxsoXCVfeKIP8V2tYEERp9K_p7
X-Proofpoint-ORIG-GUID: nyb_bafxsoXCVfeKIP8V2tYEERp9K_p7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/20/26 7:08 PM, Fabricio Akio wrote:
> Describe the SLIMbus controller of the audio subsystem, managed by the
> ADSP, and the BAM that carries its messages, both disabled.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
