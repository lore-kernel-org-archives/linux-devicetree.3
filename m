Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643221;
	b=DKp9KJF8YtiuR1qN/cEpTqZPTn24op4w/ZAMyIhBadlShuYJUA13928jt1BIDDJp7jcv
	 bbADofpkJRr5JAZ1RDD2fItPpN7wY2zqeU6GxcWm6h0Zldl9wq58dQoVsgL+BENtlRC7T
	 lElqWbUwb/tt7m4vVU8zbU+fLOpNLj6H+17VlKPxAeJNQmr/gJu+m1KIxJwFvc1z9I9nx
	 lqht9cP2fadfviQbZbgECJes6xN5TaDljBKH3UT8A0HNfZe83eAT38vr7CCiv4ovgXTDD
	 p+aehlLGMhdpq/31icSO5X44jj37zIIEdaI9DZSNZCfSd6hEJACk9/HNoK7Vgiz3IDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=;
	b=p7n5Ao738Gxh6ehBPccw+Ex2HNe5LVDcjyQcrKcqi4SuHGCYY49pvd+sFH+tgZviRCM7
	 /KBR5M93PeAuTfNIq2vvq6lspVx2qtEjPAGeMYFlPpneFbeA2jlm9io9vaJJrkGjdsBu6
	 rZAnjMkZ4HPG6+I5PxPzswOX37C5uYFfuewM9dm0dwXuBLTiHhqBoikx5u12dPyKut1G5
	 HF9xXdRuZKmwwso19neNL0dhrHPrDj+JfoRCffWJQHUVR+tsRaGX5ceRyZYteOY5YAmEM
	 f91rHe8VmXgjDioBjotzGNSWURpLM1vxoWYI7I7pOWr9ZunLlfEUw659EpQp7ZRo+iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eNvruQNn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gwcc1hXo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB13606A332
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB13606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eNvruQNn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gwcc1hXo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Arim43839691
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 11:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=; b=eNvruQNn8fJqOVkA
	3S1KPT9ZiliqWnX7IUXwTXi9IkbwPI2ku1vXtDqFz09foEpeg5jLNtKM0CdK92h9
	1/BBVqA3+JU8cF9IE3NUYndqZ2/ZUv6uqEkLRv8mmiT5R1GBi0MkMx2fc00uE+Tt
	ZPR/T/gvu++io62BR+0Mb0PP0+t+dS9btW27FyFiWLmfYlAQ4sh4mBoMCKSCDFJL
	/29lu+pZ7wdl8j7E5Od4DVSkfBdp8vD1M6n8z1RLuyastFDtD1DjJ93GrL9jKAjV
	AbNPrm4all+3/k9HwLDAF1RKo6a6+mlB3nCHKGtB4juR+YFJR5TOy0/Ny1myuArt
	BLfJDA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew84gn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:33:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9460411fce4so49424885a.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643218; x=1797248018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=;
        b=gwcc1hXoLQl7VDIn5/ORUiKTX2xIR0W9OBqiSgkt/Zo2RVV13n9KCIu/ed5fzsgTKL
         Ajqmjkxats34loDDuZorBrH1XeJshf9PaeFhnrv9zxLzwugj9Ypww16LbVO4LC2oaRfA
         qQFkOgEIzII0+5l3dQTK0+ed8A2EaYLlhT93pdWIemGxV4agcnnYQdPUdvFcAggPIf79
         kJu718dvQ1IE+GVLMmEeoHHGugGqBoJhNxnhEJCJ21KrNRMK6cltPFFthWnPXLjS0ZjK
         GgRtqZFcsxr9oP0SoXy5ozlGsw1f0HhSHpqMO1yWiIAxdp6DzdPLYZGQlficeLmaM3AF
         AWkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643218; x=1797248018;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=;
        b=LqZreb/WivTtTfzwZjFSNBdUFMX+nnMid4brkFJgmatlHFUHewXCVk4rfm/BIoVcYQ
         ePCO4J2k1AjzqjOTJDA4IdH3XJZ/xGLM6QWHQwTkEToDr2XFxz0huQV1pz4Z9uztEIyi
         76gtq+zWigyOeb4C2P8RtLBhnnyFCU7XhdQyaDw/R5ypqBMB8FjqWcCMcC46o8H5m2E8
         PKaBKJPQAPP9kQENst0zlnofMixInnLS8Jkx9Ur2aCc4Co/xohJMWptCTJsCapw+9xku
         BfR22CJdQFPnRxpghnc1bbNMIXsiQu9VvNbHVCe0Y+wXC3sS6YXxIVcFvTOHdcF0vHIt
         Q2SQ==
X-Forwarded-Encrypted: i=1; AL+hErFkoMV5mFZWGk2VKAyZbPBIFBif3jcb9cN4ifjYmlD9VyWBG/jr4YSmSMoDISNcpOS6YTdm9v7T/F5r@vger.kernel.org
X-Gm-Message-State: APuU4Z/HYczvjQlT8yXSKkq6lwvVU/aZX676FTAWf6Ivm9WIAkYS9ad1
	iArDYrtr+gXZEHSUJBQeckuw2pkoBagjQ8H4hLeESGnIHshUzdpDL2OKweuu//VCNZhEc4La0vd
	sIfsX3oZGnVEAKjJZ1b2eK9ddQH+RGy3MRTH3E3OjnZEOKIw7WtbKKUjtF40AKCD/
X-Gm-Gg: AZFdTZeg2uWV2fdGnYDwkxCWp2GE8/mvsss3AJTTSCPPAH529wq6paHntJy+DiFVyE7
	t9g44hy+459HU7wm8Og66kgWhGsaUB9gTxaQ2BHp1YxNr19x6EtJ5a1DJhxmeDbEjl+x5kB3uwZ
	qiOlgZ+aGj90loW7tIF52XesdFHxIhDA5yxW4Ph9rl5rwSqAZtuptE7zYC00h260xhcgWOvcA9V
	xtQRwqxK2qrjCPNFj4FamkxCc60Xwfk5TWGAHikebxrKlOM+HBU9LEhHbi7+ybqpnKRzdXDBCmX
	r1IwnWlKDuSp01xfpViH0y/q/E2u6DMxZzczZTph0RgToynHpUOA1adSxQE7PdGv7163EUKVjdj
	EUnwv8X2BSJRLJwNHePGiTixKsqKdDVOUSUMMqlMr4tvDVCeVbPyGtVgvEBP9+HolM2lU/Q==
X-Received: by 2002:a05:620a:1207:b0:949:7642:6de7 with SMTP id af79cd13be357-94a8e256de7mr1242455385a.2.1796643218097;
        Mon, 07 Dec 2026 03:33:38 -0800 (PST)
X-Received: by 2002:a05:620a:1207:b0:949:7642:6de7 with SMTP id af79cd13be357-94a8e256de7mr1242451085a.2.1796643217575;
        Mon, 07 Dec 2026 03:33:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00d2b2sm3215434a12.35.2026.12.07.03.33.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:33:36 -0800 (PST)
Message-ID: <b3a4293f-6591-4f6a-af66-86c4aedc3982@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:33:34 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: describe SCM download mode
 register
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Lee Jones <lee@kernel.org>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org
References: <20261207085040.152124-1-val@packett.cool>
 <20261207085040.152124-2-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207085040.152124-2-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX4a22zTDIwBmO
 Jmhrdl307WHyRT8Vb/JdiWd7//0wbuYr+YX9q+xq2p+54XVCfFUBfs9jVhFYJ3EXlSGmNoQVMlV
 /e/QL7W3327jfgBf0Jz2/VKwYlXqHqd4XVd5PXKYS5nRwRvip/6EEZF5izQCyzS0m/thu5cjAmX
 dcTTUrjYqUDlQC+tr/YBFN9V3+Upwyq5CmixNIeja8+VcD3Zr1VS9loC5U9n+W108JhBcidUnKy
 cWwEnDywHAEFw2OFAjTxsvh1wTkxcy/p9pqABtbhgCEcYZYYCWWZHf5FWd14L9CjCmwtyvEfYaP
 GhI/WFMm4selCgud4ZrJV/xatJVzPh77CyjmEyaD97E5ME9OKE0qFGQrJZjESiuq//2+i/jNKPY
 i3rV8ArasqLSN7JPZUTg/zFCNzQzLfymfr2WwdLPu+q0nzxhHVkxmczJON08aQl+KDNHMNyJgki
 KuJr9zdpQGOHvxP7Ejw==
X-Proofpoint-ORIG-GUID: Wz43Dc85-YqNjB7LzEJoakVq-36clJWT
X-Proofpoint-GUID: Wz43Dc85-YqNjB7LzEJoakVq-36clJWT
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b169993 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Ndna4s4E9l7qq7QC7AYA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX3ad8ylduRIgd
 s75Aj3LxXruzEzV5wkZVnPkVEk4GFH2dzKRfkYnENYQu+GRFumx8jfvFQMRy5Q+zDwcUGI2b5bT
 Gs6AOtV3jyAbh+aTtihsBGKCrX2XW9I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035

On 12/7/26 9:50 AM, Val Packett wrote:
> The SC8180X SCM node did not describe the TCSR download-mode register.
> Without it, the SCM driver falls back to a firmware call and the
> mode cookie may remain set across a warm reset.
> 
> Describe the TCSR window and point qcom,dload-mode at offset 0x13000,
> matching the layout used by the similar SM8150 SoC since commit
> ab6a07a8de6f ("arm64: dts: qcom: sm8150: describe download mode register").
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
> 
> I never had the reboot-to-crashdump issue on Surface Pro X so I might just
> be cargo-culting things here but this seems potentially more correct and
> doesn't harm anything (remoteprocs work etc.)

This is usually disabled for unfused devices (although OEMs are free
to enable it if they so desire, I think..) - you'd need to add
qcom_scm.download_mode=full to your cmdline to allow that provided
your device allows it

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
