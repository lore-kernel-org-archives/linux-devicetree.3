Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504432;
	b=NP3LoLGTAK7reoDJL/EiBli7Ki5ZrkeSi+abun0j1XMFrtHbpTEqAzABcyXkJXE5lTFI
	 DMxpMJp2asQiw2Zar0XIfzMs/43h/M60QlOYA5675dpeubAgl1vxIM0GR6Mktt7gO/VJa
	 JGxyurD8+qjsTyf3Dm5NixVNlZyKtWBx6uQPS5w4r9Bj1PG06PyQGJC2t+DglmoMCtITF
	 q/1dMVa8rsRFYF0a88SS1LyxyQ37NRA+RKnI78wgQRbAzoJPPFNWixLeZ5Z0e/kLUs5Y+
	 +M7uO2TufrlBwjEpoNDLyif7PrdPlwgLYAe11zN+KHy6ToJbQg4tiu7qscCB/+B0sDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=;
	b=dDHiKpEWs6D6q7YTUyftJs9ccUXaMyHOEBiwr9D/gyFQnB/aKbcqb2AhMQYYAAB5R7EG
	 z5d8+Iorgrv5KDysNT2emTFpj5/LIuQOM07UyNYTWZ3YNX5psrcR/t4Y7PrrEgmvjuS1L
	 myd5nXuFLNLGc0VRcPNQX+gSq0+fKIdn4YY6Asnc696W/kOwgXf8ScJ07QOKIfEipW/MX
	 eGQ9uicV8deyRmO6y7nlpzKY3Vwg1d1NrU5i/2zWy6l0/pGviVJEBw2QuHnitHMLN9Res
	 hz9GeaXU8xM3dgDiuIfw7i94/dqMrC2fmUstkfisQhTQrfiQVaMnTHOrw5jW5F6ZFIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IxMGPkrk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M766VXK6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF18C606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF18C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IxMGPkrk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M766VXK6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cUgP508780
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:47:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=; b=IxMGPkrke9xWA1MB
	b89MZeMzugDuyj0QK4ApQdF7TsoBeswRor1hy3aPsyB5xW2KsyKStXVeAjDLppC9
	nAu0aP5N1EqXqCBGwjEeXRYiTsRfnPGoWF27wssfjerDtIlM5ONeY5cIRwSJEbFk
	+oOHV35MZNoxKdCrHBXoeXqaievD+B39rZrAWXfAKZBFuaiRWhdeF/e3zxT1l1h+
	mFcuv1BwJMNS3eapACv5VHp9xGxNP5kcvwSasGLs7DHpzRjYrVgJN22RyPMdtSx5
	EEu4NcwZ7n/6kfWh3y/pZ/yToNfGdJmY17UBr5RYbaGbznsrZBy/oE8iQeWYNMWZ
	KwGIqg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn37bf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:47:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1680671cf.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504430; x=1798109230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=;
        b=M766VXK6bvYVvjCuNs7k6FOXAAG34+p73lmHoZp9BiFfF5n0SuDJcaJ++pAQWEkJml
         1xfTWyVDjOFmKgC+pLLKUCX1YxVMEiF2qgDNrRIAB3vM/JB3PS7M3UvE4BkTIdigoLQs
         mkPHkoDkDTfWxW/y32BwxSpBzDUelRMjwxRYDGNs6VlkZFv+J9wWH/vhZdru43XgCblC
         JyR8wdKqOc/cEMArDVJo7D8cYcN7sMWobe9TeGUw04/Flh4plDFfQEJwnwB0U/+Qm+FE
         5K6S4RflpzAgp8WfCxDw9CnyNzTDPKorA9hdoVtoF4I4V5cXsDZcgt+wl9t7mALK/kYS
         +hfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504430; x=1798109230;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LIKs5ZGJFiRpYfS4qWjWbbaEdG1DpAGIKgMLv9vwBN8=;
        b=JBCgBfFR3d9NbEn9Fq6AtYKLf/4kWrCD/ecM8ou/UW3314nAqo50yPDaP08zHeyhIu
         DEUsUaPGRWz+cZ/IzoSe2QFUFb95xCzd6Z8W3tbin/fBlgBCVEu35HjOr9XD09yQyMsA
         4LfJoW2MtF1BphWxKUwFRQ5U+YfNrLiM/+LOFvzF/xQlY41Z6be8RjWJ8s9c6PH42gJC
         9h0H40mXaGCdj5O1PjUu9cyCAeVtdhODeXUjNrBdxFHQ69jIigOsSOqnOIu9S6faB9Mb
         feRYMNewJpxfvklffEif1SMYn1iwxnGwGSqePCg9SOW5Lqi4BxWt6XeeUxj20WSt6lv6
         cqkQ==
X-Forwarded-Encrypted: i=1; AL+hErEa/J6vNYjBoaIK5gOqEjoJD5I2+PptYxsTMKSclT6g4G/oIQqYUz+m2aQnT6pOQQVolRGTr6dzYKVq@vger.kernel.org
X-Gm-Message-State: AB4q+uHgCvcPGH8x6noS3ftqCSe3XN2Ej8qC1W4+GlPsaUE0fldfpW7X
	JgnGCTHU8sY7l1HvX+R6Zt3pknqdlkIwFRd5A0NxogHYkMj+9EKk4pHZKtwFBm86pdzz/gEbo+R
	flK+syiimbn7w2FbIjNJDCDbepfZEdjCY/ZXWmqkuXqZobAD91iubxTv0QmzPngg98X8PW2mC
X-Gm-Gg: AZFdTZeostLLov3ohDd4IcV/ougdyFvF2m2tGwGoeJk8kiuHUZO38v/5h5NpEJujL02
	3QNRExvzoC+gZYcjSud3mCcWTOZ8qx0XFYWDPgTxYXDbyR+7LFz/bBloKUhyTJdqoBr3Ml0qwCj
	kiBAcH82Dsncc7axXt8hTVIxPqk+ecSQWhe1Gd1f6r8X6JjcnNei7ldvJYvbX945Hv501kkUtj8
	lbp4C45b3+tsxZ0AF8z+zWtnpswU5t86BZbXhp2lJ8RmQt6myQ2MNw1s94pGRB5i4cX1/TD21SF
	f/I5O5+ATvXO9S4+L/p9q2ldz4TLS1spSs7jSZhxNV9jynO0LBPN4zxMDlVFVj+2Vpy7lz2lvby
	E0JeKPeeKF38eOn3okGvLBBnQwhCxBMeXujDjECVHHBtUAaqwr9EqdzicNAtamNHx352gmwSrCG
	6fH3ucrQ==
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr5224761cf.4.1797504430026;
        Thu, 17 Dec 2026 02:47:10 -0800 (PST)
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr5224411cf.4.1797504429512;
        Thu, 17 Dec 2026 02:47:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dc9sm159885166b.74.2026.12.17.02.47.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:47:08 -0800 (PST)
Message-ID: <e8ea0995-cb77-4094-ae2d-56771e779cdb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:47:06 +0100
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Jr1mgwZAGqdsfrreeYwIfcymnWrbAF4H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX0HBQr2Shlcpt
 yeM47iNv87z8VJX3+ee05O8ivtp6flVVxUdXruWxkyWU5faU7vKMz8b2vYhn1WHxUuOgbkSxLJV
 Cof3jhVE41I/ItnFWFPgMpnCHK2POTgj/zBAc7RM3kMDuCCWca1quc4WCGMat27WSu9Z+6rvQvi
 qP3PVN80+hoPLGHTokn1Mkbei/0VzT3fBBYGhRikNVEOW12oXWSYcDLVpzlzxOB8897s+Aairo6
 lNC70j8weQRgDq27ZwNT6c+F/OerB8uqdABp6fl+NfxemfqtfsrLIaGFtBy5Sinw+XheEoi0Bef
 sJH+vCEFMjX7hd5O+MLdg7KHcSjHJNfNapODwNdRwfRZz6Pdw/+hIOTITcVlvAnIRXulJ6X5PL2
 Nw5jQnzLyV6NFqgLrZcjhM3u+TlyVJwdj+ApAVUOUU8oaI/UaeZ9RayCYq/SKe4Eub15dRXQC9+
 exNiEzY9EQ36JI6KipA==
X-Proofpoint-GUID: Jr1mgwZAGqdsfrreeYwIfcymnWrbAF4H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX7qNf08zs9z/+
 CnT/DRhjDQ4R+HTInBCLASd++TB972J4YuwJIQE35pTzaH7L5yhQmssNT9LgSVTyNbSc8wlix+o
 Q/s1JRjPJKPH0Vqg4nVVudoCljUy8VU=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23bdaf cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=JrPdWQzYIH35A3UKWxsA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]


> +		camss: isp@acb7000 {
> +			compatible = "qcom,x1e80100-camss";
> +
> +			reg = <0 0x0acb7000 0 0x2000>,

All other nodes use '0x0' for the zeroes, please follow that

Konrad
