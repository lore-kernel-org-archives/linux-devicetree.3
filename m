Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242464;
	b=Ph11LgiUkFSoVLKnfBBUaSXqyisZh0DFoZTLp/dUwXMcp44DUYCG4DAjGzBnx9/0U5c4
	 eILSC41xJTkF/nf4B+PWqjiAG7PLNSSDCggC47zpw6kclbPryhjEQxsubIHruomO2IKr5
	 zI8Bl65rZg5U3b3yw3W/3sLH8aGWeoM0p4vBzxdq2ie8p+K68kLi/3KH7G81WOzSR0OX/
	 AaXUL24ZKoaaB2poU++Phew1tyeoaumej1Ekp1MUNM5Lj+ensOnLoKeM9dy0ZmhNoYc8c
	 IhnbOD1jICwQfOmWNGCTWVa5eE7ddAxqw8s+9XAda6ywg01RQpANINDRQnz2vPc1low==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=;
	b=RxsmHxJ75ZIozniDFWhCy/eMoOnVk46tPWnFd1lSpeWQv4QbqwHb8HZ9fYMZ4mCbflDE
	 DhwolCUxw46BXVf2UQUC4XG5aESLLPcIj14CpH3mptZ/60Czs1OzLmgXMvV8aA4LanW8i
	 rGJVOL/6tFdpV4t20lTmqYJ7ZQDt4KCIeAOCbmzfqu9A1ByO86kfkN4RNJXbu7wzOfhIc
	 sgnHi60zAouYN2qFXIr8+jITLbM1/Av5s1RxmPHGBUI8ITRChB9MFz98kwD/AbnyJrLkC
	 8IVZyPU0xwoFPaz+VIrN1PWSIexPYtac/TPa0GwDIi0iqd8RQphEoYzxt8C10I7fHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwcBoU2G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rc82wVlo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E81D606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E81D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwcBoU2G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rc82wVlo
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8vdn62988374
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:01:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=; b=PwcBoU2GkgTrOy54
	ApJlhCknAtqHZAs7SEV6o2aFLnW2NqZHEdThowYaAcQ9JH8ReeLzaGO+wLUDSCDO
	OBQk0qlXMth9FryaaQy3kgKnNbyYT8pb3GnraFpsAdSB9pZFKhlzLA0rlCf0I6Zw
	xrDxACcwj0ZER+VbiuQq4NmFiwU9B406fvHbzHlzAbAon/cDaDbbprtMX+CEkkTV
	YIXCjRXlv0QBimp6uCt8tEGtka8x0yEl9ZbEQM7g0uIpPu323t5iysUyBWH7WPE1
	2EQ0UHL7856xPOw8eP8yipPunutzVH/t1i6RQvirYkioqdxT075fttKqibM65TfA
	jLBf7w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd988a6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:01:02 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso2820648a91.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242462; x=1797847262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=;
        b=Rc82wVlojb4MZFWtRezXsF0qHuFqQX34V3Ukk1v5rezzk1s9+Rirj4Swgb1jUWyEjF
         vF9oXlNrQiAR0LT9jsojWJxYshaVoISJp9h3wHoPEU7S1uNbf/49aAZxmclxVeQB/umq
         zAmZO+C0SnDVMYRn395HJVesgc8Vf0MUXR9zSt1zz8gtRMUqrGfDFgEwlbdhPFegLtYA
         T2DZMKpLQNe0160QG8A+7Ln6rnTd62ZaRvJxCiYfdtE90s4ykL7iaJqSe8C82m9lVYyS
         Vv6j2jQhVAVKYUc0NP/K7LtzPxSj6J/XpW3lOTukLnhD1hTgcPVz93IpAOVcARsi60lB
         qR2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242462; x=1797847262;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=;
        b=Fgyg+bxvRL85LV5OMmOdMJDhw/Ggk25xHlONYm2XJxSQtKVWXzl1hh/4NDgFf3Lj92
         obaHB6lHZmt8WfKVFR5FxHaeS06HG/QtMiJ755DSHs+vt665slv9sxJM+EYP4ouqsxK+
         2glqRlpXzUSBDdFqSzqbMVTjFHpUGMJ9rGdk3qB/ovis2DUUF/0flslSoUnVqOxCwkHy
         QsscE/nionzRT3TQ856l7/KcvZIY6ioWak3DyUV9k71oMSK+f3THlZN61km2TbQc+6wq
         g0ja5ygCrqayyfprWJVjl07pwsU+SczpvTBjNOkTGX6m9xqkagJDhA7zt3dzb16m1bL6
         iJ1w==
X-Forwarded-Encrypted: i=1; AL+hErEUaSIR+I9dAVzRe9Q07OVbc5ERS9j64G0qZgollXtz7QPF1GJSD/3h3dsVBgs7WtfBi8RUZr64IIIw@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ0KRPv1ofCvyZZqNAIPdFEbsgLNe7h74OVWWyYGzl+pG7dRHW
	Pk+az8E2a5OZUi1ETEYt4TxF9P5+X1mgPQQdp6YwkeiSeLQLX3644lIfAujGxiqD19+Q5f9sbY/
	xMJEQaJ2T1RA9BWbOpg3Lu1xBpWeQNVfRiSeO3k2K3A48rKvdPgHNMlKVhvT+DeVy
X-Gm-Gg: AZFdTZfu2W0aZiTdgUzvFIGZ97yxx5FRMnHO9UxFTjpWbfz3tuUF4ZmhbXd+fn7ozus
	NBRVldrwujpisBszHjrIQ0A62Go2IfdrQxw26S3fsA0yeT1KcJ4+WI5Dwo855aKlW612oK+m37N
	lBSXRZ1rw7xsMEsfulgN1qlPegL7Nq2FOQWhpChAYFql8uh7qCK8olpwCloaNOQvoU+e4v0irJh
	J6F24FXyRfYUWGeARq3qjw6ri0OLUgxZPbtdQwhg17OjXXrtJdWDF0S7fguEGHUGEOX980i7RA0
	+uD2OCLP3iF2AqQAvb5AbrT8ZZQ7oKghTSKL4AW2Bwxo/9lHpBi3tSoGjQBOSdHMZMdvjVeBqcO
	tc5E4+zZ5h3nL+dP93FjdafxjOmqUJ8ucq8hUbLGBWtp5hG/50eD+1mLbiTyLr8dy2Z8960per3
	3pOkan
X-Received: by 2002:a17:90b:4d85:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b8e9fd4735mr4271803a91.30.1797242462147;
        Mon, 14 Dec 2026 02:01:02 -0800 (PST)
X-Received: by 2002:a17:90b:4d85:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b8e9fd4735mr4271777a91.30.1797242461693;
        Mon, 14 Dec 2026 02:01:01 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm16470570a91.15.2026.12.14.02.00.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:01:01 -0800 (PST)
Message-ID: <ee680ae7-ea65-441e-8a10-051ef312dbdb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:30:55 +0530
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
Subject: Re: [PATCH V6 3/3] arm64: dts: qcom: monaco-evk: Add SDHCI support
 for eMMC via overlay
To: Krzysztof Kozlowski <krzk@kernel.org>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-4-monish.chunara@oss.qualcomm.com>
 <052844e8-00d0-4d30-94e1-1ac3109e3e9f@kernel.org>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <052844e8-00d0-4d30-94e1-1ac3109e3e9f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fbe5e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OJd_BdblyHRd_-GIpY0A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: gJ8lasAZ9d8ppNN2HjOnIKEVkd6he44G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX3j6x9np+Y/T/
 fZqhbOtGwwHz/YFymja0R5JGdqQddE865LNv2jTqbL/6Hawcw3WY3LlyvEQhrKvGrlJiB5Set2P
 gIhBw3FZATK2xNJFVuQuiEX31F5zrQJYoiMVcOd/Wjn/5WgdfoYUFyy77yYNGK9e7mT/de7tfU2
 0OsGovnUci5A6pN3eYgV4rfb+n8N0h1+S6TqY7qA0ANx91/Wxcr6s8sYW3yLGcNs4cYnDPHs5Py
 aHuvgDq4FiHg0/lvoM6GYHr2OnYtc5mhfMNXO+iq6hQNjuOnXcqjcCAfNlHOnAwbIii1nKcmely
 iaFZJlg1vykPAdI9YPlecZz5RLAMXNratDkDUDbnX4cfb5jeIEd/4pbW460ZqDAEYbuSwIN38Y6
 UU7zjuBJK+/eB9tBrHY781zYg7rV3tGWGRrdHa0ja+HGeTbuKeEANIRR3Whe7VjzQkS4SLt5j7+
 stDtAerkKWklXrVSVHg==
X-Proofpoint-ORIG-GUID: gJ8lasAZ9d8ppNN2HjOnIKEVkd6he44G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXyE1XhJaM3WKG
 4ATFLJ3AVWwj4MTdkOgDcWxennCSq1ydawCfLJaxjDoil62jVJRfIj/dGPjiqdHS2T5TGB+JDp3
 jC/47+s2+x7RF1335zaaPdwcU15KxJA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039



On 05-12-2026 19:20, Krzysztof Kozlowski wrote:
> On 05/11/2026 11:19, Monish Chunara wrote:
>> Enable the SDHCI controller for eMMC functionality on the Monaco EVK
>> using a device tree overlay.
> 
> But why? Why would eMMC be an overlay? Memory is soldered, attached to
> the board, not pluggable.
> 
> This looks like pushing downstream overlay approach to upstream.

Agree, memory is not pluggable, but selectable on this particular EVK.
The board design allows enabling the sdio lines to be routed to either 
of them based on the DIP switch position. 

Hence, the selection is required at run time to enable corresponding 
media. Since the host controller (and hence its address space) are shared,
eMMC specific properties are added via a separate overlay.

Regards,
Monish
