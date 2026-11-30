Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032134;
	b=cJfIcQFpjeHcTTb7yGXrkQhum2LN6zNhgq3OBl1/IAKLcKEeO4O6CY3Ibkl4hoxZmw1t
	 S7Kq+/UlRN+T4Womjx7UiG9t+o2mH+Jx9XDP0luzmZ+pPNEEMxVaDxY5LJQ2kNnoHa/0s
	 9CHU84l1hFiDkZ2WHDHG8z+WL6Nn1ex6iPtnQshfx3fFJUbD3RzcFx+KBcr7FVnUrra1u
	 aFtZjk6J+7YjgGVOXEQplL2Rf1hI6F1iaiwOCYv5MiYpo00hb5efiDshmkmlujl42ImlB
	 7NK8ZBE63AeFXbSKp4O+/whUuhU9UzmoOEmVUKG5FcZRjAODUI20rHOQV59IzqxdHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
	b=fSg2GuMusA+YNP6xqp3OW/3ZgyJ0whiHD1eof/1CaD1I82YyZy3+izq2EWyHLJzABNax
	 E6hOHRyBzhhuUseOGuHYlVrnXaDBatVOGeczln/ahgUwOhTeR4ra+8X4j4npdx8Kw29l6
	 mgqKnKUuLaY1AgV9Wfj0FeHxGPDQPe0FfcaatcCEmZETnZh6HcQtgGR7ua4Db9RnUFKya
	 GzFuZ/ZLzw4y772N+6hgMYkAenTlvn97yH1oVPhdjSg4KxjNcXglQvO9no23gw5xMJ7ok
	 Z+hzQoL/jTsinro4RpjG3O/IfpvxcMSemAH52RRHnayuZ9tPXFuAAb1l12ACEWdCuBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBdzt7s4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWx2aO0H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602ED606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBdzt7s4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWx2aO0H
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uq7n2375737
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:48:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=; b=eBdzt7s4RVTwFTKl
	M6BFTpvpQltbDkGm6nTXYq/c30socBoEIMQInJtYiRhoIggHEsnLvb92vPHwoMEd
	jKCVGchg9ogJs4IKlxBcBLtqVlhcjy6vnT2zUGwqvSFRuWc3zuv1URHSMDF5YPeo
	k7ILuwA94em3FGytueaTmcd7Ov6RoJY+6bD+w0ZY+1BKrbAI6OOAeECf2tTFSDoR
	TbIs/4EJo21fxTa3KZB9mFivILLykFVnDNHyiFFKPT77t/1zeZtSskw9FJjyiHhi
	u9G6nFMV96P7xk3XVrphNiJEGTxX72uKrxvDuTpSvd5FTBbvHGDCZLqq/ToLM9T/
	J43xAg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r4my-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:48:53 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-91f2e2c3482so11087016d6.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032133; x=1796636933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=MWx2aO0HBUfIVOEE0Kw1mn5QZ+VOFGhZ8AWdsRbVO3Gizhuk/tStfUh103e2Ano9kV
         OGfkS0Fz5f69ePUPESoCusbS65tJ9Aeiyvzzu05z+0mGnoHdwgRs0sjZ45ZSc2rN8KNs
         p13kc0fZNnboIjQ4KujPQA/bWdLyXs5Ey1nR29Rn80sZikZFwGxYKI0k9w0w09f6aZkA
         DV3D+zV7VkD8RH9s79X2NuIqrOG6V/oxjr7EWRyatJjt3hpXgAc9kpR/cpp4kL3L6wcp
         wyOK61X9QY0DjuYCpF9GcHtsJQgE07i4VvwCodvyVK12NymNN7kiwu5bkQoAUUPi+giN
         t5oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032133; x=1796636933;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=YztvNFx4N1p1JauytWfm3HlI8jXByRp4MMuLtVk3ZXZRSDxLWdK/b+FxsV8H91uZ4s
         dmW6lXzkX/lFna1ptmLlzH+hdNoE1AiGODKGU2SUqCeR3lvPJOId6Sknh94RwH1Q6YbJ
         Lq5QV6BL+XCpsAy3I6OdAXkhIXLl8wPhLRF6/oJ9ZsiNCVhEahN5wVdzVADQ/M5uYuWt
         1o5ZJtr6ONnsTxcVdbwMJeqONR/TiJsBfM4G5ipgOLK8w/8Ij0o5pMD5CEQ5IDzn0CyP
         Jru30w7wIOZ2dYyFkv4ya0EbKLBlpGQcXyUNJo2vby5J0Oehso1VdwSPT04tEthk1Mxt
         FbBA==
X-Forwarded-Encrypted: i=1; AL+hErGOM0W2ATmvIdDzWx4+M//1+Z7W0P4nt27vHjQsB1Yqm7k8gc+Z3/ILqZM8amKW/s80Fwt+JNfVrxKo@vger.kernel.org
X-Gm-Message-State: APuU4Z8222y7WehjU1cxqhcKEFgJtqPEnl/C4fNu+zT4szLhdnjz3V8n
	hMLXNsatHsylkFOaW43UJRLHvMYJLWlO6Hxbwuk7xtIh4m/eXQUQ0OrUVa3ooIbiqiJg230QGcC
	K24oCh7WgiMV3Ofnu6B4CEj+DCeoImGPft/2bxOHjoGYXRczKaCstulC9sa8Bl5QnJiLjYPf4
X-Gm-Gg: AZFdTZfldno0GoeZVuVWcIr/fjqYUhgQDUoqf/cXKGgflrKmWARn7iwwP/Pyqs81zZ5
	eNpfQMcdBqmQrQy5Srs5J/4DsbG78mupi/+8TBORD92W/azADFcn3zqKkMa+MPhzEfTv6oOkoaS
	1lhlrNUVcZO/hKgFSyK4nEXm2+4Y8wgmc1vPu9CB7G9pBeEydxVwFC68YkGguzYIw68R2MS//aQ
	K2skcwE4wKXUGoply1tKGplMsi5ERmgaIX0tgA6PLmWbKRVovTBD6GUVE/fRsCIevK6TAaKhuUg
	NWlgZH9bZtk5psYLl4z9fWoY08O6EeJPfDXrc9JCId3jHIowsQkNA/Xra9fjTigxc3G+3orUYeR
	dig29lOzPjbqq5O94rlalB5bbCATpE+qZJBTasksXq7SW9BQ7iefGIaBdy1FWRHJGadqvM8o=
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123996d6.4.1796032132770;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123576d6.4.1796032132262;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1119143466b.49.2026.11.30.01.48.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:48:51 -0800 (PST)
Message-ID: <999caa14-5fda-445a-8957-333f89985c86@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:48:49 +0100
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
Subject: Re: [PATCH RESEND v4 03/20] arm64: dts: qcom: kodiak: Add GEM_NOC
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
        linux-arm-msm@vger.kernel.org, Val Packett <val@packett.cool>
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QxH1z9woaff4xJHCu62nqOxLLfXUdzN5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX7fIgLYrjf8BD
 nFvntLIpc6oU2B0SJUw1FM6MyDnN4rLe+CSoNKWfB6jopCZH8QwJykmZuVdXk5fQrd1WSi6D4oi
 dWye37aXbUnVaOPpCs3gMWMw4A4jycw=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d4685 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=T-IcixKpUlyPSrJjbT0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXzj97SO2KrlO5
 Jyds2x3UwSX5jQSVDcbvkYuF4RFW8DghWk57Ob8Rc0JCWQjRvmO38tBBRjaaDGFn6o7ULMPDuNz
 fFAaycF2bKcTpZ6AQoHwHKuPp8ixfMWGZ0Sn6h6ALw38e4hMT7fcKVHCycDcNF2RiZjKQtr85mg
 iWjEHcIXABPfmtJ80OZll3jZnf9k+xgNkWn79CK/xVSLytoK5NU+VVHNlt61h06ASpN376dpXjz
 lH765anKSlvw7rPps+W1S0LqQuvJd1uzOg794A1hO+UMGnl25aEfDG0/jaTaKeImBEUHK20LXG1
 /geIoYElfbHy1ItCFMil4rOAv7WZ7IC0Yvo5C3e4h1HF5rl1kssioYMLwBM1zm8w8/YsFst4Wpi
 WAGn78vPMLUmCj4Muszy/lT0QaD8YmwRpd1DjERwvNdqG3BKZOpIVt5XWbfXMdknQn49dgjRCF5
 W1DBslys+R9QD1LF36A==
X-Proofpoint-ORIG-GUID: QxH1z9woaff4xJHCu62nqOxLLfXUdzN5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
