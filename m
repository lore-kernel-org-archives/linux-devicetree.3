Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903275;
	b=Ay5DhbpIf/FUl5BmIVIL52tvcKCUiJBft7I38j5nhLXVUxMI4F55nrwN1aiFh5ldSZwt
	 VlmjrRBoa74MJitGjdNRJGQn8Ki0OEtGaChJB4K2QX+vGT/fUmnH5hnwIosnteOJQ+KlC
	 COtF/ucSi8DJd7x+46+IDC4IBH8yjDsTNXYk2n1dw1ci3PtMS6QakqQQDisax8cu4Ueuj
	 SciUc5C2kuW9E+2ZMnO7B+dMC25ng9Vp27hkZ1tt5/M1JdsgQvFgmKvSG5PxUAkbcu/VZ
	 Rbt0hU/0vbwN7Y3dR4EqjxGhjvhK+bnMoiS/5rg1b2BQhgoy/QKdamM5hwGivILnLpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=;
	b=vMVPMs1cQiAB+yrC+wXhF/5mNpAWtC4hthtGHakFIe9SQ/Qzst6Zr6+XWMw3V4gG49Ni
	 SyP+SZIz9ex4gK44ekULz+aIWvYspx01vZhm8/+UTcRLZFzzwWEHf9n1bv8JpX+r1HqCL
	 +WX0eGkui6BxnywUJvtxQmOF8OSh2O/FTfxvfM64O6DOh3K69wM/GAJ7t+VB8TpiFg4dw
	 YyQKTQ3LQ//L9u2NIiEcL9nh0j92DPjChG8o2Aur4bGsG7py/s4VICeNjErFfUAUZexi6
	 ssNzxajqS1cZVGoL4ji0Ut7iKDwzQ/SAbO9cgh2gVbBQYdCYdYLiTLR2whepfovH6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IHcNU1hn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQK97xJa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78075606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78075606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IHcNU1hn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQK97xJa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABX8UL4012936
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=; b=IHcNU1hnFcjWatGD
	ckFyFTIXizoUrKwnd/zk/09IeQNZY1yjb5vqrhi88zQl/k50QkWsHQJhAVh+JVEl
	ldWhTmyNVB3XKtip+VUSvH9lj4f1PX9lccGScfDBZSlNjnxXNo97Lw1ahjGa/s04
	A5N1iGBZ9iuHIVX7X0y/OAjcMeSAe6HR3nS1jBpX3J1WY1RqYNaJ/AAWiPcMoQqt
	K2/chi4Kk4Cp8ZmYMOLqB+iO3s4uupDQNN0fTi3Q3ne3wYlxLG1tecNX/Avby3/a
	ULuZM6eQNGfcQ/qMzIWs88IxqZ5pJ+J2PNn9JDFMPcsfyalHAKfHUoRdeEnLqqGH
	NGRmyw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje97k0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:47:54 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so4682391cf.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796903274; x=1797508074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=;
        b=ZQK97xJazsNvJB3OtsY3Kc1+KCQeVKCIZgW+4p2gvurOH2UveZGxfz4vEAB4Futvde
         3ZoSLGCtXhSMbny2mUtjqyrTp71jxpx/CV1ePT6SK5eZTp9UYNs2cGPQucnKqgqZGuM3
         hh5fKdMxGfTP1cuSoyrkA6DgMRIX6c3AORAoVThN8vQJ/ZiH1itNKyh1rPEj5EPvWvAH
         k/Wc6rCmvUFtdTxnT3ACRkijfjFWNFah9MzIhyBagslrziHT3gGpY6Qg65MOJ/RYjhI5
         r6uS+8Qwrm+xVlp7hbNtU4DsYKn68KE3SphE2xQ1gtcH1bHyCVC/p8maXZz3OmJ+Kyeq
         NClQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903274; x=1797508074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNWGOU11lh77Ms+S2CT3v29KwqgzQ3JQXwQfLOHqBFU=;
        b=PNZTXF9r9GSbQ+4hL/zNAdDD9hL0EnqQxhTwzoj3qTJ2BFrjIOHU/OlohUm8AQTLVT
         nSPTZ8s2knaM18GsfVC6N0b7M8UY3VQEUk4gcYVig0e0QXpEAiymhJy1iCU87VANx5u1
         InE487rB5JGAsCrpuXIGo+XzNmkFp4bv4gzy/r4fBeppFhFNsv3z15DczjdtahaoIGOI
         cQvhM+BYUPbAhjmVF8huorB7UAwz0lixZ2fpgq8p/VDFdVRlTYBLMGCWR1bDlHNfAeTp
         FxlQTCA5SO+fgkDYLaxHRcYWMUXdHiMemg51yHyaoGLOwnjIkfuiHS74EX/pSpiXzQHw
         OezA==
X-Forwarded-Encrypted: i=1; AL+hErEjstDmY912VYc17AlhXa3Sa/1W7pGCtwab8CtJX5fjg1DF4qVblWgzkKEJRDpQV+9HgucESNpcdIIw@vger.kernel.org
X-Gm-Message-State: AB4q+uHSPpkUXAWsQEdB2b1P+DQsCIy98LPaS5EEV9B8+QOpr/rzGo/p
	Vssb9keNypbsJUEEp70l7pB9KFfwGo9GzhBva1zpajNra0HKGKnz9XW2gIw+EG41EoEPj/ZeJ6L
	+lgnZhrp7Cxo6p0S4hNv3OpmJnQ6qNFe1e32X68a5hDWhUx62jXHFU1XBxiiLEPwS
X-Gm-Gg: AZFdTZfCeEXcX9cIG9UDsiKsvWJHO52N1AGX/MBcLV5+QAYDHMBxSgxEIhn3RWwS9rk
	mRQBBCVeS4CDABDh1y+csHzw0kze6jgsQsdQM+28i/b45yf8kkMhUs33jdd5ManuNMG5sa+1kxC
	RVXvvI+egQZmWRNsFYEUY4+GpbSXDYgnEWrBzSdyuek34oFXVOm2uC2VdObJys4nlKIUjm4+F1/
	LauJdvlTmiOWqLj6OpPVytMN5bk2jkQCnq8H9gzwUMZG43hwANM4yP7bm+pkfzlhqml8ANFHAz3
	YNO1aNMOYl+axoxOOhWBERm3lQ6AUczoaNcjgud4E+E8CCCSlp0GIdjFIjSkmOZIQofKHP4VLD0
	7LAWcqeWWOTxRqpqqWmjfYFiY5Uyh3HjFnutq6EbI6LZXs2ubopzpCOLU07Ncx77sBt5lAPQ=
X-Received: by 2002:a05:6214:48d:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923ca4c993emr89047346d6.5.1796903273770;
        Thu, 10 Dec 2026 03:47:53 -0800 (PST)
X-Received: by 2002:a05:6214:48d:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923ca4c993emr89047146d6.5.1796903273395;
        Thu, 10 Dec 2026 03:47:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm184243766b.34.2026.12.10.03.47.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:47:52 -0800 (PST)
Message-ID: <edc4cb63-976d-4f2e-9473-26ad4d71e892@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:47:50 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a916a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=OGPjrO4cEc9nJecxL8YA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: zzpPhEHbZt-sHQAlUfVbAuhjTp1r4sys
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfXzl9qPIebAp0V
 e8KkfKyjW4CU9ScmhHxEeBvBRW255gj4ErDQU06sLLMFUGBci8HQpLbtXuyFGS3baUMjUbtF2KC
 KEO6IXyrD/88z0zUJ9u4AunKPmMukrj12XxtcuMOftu6EhESoRpiniHgEaLKRlTUlXbSuK1pF3s
 puGLb5X8Ay2muZvuFbblEetzwwMpfJboYt48HLrEeaSAki/TVdY26Ao2H9yaQ/7dVFrKD/GvyZV
 9C5L7KlP3y/V2GhzOstEquAM9neKa6jlgByuemXfmGiKAi7Y29/2sMp64lldmlULLOLoi9pzKyF
 hXMto3ofYDee85JugHVhW3quzXl2T/K3RezU60V1ycPrqt2/Dqv9qwCyg2PEAJWNQJ6E4gNPJLC
 oWw+Hhuh3MF4HQDbghnqck5SppG22Gm50puK5ebR5x96Dwez0zp07fb48G1PRANUvZT9xxhjKwN
 SoJZYMhzZWWm88FmUtA==
X-Proofpoint-GUID: zzpPhEHbZt-sHQAlUfVbAuhjTp1r4sys
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfX5QBVqZICUqLY
 W1Hxh69wljuvDKX3kUClI8cFjL5hcseWwgPGwpmFYuX+7UCrMIgAMrICbVZsn+FlLZ6eH5qJ3t5
 JA7DY2uf0WbvQkdnphIZW6w4Yha9iNM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100046

On 12/10/26 6:14 AM, Zijun Hu wrote:
> Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
> slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
> "pcie-m2-e-connector" to support more types of WiFi/BT cards.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
