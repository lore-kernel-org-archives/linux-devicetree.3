Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241664;
	b=gTpeo7aeIqzbQA9JKEXNFyCkjJ6T5mkBpwKdzEKpTq+O2hEIkKRXLzTcteBIpfzsZXhw
	 ZKaQs262uNTaP35JlOFRavCZeK8oLnqSbUTo68hV7ezfsRWZur/fSI7uQC9VoxoB0ta6A
	 w+WNqLN9jnTKR+NvnbkI7zL9YPhkt/7Mn9ag9pBhhu2KyTLxMEOJwlrexu7TgdYFulbwn
	 VrrE5xZ/YYD0MYODiGoE1u5biuQdDHGn0zhvDMvRZJqU9GP+pPfE2uYS6PEq518+49uqS
	 7aCBWFl4+ow4P1vLKO6LovXPAZUn8Vt3guGwDWdQSfnyIQd0Vkc5qUqboE2fJxNICvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=;
	b=dfud4Z1LqXeALWUUFRJafebYFIQJNZ1kSs77EobHgmz63pmqVhynVt8rxrrixvPd6p8M
	 9agB3FPx7xBNM4JrfZHLnvMlTBYciEl7AMjArj5Fn9WqJ1BCNJsXGQ6euZFhAng3w2J8H
	 B/QFjRaX+uVxH6813zTUi2XViAPmV/v5A/9mkqT6htykc/EGKMYCX++isPX9FKETnLThb
	 eFToFtfPZVePoRgwSeoqijZ3SrgZ4OywjUeUtXcw/WT4VUXlmP4t++ICdHUiSTAi1VnFq
	 irFUBGFUBcgok5Q5kK9/5hkF+J5WpShnevHycqtwgYXKrGD8Ux7MSkTd2pYpuy5vwCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knHFHHPy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaFACwl+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E70606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E70606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knHFHHPy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaFACwl+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VAKo3409004
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:47:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=; b=knHFHHPyEN5Ke2zK
	f8ZVlirWdX79fba+K3g6K4dAoygOS81LP3owhrF0sW0ptQ6o+1mVAXNCmtlRf2mV
	qRcPVj5O3RDfh61XJHgAVYltWmptTdKoPr3gEbjS11xpO95brjZ1khAYYQUXPP8X
	Rk5UR0n9WQt9LBt9cuHm/HR2QFRww5wXcHfJKcQzFSW1RYu+dIuC6IwHW0tSVao4
	E6avtWnVjd2ciU59bhwjvJCwtaFqsEVn8PCa8D++YH/XHRNrUDyy2EjDWPqfcFNM
	0OuZxixKLYcs6UXIF0UWS+t68bJdW9jSI33vNQwP5EpFR0s5hzpFfr996+6/rH5/
	ybHJWw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqwc72-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:47:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso9680231cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241662; x=1797846462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=;
        b=IaFACwl+Mr7BlsnBCEoigkboccZn4Bf4/sIuYprNDwofV2FZP6c7lZlKd4zImv29MX
         lfM9uSgcpqqJIYdQMb23WZ2uZWwpXaq0rr0a8z4H7UlT6+kVCY8/mr+Y2nHojWWuPnaV
         d3NQKQW9q+tiZz9td833zp2xnfUOsnoKZTzeEAxMVdzJ+D0pGeTnftRyKlQJW7DzYvQ/
         7Ir5EnZrhaPHp20YWiKXJzHmpN8QjzLD9zClYM1nQgl53Q2mAJJerBdV3trGJ94l1p3s
         o7CDrJPkh2EgkqJtxWGl4tUDyW+STv47NCpZHyB5v2c1ttlwvlz1dSUToOPTN0i3gyLM
         zhSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241662; x=1797846462;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=;
        b=VJ/tm/YhXu+9aLX8DLwTV4Ohvo0n3kpirorYZf2yhpRfHef9G43ZXjT3msagPdgnFu
         0E6QWV6Qiy+N+Ei4RTQ+eICyvCER/KuDgDZWBtnB+0kGAj1HBcf9fZDkTcEa+vHdJQkR
         /fzCskjRVP3ZFLQC1IUpWM/uhIRiGjFrMMjIOVbCg+QF/j/DyX0JxsmKkdtoOhJQWnIX
         6tiGYWRIJ5RMDeK5XCQ+hkUN3hbwV7/tGWuRBMFDuvJ4BhcwJ2dIx6J2MLNVSsiZV5a9
         zP6v0yYB3czhEQx3xjVyQTqkBB/tAjvMC1glXyt8Vr74gaihRm67K6Lgz+ee6IRICsiK
         U7iQ==
X-Forwarded-Encrypted: i=1; AL+hErGazh+MAS1NyQ+uyAMBjtymUXv/1knUWGwjSsm9QM+pwYCsT7GdrM6u+qLkTGLYTLUC3J0miHhaAMxg@vger.kernel.org
X-Gm-Message-State: APuU4Z9p9hZsuUodp25GDNF7Uj0BNJhduNwr8FB8meb9djm75PdWghfv
	InZdbR8HQxPpU9M04Y4/0wOGtPj1DpNnTtrdnC/t2Ssw7TM6DYhQN8wQMIFfqYFZQGVPCpQ0smm
	SdFGdMT0K08RryyH9OvbiOAKlFa0JwJzhZ2DnRj/v6uqT8FCCfH2OieyObrRGUMsp5pXi793J
X-Gm-Gg: AZFdTZcSY9dVDMvmN70INf4wJcHndu2Smkuh80ypxj2Gew4EBYeDiDVPmv/rmpEqVAx
	/8eifdzm5NAoyfOcJdO97/i/9885f0wQdZRLRbRVTHAZIm/GVCF90yH475BTIn8F0/wwCWl/bYL
	FZ5+e1n6ZMHvQURGcd3wyHNuW1nIkX8pCxhuqQLymzoeA1UgO95ctmbGnCnCYbQE5Ld7zG6rihW
	a1W77ITgDJAEarxy8Lv2+2+PjIZao2KIdo3oEu9arXLLl1LCDER9HXIfeWKK/Ckcvc5dtpE8nrY
	Gb/Bo1qic1faeivo6SmhTKybiXCAo3zSO5VMeNIymE+7xpJGgQQbabbS7hElj3u/9zPH7tbJ/UO
	Y9omoIfA6INc/EJEfoqBmItmo6FTf+KK68aMqsr3vWGPa9fjFfGakaQuw++QVApSFxCZsx1U=
X-Received: by 2002:ac8:4501:0:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55ea6b5c65dmr151423331cf.3.1797241661860;
        Mon, 14 Dec 2026 01:47:41 -0800 (PST)
X-Received: by 2002:ac8:4501:0:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55ea6b5c65dmr151423051cf.3.1797241661506;
        Mon, 14 Dec 2026 01:47:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fc464sm154994966b.71.2026.12.14.01.47.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:47:40 -0800 (PST)
Message-ID: <5d32b392-8027-4fbf-bc81-7ff875f67f8b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:47:38 +0100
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
Subject: Re: [PATCH 2/2] pmdomain: qcom: rpmhpd: Add Camano power domains
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
 <20261214-camano-rpmhpd-v1-2-1bb34ea7914a@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-rpmhpd-v1-2-1bb34ea7914a@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: W5t4vvHQVYVOcYNZys93vGecvWLxh65x
X-Proofpoint-ORIG-GUID: W5t4vvHQVYVOcYNZys93vGecvWLxh65x
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1fbb3e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXyMKTn0yXmDKE
 EojsfjtPuicvS1X4S99yWnn0/+ityM9AfTOjslsZhMgkJn1SKjeaf42UsKfWN7Hs3oAY36vf8MC
 0XLRU1U4FS+EgkKFvluSUJpvbcmjf14=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXy1apC4WBms+x
 hDn6LtIhpt0laUUbw1fZp9aDVbXfROe0LxVyamPp3yJjvT6/2CggxgHniDeOwjDKHBikwI07b3J
 Ri9WATjQrzs2jnzGE+vAeC6ZHNhSPexgNUAqIwB6zszu2vU05CUPrnQDoBdcYUBNJ2FvSjMo4uw
 zrOtDfA4Qf7h94JMDbDryLQBJIBsk/Fj+n9Ve9Cf6Hy17Hzr+e7JlSnCruoIO5kwYsCSD8uQLA8
 OmB7mjtBPJRVR2YFFTbwynF2N/ZMQgfR44VeEkL3isNBaC2zCTqZM7rpHVDV5WdnsfK4ZrmsGlE
 zWYxRMCPtz3zDItJ8WQ6oxB1NcnZlNOp5NFw0xRYRYQqNBg7PYN5LrbAcvyW9RMJZSsJ9tATO8k
 i/c77hozFcAhVF7SIOtZX3k1QknntJ3NBU1AuHnYmA04RprOecvB6rc6ADU2PdFRhjFQ7Frs/A4
 oE8DdJt0KHqcyqNmBqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/14/26 8:22 AM, Aditya Choudhury wrote:
> Add the power domains exposed by RPMH in the Qualcomm Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
