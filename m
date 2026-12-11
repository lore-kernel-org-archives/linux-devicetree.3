Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995799;
	b=5fI0i6C+od/dh7S6Fx/Nol36GSG9YcNVAXrQRGejQpMugz2rhGoDfFh8+I5xi1fG/Mvw
	 6tjQ4KQsnE2Q7nxxS75b+RuT0bzf+/mpfLKUQcf+bncpUETj1PUj+SdlSYpfWV5IadIh6
	 3KzudNpfVV+NjM1N7E4drQoQyoQYXIWypCcRn/1sObJoDi5E+sKMY8uub5jzTUZBJDVHy
	 dVeOjeuD3BDfr510Bd0qkCfFz439oXWS1uabJQwOlotnjHmkdUMRXRjl23w0f+Yl8DoKB
	 BijIiDL6OoU0YvpRqb/EareTruve7PQ+etp2Sj6nqtE2sBtKa4x4WWKdrU+I/hGVp1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=;
	b=MV4gjhVyfJEOZQu+YKdxXWPiOv5kRLSGVRwJwEh4pVpzJu27yDfjQm66pez+2x/5opXq
	 GjjxRm7GgpatStS+xGr7HQCpfqXaPWBLEurW7aEIcnXkqdGkFBB9jtrb67pZN7wZOJ/8o
	 jndf3qFEQqeGXXDBVw0w+6unDTTStykfNFmu8SnruLxzIDDehiFVo2v4M5KB4wTZXj1gt
	 +KWjYSS6UdJzmVHf8BAkD+mG+1mxjSppH+MZ0L/FfV+/jCsnAhWa1YmfwFxjxJ88BRr+w
	 gLQl+dSLdX0fYbTZ8UCg0fWjNlTFNF/yax+QztUSgzPnS3Md8cVF4NPgyDwkB5Sy4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AcbfPpaE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BoaPqSOA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACB5606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACB5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AcbfPpaE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BoaPqSOA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pgsv3513410
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=; b=AcbfPpaEyoS1yqj3
	prQLq+ejUKCJp0R62Fr9zT6S4P33A6htlN8rhGqge2/HgW9JVEBL6xLxYgQhhW/z
	+31L0N8COuaJ4ZYse6CBEocuuQnHJS/zgE2sbVE2oBEs853lcW1XT9RmTy6JXo06
	xmMjqZG093HxPAZLzko7iRP+YNQb2Elj4r0R3ksdE3OPZH57d/7u9Ji8E2gO5Mvw
	u/ztt2XrGlczpCf3+oKBC/ifY6wRdJmhhRXW5UT0UfV6Fb+JQvh6d0vbB9yQyjPO
	UV9IQgdXpP01ULfqD+6o1cROmoJuKuuzRfcS45bSgqsYkSALV+QL0O2DqJ7BeGgU
	9o/Scg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbdxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:29:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso2638361cf.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995797; x=1797600597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=;
        b=BoaPqSOAE2DVub7Nag98/QFh52A3rieWeyy9cdOkQDFIRTFZcdvgTyMqrXgrbGwuyt
         bGfton48W0mqkMr4kPj/+0Dt1owo/b1OMQFw6Wp82oVDsRUbY4Zwu+1ki3NTXTJHcaAz
         DeOgjpwwt1nOSZwoDRqHw97hzPM52QxZ26GWZxu3/KsnZs+c9KNaBp0NO2dLKG6hc/vG
         sfDF9jVo2YuglNCNXhGczdDM6eU8a3187FNGqThzVVGhJ7Noct1S0ku1j4LFTGGcAik8
         bnLNTmJRk5Qws6o2jKPIkda2Z0IcA2a76D1+jvWkj9GOae0HDSH7bE/9U4eZUnmL1C2g
         4AXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995797; x=1797600597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=;
        b=RwdRbQQWsmzl5EyogCswn9GA3hcsa4fheIuULD5BzG7bH+B5V4/2GCDr5TPKSca9j0
         XA4uyHOwjrCg8RQ/TkmzKic5EXRqYhcT+zghJxi0dn9z+40xRcpCvRtAppLmG4Y3S+5W
         OqjU1xkqjlonbsy0CSsU2goCmo5K/65tsCRF/VdY9bJM4WWK84B0YB6RTx9M3UtPX7iu
         KaJhWpP2YC11XIrjllrkjlNx3RSnbJQ1zF3k2Ut9S4LMT9s07v9fJubhaOhxIRc7/B+2
         obqSdcyKrx9Cfy4/+czWDySZgW+I3yByYP2WWVJB3/Jk5eHR2XE/T1IWxMZwxoT46vCd
         yGSg==
X-Forwarded-Encrypted: i=1; AL+hErHfxlsI+dJwa3ApgTFqFavg7aRcTsBmnwZ2L9LyzP6MqWCWhYW3PGMEjRKR43OxBcas705QTTmQldqy@vger.kernel.org
X-Gm-Message-State: APuU4Z+bRDY6xslKtqzqYSHSBZ1ACuXiB8vuLOa09d9dtTQJdriFKpg8
	PWDing1fLJ5dGhkFFMJFZ9yWBweQ7lCJ2we54DHztJvtDKvKfs+um0LUVIOmTXjOzTZC1rzexqm
	vsIsAPHdjJON/cu2H/ewb+cONgt2aZ8Jqdpk2kWAwYvNdAcQsCzDa7gFZVEOb9c2u
X-Gm-Gg: AZFdTZdDO2mTpcx5MwwPspa80wFKZ4fFMeDu04+CQz/ylBITnjpvNNv3wHj9W4bKEPj
	wNmG1Ebdc+NuuvWpdGG9ckypRmU2YrRnmUkruT/nJYXf1U2g8W1tQSaqwq2KvTgCpfU0FxueB9m
	tf9A6anDiLHsgICioliNFx5JP+k0Itg4hurpcJNq1q0VNyTUI0PwBalh+gu1kCg4HxYIxMpuG23
	uuYZRne0GAk9BQS8IrOke5YoSp46x3BsJEA3V6NECFElZscmcZzOdGucaqejkK1hsk70Q6S4p5c
	l2Zfra3b6B3uscTPmY+oFPuz7eeEZjY1Vr0e/RbcjOCq9kCS+EhQDCMlD0EGMTMJ41ABQ5tHpf8
	gAY4+83L7SFEmgloFk3u/+V4PKj30GCYKb1pwTLeda7BiCrXDorg2GrEi
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr22002071cf.3.1796995797461;
        Fri, 11 Dec 2026 05:29:57 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr22001451cf.3.1796995796828;
        Fri, 11 Dec 2026 05:29:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm81336066b.43.2026.12.11.05.29.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:29:56 -0800 (PST)
Message-ID: <618094c4-34a7-4c46-8edf-8e3b7f8c9ebd@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:29:53 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to
 mdss_mdp
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
 <179633666754.709212.4451234231315578019.b4-ty@b4>
 <20261203230657.484573-1-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203230657.484573-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YwSCCBXeV8Wr5I1y4F9-h6ZriVucZZMO
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bfad6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=tnRw-vYIpo9gNyT9X2MA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: YwSCCBXeV8Wr5I1y4F9-h6ZriVucZZMO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfXyC6YGMTALJBu
 R/Bw75mr7EkO9mVdJZ3iF5/8CUxlYrWARDVZbO6fNFPz/bSngTaadY1ScgTgZcNRL9By9/gbJaf
 fFaSMyHVm0s6U5QhYRL9W4ldqlThMthuOzjj1NWCgw8/vKpTGMWn2nENLqxKhSh8t14+8zaxqPk
 pStOrc8ZhrScZMTtXSHVfiq97jUrSVVEKGizN+VhgGvD16EaRHSszcAmiMlxweveS7bGtvXY2XC
 8z8MxWDmysUDlsqBbRsDwCatUGz1UcszUHBEEHzwrd5zuIfYXmWU5AANW0p/kbx2mao3sc1LAu7
 TKVQEWTDJRdo65sfM2DkA6rKHqwUG+qZYKgB4qNhBRib1LDM7cgmhsacLXXBrLJeljMqAERFahB
 SgVwVXt0CZurq+RxmDOM1DPwpkZI0zMMuWVeG6SXUBVos+uBYfbC9s4YGKq4+R12a+QNYG+z1ga
 jiEKHzEetUAWmZk0Ttw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX4ajIMmuqiF5M
 UfrGuuA8TymWt7CWB+ezc4OMH+vBuv9Q8uwETzRSMz1bmZTJYJLLtiBEJbFwk1M7S2uHsclo6+L
 l0KuwkFme5LrSLD7tssPUXjN1j2IZ3o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053

On 12/4/26 12:06 AM, Vladimir Bely wrote:
> On Thu, Dec 03, 2026 at 04:24:30PM -0600, Bjorn Andersson wrote:
>> Applied, thanks!
>>
>> [1/1] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
>>       commit: 4b8b733f3b2d999cd5f90d817c11f33725796a8a
> 
> Hi Bjorn,
> 
> Please drop this commit for now -- Stephan raised a valid concern
> earlier in this thread.
> 
> I re-tested on SM-A300F without mdp0-mem and couldn't reproduce the
> underruns, so the original issue was most likely fixed by another change
> we made around the same time. Looking at other msm89xx platforms, none
> of them wire up a single consumer on its own either.
> 
> As Stephan pointed out, adding just mdp0-mem without the remaining
> consumers and sync_state() doesn't help and only complicates DT ABI, so
> it makes sense to hold off on this until full interconnect support is
> ready for msm8916.

Instead of dropping this, let's wire up all the missing interconnects.
Since you have a device in hand, that should be fairly painless!

Konrad
