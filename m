Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032189;
	b=4wHlt3KPEAbRzN/rLTuVOKXBBJF1XAEXYw9e6T3MOgOb6ADYXQsC0YEs6fpL12QBrCsK
	 3yczi3NTR0f15gjP/C8WLT3m5iYIlh1gGkHhiFIN4wcFSfqnLNYxIvAoEltWv4mRSOXkq
	 BppboePbIP3rwhRV5Ge8qf7PqGLsDi0kB2tFopUXxrkZmRhsWPN45Q7OqSJXtjZI88Yo5
	 nZjR0UjikbHB/ZuwyE3YUBVusV0zv2GM58dy+joAKWUw2sEcrk8p0knUL5HGz2SCaeAf5
	 xT+x8koEY/MBK8KMyjDMf2+adeirIo31S/p7Qc5Qwq8CnSPD9yNyg+WNWLBxQEPgS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
	b=cg1/wBaJtgyaDlkL5RzMtFXKZIzc6/ZD7vNmgRrOu714C4WvXpHUn2+UlQs1cw6ppO2X
	 Y0QyXYhAwR4GkxuDtpjwZXLkG4ip0wbVCP/RvHGYAUsIo3BfW5BgggNaw6lfQKFtnbrn2
	 28C8wsN4SO+FnG6n0JDf5SzyOcU8stoBhrcVfI/9hxTdaN4Lmb1mXi5IVvRGrYu/EYndZ
	 Lgsgwl9JchIkI+YLjFFwaA4oRnSOPFQKZwnD9IWLwSwCSl8zkEihLOSyBGnN/aLnwEYBo
	 qvKe7+NnDq06ObXGRTWi8rb0ENBmlvv6jZwu7ZXHYLhx8Vgk3gU3DcmW8M/QcG9OGhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwo9AGYX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QoMfNbdL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3DD606A329
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A3DD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwo9AGYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QoMfNbdL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V8PI3018160
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=; b=nwo9AGYXq0vnOoqc
	7kGLlGJZ5gsjrGvszDolWncKd2D3JnO0dqeNoOTD/Wc0Z0iJcUAmc3480EgdCveD
	ACsiBwYlh8vcL0mj4cOCndP7XmccVEs7JPYCi0EiLxMVjK8oykaggYsLOxxox8Sg
	mN/jbZHa7mOvtL8pTPyg1jCMSpb754eURLI2U667+HebA/nQsWYQImVLyYFSeQpB
	8P+ybwuujP3dy8QJEhFMOezH+wDmIBHldL6EKB1U6kMQdaZ4ZBKztewUHdzsLvfc
	+ERPHt005AFTy3IpMHikCQfUUx5jaD8hKLRF5jQtX5yNsuPC0m6gRvYqBbGB6NTj
	xYGutQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph1r9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso29630521cf.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032188; x=1796636988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=QoMfNbdLQGxMtnIrAs+tMV4iIFhcTWE3nrJNbv8W5BVWeLkvGhl5K/qdqY0BclvGnq
         g/ZhW3vWKn5pexpjrz5838QxMQ6AKrbqOlCwesq0mbjbNakM1wqdFqMqVh+mwKlnEn99
         4WH2NnE67N69XPr1YS+y96Icwz9UcpRhVUKOiTy9F91RQSSWwEo9uQlRx+thVa/MtM0W
         UT/68gKObwIp6OXu3EsInWMPb0tMy4CdyeiHORXcfuSBuwddJtXlaIXK5YObhJLTbV0f
         YN6tK7seUmTrsMPYUzA5eAzY4a+fRvpsuoNVx9+UAvD89GLD31DErG4QfYg0GcdgH8Zs
         DRdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032188; x=1796636988;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=IB8wJ1sPmGlPmna1GlNlQ28YPp6LaKofvOUS15mQyvA1e9gUcCMCwY6kuzEtdtHwh8
         h6pHJlSjQimi8kI2ruB6HgrNb98iki2x/dZIOOoGSM9yeykNP7t9U5HxvNbDcfLqs1By
         1Ujmr+PpKAVc8tZ/L06FyDrV8TtT2wTgLU/BR4FWK9ssVRBEuWFfPpmmI0nEUZ2ftrzy
         DLdjJEYCRrZtiE+IpOjU1D42s8Ks3R+cMek0y1qCYyV9v4jvPcQk2cEWDS5c5YOUV/t6
         oy8kaq0S1mkB2jCLGUOy/mgp57mqVL/DZ0r7C/LMJdrZ95ERnZ+KxE2bnoaFxkGm0Sqt
         3xfw==
X-Forwarded-Encrypted: i=1; AL+hErGPMuFsmhnl9lNQoVKPjVjIcKv89vknJ/rj9Cl0+ec4XsCRWCx51Pt3+WeLZxPzthDGH8MxiEUO0vPy@vger.kernel.org
X-Gm-Message-State: APuU4Z/oMFAUPVJX9Z0yWW/8AxA4RMJl/Mijk8v2RBvDKUw9OI1A6D/h
	d4XNr9xvGJHocS7kcl+IcruHGLGzBVIdMS2oVYjVGc01e37fqgEoRnTEnyIJ3+yZoshF/nDkpjV
	WqQ71NvTeBFkVpaX1K8pXghSWyx6NZiMwLNPZJFIPTtdYc6/GVOn8Lb7vEWL5kinc
X-Gm-Gg: AZFdTZcMzuOOKcLJc9k31DOqi/oBZAj8XD0yBGHmwBuiupufDWf9Lx6fpwPX9aPLJwX
	gMqw+OpdbfT0AwYl2e0taAGMBVlOq2llRHyfKXQAageuIC7zBSf392Ilb3OyOy95ySUUXrls2ZP
	lOKnebDuqrkEGJpeS+c6EH56wfInqtTkFvsiBt1TzwphoxCtSu2xchynDjXQolYp3QvuMGPKWXe
	EC/2Yo84u8ZnQBStdKCv6nGqxKK1xm3uupXvZxlWNcZ94/j8rAxVVtRn96FEkSmcCveXjhgc3C5
	BCXfcSAkAw2ZthPA9W+Ger3kFoxn+oASfuPSss5RA35gTVZOflqdIUrFteMRqEHnKW5aqH2JI//
	cPqsn8rxVFD+u1DR9cNCQCWFpIWiQ5kPyXlxtXCaFNNTU2XUtau0F2ZUzeitcmhE8qKWlEsk=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177571cf.3.1796032187804;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177311cf.3.1796032187418;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:46 -0800 (PST)
Message-ID: <5b3752dd-5c08-40df-b197-c418e97c6e32@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:44 +0100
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
Subject: Re: [PATCH RESEND v4 09/20] arm64: dts: qcom: sm8350: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: OuiwT5yAkT9W7Jfib_265XHjRSPMRcB2
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d46bc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=XHo9SNCbuCHclOXYq2AA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX68YxRo2e0zul
 1pcU+ClI1gsPbuOnquHwqqW+WkM8g3dhmuAxLVt/TnmNxV6h6XNwTsxSGDP3dutySs+H9MNx4St
 RZ3S7EsMUiRxtq/Rf4Bdunm/UBZS/p8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX/vsqIs7OPhL0
 WXt0ynj96Pxs9qEWxLlSQz7q4RQ5+wT7YuA6uaie2Oh1wXTsDInajI3c/USW4lK9003OsYhJdez
 Uo5AUV5EjEJRhcGAZXSqDiGTGxkr8Q5A+FIuVeHwRlvL2tmNMS0Rvg/AEOdU+o+KW56pvdhFU2P
 wC//NTwn4Rt657QWZzNrqxTzy4pUmeXqzaJVeaYiI2wL99w+0Q6HbonY/+a9jQ7P4tyXL6jSFh5
 wiF9jaLCyT0gB4kJPzArZO+2zlbxQtwwJfI4l+Lgu0MYuLqAHKfw1iTELxE3Wmd2iypGNmXwKVr
 su5PBzC/AQxxG4/vuFsCO7E62lLolA0Q+NGHPA0bbL9iy+Z1sDE+wi6Y83+3z3bb+HTN0B/+XrA
 vtJ8hm3SIss/7EOkaQWjO5U2C315dZny9TXiy+SV6/w5a9fX76MiqsUhVyMMfeWBCFETHr5C/bl
 F0BrmOGhMnj3pLsue7Q==
X-Proofpoint-GUID: OuiwT5yAkT9W7Jfib_265XHjRSPMRcB2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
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
