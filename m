Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138501;
	b=e226j61mEPDZQlDx9UV62Ebt3h1HaeOqOpMpDyzlJztCkPkn2d24Cz6BoR6rA0SX/tBN
	 e3z6tXCElg48j19vWN35CMxfPbnNvCRFGtbKy28T75Php2Hy3u8DzaoBx879liH8LZQkX
	 JEiYQtAbfgOucfnIbzq9FW+oweD+jjKd7KcXXOhF5sUm2WqMqHERy4I1IluJW1pAD6s/H
	 kk1+WVMlXXHT/5/VOubvFecnQPnaMyXqECV+z9v0JFlENddFnt+hXeZPT6vQZ3aUerOdj
	 25FAusmEOrVwgqf7KJ6oWbpRFIo7MrKP9GChZ+FwzSBPUU96KAq/Udv6baNrTkNLsMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=;
	b=F7enaX1lFN+vuqP2xlqwom7C4uBG/iV5ZZVYvm/DvgloJEpIuNdciSkE7yObmrESAS57
	 o6yceHF6vCMTCqtUw2gRCmhB8EmVqaKWbY/9j6mM3M7Qu29lwmfYGxA1/bLVpY/JoajJd
	 RHVi1nUQcF03VqASZtGdgsDKmCRAFFcPDvhvhpfk6vtNvW3nRO8goT48LmRAwqRs4PBub
	 I8xKK63pgV8i1y4vYnTbscliAN6oHURAoCVr8Xj3ge7BmnkYQC79BW0w80k7eFQlXONkT
	 13/YjS+86+u1Ed7Y+hJ2X8akKLYua4jqb1JyCGI6c/giwXwe4IibkryRbcMWWtAmhZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt55tQIs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvCfPxsm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B72606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B72606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt55tQIs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvCfPxsm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F75HQ1719331
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:21:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=; b=pt55tQIsJvd9UXAB
	pjJ7L8gNQ68dqayWujDg8qzG34q5uCFVN/a5wfrT5NVyY0dTrZ30Z/41J2Tw76c8
	1nmvWRKBtjRu2i1J29gFrtVcb8xHHGokrqbU4k70AvVFkuKlVNofCSwJxl6uKTS3
	BGEzDAlxmD7s/jczjPifQc3taeITUx0SIMAGM7crZ4dSdZ0dp4EW5x8iKLBheiUu
	g119BegrVzebES1plrCwkVrfKu0W9cu7Ky4JLIu8J1ZuKd03RT65bkSU5slSgFN0
	8Z4jvdEnsZ6iunZrnaoylOW87nmg5gbuRxphGFKd9/uXvz3vS50UcBVcmLq0VrPw
	OIHCCg==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9m3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:21:39 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-85f012673cfso2327550a34.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796138499; x=1796743299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=;
        b=fvCfPxsmNEx20gSwOLdeOLSdJzmhyLO4KLACdnXTMQLPS7VflsUrk1oVs+MNkWjqOR
         xv30/55/pXMqFPvRCbljObhrMqjyuSMI/WaPqZIN6kal7t4clr/uvCr6418SccFCGPx3
         NMc0bTAmSw988lHGXDHBjSNVe4CDAPRbE9cgi3XloRwBHKMI68qOD/NM0lUt8E4gziog
         o3cHout5DXMbcKgJAsx74bb5iU211XEBhqbjZ+Su4bmtO3Hjosmm2yRm8FGnaM6KE9hc
         7MHJffu/v+BY0ZK6AhsEOkZbvgQdBRxGApQX0KwU3UCV+qmLto1aVl2qc0mGuQZNLBR2
         WRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138499; x=1796743299;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=;
        b=gVjB7FpnLpwq9d1pjkZeAvaLRXrGBWy2poZCEuYcucm8WaWqo8NOYxn2KrFE3yDYhG
         jgQaFO4YPIJKBe0C5afO2C87IKizhwh1TZL/nWfpl1yBTUpYO1i//f9zpbMio7V9yKo6
         /sRlgANEcHdieB7zW5iOHYsdp75QeEVKZp6gIM84hNJYzDWutUKTZtEs72ENRQgrPGUf
         1LeGhwlhRJDPmCiF8m1tarjlMq8rKBBlXWvPfX6EiCeomDagg/pNXueTMF+xL/RpRtuQ
         waPXQahx1Grv1P3t89xqgH8kSyW160di96gTwotwe0hkQxGmgRBUygYTKagRS0XI2Zbt
         XJOA==
X-Forwarded-Encrypted: i=1; AL+hErGUuoe0fkWEs4gGPp35ZPIk1nKpbi8QczJX+GRpbZQa6uqPdvhAZCU8ZCmYggb/nDPpPMZxjz+UCT6C@vger.kernel.org
X-Gm-Message-State: APuU4Z9rQ9Nxh1UzsmjPfeDDf7K0nEqMVuuee4z0rNRgCOdhLRObnKdP
	g//uIYbufFcVyy0WPxDql5RnoLHYS/BWi4sGPNldyGBiZxXppnQGLbgnQVoVZ/VgNa5JVpWRjxK
	5+2FFVHMHdu2n0o1c3AC6JEDGwV1pLIFijFElXhKOaFxyaquSDXDibcV7Gg6qAxXg
X-Gm-Gg: AZFdTZeJoafqhwVaP+ilZJpoDMR2V6chLiZ+U0x1JfAae4l4XCrifrWEsNug5lXnrmZ
	fLljZVez3WPvz3FMFk6laJZMtEXNN9j9rys6UlcQk/bzIehUV87P1eRD98bx2axwTHh3w5XRIfT
	mDoD4Ug+/FUG3nUAO3auvElGkknfB26q7vR2duZJ8EmrhgtUxZj0soplafZDTAESECSN5+vCEwE
	hF8DkuSW89jcFsAZmlNC0/zm4czSZ+2yNdncT/vOR9gQTqg4XyrWm06D5jdsWIv9DCMW7n89HGS
	5vGc9Q1RNUe0H/TqJ2zRSMFBM/m0CmDytn3ttGRRANmF3BEiMbKKOYYjMoBB73+MWgbn39ZNPwD
	h27zrLZJ2I894zUSCi8RbEKe4Fcw8QD+h9tkC112akeI6KBYK/ef9QqSc9Rs8VC/5Z0jfWw==
X-Received: by 2002:a05:6830:19e9:b0:85d:4f96:48b3 with SMTP id 46e09a7af769-863153046c6mr44629734a34.1.1796138498555;
        Tue, 01 Dec 2026 07:21:38 -0800 (PST)
X-Received: by 2002:a05:6830:19e9:b0:85d:4f96:48b3 with SMTP id 46e09a7af769-863153046c6mr44629683a34.1.1796138498093;
        Tue, 01 Dec 2026 07:21:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm15843713a12.5.2026.12.01.07.21.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:21:37 -0800 (PST)
Message-ID: <6bbcb368-c4ca-4acd-b857-8762c2943301@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:21:35 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add the ASUS ProArt PZ14 (HT7407NA)
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-asus-proart-pz14-v1-0-84d98e88d8d2@pm.me>
 <20261201-qcom-asus-proart-pz14-v1-2-84d98e88d8d2@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-asus-proart-pz14-v1-2-84d98e88d8d2@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: cL9TcS3S09DU0ORl7zuW01nBY0yPEu89
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ee603 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=x8DW1NNMkryW8w4B1AgA:9 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3vUHFFp6A/Rd
 6LP/7E4hM1YrCf4cI3QQQ3dK3C71szBd3R1X5UkEySkJddV/l3+X3eSOSVZxdDXkkPwbPxQoSvl
 XdHQ/7qWuitGEmPpbDOO+17IdAliXji5iLkTdrKF5G6Dly97v9r/zWaOMIEYaJNnOaf6rsT/Q4x
 +4SKiCfyn5Y0xv2Vobv1reFjXIGtESy22eE/Mux1CrzmdsLnX+Qptjdnm4k9adY4fyFSj4n8AEh
 k+2eXew7McVvMZAR/8G5BWP6sFkB6KbUlM+i5eTJEC9rfBwGP3qVZLYZWRkoX9JN2wS6mD+HRDe
 LZ1ABrYnKAGeVAciDfX2g6rzISUE8daY2wVNi6pUIKbJ30gHfuue02J54c/dab/3b4FC1f5UdDB
 ZLLOTJQGvutWSjVeNcUsS80kDvG7MxA7EUcTWSWOnrQdqIX1wUZqW8gWjGLl18NTfQyQO/pNDNM
 x9krYJ1CGmM7/JzUbnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8M3ZxwUoNola
 nchX5+91tOnAuU5r4qUe1bSyqtZRHAVlMYbJANiQZMhry9kL5GZPEMQH2YVadky7TaETl3CLc29
 vr0cunlgwdcaeUNnFW8dAXPxHJVVym8=
X-Proofpoint-GUID: cL9TcS3S09DU0ORl7zuW01nBY0yPEu89
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The ProArt PZ14 (HT7407NA) is a 14 inch OLED tablet on the Snapdragon X2
> Elite X2E-88-100, with a keyboard cover on a connector at its lower
> edge. Its board is close to the Zenbook A14 (UX3407NA): the PEP power
> tables of the two DSDTs are the same apart from the Zenbook's keyboard
> I2C bus and one touchscreen pin state, so the tree starts from
> glymur-asus-zenbook-a14-ux3407na.dts.

[...]

> Nothing here has run on the tablet yet.

I appreciate your contribution, however if "nothing here" refers
to the whole patch, this is a disqualifier.

Having someone else test this would be fine, if you know anyone
with the device.

Konrad
