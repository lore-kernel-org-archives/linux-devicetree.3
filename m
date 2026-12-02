Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204899;
	b=hh4oAmDlxYYinOvaDLhvw0YtQmuPDlFkcU5Tlv3rsDW1xEmlHCKcz3U1VgO//n9ssWy1
	 L+sZV8JzU0730ZoRlzIDoOYkRgGmNgLZ8ZsrlQWf2sP2udyRTGoz7xkS4NxwyxWKJyjbE
	 sMFKB/C//jcrNoyi0yS9adctZ4tF2RFtKXQYmIfyNNSmWjZ5J2yerVVAjV7XNO7e00Z/2
	 cj2IEIoD3shkXnhje9qBhQ5JGTLkQ8atXFCL/hvpJ15TZhnwRkyaIsKUlzeL/GAHO/R+C
	 EvrqIZiIItBFO8sO4o4V4getHBtRZNCJrVARswh18a28weqEbB9hKk3kk0NsKlxlQEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=;
	b=AGf0RU9Z5WJq86RG7JOxGtB4BM1+CKFlIfDkxyioU6cGnVH1uAcoFCfFmf9gP3aybV3H
	 HN6i5VcgVRjivWlLVU2BDNCJ56bhxhFxicDT0iXm0NrzcKyG1sh8jmANpekAKor26BGPK
	 w2XbjoTRvyFgHx/rv7gW0/2vXyKdEZTiTyhPw1cqiVCnkMyTI85VIPH/wJnhZVLCrCequ
	 cPwYMK8SnND5AiZ9HTvhHWtPX8NMoHlC7ODpdR3cCNgUJ5Fgo6IjonLPUMyvA5KI085DK
	 ClSwcWrCN9+FXGS6X4HZrg1tMLjticlTaiI9drR8Zmzh8QyCxmfP0ch+bZu3NyLrJsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afo42ush;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZt0RG2P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409AC606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409AC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afo42ush;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZt0RG2P
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2Fr854623
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 09:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=; b=afo42ushPpYBgUta
	pgbSfu4zKqiKJGPirdY67F9dT6DTSGJii5QUMA7jzultoQNxjMq0WjS1HjjCkRHr
	uIbWB4xcZwh5S9ItnB8iCm9PIQE5AGZy/devTnmXb6M14C2qA4WBSlwJVdMQ3eGy
	zWFmTtKOR5zCf6PKs27+tj8qPzFy1FqMkju+h6MZGnTcs75Lp7M+LmFWbNSfafqS
	yddpfJvQJrsOb80Sd/bHMNg3s8kfKC/pPeaMAPnih3WJDPD0cXrXQKG6lLUZZp1V
	6uobLBBVjntlUyBWLmx8NIRM+br1TIJzEw/+V6BdCrYeZLTY4HIdSkdVtR2zBBGl
	7+R6XQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyayv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:48:18 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c4997063aso33773671cf.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204897; x=1796809697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=;
        b=dZt0RG2PRYuM+zQM4X55Dt5u2LnsFt2/HTCGyXQr9JjiPX7jACstS6gtPwmA2TX0MR
         ij27BF+kyBdl++Lu6FWIDf1bDYFSjtvrP1h3rQNAMOyqHl6IlZceNrxb5Ddmv3mVnCs/
         kbRPEskTr1pG5ua2UL5/p4vE+mYu4oASLM1mwtmQOE+gxyb8VCTSocR0OL90qnz7R6Do
         k9v0sQnHgCa2vUeTPEMGolEhfmsdJP7UPEQtGWDso32OXG+TSNpedalEB9GRKo8cKX/y
         nx9nAGr1wfZUqys0fWpjCRK5qvqjUz+3EIGSKOI7A9TH4BOmtmA3QYg+DDFKlm6YcG58
         sXHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204897; x=1796809697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70IyQSs8CFtMIf2wgdT1PxoozG0qI3EIADwiCQjTRgo=;
        b=gjCkDaYmhjP8eMyIZQd47koI6SA9wbADm0oFSRyGuhTAivGCfudkoJPT2z8nVa/7C4
         FQ6ztyEENX9wPzlmChdyF3VmjAxsT7Z9v2EeqqK1W7DlmgLWuP2hBYsusBwdFrphPBP7
         hd2jIpjhxrDxsDJS7YCFiCpe5wJAsQUsGUX5aaOu6EdCF1QrvqIQa7Kdna6vy4yvkW6U
         ct5R2KNlc2NZ3VfunbURxM4K+SYfR2pN73765ZXT01Rdxep7ft8dic8ZjG7kvtYZysGc
         WqHhdpNX+F1JiGs/V7U4Z7bwJBZiUjOqU3c2ODxolUVTDkKNK0uc0rESSD6fTnX8XgeO
         1Sdw==
X-Forwarded-Encrypted: i=1; AL+hErGqbK3vcUFiC7FtDEm+i37oacvLHjnNXnE+X58iT9aX+R9EcJh44ddkqB+BrzLqMBdjsGy6RDLaT3ik@vger.kernel.org
X-Gm-Message-State: APuU4Z82wEs6SOjmOZv7DaWi5bxevLzuYkVggVg63RcySmQuaL+b9eD5
	6vGSSUxAz3dmag2BN65qejKzlNgeZ8DTd5qBCRS3nuHK7dmBJI0NTp9IDm2/A1Ae4fI1qEw93Iz
	g0xO/3hcoPytKFlxlVOJjODCGQQF2OYXPPgm0hFIKAw2P2yw2yCQeS0AtarLLkiHH
X-Gm-Gg: AZFdTZfomTwZQHNNH7wbTNF3EpmMeL2rJeGY/P9svLDtokJGMZQ9YoykegM1CJ7Aawv
	uwACdLNyu4Q1QgG+f48iZa8kgLeCmoiqpdmqjDRjQ4mt/49rnZlx7FukfrPMoAVsEwCzuZzEA7z
	e81Y309s8Ffy1fCFXB+6Ras0W7GB7AjT6FwrV8yDBtzeEekJ6AK1JDi8+tWR+Rs9QAiQLvWAHR5
	rJdw4xaGuPJx+mVnjVVd79lMgIZHiEV6tzL9pQpd7YF05SERs/kfF0H/0GCeQ09R20nQlu/L+M2
	eKd/3WBR6Qk9oQGIC0x0eumbiZDrkFU2SslSMKbFxjW/uydqP0RvvTXBFh1+H0zOsnk/lhvh13R
	J0UXpuvSybTuc8CNRFK3Xs2+eiz+ZowqUS4c3CwqaT/CsbxHseUs4biejJZ9l0ldoEmFu1Q==
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr977248616d6.2.1796204897492;
        Wed, 02 Dec 2026 01:48:17 -0800 (PST)
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr977248186d6.2.1796204897067;
        Wed, 02 Dec 2026 01:48:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:16 -0800 (PST)
Message-ID: <dd7dd6c4-7989-42df-ba45-59e5ad966ee3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:14 +0100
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
Subject: Re: [PATCH 6/8] pinctrl: qcom: maili: Add gp_mn pin function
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
 <20261201-gp_mn_tlmm_x1e80100-v1-6-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-6-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fe962 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=slVYLcRlSQjKEEHK1cQA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX/ZB6bkyw5Brr
 GnVbrpsUNq7+c5PSOsSKEJ8mjx4vmNkteCVaUXbdUmv2+7cNy9oCcdkCv6Hf5tYofLZlktu1F/b
 X/KmYBvW9lbWzwn6EAlnneG6vimKoL8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXxto0PF7FFwT3
 ysiofgi/DQ4HYyYWVo5JL4VvbJWF1QTBRMOvG/qQo2m2f7epvvsZcHPjLYcGYVj3lkyXi5y3r1t
 jjq9NAh4toEuGaJ2HrDsEfdl2HA6bo+bD8Y3eLvZiWWkCt948QYvggiJFbSf6fSZZc7fWf1rkH5
 ZKGt3lW8WJb6UHDq+kBiPFXP+Eog0PHNpA0lbiMPUmncX6vsWef9wzRJguQV2VkREigf/B2yYOT
 OS7tWyyRak8i+vGWJ655LkdaDbdi5uW0lTVOhxlDWlfHF3R1xLL+MnCVlHt+8dUVGUbBnyW6b+x
 a+3Fzz5PvD7Dkwci5YD5aqJYkozpjn5GRkDmVy+SgKJ56f4U5mRgiCnDXO1ezPAVGWo5AwKZyTb
 WlzPnkn9RZFoqXYFVunYjEkX1ET6n/ApcFHHkUDMo/TZqb2+OQxHhSTVlhRmG0RWYMq82KGMGzp
 B430SSn9nw8lChl2WnA==
X-Proofpoint-ORIG-GUID: biVRQP_vrPpHT_FNctf290soreSnkWr1
X-Proofpoint-GUID: biVRQP_vrPpHT_FNctf290soreSnkWr1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 2) on the Qualcomm Maili SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
