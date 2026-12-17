Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500725;
	b=tf2e/mTNdoL/99wyReDz75Nnu8ZF9x83S+L/yvo90GWneElkPACeJBFk6caa+GJViECQ
	 Hyr94Q2fbHMOUGpHUaXQUTxzdYImL8uScAeSTIfCuN0Qa9rV9Ek4IdH3UtK58d5Py2dzZ
	 5odawzdHvy1ItcmB8hik3qEEDQi+4Dtr621CQ4k7ut6MXa949rNi0Q5ig75BBvS6JWtpE
	 7t77/FmRgESYQfy9MXdbOkOw9ldmPzkAcgFpZECkUHndJWGFy8kVEYyEQ85mMpCUkTmOO
	 JBej7+MJyX2zQrYH1d7xyMxdqBY+R1GIWdG44EicsQB+kTFdrUXrsRYv7G/Z/dUYk2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=;
	b=aPWimGGqY9iToykQmZUoWFlvZnd1OyuytpPwGNo2ifD4Sca7xGXUBn3/VpdRrCueKt1m
	 Y1bcJ1YNFQoiENtnQCtuMm0dDwg8/XrnbC/+Jr2LfFWixdbw0vXFRvPsQqzQGu75UeJ7c
	 Ae0hEZYpDoKBWNtRSWjb7jramEh0FYpphWz3vRdQ2sXZmlllTt9Qr8M/E6+5xZjQzxx1k
	 g+QUsf2DI7+jxm8hFXqPTFm+7awddwnaTUcLGOrGCrC/yVgBxlGgf0rjE5vypr6ROk82i
	 SjLz8p6mFdeQ7bu/VVwJPRH9qJi53u226hTZ9QsZ48FppZxGxCsHZclogCPtVpONlQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2Oi6rQs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iihiTntC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F83606A338
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F83606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2Oi6rQs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iihiTntC
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3WQ2772844
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:45:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=; b=b2Oi6rQsn1BqHqCB
	4yU4n640hHujuUdzljNspfZUvS6DYv65Nf3IrgSZ0os0NptSP72ObAd/IewTlLFJ
	QVMGBEsO8DyusThDPPmFaT5AnBTgznZLHPtHC9XWhpYYKT/Hem8F8Alhnia3H1TX
	pjIUr0/Hpl2bzKBxJkmIJQbTjqZC7VPGlgY/cLKCcwC0MEdiGcV8wJqHasOXkVJp
	ibapiqh9bDnV7sW9WKUgyFlXZ3qAllN9HAG232eo/DmEQsxhG02xfB0ddUdrYGeN
	dWHUwq/auKbXp4hHcpt0lZxFWSpwA02votLnqAK6NLWVC9g6ZdsQ/EsXxTXBS3c9
	AWwPOg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e38u5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:45:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1571391cf.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500723; x=1798105523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=;
        b=iihiTntCh7G3snVU9k+FV6g5EGQ7YJSRDUGJOSjxQSUV2pfv8OibxQuTz6op6hJ1sb
         3FD8+WMW+jYiMkliHCW9Sgt82cBbSo5C5TnDrTxfogMMjoxFkYxNs60MdUEGQP3ChM3y
         ZiTEkWdRctzr7uyTCiXdaQHG0orBLV3rsiWMFlPIj0TuoZe2pWuL+U4XPgengmSZahuY
         p4/iIqaBLSmiM6lMpx6samhp/867jKiiNHxVDqLuhUWnJzS5iCW0fJ1jP5I0bRNE/ZiF
         716p4u7B0iaWmAHPdoXn3mqegB2iSaZz3pFP1Y4V6BK8taiT+tvBoJ4A3x08IC+NcOF0
         FfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500723; x=1798105523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=;
        b=iflUJi1Nu79NLEezbzlTRYOmxc5cbsoBoakRbadGRPCEMubCI0/VNV5I0PLa3Ji/Sg
         upoDZhHOSukn5AJUCoTHaXs6yUvNJB+NTCu7dUdyTQobnNUNIVnzqIRsz3fTpi79n852
         gfKQW4Kwta70VDRJrCH3a1m2RcjJpcLeQmB3yFHiNbA9nwhywQSdwbmKbST4Dub9EZQQ
         1TDy2gvdIRqww0Q3JO1zYOU42/GrWqHJ3IQgwAy+H6reG+sMrUYud8hpZGIN0C+qVkue
         dQkYScMrD3PKaukXkrkQEu5L/gm/GnNP0AxH8kuZNQFPVjvcfTExPAEc+7xa18SQo3Ck
         PvkA==
X-Forwarded-Encrypted: i=1; AL+hErHpMP9u0Y2R2XgmM+zKMQQsXBztrK5jprVI+f4M/0LoVqBY3CFKPQUcicV/CrA5oUzfMcJzK6g5VdCB@vger.kernel.org
X-Gm-Message-State: AB4q+uG1/SpVD4vTSg2fX+kwD2a/I9wwTDNzuf+bSG30+CCmLSnR7473
	iFiHidDuGe5LhHJLpFnsYGNmmah5Z2sZM0zXVeV1dSfTtjX4mAG19uNjN2rpwxdmXr7QAX6QRP9
	QPuCQWOsAK31XT1QMCFRBIjeluwZ170ZAgAWdFDJmGFf59v0Mr9J0u4edrCPxZOnx
X-Gm-Gg: AZFdTZdheipPcVdBlIFHMmRUE11tKyeZaJ3ZdOC5+FUEFOb8y4OGvCYJF4zCd4Zeqhx
	atmvQm41sNn9avAVoOEMXiZM8llK/ac7XyyFWFfIeuNk32J86QJsu3oBDD8IVzr3EdCXcPFUiut
	70PQb0xX0RgrYVsagovW4JA1SHdljDiZdr0N9nSR4qugEZznIrpzSLgsIw7hwu0BRumcrXzP88d
	xIj8quYowtwIgfO31lEKm7o2M47FPynoGIIWBF+UDm/p4wBea1NkzKXBUQZZLf3XuCZ+r21k3jp
	kWM7WwpDWd4C02GG2vW0kSv5WdWzS4TEaluFYd5DfpPK7vCjYXZ/4KJoDIOu2vVEGFdoH9xWE1A
	JHHxPFnrMf/Q5/h2EJbLyz/Jf4snulL+SNOLV8JwZHKzLBfFeoHXfsEtQOtS0vCs9imOQb5DbSM
	jmaxQlPw==
X-Received: by 2002:a05:622a:17ce:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-56050793154mr21601431cf.0.1797500723040;
        Thu, 17 Dec 2026 01:45:23 -0800 (PST)
X-Received: by 2002:a05:622a:17ce:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-56050793154mr21601021cf.0.1797500722443;
        Thu, 17 Dec 2026 01:45:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9083esm162273566b.18.2026.12.17.01.45.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:45:21 -0800 (PST)
Message-ID: <15665ab5-f980-4fdf-8054-db89cb6b7e8b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:45:19 +0100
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
Subject: Re: [PATCH v3 3/6] arm64: dts: qcom: glymur: Add camera MCLK pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23af33 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=E8diq5zZyDmVptx5oioA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: v3daCdCeMJQshWV7QMRJ0OsqcTPckQ45
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXz8RXyKxxHw5B
 JJF5rHNNiAOtfVtUTPSFpCM4n8WlGSm11piWtdr7YhphAtc2bOqat1TpxQOS8Omn5Vb42fd/Usp
 iu9QfLIXbh7Fk8yn05+2dGzs76jthX8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX4KpKuHA458RP
 //K+l0XbVOY6JmjfRKkw2rv9Aro3HmfvGDB7Fx4psHNZfzArGEKYIBBxu1UtFBzyCVtPNsGbtnu
 xy+hUKLcg06Amb3qYfKIYCJy0EPdMgvaPDQSEo3MiBU7l7aa9o4eXz8W4BKxWrdeVMnxxBTSbZx
 feP4eth8L89JLiojrhGCgADXKTYXtSJvVCjaqU7BtJ61j2ULAdV0GH1DDwTK2CmFdJ+uhMqlLGV
 w7o6hrz0tlyOW7R15yKBU/PlYLifBG7+e558Hf0hxkEz3xxOZJL4sdUgbLZ57+jvTX2W2ld0QJP
 QwyCbH6JUUe8ySpLS9aJj3cXD4c/hj45S6C018QoviyU3SmS37XWOKvw001PciYdIEqZ7srP+MU
 NbZOMZANwffQ6X7UEHtHxcSHtaovpqxsxDzrzYbnJ8ycjWRTCIzImSUW6C2zSZ4p5Ya8tHHdq5A
 YXIeRqlt9KnXhDD+D6w==
X-Proofpoint-ORIG-GUID: v3daCdCeMJQshWV7QMRJ0OsqcTPckQ45
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/8/26 10:03 AM, Nihal Kumar Gupta wrote:
> Add pinctrl definitions for camera master clock pins on Glymur.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
