Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204886;
	b=xcRB8LWnuODHXbM1yxPwcbSCwGkYlaIFsDaVjPUcDVa4dm51rKCdjoryRfXjpqf10Hts
	 0hK1Zje7k7seSfFUTbfoqQk9/SPEAo0uFo9FlEQ2ShHWjr3gk8uk2oYQ0dPt0owWMZL1b
	 lhjAEqesnVEH1MgCMwSsa7xEQ+ghxO4K/Ike7fuuLo68l5hG+aBf6VyCoIQ9h+KthGUx9
	 Up8pDmrU/TkSs3Yu/mZUg+z7bmfULLJ5czrCaOCh8StmPNBOsZUclQ8QRF4ZPbgVOp1jl
	 wIHTHaeszqcQUwzjVsN0DEHZGXJAkEnhfVUczBh3Il53KkBzGL/WkIKoWluLDykEWmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=;
	b=rxQl/Aql6gLf9f+GVImhoIVW3ppkrSJF1RqBzQ2FySBKH3Kv1wwjANOZJyOqaXgd92nx
	 4boaaIcUfTR6Fd/moXFNodsD1TMYbLesgSKOLqK6tZuWyJHYLXKsOapisw8YBUtyM2o72
	 mwEYCqrXRChf/BlyXkfLv+C0ZXhip+FfZHnLnxGZJT2t5mU9N52EJ6dCez8+zsTkhxCjn
	 5s+kqKbMjKsdc7xdvLARMxG01OiwQbbG8btg9NNaSO4EI2AepF2BIS3yLwsdwREzYGcyG
	 UDxB2yjhVUBaamMOSkMiUERH8kQG8Zbn2k6vscs/ekYsE7JLRJ4Kux7skjWOenH89KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QCNPJ5fS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1859ZMv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5F1606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QCNPJ5fS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1859ZMv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26q3qB4112031
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 09:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=; b=QCNPJ5fSlcWxSfq2
	y98UrRmOX72L8V0jmm3Vx5D5/HgerJO0H+4FBMCX/iTUdEk++qPSQ6eJ7/u1l2ye
	bqdQrovmcb6QHTEtZc+moeGKOqc0Ztz7WB4UhnQy8DtpVRVNAehTItOqF+YiRBnI
	ogvCcW0FmJrZYYpF1Q5GfM4kw1snPCJ7FuYtiDPNJQb3nkc3GmabghxBMy4fI8e/
	EWE18BsJsWgLlcUOKvL2WveSbiSk5tY74l1Gd4Cszz1C61015BUur/XbfG1LX7gZ
	ZI3fP1D/TpfUdbLob8/icZaZEmyn6FPuiJa99ZHxmRVbYX77NfszYkXhkYGmBBZ4
	wjvY+g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkn03-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:48:05 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so19054861cf.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204884; x=1796809684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=;
        b=W1859ZMv6v2eiVelcbNQV+essyu+Kk6eD9o/Of2TDYjhxQ6GioHHqfQuDYOg7YdA9E
         Ujr3qi/TIsTXbbRtajmBMxNk1CKK6TMnuWKiMcsQ+JfIAnxHPn04/58Rc4Fe/7eyI8l3
         KTkOdAKa83t4DLdl2elzec1admpCIwzsqcmf3LgwbtUGjYBAHJLjwVmYr31axho+Igmw
         PO9USnVTU2K0EjGHTtBTuXa0mMhH+IR31CwweDgtGz0gnVqSwulIuXC0OAEneHF6s6JJ
         lVROGvGJe8IZqe33WyOp2yOzbFIkREjd3/gRbJD4QB+pgKvpLgv3J3Z+WMdeNxJj357P
         RenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204884; x=1796809684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4//8zPEGhopP2Xd3IfZSGkoQSBknI1YS8TT08UfLHPo=;
        b=i6wWn+eA606H2DMqj0mn1Xjo3/gqb5wcLAkRe3i+3PP3Fn3GA9SHJ+dip4rqZ18bNW
         LrpOAeZBy1kMFkKU63iXWQPYAtwBVkBc3jiSj6T2SRDMsmlYvWwuSWAQnkBlepSDDpd9
         AKLvEUCI8a5dhNWC0RQXwf857rKHweI25CjrP36OvipMTmtov1IEIr1SFbgk+9xIiwV7
         stwzyMim8ewUCGpojGqS4poYrVoGg/CO5ui1K1mMTH4tK8K1NG/a4WRockRu4RNfQqqf
         q3ukO3smCuzj10ir/NR9Wybje/AXYXKFDeg+tFx7vJjtnqj/RleI1+WwFxcOIOs76bTV
         OhRg==
X-Forwarded-Encrypted: i=1; AL+hErGpeqJ9jFecsWq9Qxe61IKHXrqateKAKc0CoVozWjKg66mqI40msoDS5/ZD9Kwd3hcNxWIXGQRI4aR0@vger.kernel.org
X-Gm-Message-State: APuU4Z+ABSBtoNGyAja+V/0R9el+o3771Drswnlz5zqo3bal85qNBWlc
	blPueymaOt2JgEFIkcNW+1aURmDp2sg2DeiDqhaYzXSCApjc13e+ys34DwdeWY3abby9gaxCdWE
	aSLWuXYQrgF106/l0oZuia+RNTe3RK9NUS9olcKlbydH3AdjGkVKzhUf3WcA0hEn8
X-Gm-Gg: AZFdTZe97frOGmvv+dVPHg/LZ0k2B5Si4HadVpCDr/q3Wa666v3Wj0SpFGJlYvq+AoM
	Mmr6x3Q8db415FdvRCmGT3CurafHv8eFaKsrM0VVnAaNe3afOei6VOWHxjSvr8nPPhUzJRQ7mBf
	Vp9ATs466KSjULQRWpf3g2WNyE+dch+hViHGNcECJrIbuWY1EkicjPhvEf1Z3wVuSu+cumtONOl
	6MW+cv25SffdooGeOA36Tp4spLSaz2TBM4ApA+ygtZV4/dOYhGUM9rzr7xK0nJ+dD4Apoz6X6uU
	AbhFRZSO5LW0Eai09zMVT8uFfjoc9AcqYyDMEYeWVLgD55PAIBQW/MY3zvrPrPd/8S9rtOcBCT7
	jZvNszFGDZld3IySmDa6QCaWHPozlsEn5H7ByJUH32EP20i7QBeCEIkgn3NfQG55fRr1ISw==
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr687969071cf.5.1796204884369;
        Wed, 02 Dec 2026 01:48:04 -0800 (PST)
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr687968571cf.5.1796204883801;
        Wed, 02 Dec 2026 01:48:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:03 -0800 (PST)
Message-ID: <55372c06-2ad8-41d2-9973-1f0f7dbfbfbc@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:00 +0100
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
Subject: Re: [PATCH 2/8] pinctrl: qcom: x1e80100: Add gp_mn pin function
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak
 <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX0sl/+O5nG4Kb
 63vFrUUxB+SnBFLIjLWwpjGEa99aF5iZcmd35MRKoRN+r9RQeWBs5hMiA0sGXUz25ET60PW2V+d
 CqryR1WLYdp7ODgihrAdPeVQ8ZxxLjNbZ6Ty2EnYJ5SKVieyA4iyIKFQcb01r0ia5xl0JZkDCME
 VqUgFYqNwujV4OJc5BCLKVEXwbicMPUJSJT7XTEbwLbk6CmyCqWvvmcC8owdUxbjMvT3ikj5tZy
 1sc/qV6B0QJSfz/amZ5/W3TvSjPS/LCoyJy8+GxhIzGG034/Tx897wVQ3nqO2wbHkreLLn7+Z8n
 M2/jFClgKQGYMwgxCQubngDpzx/H6IPXqWk4OiVNj6+nj623cQK7SIqNlwLLAwjcbPvF8RALv+L
 yhI6/kHQdBhCiVAfB9HGVdZb2JGtycVmqusrNVGw+mzzzJuWJTHm2g7xg4EuXyrV5j9Rdq2KUWQ
 CzhlweAnk5hEbcxbgyA==
X-Proofpoint-ORIG-GUID: 0XmRPKbfC0wjIsT5VtvxYUKahO5sWELY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXx+7sFjYbF6vO
 45AV2TJmgeKi/viDADzBf59HQDtV+/nRvnwB/nIRBzu3ONdfF9+J0kKYEhfb82OGUCuyJcTeKsM
 B5V2wgB3SpKWk6dTftQ0tBNWdfSu1tE=
X-Proofpoint-GUID: 0XmRPKbfC0wjIsT5VtvxYUKahO5sWELY
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fe955 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=zSlStS5uErStvDwK_90A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 3) on the Qualcomm X1E80100 (Hamoa) SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
