Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990425;
	b=sLhm4f0gAc/CySj0ENXIWdetvg+hA0/YKMdfYZUfOX8UuryEUwM7REyJ5QUze+xX+whG
	 FbnSdE9k2gZuBREDtfM4u549s7OHJIReCBCwmY8kZMBic7jHM3w/smeS7NYUsNFFY8lfU
	 kFGJvR8VbXn85ayKzDSQei4WzZPO7P3xVwRI2Df9aCVwuCTbH1lIGPwEVwWtCG8DMb5yY
	 lEj0qCJkqMKAWJjNtIySKkGaC/Nj1juW/24nuDeCw8bnXEk3PaY1MvlsKrdRN9p3tRO57
	 6t832oke2j7oevogdfXb0Du8z/wPZIQN6mh2BgG+LeL8s5+HaAR6hG+sGy5UM6JjwGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=;
	b=N4WoRyvMxCduZnb6Lk/7P6ngWVGZUL9rX+4uXmR4BA5amTLeA4oRbwyZbMiHy6UurG8u
	 /f9rtxp3XK5gtE1gMk7L1SdLGPSfQe6pT2B2oxDdf7VghwL5WQ5Yl7DeogaImqTPATPzm
	 4lLcXva8BDcsYGUAmmxloTjLCKer6UDRWVhMKCkptd166+H29n5FozTHh2YzNtaIvCwrr
	 B23gFyUtrcbniqCp1R42hQBqgny0Q35qEacBC9qhntajcW7jxpuZcrHw1cOHvlNrmlXfN
	 oK9RwfFSjTmQ8VFaToWWLWbGLCO+fwyuXiUZ1pK4PbV5n5/lRi/+wcCMy1swlIJdy2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wi8Gmmoy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TyabQKID;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848F9606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wi8Gmmoy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TyabQKID
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pXpY2019627
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:00:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=; b=Wi8Gmmoy8kVChgmV
	9s6e4D+jmkUh1kR6XLi6qEHFJd1CSjY3NewuP01/u4cq0gYYt3RKNmNXUSXNcL0S
	M+BQYMAtb9EqLjGYfsvKCAloIDG6bToE3U2+YEltdAbNm3qkTbE4uLF7eCWTOW4/
	Hg5FS/3uj+4qBTCW/b6ReHh44JTcJ+jxLaLARJRuDmSEK3/GKSREm97wqQLRdiml
	6logwlKPehP78wiiS+UISU4hWON/4SrVaCo6CEqvbHnP1Z4n6zzgODXZenl1bXLU
	qTwIIHUqXCk7Lqrt21TCKZUQ+ywlL0mnlUFHyUFpDU8KU9ryhj96DQTY2cGoFbu3
	LHq4kw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u6w0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:00:24 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7401e7a7so18591685a.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990423; x=1797595223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=;
        b=TyabQKIDIw6L1fxuzBAQAmitE/tAB0piJ62DJQRAyvBWskRp3oqhaGCGTl6jbEg9Z2
         hWFL9TQSJ6mUvi0L5a26UfdZdYVAeU6nUvDe4N+PS4Bnl5YgMYcRhheUivr93urV+//E
         PsbOjj6rJrkWP8xKS5ITZh3jj3oLXFuj2ZGQLCjHYQm4Qc1JVRDlVByMKhQDmYe+c0pg
         /QQ0msirW5Utw4KV3NpHIjLJqwHyI1R1M7s+FUEqjsf89/iQC5rrX+zVpCKt0GteKMYQ
         ZKviSDvB7cA371mlfun4RGupZ5rbNICQOmtw9W05xSRchDLGqvFSHUtgz72kql+xw0cS
         tP/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990423; x=1797595223;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L72JhYsS/pd+jI8eqyA2eXO+dcJEfck7MYkKB0Di/z8=;
        b=Ihywk5Us+ci2uURYXnyVItlVofxH3FeGRMacR8MJ2Bl/368Cm9afTgkfvImxaP+yMp
         5fJEGMIXwZvYuH7tWb70S9MzQiaHaYBy1frDDoquu4fEmbTaKpS2foK0fgEVNixdmFTG
         vszWelGbIPT6MFOqRkhnXJVhf09d2Bgi0bDIy/6xHeoyx90nkMVzhQWXNHBUGteFlu42
         ii3i/7SBJ7yPLJxwvb5s6hUEB9HKWhIJoJCZHeIL7YP0cEU+gCZ36zy/VHAkmE1quiJZ
         mQF8/rV7ie7veedL8etNUSH9rDMj1svdHhIPREnHjEehddK2hOPmvNbXmJmqnRs3dQOm
         iCmQ==
X-Forwarded-Encrypted: i=1; AL+hErHOwwZoXxeR/1FdYK/wdbDEFqOePKRi7QcoVKd+WDroZB32SBOq7851JkUQCdcXHegcuEmFz94bBPZs@vger.kernel.org
X-Gm-Message-State: APuU4Z8npKAy/eoGivhcq6yOss6CVNL3IE9cuNfZX7gwmhGTNWOWBblb
	gh/kJN7Fv+hDs1kPDwNFuELweUC0JyrXxSiDWJiyrMxqhQd4Qaf3h27ua9JKnJKA4T513ce+cKw
	d8xpcRBUxmWirCcL3PqBbHOhYE5S0KVfMDnliRQ1WkUSBY8hrGhdXn8SLQF3L+4PD
X-Gm-Gg: AZFdTZeVGTEvosPqvy5RYqFeNAygoSTeIqMPE5DQ/iTQNy7w9GlqIbwM4WM7oiY8v2e
	qLJ2eCvX5I+rIO9U4oXyzLq4tmlrezRCafl8P0GMr47+NG3L4uFDfxwDzeW+I+s/WBUTmhlldW+
	zxfTMgnkMu52GR/RSDJvnsKT0ggGIHws85yFp4AKP7Ah7G6t7rbLUSoMbTgdpVWRoTn9vqpO9Jt
	xTgHLWboAaHVP7hEiFqz+IVMJYBUd1Zk/Ll1Q+VPKIwdbpqxcsR6BHoq9PtH7iBH23UbeFrbwuD
	QqTdjSdANG3r8/tbZ6cfIx4FBZtQQii3rZcpaCW+6Elt7Mtqfne5ehLzRhBnd2Xkm4kLzBIUnMK
	7BkHn1XJI/tBpT90G2uTejOTB1+j0CxLe3lwDgrxwKxbJNlT59RWkrOn46rBw1Pf0h9KafNw=
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr319911185a.4.1796990423285;
        Fri, 11 Dec 2026 04:00:23 -0800 (PST)
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr319903585a.4.1796990422695;
        Fri, 11 Dec 2026 04:00:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d33sm691388a12.6.2026.12.11.04.00.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:00:21 -0800 (PST)
Message-ID: <898dc823-0f52-4b1f-b1b0-2d8c94e59aa0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:00:17 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8937: add MPSS remoteproc node
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-msm8937-mpss-v1-1-bbacd589f4d2@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-msm8937-mpss-v1-1-bbacd589f4d2@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX3DoB3r+XjqGS
 zSa9l6FvDSzgEhYm3+MkYsrvZlYosoH5P6UtO8SblxhL4o/xNa0LvKcoAYsZeW8HwOSrlnJEnIn
 xXleQI4E+EyWcj1hWd1qSYvYoC7c0NQ0lsRNkP1y7UhfKlfZEnrVCUikDphSGOqeBwaECiamQsX
 ijB2ERVNnh44ixMMj67YKbBwV5wwHc1rFn0OJIbkRaqqLPOYd3IVxmU7zALu8QVs2JCEn1MA91x
 zkPtGSkePGALoqvVSeFouUWtX4+YSdXlNVUYHrVhpVO87Tg/RYyrPDkb3aCIWmOnqq/7eRUqXDC
 XmZbYSWQb+Ty2owvQO6vphjX5Zb9UwT0eGhz6cIxiqSfSUN2FxR+m5C71EMe2sdgxM7BRraApe/
 sXv1osD+NOPxATtqIT6DRR/rEkjLQWoM8vEGd1T0VmmmR9VDBthILyAlm4SfKWCjaLNoKGHfJ8Y
 Q6kwj8CXTj1iYrBup2A==
X-Proofpoint-GUID: ipvgM_lh1x20Gjyg_QCoJT5r6hc87thl
X-Proofpoint-ORIG-GUID: ipvgM_lh1x20Gjyg_QCoJT5r6hc87thl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXxrDFZ/cRrSPm
 04/axkq+Abh/xAAC2FXvN70RoqZSyPQXRlojjC4TWI4BbCQubkna0CKy2H/pPsN748UOVNTDJ6N
 ypVXKN5g8Choi35cLfBW6l3XH7SHGx8=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1be5d8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=sGU7hFmzXHnoqGQaYa4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 5:23 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the Modem Peripheral Subsystem (MPSS) remoteproc node along with its
> BAM-DMUX child, SMD edge, and mpss_mem reserved-memory region to
> msm8937.dtsi.

[...]


> +		mpss: remoteproc@4080000 {
> +			compatible = "qcom,msm8937-mss-pil";
> +			reg = <0x04080000 0x100>,
> +			      <0x04020000 0x040>;
> +			reg-names = "qdsp6", "rmb";
> +
> +			interrupts-extended = <&intc GIC_SPI 24 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&modem_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

One a line, please, likewise below

FWIW it seems like the binding allows a vdd-mss supply (pm8937_s1)
but the downstream dt also takes another one (vdd-pll/pm8937_l7)
so likely needs adjustment

Konrad
