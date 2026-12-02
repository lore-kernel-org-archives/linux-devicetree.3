Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176408;
	b=UOs7syCbU3ra9H2YLnVPlXSV2yMZ8SVuTDy+3RNWnqUHuh30aJJJxP+7YuWCapmZIeUE
	 UKEeANR2bugVykC2uhxg58s0MZmVlHmIWMs/iRmMU9pUy7OehvoEutYrKgSk6pBbRf/3z
	 d4Dx62ufwVQtcz6fKsO5zJA2QAFlJDMy/njdoEZEwVM+KCuZWlC4kJju3oT/1/iLflZXw
	 dnl0j1QQYwOjphvbDBxgnbQQo47n17Z9Jw2dn5XSOtgANXo4daSw/zJ1pbveaNX7dRVY7
	 EKsJXVrDcepVuOcsvq7pCEqns7JxOA81puW5QHjdhuwQ1ly6p2VjplDQKHVHXOtJqXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=;
	b=Fw8sRru2QGg1cfXf8TAEQoQaG4jWuGHTHORz0hfihF9uEZDrMjaNmJh1pqDGOVTa04/P
	 6MPOYlGTYBK6jyr/6TrurPma+XBHpulqIEfqxx6pnj6n4jfv/Zdf78e9Tngkm0PJ50wxN
	 R27S/9Fyisaa/A8hyNvKCmBJ/cQdp/EOdB6yRbeRk4eWUqcqdN8bPII73yTBN9xLTmS+s
	 +PdzN/c012QONbK9q+AKzfQrw9STdmHtMNe3gjEbGO9sprX59Zu0kAEpW+9U74dXwMW8Z
	 cziIMTV8XYHlmOgrl2StqkhC7M8M0kaEkS8szrFYavG6mUSdC7gsNBsNGpHdDCwt8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hT8dED6J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cC4O4x73;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AEC606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 01:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hT8dED6J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cC4O4x73
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NXU4K591051
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 01:53:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=; b=hT8dED6JjSWp9gdP
	N+VlX+5DrXYYqWSAZMDFaDNC7ms0tYW4Gxf5DuFUmnje14NCarLKUbAjgblRT0lt
	lz9koYRNy5v0SmTLpekt6CqjRwHkUVVFWGba/LXu49C1zGVDerR1xSI6u6HyKOyS
	WIixq36EEmTHfU71am8Ur0kQkECayIuj+H/p95xocHShVCL0fD3OVWpKgnQmqtuA
	iovzil0epndMcxebhcKhIiGP3xazgUG9tv/EQq9IVlspeRvX/tTASdCiV065lKt0
	Dn44S2tTc1vz9qI/dpapY3+i0HQlY7ReMYd0tRuq1rguxl3xCCgCqouDGFrcN0xO
	i2Rx7g==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m895s1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:53:26 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd66551e02cso11831952a12.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796176405; x=1796781205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=;
        b=cC4O4x735LUk3RVRtu2snSx5RHcG9TVep+JEBlo52qwwJdb3ggutQu3hhMpfYDOK+T
         Fyn4AnN6M5dXD7Jf0jB1ia6PfQQvQ0YAICaXATl4W1jEvcHPKlHvGkQWfzbHtEnqtqvC
         ch/ULRt4bn+ZGRPI9FhGU5RquEud+lBrEZAL6CLD4IFRjWfps1MRKFANi8SQL1Qb+Jdz
         ryoE2v9md28hn7DDhcN7TxLu+zaYoJ64tBUL2cwH7xKGO06hO/PZje+yup6fxPilIu7J
         duxvazfJdagP+No7YaTvXyGmSiHNHlW5uchsnrSEwbHVtvijRt66Z4Xf0jnc0H99D7pk
         xk/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176405; x=1796781205;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=;
        b=GLNEi/1tNmrHMM7fJQpnAmFXoTDI7pQhDW9C68lOq2dIHjRiPvis9dZxRRcKLuTsol
         TbuYPEgu6YwESuVTo9hN11bwtdEioWiX5WNoObO4go+Ck96kRVEr55/bbHCzcWuGs5UO
         4RkmsX61UQ1ne5QJ0NEnJnJOh8Clb01yaKxure8rN9VUQPqk9IgKIM1rlHJfcI0JMZ13
         7E9md3rq/uLTJ+G2pMdghOS9GYSk+qmUxenpUFXl74jcDwS6ph6Jz4VqHhkUukpwj3BN
         c/ipBqiyyuh7Z73KT/DuAQfTHs5cJ2/Ugs/X/hKd9UNfvX27iAHChOzC76d7J7GAj0Ba
         8Yug==
X-Forwarded-Encrypted: i=1; AL+hErHE/ebDjlWYTr5mJ9IuoFLNuUVpHLQHiPj5PvI6vJ6VcFQQC2r6AMSlbpvSJpvmVqKOLTT29/Eug0e8@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q9MpVUUN6Gw2cNJEoLFBCFgoUUFzz1fwFqsns4HqHMsjidbth
	7xpXKQPxY/c4arXH2zGJALldZL4FM6XCLn4FBJc7pXSKr4IaEILX8Fm2N9UbLNOS76RvFv0q131
	eMDeSb7s/azJ+RkSzXMqLLT7vVVFyBSzoKkhMYDtlUvLh6mLiHQ7pvoieZSfk3C6m
X-Gm-Gg: AZFdTZc4AF3MiYwazR8C+gzNeaY45hFgHdv8AuyXG5P3fbE2YARM4TpSCfEUsQL4iaZ
	faR+pNTlIMo0JoMPpDxyV7wFxC+R1KwWldJaMyVdkbI6iDLaS7tG6YJY0EUXHpLG9G7xpWRYVCi
	E4NLX3UIydSHTyu+LBaelA+XBqXXnbRLeiffSceVhZJ9HpsI2T1upBZegzYtOiuZYc9l3y9hl5H
	9R8v1WRT1qXYbc4mb5/xzifjc/GYHQrY+F7VMslJ+eq2nO2QcG4SvfWCRt05iBftgQr0YZeECFv
	eAXRmMOyPn4SpgiwenQzDzwsc+KEv/CdRDRrsBpP763JRKvCJoSKELQxVn4RKaq31PzPpMAY483
	VJGzpuOzdh3/FlQNzTpXpSU54UMfCwRYgguGMOU/yZOXiszH25RIOaA//A3gd91ycz3lZXEYEPd
	03DWjMPwk9J6xS+ZRgODpXJk2Gf86dZBPf2xxzG6Kl34A=
X-Received: by 2002:a05:6a21:493:b0:3db:4e0a:df51 with SMTP id adf61e73a8af0-4014b65da7dmr43466979637.22.1796176405541;
        Tue, 01 Dec 2026 17:53:25 -0800 (PST)
X-Received: by 2002:a05:6a21:493:b0:3db:4e0a:df51 with SMTP id adf61e73a8af0-4014b65da7dmr43466953637.22.1796176405006;
        Tue, 01 Dec 2026 17:53:25 -0800 (PST)
Received: from [10.133.33.61] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm21236618b3a.7.2026.12.01.17.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 17:53:24 -0800 (PST)
Message-ID: <833718a6-b964-45a2-9e69-acf98bd24de6@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 09:53:19 +0800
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
Subject: Re: [PATCH ath-next v4 00/14] wifi: ath12k: add initial Wi-Fi 8
 support for QCN9575
To: Madhavan Ganesan <madhavan.ganesan@oss.qualcomm.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling
 <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
References: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNyBTYWx0ZWRfX0K3F6shC1Pai
 9eOKoTrNrLYjqsmgLaFifdxXpZyVR6yuMWAuhhvFbKCCH3pVwu2yGy2w1dnBhVtu1A2CoTafror
 2y/QmOPaY3IOYh0xItQLP3Ei6VXyUE8=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f7a16 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=stkexhm8AAAA:8 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=JfrnYn6hAAAA:8 a=BwtDmdOm_RcmM6cCN5sA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=FO4_E8m0qiDe52t0p3_H:22 a=pIW3pCRaVxJDc-hWtpF8:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: LmOKnn-Fj3bZq_enjlaYbV37AyllUM8N
X-Proofpoint-GUID: LmOKnn-Fj3bZq_enjlaYbV37AyllUM8N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNyBTYWx0ZWRfX18SEYS2NGKbY
 BPtphBQpHycwIXbNIR/NE7/bJE9CUmWoIHsoxPJU2fHMutsoav36dq50O/kxtAuWQ30d/AXz3ok
 s9jymXC6ErR7EpgnmSQhWa3xDV+iufJ08SSNJ7TLq5woSnvUWr0PGwR0qg/NAqPAb3qMw3wbcng
 TODKNlFFWlkg+apsl+GRrzaNAVoLFRJFAbirw9r5bGuuNMIbe88uyRzyBNs4wPT6Vw2qCFItl54
 P4bZhhYYRjm+yjnhy8TNkSC1kfV0mG+WSylOdBug6cZvoIwkSPm5MV0T7wDT4lJJSbzxgRpCwSj
 qww21UdBBhT9sRcLZIA2Yh4WoTpRRf8xM2UBHSfMwFMGkX4KZuqGFJ/TTBNEHazy8mZzRM1qnaQ
 Ijsvvhjwg68Po7MA7q62GQBSrzJE+BjrWlBGsZbuN7EuFQLSjOsg5/s4CMH7hxhKKsbyY7in/jF
 etvOEwFpHR6YXw78Yfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020007



On 11/25/2026 12:43 AM, Madhavan Ganesan wrote:
> QCN9575 is a Wi-Fi 8 (802.11bn) PCIe target that represents a new
> hardware family distinct from the existing Wi-Fi 7 devices (QCN9274,
> IPQ5424). It supports 2.4 GHz, 5 GHz, and 6 GHz bands across upto two
> radios.
> 
> This series adds the initial bring-up scaffolding needed to register
> QCN9575 with the ath12k driver. No protocol-level 802.11bn features are
> enabled yet; the goal is to establish a functional base with the new
> ATH12K_DEVICE_FAMILY_WIFI8 family tag and a dedicated wifi8/ subdirectory
> that follow-up series can build on.
> 
> Patch 1 moves the PCI window register constants from pci.c into
> per-device structures, so Wi-Fi 7 and Wi-Fi 8 can each define
> independent window layouts instead of sharing one fixed set of
> constants.
> 
> Patches 2 and 3 extend the shared QMI layer: a larger WLAN config
> message to describe the CE and service pipe count QCN9575 requires,
> and support for downloading an extended firmware binary.
> 
> Patches 4 through 12 introduce the wifi8/ subdirectory with its own
> Makefile, followed by the hardware scaffolding: hw_params, HAL
> register table, HAL ops and descriptors, unified firmware image
> support, MHI channel/event config, CE and service pipe map, WMI
> resource config, and hw ops.
> 
> The final two patches integrate QCN9575 into the driver: a mac80211
> ops skeleton is added and hooked in, and the series closes with the
> Wi-Fi 8 PCI driver scaffolding. QCN9575's device ID is intentionally
> left out of the PCI id table in this series, so the module builds and
> links cleanly but no physical device can match and probe; the id
> table entry lands in the follow-up CP/DP series once the device is
> actually functional.
> 
> Each patch compiles and links cleanly on its own; where follow-up
> patches fill in callbacks, stubs are used to keep the tree
> bisect-safe.
> 
> This series has been boot-validated on internal firmware version
> WLAN.WBO.1.0-01410-QCAHKSWPL_SILICONZ-1 together with the remaining
> Wi-Fi 8 enablement patches (CP, DP setup, MAC datapath) that complete
> device bring-up; those patches will be posted as a follow-up series.
> 
> In addition, each ath12k driver patch contains Tested-on: tags for
> existing platforms where it was verified that there are no
> regressions.
> 
> ---
> Changes in v4:
> - Dropped patch "dt-bindings: net: wireless: add ath12k wifi device
>   QCN9575" per Krzysztof's review comment.
> - Link to v3: https://patch.msgid.link/20261118-wifi8_qcn9575_bringup-v3-0-9875d2a3953f@oss.qualcomm.com
> 
> Changes in v3:
> - Replaced u32_replace_bits() with a plain AND/OR in "refactor PCI window selection to per-device layout" to fix a build failure.
> - Link to v2: https://patch.msgid.link/20261118-wifi8_qcn9575_bringup-v2-0-d81a3046290e@oss.qualcomm.com
> 
> Changes in v2:
> - Addressed sashiko's review comments in patch "refactor PCI window selection to per-device layout"
> - Link to v1: https://patch.msgid.link/20261112-wifi8_qcn9575_bringup-v1-0-3f30fbc2bb69@oss.qualcomm.com
> 
> To: Johannes Berg <johannes@sipsolutions.net>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Jeff Johnson <jjohnson@kernel.org>
> To: Nathan Chancellor <nathan@kernel.org>
> To: Nick Desaulniers <ndesaulniers@google.com>
> To: Bill Wendling <morbo@google.com>
> To: Justin Stitt <justinstitt@google.com>
> Cc: linux-wireless@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: ath12k@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Cc: llvm@lists.linux.dev
>  
> ---
> Madhavan Ganesan (14):
>       wifi: ath12k: refactor PCI window selection to per-device layout
>       wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
>       wifi: ath12k: add QMI support for extended firmware binary download
>       wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
>       wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
>       wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
>       wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
>       wifi: ath12k: add unified firmware image support for QCN9575
>       wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
>       wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
>       wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
>       wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
>       wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
>       wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
>  
>  drivers/net/wireless/ath/ath12k/Makefile           |   1 +
>  drivers/net/wireless/ath/ath12k/ahb.h              |   6 +
>  drivers/net/wireless/ath/ath12k/core.h             |   4 +
>  drivers/net/wireless/ath/ath12k/fw.c               |   8 +
>  drivers/net/wireless/ath/ath12k/fw.h               |   1 +
>  drivers/net/wireless/ath/ath12k/hal.h              |  10 +
>  drivers/net/wireless/ath/ath12k/htc.c              |  18 +-
>  drivers/net/wireless/ath/ath12k/htc.h              |   8 +
>  drivers/net/wireless/ath/ath12k/hw.h               |   5 +
>  drivers/net/wireless/ath/ath12k/mhi.c              |   4 +-
>  drivers/net/wireless/ath/ath12k/pci.c              |  46 +-
>  drivers/net/wireless/ath/ath12k/pci.h              |  11 +-
>  drivers/net/wireless/ath/ath12k/pcic.c             |  27 +-
>  drivers/net/wireless/ath/ath12k/qmi.c              | 484 ++++++++++++++++++++-
>  drivers/net/wireless/ath/ath12k/qmi.h              |  73 +++-
>  drivers/net/wireless/ath/ath12k/wifi7/ahb.c        |   6 +
>  drivers/net/wireless/ath/ath12k/wifi7/hal.h        |   9 -
>  drivers/net/wireless/ath/ath12k/wifi7/hw.c         |  14 +
>  drivers/net/wireless/ath/ath12k/wifi7/pci.c        |   4 +
>  drivers/net/wireless/ath/ath12k/wifi7/pci.h        |   8 +
>  drivers/net/wireless/ath/ath12k/wifi8/Makefile     |  10 +
>  drivers/net/wireless/ath/ath12k/wifi8/ce.c         | 404 +++++++++++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/ce.h         |  13 +
>  drivers/net/wireless/ath/ath12k/wifi8/core.c       |  31 ++
>  drivers/net/wireless/ath/ath12k/wifi8/hal.c        | 434 ++++++++++++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/hal.h        | 171 ++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h   |  88 ++++
>  .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.c    | 124 ++++++
>  .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.h    |  15 +
>  drivers/net/wireless/ath/ath12k/wifi8/hw.c         | 250 +++++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/hw.h         |  14 +
>  drivers/net/wireless/ath/ath12k/wifi8/mhi.c        |  70 +++
>  drivers/net/wireless/ath/ath12k/wifi8/mhi.h        |  10 +
>  drivers/net/wireless/ath/ath12k/wifi8/pci.c        | 105 +++++
>  drivers/net/wireless/ath/ath12k/wifi8/pci.h        |  11 +
>  drivers/net/wireless/ath/ath12k/wifi8/wmi.c        |  57 +++
>  drivers/net/wireless/ath/ath12k/wifi8/wmi.h        |  13 +
>  37 files changed, 2510 insertions(+), 57 deletions(-)
> ---
> base-commit: 03b7c601b6e314115015a57061f5b377afe13190
> change-id: 20261112-wifi8_qcn9575_bringup-a76e76a1361e
> 
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

