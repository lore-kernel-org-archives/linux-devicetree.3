Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120921;
	b=iDPq58WVQZXTOc4fpYsyjJ4693WOUVEvitfkU+nNpwTmDbYj7Y/0ArJUi74vNKOQ8P41
	 V1yrFf6FpDIeZ0c1EinU6eaFKNZCh01KvIQoM36XUdgzT/nygaqoz46WOsoCEIW5w9ZWw
	 pzpWhsn3i0FBm6fkf8VnvRPgNCSfDfzBAiuqCnBBAqVNJATtMYU+C4lQEhXF6YTCyMVQy
	 sjmBwJ6Bt0npSJhqwxSPeZlLQ7EK2ZzX+KdSU3SI/3kmZMoayrVRxwujM30Os9fAr1x6n
	 ZhFqpx9v4f2kIdksJoUnA8zbhqRk0+ZC7nuRK4YcmsRMD2Gp1sPQi+1qW6eTM8NYNXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=;
	b=cd23+RodVuyHS2ODTpyJshAAG8P5m6gfiG5muK9xmcsAoebxakstdJ2EZbMy4zxjFd36
	 QqBEK9Cx2q3FFPVwXh+bTf9KLTqVBSlPoCoO2ON7ak6IpMODgwpNQ17wJGO5OlJDgYblu
	 qoigy7ZbgJau/8PQ3X4FfeeLubTa2t+W2abL8zzHRsL3FADSoDm59z8vNRP7kdf6mTF5r
	 uelKt5puuZK7bPH77CwEsCNxMrLcUEw6AB8se1CpHUAueAt9N7P6eBZl/P/GriOCtoX3g
	 2kGMPsnnNKtib3qz/H8TcTpwriJAPC2b28ox/Eq6vFc7xs3G1Q8LpiTdRENZPZJDc5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldpFm3bP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wtugh3Xt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8358B606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8358B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldpFm3bP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wtugh3Xt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQbUm1379148
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 10:28:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=; b=ldpFm3bPdjHcPFHF
	UN5hRAs+10dE1LSIONKokoMM2EpkMpW15BCtcOhrHfTTMGKectOXJci6XDgeXP4j
	YhNVL2AsK6+8/tjr+d7FPfCTc9PlIamxmZ7lqbWodWr7KnlF8UODKlf2Ys3bUiA7
	UFQDrd77OWOw+qQEHGHH2Pi3sSAHM1tL6D5xl+PBEB1FcQp5Gt5AfP+hux6xvl3Q
	0nelV1Zs1j9UkpzkWKq2sDDrX0GQs4UmIPJVPrd3IDub9ZI0KZJFqYJgPZxTn/nD
	+TYeyfTrvU+wU+YT6BscR1IAa8vsierdGTzxA7zAK8+wZ51o3PoKxjTUBtD9MrEZ
	jp9elw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbjss3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:28:39 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212747f4a4so13633936d6.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120919; x=1796725719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=;
        b=Wtugh3Xtzj90f9HcFMAIyZuQAsatgNrwnhjtT28Iin/btC9/w3ivPnHNbLf8iFpfEg
         vjIOdfMbZEwTFU9Bz76KV/V9SMsfERho85GmQh3rWCJN7Gg0735T4D+edS7vaUFxiOO3
         wUprRc+ynQA5OLnKO2UagFxbIZPepX0GVpFdgTo+ELwZa3HLRzdpWnO7gkKLNzHMneff
         QqJvknKjW0Lo8XXXOl2s3yYxhmjCnohZuv3aRDUotr/jqYdyAYQvKO9eLHbfyVtjJXlV
         EbuHSiW+NokdgOX4uTehm5RDFY6clzibomsrHD5km3x/zWfAPCzD6lYxe/8OQ2QiBfhU
         akbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120919; x=1796725719;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=;
        b=R0vTnJmpt7ohyansO22aBcyKcOy5bmD4NrMX52GyQR+UDrHi8FA4jnD4hkccL+X4HA
         V83DZ76xOZRdCnjrzJKsZn3bPzKn/j1FliZzc2pLNccshXwiYDrSW/Nrc/EZ1+3fxWAr
         2LWE80dvP9eFxcEfnscL9H1/qKJe2hZx/u4yLsciYAlVZlKVG8lyzPVHXG9es0AlevwK
         vomGTOYIPITlGTbg6CBmMBbJlXykS55eZVBgn9KA8Tlqro/3emt2X/IZdEGZ7VfLETbF
         G64iQ3gquSkmy59GelF3e1LoKiyxFKEsHOL5a9ykN1sU49oWVPAzm3zmNSGqymGwTDLz
         9uhg==
X-Forwarded-Encrypted: i=1; AL+hErG5ZsC6Arrq6H2QZh4vsfFRWKfcIpg7TIFw0PSUOjqpDApm9YfUvlTBkIcwspUKRllJ59KYhdGeCAVB@vger.kernel.org
X-Gm-Message-State: APuU4Z8rJAfwJHVZ6mU2GHRCk4i0jE6iXnF88zbcie07i7ujXcbZG102
	b1MlgO3DnmU2uyfke+933q/LqHhN6KWfCUZ4PjoBCMkTfpCy2MEIW21c7hhRaLpwl05ICI5ONED
	9psjFepqiNRPxNsj5gx7KwB2tJxzqX7PBfZJ1v0ZK601zFZQ3+wJsjA3wGARwh8NL
X-Gm-Gg: AZFdTZeB7z29he/hOCHrbghQneRYnPpBFugy9KOOJnCdIGiL36TdlwtUpQRTYNLcGm0
	SlFe77Pd7Xm7rST6oDApHv6CPQCq1s+Mk7wt/Sc+LwMXYkEyA+43kZ9rlS5BFFDt1jP7KZ6XY++
	M25s86PgYPfNj0ib67zZACQDv/Bd8s+uDAqSi7tWu5P4FLBXI6KN2OLLanU8k2b9iPH00rGw7VR
	l4Ui4rMeSAtSnGzFaaeDuSNdz4qCqqZrTnyJWm9CreJUeUN892Zq5YI4tUcZqrFwNQvp1JhRiuf
	TkzLHOsMx+ecmUqv7LWiBMBaFu4+i1HXGKmPce827HiGam8iSIE8hpOlbt9n1tcdC1k6KQe+5dP
	Bc2aOEf9dvZtjHqbb4/tTnKRKOGL+tJ6s+5AosLkw2MrasGOmjRmm8m3/6DWGp+i2tWhFtQ==
X-Received: by 2002:a05:6214:5294:b0:921:eee:a7d1 with SMTP id 6a1803df08f44-9213498a735mr879174806d6.1.1796120918579;
        Tue, 01 Dec 2026 02:28:38 -0800 (PST)
X-Received: by 2002:a05:6214:5294:b0:921:eee:a7d1 with SMTP id 6a1803df08f44-9213498a735mr879174136d6.1.1796120918103;
        Tue, 01 Dec 2026 02:28:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1239579966b.80.2026.12.01.02.28.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:28:37 -0800 (PST)
Message-ID: <e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:28:34 +0100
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
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: Add device tree for Lemans
 GearVM variant
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261031131042.1200862-1-shengchao.guo@oss.qualcomm.com>
 <20261031131042.1200862-5-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261031131042.1200862-5-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ea157 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=w0vDVdmFN-lDPksOSRMA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfXyyCUczclhclS
 jb98cbOlQkLZzmpNDAJq7j4lI9R7r4ccIeuevVfcytMIHWKB7aQL/r9wS1eQekFmjS12grTfqE/
 41e8Y44ZMLa4koqp3xnaydsxRuHIYh4=
X-Proofpoint-GUID: BQX964cGMOdn_o1_GoJIXRyl3ZB0Z5kk
X-Proofpoint-ORIG-GUID: BQX964cGMOdn_o1_GoJIXRyl3ZB0Z5kk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfX5yG/fOTx6JGP
 tk/ioqa+8hpf9KEfbPZgbDrj2sceJUs+3ISbU3uE13+8Pb4PYkxSpTGjJOUrAG9GZ96wjymVZIG
 I66Z0+yCh+g2ZkThD/eIFRZLkh6kRovg98aXAoK06mySAk5WhQfJZlYnG9QtEoVDzmhpA/GyNID
 oI+rqzYwfwadzC8BwxZuuitgO6l8alT7o0PyUpb4a2sccBq1CrSam2TqpwrUP2Tv+axaMULTTGk
 ZsE/I9FmD1+Vt4TzqKmGmALkQAwTFy3fnfDGjl3HqBVdR+RFrbsnBmP12pqCoImbAtkpSdctxhi
 hKa8DW89X/rCQdf7iigCe5/o2GCveKs+fXkyAHrbLTc/ANYzv4bVkzZQyAZsiI0/2WQBZuCgTZ4
 ewTjbiEnRXwLa8UhDET4SqkXIps/Jy+DAZSbHzjBy8WkDwjERWZ9neY6EcRHfjY35NkfUykGi2B
 PP/2VjCwM3RhmeNuSQw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010041

On 10/31/26 2:10 PM, Shawn Guo wrote:
> Add lemans-gearvm.dtsi for Lemans GearVM variant (SA8255P) that utilizes
> firmware to configure platform resources such as clocks, interconnects
> and TLMM.  The exception is the TLMM GPIOs that are directly controlled
> by the kernel, e.g. PCIe EP PERST# and WAKE#.

Sashiko has some valid comments 

Konrad
