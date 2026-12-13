Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143748;
	b=qdUeR1/DiFwGTPjEtnSEV3UKXDrftNSXzMm0Ccn19ItwuvpyqVWfOiHrP5Td6ezDixkb
	 f4vY9K39g2tvNSfIvFQ0ernTLO8yS6e5cWbGAHjFrrCwuhI8k2R7V6teA8Yvqos+S+QbK
	 CxKVNPRlQxHpS36qqS0r5rxxzmiKMXtdLQiZ8aai/8j8C+Fw5dFyw+BtgCWl6/t+yrOYN
	 HM6P/jCEI8h2x1Zz1DARUv8BZH7Jc/Vs8JeBd6Yrds4k/eL8vzm3cSUQef0ze6J/EuuAR
	 YV7axhw1EXna15jcx5HGixCv28xR1pHNagkvPN4wjJpXiMfSgnpoYiowV3BiV2IErAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=;
	b=rhAMvc8cRKyVpCfpdMwSmRJjDs/xvMSmQdHzYAiI9MNyzSg9Dfg824zu0IGvJ20q4x0O
	 /fUrcJUTGYZfC6T9jmRoJtTBFiSjgXBGC8YBm6zcW4cwIPuyjVlS7DGd1F+E+Sch4EKhB
	 zlgRx+oN6XGuoWnHxV5IcQypdjc3bNsU462T9+OXWTZ4wTbX2+xae3S/UW701tiTHM6Fx
	 4QChwO6j/wwU+2JZ0TiuXuQbvMCGQU/wLqN/lRwvJ9zBEDXbYme4UCw52Ask56JM3ObQk
	 os6Xfs1/QHdqkdWist1CphqhOdhH8v6vCbtBUzxQeE0oRUgXjBM2bnzphKfE7+G8i7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZMT2oYcZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HySkK8XA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEC8606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 06:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZMT2oYcZ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HySkK8XA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbD8V072856
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 06:35:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=; b=ZMT2oYcZdW/U+RFO
	ITVEol0cl3lEUF4CONnhb4IgB7YUvn4oMQDZoA6vsUwCxwbdZzb5F0Q6fORNEX7n
	5qoT2K/FuYEPlQRxPQaAVC+ZUC9uTWj5Jc7SIR0ws0ERO6WvHdQwj6MJ4xlyET1c
	/kSpMVaRFCEwl/lv9Sew5rvSLvA9oVwwkX1GmUI6fUhHhpPRGXOQISqMQnuKnyqs
	iqMiddLqyX4KH04Ts4WgiRsaP68N2Ups7zABt+H6LTc20K/PPOvZ763wj/5bxafR
	TbP0GRa1o3VMu0LlhNw5Hp1MTxVn2bH+Q96rjiqHHZYjhZS7IY9yGt+KCjAsJObE
	OWIYLQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkt53k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 06:35:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b8b92e8480so504354a91.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797143746; x=1797748546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=;
        b=HySkK8XADSA1AyIvAFnnzoAjSl3nue7epUuJrLVjjZHRfjqBw/zxBptZQx5jmW5urk
         zADf5M1gzg9IF5OAa29ct+nVxxuhGhblio3wHGS7iZHHfJ7UZjUJQRdzDdyWcLBmII/I
         Q50Zj+tLBae+f2Ey/MWiH6L92n5xcXxqVQSv5CgFUfXAb61DNSiaiBbYvsUFQ4RFcS4J
         sEZMFdAnYTGxnCNjaapr4WVRtwMjVdCkX/bffLG9GGmCEqGwgJXjjBCRK9F4LySwuTkQ
         tNWKx2oXL6Vb6bNk2eMyFfTcPAprIfcfea8G5KbbGs59gDUGLlnG5UkTWZA+axUBtFTJ
         Aylg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143746; x=1797748546;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFx0By7agl+UHrL07n43XLVxcNtsyXSFia9ii8xHkSM=;
        b=uZQ4QpmV2l86Z6fOFeuvNDcZKnutgkyIsJiZIOz4FRccQmSS28dja0gbd2OdAPawYb
         Sgkoefn3i3wYihEB9ZFUVDkxoBzltwjroiOWylYaXbLKU8SklKpaYfsfkk2x42u75bDj
         S1JeUlypk8uuB88zG4B54bK1NPTRYxuV8Vz/Tj0yCMX10aD0SkEDCnxkXd6L50eV3NB2
         LcoPk4d9EUPF2stYXFEKLAbRJ7EDuPLbSuwkzH+AFREN7nc6HAkVCu4MBPw/UFw2h/zx
         tjbjZN7jo7M9IhOfMVSr7arqhIxty6YLR7+Dut9TQS03vILTjMUUpdY+4gyhta3YvWG4
         yjHg==
X-Forwarded-Encrypted: i=1; AL+hErFq2Y6iX2pZ1elB7ScLQKIHDJ3lYFyh4brOfelA9aauBabM6Iqk5GwQWLF6b9JeCQhBgD/uMVisF6T4@vger.kernel.org
X-Gm-Message-State: AB4q+uGMztU/9z5gw3buOfessEk2w/NmisIyvrEpjQxFAx8fdIBRf/rE
	R2O0b5W26uzbX/7/djSvxC/2TbhAa9STZP61npmTzGpW8SGJ1hBHzWSDehagOQorqBDShgA72vG
	a8cSKUWBiXTAJd3NW5s9TJSoaQVoelnb3mZvRmgB7v0Fds/9c89KnobQRMfOqWY2f
X-Gm-Gg: AZFdTZcbJC+8w4P/kKEd2t8hJDEjm36RcE6BlHAz+StnxKKFohWM2Zp4Dp5iu1RYgrT
	fMnrotCCjhsPDLi6jzUGscS9SnOxuCxaWS2151c2dukfUScK2CWW4qKDNq3vrG7YUpNKBt1XkzO
	ZMqTumEOvRLgawfM1jURy4wMbXpbCmTcf/bWWsGEPt0XoFNgJrVFtGA9jX/Ff/DiLqfhFIvQEqr
	OWuvaioI3j09vCQWnTFisdXh9lh3ZpqSqjNtV2DwmUFClBQoVUjqbtVwb6oWGI0nkxtVURKUz/B
	3ZewYIgimorV4V9xMXd1oTl4VRmdaKZIoV32cQFh0ZLuP1Vjyn+IQh252IUD6Rj4rvAdbeTiw0F
	It8ApEZUS9xTBAQk2vHQ6v5TzZa0jxGGFBLJwTTozti+QeCC289QE54E5eaSiayNQE26AMBglTw
	jloH0Enm35ZO057A==
X-Received: by 2002:a17:90b:1a91:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b8e068050emr2713878a91.42.1797143745642;
        Sat, 12 Dec 2026 22:35:45 -0800 (PST)
X-Received: by 2002:a17:90b:1a91:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b8e068050emr2713864a91.42.1797143745180;
        Sat, 12 Dec 2026 22:35:45 -0800 (PST)
Received: from [192.168.0.4] ([183.83.138.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm10872118a91.14.2026.12.12.22.35.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 22:35:44 -0800 (PST)
Message-ID: <ba395834-0bb2-4aee-bb5e-e3616747057a@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 12:05:38 +0530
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
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto
 engine for SDHC
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: neeraj.soni@oss.qualcomm.com, andersson@kernel.org, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        sophon@radxa.com, konrad.dybcio@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20260707-ice_emmc_support-v9-1-701c86f3c25b@oss.qualcomm.com>
 <20261212111436.1509928-1-asai.6265@gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261212111436.1509928-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAyNSBTYWx0ZWRfX2iJxt5xhcl/f
 xykcIexbdeqk5EhNdF0u1LoPYJWIX6XTXub38T9hSpRXrPiXv+Irw5g9JhBdRMGxeTjY4P12y/f
 yaZubS3bouLFcELD/OwSP3fl2hgV3Ls=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAyNSBTYWx0ZWRfX+yD/4kaMfoay
 ZJRfqRYjS1JQh8tw2msYyc7E2VsRr+M/YbFT45J/RrLNsU390fMjn0zFZw9dxWnMtdt3Oy7Hf2j
 HCaeYASfWVwaTlqrlx3Tidaocu+X3Q+tNGKHnARrXucR+j/2zAxzH7ZJOoXd5FQ/QI11A47+cA4
 fxUUi1cbegVCyspR28U/D9JpeERofXa/1Kg5g86RLv68nbXbgvzeN9KjD3yTp1BT1oHLcz85auT
 RnQNC7owWPePubdc/JiKN8LqXh2LJw4XZLaFi4bZztE7byEv6DrrHHjavGqeZP2S/0wubunLSTn
 a86hc5RT6n5wMBqVftg49OfcadJ9vidY5Ykywf74sUd3d9U7+iAN/HaSpFf5EeC73njuhzLy6ir
 Pxkll4jTiiwxU4kt9Gkm0bEDwEAS1Y8ZrpJodOKFiMk64kevqqs0+Mch4qdqDStsszq9S1KTlru
 H2TwfSvBzMXEEEkNNwA==
X-Proofpoint-GUID: KQ07QuZDsIkUUr9Z9SlWz6cdLaFwUa8p
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1e3cc2 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=wmAobgfnpG+IN+BnlS451Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=Gf9NfAZgQCBrcEQnxWcA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-ORIG-GUID: KQ07QuZDsIkUUr9Z9SlWz6cdLaFwUa8p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130025

On 12-12-2026 16:44, Shigeaki Asai wrote:
> I am running LibreELEC on the Radxa Dragon Q6A (QCS6490). I am reporting
> an issue that has arisen on the Q6A following the commit 2cbc3fca923e
> ("arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC")
> that enabled sdhc_ice by default.
> 
> Issue:
> With the device tree (DT) left as-is (i.e., with sdhc_ice enabled) and
> the kernel configured with BLK_INLINE_ENCRYPTION=y and MMC_CRYPTO=y, the 
> system resets during the boot process without any output, and then 
> enters a continuous reset loop. No eMMC module is inserted.
> 
> Observations:
> I have confirmed that the ICE probe completes successfully:
>   qcom-ice 7c8000.crypto: Found QC Inline Crypto Engine (ICE) v3.2.0
>   qcom-ice 7c8000.crypto: QC Hardware Key Manager (HWKM) version v1
>   qcom-ice 7c8000.crypto: A supported HWKM is not present. Supporting raw keys only.
> 
> Subsequently, the system resets when the deferred probe process resumes
> (occurring before the sdhci_msm entry for 7c4000.mmc appears).
> This was verified via UART with the keep_bootcon parameter enabled.
> 
> Environment:
> The kernel 7.4-rc6 with https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/
> patch series; boot firmware is the Radxa WP version
> (BOOT.MXF.1.0.1-00549-KODIAKWP-1).
> 

Glad you reached out and would like to assist in possible ways!!

Can you try with this series applied too for sdhc-ice?
https://lore.kernel.org/linux-arm-msm/20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com/

If still issue persists, kindly share the logs so that I can check more.

-- 
Regards
Kuldeep

