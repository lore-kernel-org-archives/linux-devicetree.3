Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341419;
	b=m/y/4SUy/R19eeZDkiGX6Q1Uu9ae60wlQQLplXlSQxf4FrJcGDe5ibMbbp/ZIIBiVNBx
	 Su09VUDkSfs2DNvSrQfLwiMJh4IHrejMdXjxyKMq4YfMzJHP9mHb/qW9mQCdNaFRG9WJ6
	 nTmkOJPhZzuvW1kKWkN24/X2X1xQUiNEcgbbY5DTiAjW4qb2JzhtMUFLFez4fuVXE/kkm
	 e5JsjYXirWi9rI92vW8XQQEUdcqIoMzDIVdgHyf78EIcwSSPVqcJnD4hKS3ZOZqalX3Uf
	 Gd0N17Mx1chcoL39ZVgt0B18TSaJ3ODdXnbf+hFPnK7rkOSh8ntBrfK17/RWeMnneGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZyflJzQzS36RPZOurw73w07qFd/mzz9lIkR0MLXm9Cg=;
	b=IHfXNZV5TFAGkZgAy6Jqlywd4yIuI/L6W76hamtJEebQyUbp8ivDg9QNxG1bnfBitx0U
	 9eqlzNAVtZ5667EciDsgd/jt5olhc3n4UPXcBb4jsYTEj0Uw0aEGf0e2Pq5QQy/rG5d0W
	 +/vcubKzvrnKlduyzRc2wAAZ6f1VQ+cuj8K4irlAbm6Y1ZKaFjcD6y1e6BWZKe5H4JOPR
	 ydOMJlIXcEgVppf1JtorK5vsZmiLzHfqzacJAHsNlEemEET7iNfpLwdUgr3Tm3Zh+Qshj
	 zOgDErYe1XgksrNlSJAlmc+J2d2Pg8i/6E3Nlnhe7ud31Cor/PMd6jLy27jGuqNiXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BejX5o8p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzq06pkO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395F9606A32F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BejX5o8p;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzq06pkO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1UDn065260
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:30:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZyflJzQzS36RPZOurw73w07qFd/mzz9lIkR0MLXm9Cg=; b=BejX5o8pR2k74Bc3
	xVSboDNKW6ffUjsWqpQtP+1GqJAbSZrfGToVYf6R/tDB6YcUp2xlU5b9YmTMfZcG
	z0WGgB3di9J+puggvoAokeSV3BOpdLN3KQBz5wM2ieKBLtz876FQbLrqvmc5l074
	ty/m9a0IeavLSrgJLNSw157DxtJIV23kJIpHOlzggq4Q0D56Fdg05YN/ripxpx6t
	KhJtkmcrsDuh/1f02j71p0vW224jWiCp6FqW2qb6jcdfgeGDzKVdJ4cnHohrxMVw
	BAAW4xx0kVJe3yDxb3/ReVEsYJJqiA5eRncwN7sBDhGVTlplbtUwXzevuz2J9Yli
	WU7OZA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52gka-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:30:18 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99f15942731so20750241.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341417; x=1797946217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZyflJzQzS36RPZOurw73w07qFd/mzz9lIkR0MLXm9Cg=;
        b=Wzq06pkO7NP6UovDrx9QD16WKETEC6nSz49tVozJr4wS0boSEXVJ3A9IA+h3e5wFiJ
         5CLqFFpPRHyN312jkmqj/zEtXdjlmgO2w6d70X6SPrc/eW7UXFXOtBBbtPnFlm/GqHBE
         u7cCGo7zAwN0wCsdVNzX3snETTTWD+EvSbJW1U3KzlIKItV2kq47BcU0oTIsCf1JqEdH
         0QyZvIs62zg1AqQOhzCx0dbrg75sR2UtSnsCYU93rcPX5dfAg3SyX5KMZv6NePAxUxgd
         V5JQe36boAlAYUsEjA+iaxqh23qAMPNRcfjDdj4SZPJosUZ8lyD3tG/+pBom+0MOofTV
         qsxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341417; x=1797946217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZyflJzQzS36RPZOurw73w07qFd/mzz9lIkR0MLXm9Cg=;
        b=NXYxh0gQSUGysmSL56R9wX9KUZNMIpCWEfYCnBCEhdF7vdkqaAAEWRnsZz8igSyrk/
         Lk804OBoT89MyTO/JrV2YzpBrtzoofRPu+R5bd/F0rzasa1ji97Y4Z6ArJV77yc3JnZB
         fSV0bxBTWDmRO11hIgwgo4ku0WNGLow45jT5M0qHnVl4yPFEp47UFSVBfEStY/YyRsD1
         xtZ1tXHT2q8ztrVrIHBskISHAsaP4rSc8G73Y+fL6C3XmZC4VrPOn5WPsOzASVdZwtht
         CR78BUwXAOHm6xG0x8EjZ2DU/QJ6HXy6kT3or90ReIJqPNfUyiWP9BYTgvaAcn6gDCyw
         mgHA==
X-Forwarded-Encrypted: i=1; AL+hErFpETAY472S88KFYii/IEOwuV17mk8GMvtQhVjsDoh0QtfBXdMM+SnyKfSvoTUjmXItXBR5LjYX4E7d@vger.kernel.org
X-Gm-Message-State: AB4q+uGtBx/5Io8XofCIZKDNsN6k251HmtZkbJuEROFAZNaiCwMbBU87
	cB0Am6BjUkGbphT+BjQmUtQIeY6PmwE8b0dYP+TxPkgkqj9d+hSY7aOMhylYF4581uwendnHcJS
	s8MiTSxxBeClQmxo73VAtj9zeUx0wROaMDUD0lPLG20KhCdGRGw8hL+16H76fD6pU
X-Gm-Gg: AZFdTZe3UNoukraTLouZqCGz+N5jDHgnOpiAkH1+T/TkvAFjY7eLOwACxu8FrYJ9KVL
	WP9Nhd3mYfYKs06D0aN8KemnOTZe1UhyHwIRG7aJVeDFM+V55pomtVkIOzIgHLwnJcNBl5kUDoD
	Gr+yrEmNdNHrnLzywl8xL2GmdtnKsYjY/wI8Ih93CuyBKFeMaPxXcgyfl2GHVbX1JWUeb9Jm1ms
	TxGbGTXO5PSQEBYw3gjcMsTR2IJBP3F0KZIQWejYLQOdYf4+hOmxilvVo5AaxQ0ANrX4vSS/MZm
	f2l9W15wu9NtHFA1wyKbMtjiqPSCQZn7dsyCyhiCkZQI11KTf8mRvZD0AGNqRorqTVBeO7fY7QA
	cNOHDZMaNCHyeSP9vUQ6xqFNRqN0sDD7ioHP3xyNkMErQqi3MgdqrtjC9MIoLGZh0cFrC+VE=
X-Received: by 2002:a05:6102:3965:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbbeec72f8mr712710137.0.1797341417360;
        Tue, 15 Dec 2026 05:30:17 -0800 (PST)
X-Received: by 2002:a05:6102:3965:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbbeec72f8mr712695137.0.1797341416939;
        Tue, 15 Dec 2026 05:30:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400a5fsm460066e87.41.2026.12.15.05.30.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:30:16 -0800 (PST)
Message-ID: <39ece6fb-5921-4b2e-8c23-0a74a6c34a1f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:30:13 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: glymur: Add EUD node and route USB
 connector through it
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
 <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2140ea cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=vJs-ZocqMjvYDXRfZPcA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX6bEer0VfOqP9
 lxYFxhjbT8iUZdDtSnHrFsdc1SnyYU6lWzuAPLn8bclzfV6FzRvnav/VjSem2enPgs/T8wCY+4S
 fZ5vbWyMv4/9clGeR/dI8kAU6r4/nIyLRmdzSgUM7el3aef3Xvzt5dLYDFq40jw6Bpay/pR3PQz
 zLB4sm0iup/6HMdBz2z67eCQdwMFTWZQTRa9VkVtdxdU2zn6IRYwMuzBbiMk3zv4a4mQWpBAsTP
 goz3Nq9l0rakZunHjpJ3Xb1ZvkO+z+kOhrPOjVSZ3AMgaeRZH4glpFt8IvKIugCScKaeIE7le1e
 6T8oHDPj8LFx0gGGF+8uT4m/U3oKtbamUb2bhr0unMUh+8v2HaH2s73dY6nvE3z99TLEiL6Xq8R
 z7VsZJPt3aAF+nLn/+Vcor9fLrefLIxvMd45Y/f/2B/cwVN62aX2OWk62EmLFABlcMEc9+AcYTW
 PDxSWqMhjU8utWzkV+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+RVfKQ1zkWX5
 0I5SANwZoLKIBtvzkKW1Azvupfdoe1DP5lFUCl00HF2hVCoB+2GR0Ov8Ft9R1tqQyGYEXk49B02
 AU0MMUqQB9yJQ6n5UmbOdZEiBZCI/ZY=
X-Proofpoint-ORIG-GUID: b6rHSBWs5FL0IBJv4y2TNmv_5-5pf-Na
X-Proofpoint-GUID: b6rHSBWs5FL0IBJv4y2TNmv_5-5pf-Na
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

On 12/15/26 2:17 PM, Gopikrishna Garmidi wrote:
> Glymur has an Embedded USB Debugger connected to the primary high-speed
> UTMI path, allowing the SoC to be debugged over USB.
> 
> Add the EUD node with its register regions and PDC interrupt, and
> describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
> role switch.
> 
> Route the Type-C connector of every board that uses usb_0 through the EUD
> connector endpoint instead of the DWC3 high-speed endpoint, so that these
> boards can be debugged over their USB-C port. DWC3 allows a single remote
> endpoint, so all of them have to be switched together: the CRD and the
> laptops based on Glymur and Mahua.
> 
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

[...]


> +		eud: eud@fd0000 {
> +			compatible = "qcom,glymur-eud", "qcom,eud";
> +			reg = <0x0 0x00fd0000 0x0 0x2000>,
> +			      <0x0 0x00fd2000 0x0 0x1000>;
> +			interrupts-extended = <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
> +
> +			#address-cells = <1>;
> +			#size-cells = <0>;
> +
> +			eud0: eud-path@0 {

Nit: unused label

otherwise lgtm

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
