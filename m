Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032210;
	b=dsVW6VzzKWd9jTtwLVjQHS8Sou7NoPnU+wY7w66GRkPT/52+Pd4insIsbXSW9FyA3hJp
	 vTnhT80fyBDiw1tk9klDkEuqmmHyzfwkN7w0w3TUGcpuBLkK/juaesf51lWFHMPHpLhPW
	 TWF1iueUfzUOUpKd7OhnJqs4tBJ4W7184SAiL+csjJ66qY+a84SfOeLhx6Pr1OAAu3UR6
	 ckANOf48VkBAvuBI94034U4wlds+fb/NCn4vWV29huQAgksqtOx/0xgfMnJRFq/obBmO7
	 tWm6b88Wc64c+Xxmyj148uGEPAQVAcbygX5qgQIXZY4v77YDusxTCvVeoJgIPY7A3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
	b=O0zGG+ivK8mlZg5Kk8wvth8MR6N9ld14eMm/9hQNeTXJjbeyPzQkWmHTLfIoj9lmAMGV
	 KvZ1kd6xMKYhWoxQjnqY6Alb+8/Kq4T6ZaMq730eTEDtDwvB1d0yOiHi7yoBrmFSqRekK
	 Q7wICBXgJMuk8RwE51A7W5L07AByaiFaudQiGr7oz1aaAbvRVoRPQYDR5p1bV/T/ZuYsP
	 jhNZA+boz0pKRwueU8YsHBu2U99B/eaPDOjPMudMdx8jmyNG1KIiivsWcAIUcnGsBmWGk
	 4rCkkU1bID6kuyT9rAbYtrRQTbrvvEjJa4m8oAIQQrrtzNyOGShBzdFAQ7yw5IQUFQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpxtcJeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLPlSrnd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821C1606A68A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821C1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpxtcJeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLPlSrnd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VId82004681
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:50:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=; b=JpxtcJeVFYlvo/Wj
	yGDvHU3fi71A2toXbgkp/obbJTsYDkij6O2CNVMiyf90VkOI4WNNmviQ/bYDwgQJ
	7pJTpLl95sUpv8tjlHjnGaKFVNHeNVs+Z918vsVpQ4RHR89XtntWetRuPEiUPTem
	Uj/HeIrCuGU+8UqoIs+e17erSCSChEFAYlsEMmMoWgUj9nWUwrOPoPWG7NNd00E1
	3/mXpcKvLWlpI8fx8WNXxX0rAFRherV7UWE2loR2pUrZtNk6bD+HzX9a2+UfOfen
	YuHKyA5bxVCC5g7LM3Q0/9BgKpnAeTYLLKqH8HV3NZiBAiNtNoqzFCoFVGSh2nxr
	K98ssw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gq74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:50:08 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso15968871cf.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032208; x=1796637008; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=fLPlSrndsP9TsI2TKUWqEbJktDunMshKoQnn5VXHBAjf2sh5DfMW1D7+K21uV3UAaF
         qHc7112r38j79NIC94ch2cWXBZUIwI1yeXmTwTad/kF8ip2/VWXXPBsjUAk3mGOG/ff4
         G/x7oIDfioIg6CkoJPBi6VvcOwuWHZbqA2CT0y+T3KgxJBqAbPSVGbGdS5FoaBmBN42k
         loUlj7pF0+Dj1jU8ppBHYgzDuUgDF9FUWv/hd+KM4LMwAWxAifoIcfiSMG/8AY9erWxc
         0icRnNg4HKRrJAO9M/MMi+EQykOaJvl4F4yoH2RSPBwqLhMR8vT2dgXwzJyQWlrMWVGg
         sCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032208; x=1796637008;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=Nz3yt17ixJaS7I6rem4HSecQX3VWuLmfkVTc/6iH81akT78VQmPpf78VFXj+vPXocw
         OSd+YsfZhq+EwosyYAF3qnhrCvgNAFHXxAo37jfddxS8ul2fkPZjlGNaypGtuAQBhsua
         BzxafEcYNlH89nTexehQcq3yP3UU6QCB/JYTA+8rwPJuv9VpBw6O5UtHVUAUaXWGg2Yc
         Yl3CSLhN+v3j2Fl9xmX4SvEMrtqgQkOXOAGq+L5bGZiHozcNGbJpRrPuUwEOJeT/N3yf
         exULHFoWFRzTnNKJxzDtALynvMVcPcAMuUTleruKquiUBHOrhxin1lnbnck89TA7Jbty
         jCWg==
X-Forwarded-Encrypted: i=1; AL+hErFlfHtpnreDwPCz8nZWDr8MAYAkgvPjeNWX/7sKXHBQSaxs2CQIkl9ReQuQU9YktvaygWwxWB3HIwW3@vger.kernel.org
X-Gm-Message-State: APuU4Z94npWnr5sbqchObaeH9XAr0N8/RsOqz78uCy4491xq6+EaEcq0
	J5EvW5f0AJXHlFrcrKXvnGdjthUSWuOApVOM2fWVoNvmifa5TcgkMQep5iCP2wX4V/8fpF37qVc
	e4rLbakNRuY+e54hZDetn8Lnx6vnknK2M6oIFQxXHIKUPMV6FvoxhB4DOd7Q8XxIo
X-Gm-Gg: AZFdTZdRCLpkgdT6lXxqvPCmPEkE5wpAv711YDkNCRLb7VF1emObU0+yqIVqsA2JDyV
	R+Q3Q/nMQ9MdU7PdSWTiosDpDlVcQYeVsAwdqsaGSKtiINlGGSHXF/n99HZlxf/KAuObM20aU5v
	tod/dthHYxca1ANnXTrBYriQBA7kyaIZdSQaAX1rJ5T/cg63Q5YzSNTUL5AqhdwttOz/VyquiJg
	IQGE6ZW1OYP1nv3m8pLQwibf5C1sZAyTpkdqRbTlzZmoUH1PYd3NdSGp5mrokNkev/SkZQcE9Xl
	6fz4S7EbE3C8IRHhW8V4YmnV6ad6KPtUMipzzBzC7DNNr8/d4JOEqKIeR+E2ftk+DQ51oejW+IG
	8pmGvpo0DOcvzaKy+Y8upItt2XQRpdKTDx8I+nUwA87TeBwW3tNdW/b6R51aYN92nteXP/9M=
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379565285a.2.1796032207759;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379561485a.2.1796032207306;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:06 -0800 (PST)
Message-ID: <11120c08-6e5c-4c59-8043-64e94e1cf6af@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:04 +0100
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
Subject: Re: [PATCH RESEND v4 11/20] arm64: dts: qcom: sc8280xp: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: V6KFrac3G1DgMjHhBk88r0PBd_XDOgMe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX21hDtWoLVGkA
 2rZrH8/BS+S1BngUQ1umG0Op7EKjI0PQbJnKbFIV2Yu0we4x63NdP5eLym2KIRZRoj7DCWVsSlt
 RyXKF9lrGABLbtr2R5jK/ph/nNYMWS4=
X-Proofpoint-GUID: V6KFrac3G1DgMjHhBk88r0PBd_XDOgMe
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d46d0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=w7WIiO11R-0H0eekvWMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX1FCdc/w50dS5
 QDy2F3deA8X/86tLj1Gz+mFsb5mbN859dJhKCaivm3monm3crZldXAPPZhZuLDG4auOUY/Nhk7B
 eBZMmMu6l/K7qo7ltsqmmR7WBSpmKwYZnELFY3aFjWAMrGkUQCex5JKs0s1O7LUW5b25RSoMG+m
 nmyrmNvX3CH7MMOs9z6oo1odgSCLLGwMwYvOHAO9cXLXP4pfgMN+AhIhRt/7VT0Hg5dOA65Ur0u
 rnS+tL98sqfh3VGifXvOsQgb5otsRgd/34aPHK+7wMf5zzWJN4vGXtmMKBpPViBrQlcPE6YNbMH
 cqwyKq1hYaLm3/OqzdybzrQu4B+x5XSnA+kwCqEdKJfWvgnoyFCetIQKKJxXSmvf35qVucrWKzK
 bA/WYA2UlsgPDkD6klwS/cuBbEPUSzV6XEd8TLzZF13sSiA0KjOER4I45jiQHk4VJWqenrDFzDL
 sVkClmSXBmH6jwEsk2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
