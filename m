Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032271;
	b=oKmYNANRNPm9StH7zDMrkWBTsEj0NsoH03x5ZscehefWFw87QnKYNDsCyiCInnBdcAAk
	 VdCq7y7q0jf+0VQwvbi6qw5a4v/JBvMF3XxeBeCARXjTh/yOQTNZTWOvjhRWGGBE8uAXj
	 g8OGNyGzmBpU6W03v1yHLroHHDE0qA3s72NAaZ/5aT6oJuBkZkQcJiAX5JBAlUNdp4dwY
	 NjFAwtvPZUnyPq+ELXH9J5DPTreXCE22EZeJZ7aRcUuy8hQopdqf3Lx0pntaFtldLXnwL
	 9k8+OvImMMJISyHzUDNxkzCOyGrroK8lnv9UHPjdUdjJj2RcTsjgE+823+XhKZ9hwhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
	b=iuBPL/xM20pOudSJeUcr2X42nee/MpYVvAeHrYa22djfku5v7Eda18kzkEV47o4MxsHA
	 svkwVwghQBJ5cexuoRJ9QGdQUodQxQHi1Wcq2uOEENgwqYnJci5dQMl/hnKHhXeHaS6i+
	 nrHFQXuBuVlYWDW30+87ZAxUb3qzM+AH72hTdUZAkw6mc/rtY0ZJi3B96vIHXj62vPVYm
	 kvT5ovUgzNRg0irizLR43lkuSKWQQi3vOVS4bOXh060HxfDL+a4WoiZG2rFAQ/r1u6sIr
	 IgX6qmJI1v/KoxsUUjC1sUDC7XRFrqEujdzXxfKjRdbFqkJRS7kPDXCQ9KPkhFBn6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmRYOpZo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TupM2gb0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD75606A335
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD75606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmRYOpZo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TupM2gb0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VKw12004697
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=; b=FmRYOpZoiputgYnq
	E37JSbJ0uRFf4xdYKBpZFWprTB+OuyQYwCsb5U/eMznUB5JL7JyBmPEL3k/a1gzx
	l9wV4N53Z8017+3ZmM7JcJEfJ+1sGwh9n2vD4YsuImnoDO4f6e63DVONVCqB85x0
	kI/gTszZkvmFVs24SySLOnpnoezZeNWBlJkDUK4Z7CpdKNgZ4VsUsVD/xM0M9jri
	FvficSUU2jBq8muWK9AJcaDFZ09evE9PyNh1op2axpjg8/gEgSpUNi05ExnAL3Dv
	4NXmQ2OPdfUQNuZUuFndFO8P7PLHd1P9iGi0eSzLfEgz4oCUzvhLoQyJ3+kiYdiq
	uDtTcQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gqcm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so15119791cf.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032270; x=1796637070; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=TupM2gb0ZBRpkAbzFwGqPo9VIhODGg+LdnkuWdWLN+g0lN5sVDcQpipqYd3KO+Tnwe
         PWV9hlWFQaMZBUSbGVMsFqgvatmsGlx2UKjwLUryDQM2bokVhWvGZJnQ2pzKgjC0z1EZ
         0vUkMybVHxbd0SImqexZDO+3NEC1K5kiCqNp1WS1d9sumXEtyKYWl0/VY28KGEPowTZx
         9W9q9J/vgWJivnX8DxLW3Za9v9M66/E3E5H0VDntcCrgc5rdt41ggp1RfK1/CBq0ZWp2
         6m5C6rUOj+9TQpCKgSXIWy5p1ctZpJ+L5A9imQJ7rgvazPMySGosWFaHmE5Edk+P9KqY
         pnoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032270; x=1796637070;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=yH36smxTbmEmwul4AAocm4ITmOOl96++GyVOXMWmOF/Yt00TWAbg9rw+JuzgsEOdNX
         IbKqkz2VxbECdb3QnxH7SAm0rgAZHgLgYG7QZEVyR9uHK6z+7vF4C8SXnvq5fYDWmgLP
         JSzcCWe2B7bhMzKKnl9TcTZkw7eQFa2396V7YOlMWFwfoMXdGOCKUpogkjm/Cocl6QaD
         6UI16jjbV/eGI7jBwbMt2x2mIsZyQzhFShcOlRdjPpNFImtNlEiDI/h1eRXvU6CHhl8O
         RqIemVgZGdjzJkiLMfIes0yppZ5X09KFHZzUL0uIncDiMBmrLrwV0JSbaa+mOh5oDaLj
         sOoQ==
X-Forwarded-Encrypted: i=1; AL+hErHPUv9aKlIKerjmsHscNu6CmqHoi92MPhN8oikuwBBMnU+6Vpw+fIl+CBmXyOajHOw0CtdwXvu5uYeT@vger.kernel.org
X-Gm-Message-State: APuU4Z8vGDfhlL0s9zlCvSlqZpBn76BNHWTtgkN9BsjaJ0BOL+946qyu
	JPIVZSP7JADb2mZspypj2JzhMEpohJWNsPs72OdhYQoi5/rzWjnATpH/Bj6EFQQJmUgQeW1hImh
	bVbKb1+4WpgqMDx2J7rK885jDPUVJxCOyiJ8C18ty6lplvntytugIVW3pEjtXDrlT
X-Gm-Gg: AZFdTZeUWCb6+B1HrMhPxemVppuRMxcsPcvq9IHTyYcJXaQpnl2LJPsKTFMwytUgdzc
	TkNDRhyQmgYmyg2omhZpyI8oBHl2mHrD4CNjD7ogE4XhPnygk3BMPShHrN5AP2vqYfeWzUl5fOS
	uX9BBBrgwvRE10ICv9sOLhqM7nsXnbtVwdABROWnTSMnuVnuDF036Rqv1JqKzGeZhvwVI4N1nR2
	7qVSBzLn4ZfdWfWCO/80BEWb7BkCZgwWWt18orRYyPFLJMKsekITj+Ge7ZX0yKv4T5TEp8CwTgk
	tlL7Do6lBhT/1hStyzeX3jdCj1ZqKFP/jcAeMoPY6wAA6JjkV0rGZ+BEFzI+9DOCfO9RfiSYnTl
	StCagvInhA2fbI0KbSTWhgSK6n7bqFAIvk044FnzHv7ky2j2+rDxUEpUDf5ap9//p2TPALPI=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465761cf.0.1796032269504;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465381cf.0.1796032269073;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:08 -0800 (PST)
Message-ID: <b24e9e38-e54a-417e-895d-2db5c101b444@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:06 +0100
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
Subject: Re: [PATCH RESEND v4 14/20] arm64: dts: qcom: sm8650: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 62ab8KRFuDODhlQ3r0X6Ak94vwn4Sz3a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX3HVDCvRTfEBg
 +du6gtb5erxxd7BSDpMqw+MyJENarzDWFtmyPsTgb5kZtxMDd0CHJcwGYzEEVjwt+ISChF1nwds
 FrbY8mDeIVZYDJbNdjnnvFn59n3hwvs=
X-Proofpoint-GUID: 62ab8KRFuDODhlQ3r0X6Ak94vwn4Sz3a
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d470e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=-6LNK2qfndYdNMV3lHIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1nIU9gNY8NHZ
 Rw1apEoX8J7ZH0rKxVpFxGLASrtwhytRS5aiYfHQfZnxHxUspg4gdgzDvuU4lCFdxtEFo4scDGP
 YQbGnihPt5b9q0Po5ROFyPQw0SIkNkoXdpWKhE/VvkvZQ8lHEsjfrv5r0wJy5ZsFw4SsCRcXMj7
 mOUnBtwlHLcM8o07WOfKg9vL/PEippPctuSv+wbPoMBl1WxJw9GU5juYXy34XZbFUoa6tRx2MRO
 +FiJQptyq5KhkRH6BYWqBv4ekdGe8aTdgZ61jAWyzd2kB8bFZqvcRZXiY14SYwmmklqfkcXquMA
 jzDQZrrerzL+pmUpMvBfmszMKZLAB3HCioClBEex3Pz1hgZLq2XgKiO7BYi39heYwhyUOZyq7gY
 oJQxuTxjzL48WDvvpuwhHuwzxJGamjTT80wV9wHJ9MjlOkTJhBjA0iLf+uCIb2KlhAaRBpVMFK5
 c+T+rzFij3Df/x1BCow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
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
