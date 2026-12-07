Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647808;
	b=OKHFC0vWQxToYPhEosKssDyAi3zuX+gfwkZ9He/MtlwUtxFtHrHSaULF9V5aDs1d4X+x
	 Am6BuwXl9/48zUvZeyU0kX+Ksz8pIhojFsHkIZt1TvGYqJbZVINZt8IZnkjTxg6PUQ8Aw
	 pwnuu7RnRO/uu9RJ2HP0Zbit58q440JGnTvQZ4vElY7bTVsQBf9Ayt9LV2UegzwQ3m88j
	 IKMloC5pqUF2puHdI5iKLQKW3booNu1tM193+qETZn/FteoQ/QzAAiR5ASgCTniM3njLi
	 l4rnHEfKF/pmOPKHpE+KL0vZPshwR1A1Bb6u645X6wb7zC0jAGxxK2FT7imVRaytEQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
	b=dTKS4MBgd6/WsV4i6hgt2OPSOe4APb8Llna+hT67EzcOK/V1BGqye4p0jnJFIcr48xDd
	 lxQjyHIj2kk6VLhuvEylXLzEh1+hTgL4mHGLza+X9rhxdjucGmx7uw45Eu6xXo2GmZahc
	 0jQVkRrAwF0vBZ6Ng5wO59ijcJS0r+4TdvPGYgHDfpnPsRLmGNikI0bXmVyGjtRvKCQx8
	 +SRSiR6MmaW3/2Xe4EhAvyWAqw3D7Tz/BKvuSV9NiwVFIDtdPTEElzQFB9SFSn21kth+H
	 VeZHwAX0aZa9auIDmCnVNz4y7wEXED56wIDCieSLdo53wAEuute6wxJTDcfnprqY3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9ekvbnx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1PaciZs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66473606A33E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66473606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9ekvbnx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1PaciZs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjPLB3090600
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=; b=C9ekvbnx9WW9aXdS
	zrh9/ylDlUzuOW23+Su0TR+OaQoCW7Op/2bAG2F5t/VEBD0iqkDlhvXnfoYYenNr
	RfDx2M/R92hBI+18Rvr5VAWzgS0asxrN5M67CsRqU4WMDpHM08m7At99wCsjGcTn
	21Nu/7w1mkGSPtb1FRgn26cytojVatAHlYgR2DMMiU2cM6RWrDLJv06DVf8j0PaZ
	zCO8lFtdNmV/kjfcWqn/lZZ9AttGLTOuBSX0EaEtDAMNaOxOhV6KYHJrE1TDyvS9
	XfSktH+itYAq0kBagwEmQuO0rd5mPw0aAtBNArFsBc8YDEVqEgRp2zlF9NafpKtH
	mzL6kA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayggxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:50:06 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53635fe2335so5242121cf.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647806; x=1797252606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=j1PaciZs7DwB24mceOu3ZXRAmxWaFS8EuHgGoqrEYJu2WBAsu/mA/gsoO7Q4cd16zJ
         UjfMTp9Oe/gAWkUlY95y/S4U9R+FDycBNTy/1HemGC2TEtAvv1QP+1RLrLkRM20dg3UV
         CA5ljiSN0P27TWjiPsaLTnQSudvTLh2g5TrTLoO3yzFnKRSSPj5U5pJXzSM9we4B1Ky2
         uSweYvmHP97M1PvA+0vcQg510EBnysXBlnJtPoPTvtG5KjPc97vc5SyNKfXwif09XkRd
         7O19mLEBcWb7AU9GIvlvB4Pt8i4hQGSN+hc0UjVmDBh49HzBEJidMUyQcXerohblK+uw
         B6sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647806; x=1797252606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=rrhReOtoYyu+NlkIS/8Lw+DuHzUoqO5oeLLscf4tLqDsdcxeQkP4eA8JNS672xdHmN
         33UxAdf8iBSoxdUpwD9gA67gIpNQja5v1UEZIkDFaMjU20hMbY3WuHIizSz6WEGdU0jP
         QIzvPa46OEwLMCalcZbSUCdeZZAcdaJZ+k9gvWjh4mDErlTuM7ehImBm4j27BNWsW6LV
         AVFnHEACbXgLgEMnKPv4CqQe7v7jes4NzI1/1iXPG0MecEgaSmowGi3CcyiQsSi8NcAH
         9le6d5dJkPfH6tRAtkGRzBoTOl2x2RD1O0cgzM1safeM96ChHZQyzuF80NO56FnRQCSb
         4hlA==
X-Forwarded-Encrypted: i=1; AL+hErFUXn8bIttbufDzr3nnXpmt8uE60JquX4F6eyxF7XHVYQbEmtHI9QmAwaOrtdrYXr+NYrv5J2pnEbv/@vger.kernel.org
X-Gm-Message-State: APuU4Z8m+brY5IjhXnDXbDuSsEDK0DGOme6EFlpyZvuovohgBYwQ8cUu
	E9dsqGhmU4LQdzMZ9/cmKZdYjZY37NLfwPc6GnP0ej5Pk3lZwdmr8gLS/zhV5zn0RT+JyDv5PQ+
	N/VSAZTkFM4XHEcOCsphbYfQ3uaTcgJaV4ZXddvSRCVPwkWIIf+jvuGBfqA8Hwsm3
X-Gm-Gg: AZFdTZe8A8/K8rNrbz/fANEzgRTMINvm3lK2F5HVs/rFMtQ4GQrqeQFqUkzjgnvlaz6
	kIAF9Q7Z9bg1KBZdd05BOmqO15BhNgBfrzEV2op8Cy1No4acBpgiOeTtundh/W9QnK/s1dUuqgB
	wa4SyAoyAzekkTKAXjlbfckgWejRvf401auVqMftEJB6QBCcdpJUUPgCz2kYUtp1RyD+T7ilTuU
	hPszaT1FH38pzQ5/VeFVpVglBFkdmS3ySr2sofvxXt2aYxpGPkN59MEgwDL+k4417OPunt4DnWK
	0S1Ld4PRzkF6X2oeE44Z5fppDIUfTJhhq0z74BorP7IsS25hT/T1sbVkawIp4vCIuQfbIY3ZfOW
	YxpAJrNVA8Tsh9QKC5VdqeTzfxpfySJKliS8aA8u/o6msCktcHu262VWldA/xRdUrK4BAaQ==
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123149001cf.0.1796647805552;
        Mon, 07 Dec 2026 04:50:05 -0800 (PST)
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123148221cf.0.1796647804819;
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.50.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Message-ID: <c72ff4f0-89bc-49fe-901c-ce9748120234@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:50:00 +0100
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
Subject: Re: [PATCH v28 08/10] arm64: dts: qcom: Add psci reboot-modes for
 lemans boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX5fuVymg//xfg
 ybr3RBl57DU4IxrJ3tKJ/EORS+RQWBiaC/GT1D68lOlow0QKDpI5a7f/xdptQR27BBXRstMPnrz
 tT/T+39V/cEdjqRbm2SorasmFaBZOv6RSfl+cPXkXrOQdgpwA4WCr3bhNVgSE6FwE9W7+EHE+gO
 s4oeTZUMATcz4xZYwTTFakBg56mmkuIulcr8yWvOPV7TTeeeoKTnYIprhKepdJqmie26tLI+TmB
 BGmrBqCBkxCrw+sSb/ikc25IogcYTlrSgLnMFf6o/1Vxw1sZlHqpegAlqSeSKWHHjloqb2lNFqk
 xM3xuwwZKO7siazBUsvau2TYDveymVobpNRwT3b0vc4YDk0qkGdOJO+VfLaD9DOSSmNTVtWtbrc
 tVtDaDSt77vVQG/8lJtsdJk8KFWm1sov1ocyQ3B8Ck1R1MkI3qcTXyTUkHpNk3F4kM35Xg6H1nx
 9wpdTe6RpwI1lcF3wMg==
X-Proofpoint-GUID: uiTXDi5AtIuMmZhXp849SAzexq9IbbAN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX6RWR2SPuseUm
 7qH2IH9eDyH1i22RumtkLxLVPJpGvdJJuiivZ65qiVctDGnjk7jrg3eoeSXDaCsIfK5PYyQFKPj
 mlgp9ermxwpjJXqb6RsSv8h/RXcR8I0=
X-Proofpoint-ORIG-GUID: uiTXDi5AtIuMmZhXp849SAzexq9IbbAN
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ab7e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for lemans-evk and
> lemans-ride-common(sa8775p-ride, sa8775p-ride-r3, qcs9100-ride,
> qcs9100-ride-r3) for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
