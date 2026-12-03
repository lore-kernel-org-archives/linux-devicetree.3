Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300533;
	b=okMvc6hEIuJ/aRTx3pbTLln9uou/nh/B7pwSid5BtonqzuUjXfocsAgBqvgcKy1Xr/Ry
	 OFgrOVYcNPtaDe3mmIhmzVBtr6AP6H0rgveEYJNfS3TgP5hcjmo+K7NKlzI1+ly1Rx580
	 yDMFmCM7rthgSux9ITVm1wWmSWxf+ACK+6QZZfvcJXDrYK3sMjv49yfKX1Wscp4Rxi5xp
	 rjuAfsGFRM9DcVIknOjJtk22s/7nyr13ltJAnrSOveFbXJXDstGAGAkF8yAnKH53XtCSO
	 cMmn3Q3c7GhSW3IMvUUxFXf31qEoVJT6NB3oZXKMC/W+11njE+kAOt5rR4ItyTLreDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=;
	b=u9t8wU33w7VX+/Wbq2Y0QnD7qETuKmpkL/O9ciCi8DSRNGjZeRklqsyMmIEWpjlQJbYN
	 9epCkfUel43ZaUHYETI7k23CtwQvEumcaMwviScLV8CAqBZ6cBOCUFFOunzV/TokrWsVZ
	 KhUpTgVWTx3+DiWaTLPqkTH/UsjGBgcVl8rmKA9btgcnqIiWQ+6pWNur/2sTpKnCoUjZA
	 n8+1vQpv8FbhijrW2bmkkcfbInQHVWBFhVPtJlhGjxtwSCA5dX0scnRdGOBBBmsJXBTPC
	 3uZIOgrg7znAGUy/ZkvDQQtTVr49Dm0xUk8tOPpH5JIybSCl0Dw9Tea7HxDAflRRqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z23HgXv3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLt7XBRX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D01C606A337
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D01C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z23HgXv3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLt7XBRX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGCqP346419
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:22:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=; b=Z23HgXv3jozj6AnP
	n26Ka+Ola2EGrlnfzSdF9eZvY49UOE+MyXt8d+DtWIjMnq9gUM1M5QAbqV8g0D3e
	9r3dkY/ZUPkwWfoUnsSJwMxrAYuI5CcQ72JIhXRSqZuTz0y5P2JiodgrZH1UiMCc
	FtZzti7zSnoXWJco+nKlmNJTR65CoP3n5HPBh/JVMfr685uZxhbEwmni/qQt5bYT
	uF0ivc3S/PXnmO3selovYu+jKPnmNt+5fAYe0JuGzR6gBAb0xNFo0IVf5pEN7DPI
	nS7k1NKTX/VfQy9ogjnRY80Y5MWz6vgZ9EjGVuWN+iYtR+Wl9Y1B8GAp7IBoPkdt
	JjP2ew==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhkw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:22:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495a4540f2so111942385a.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300531; x=1796905331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=;
        b=YLt7XBRXHKhVFOXqkFBSIyDhUGRWJx2qWwrb5HPJtKgY9PlANHws52zcG8/Z1+Urgo
         UhEvnS+8eb8b7k81OB7SHbmQyD1vmqcUR/dvqqqtN4g/rSzyxhxitC55wRqH1Uv9O+qb
         aynR+BoV/GLpKhPJGVnXOBfQ0M8NJO5qiyRHdGoU94rR3HehpcSPoP07jjr4QXSDfVjw
         +YgLsWzi/yZLGlp5TCMe+Iky0NPA3VowRcualOenBGxVDP3WaCnIeIB8ctduv7SHyJnO
         2zGqOWjvQ/R3G1Ejr8EdEnk/CPWfQahA+ham/5xkATYina0TxgtT6lLYZ5XrKbLQ42P+
         Yyww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300531; x=1796905331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=;
        b=F2+4KNuleIMnWRkSG5MHFyPRKjLT2E9jHgmqy74TwJo8W8Ihkk1B8x8CBcV955WmF0
         vdm5U2eRhRBfUJspnQ7F/bC1dCory40/TrkPIXQEz/8M7aHmBAFHQhvJuQVBydnBDmHW
         eLcK5/XeApcwvGomNjeKSFerREG2UD/sgQsQliprQsrzfFvI7c3ejuvLxvPPGEcClWUT
         5epQAon8YbGm6ZXx/qZkuoZ/Y7iXjdJBVkv8mKi7UM5cOyyW8nf6mVJiyjpKaOVfkZNP
         T+CWRS6joTGPJDcjEv+LfGgdSv0ebZCpUyqLD21tnLarwZD33zKcL8t+SHN+vX85Ug02
         qonA==
X-Forwarded-Encrypted: i=1; AL+hErFmZaEtjuN77PTF7dT2JBz3UYMKC8jwpKXas2kFAFW8BZELseDTnh6eoDcBH1NXonmXOk7jRMBXiDOg@vger.kernel.org
X-Gm-Message-State: APuU4Z8XIkUnRnk0sg8P+8BzR7Bv8IdIUZLZ7pTVlv9kT+L39iEggQV2
	2snFOMX9YxqpNTHLp+aT/yaU7vOYaxwS9YC05eEfXlrLkNLsO1sbZ/Yv4PMIAodC9EnX7vJuFCZ
	ktMZ4rU13nYRZJ8rDA9n6YcE3UTwtgWQJXRMQVn4l65V5nDosMvTJGvzZy95eU7kR
X-Gm-Gg: AZFdTZexAFFhBSdRMG6IzFkmzsXMIB5YZwnlDxqjU88zbZWn2ysxSivCfUHmvnFJvx9
	Od0X/wuqf5RU+B2AHi8N/2ByNPG+jRDEFivzGRqrj4hAau8KT7Ncl4wRnMpik/lYZE2zYQnDAPJ
	Fn8dnqTiNqm/Z624tW/MYqze7aFlArEZ1zWeGdBBJwHNBn/gBtXaY8VT3PlL6jPeCoUQqtvejry
	COPNdRXj6np+Qr0V3WGIC4nLIsCwmYAGMYqVWagGXK1iWvNkKJsZ426tpyT61VH912c//ISg972
	IMx6Bybog3gfBQKuCWSGmjmOcdoAVjYCrrIQxzrRVqFFTAzwNkvhSxDaDe/5IrdWiSC//vdCknK
	Bckow4u9BiaQmnmseeQpLgxixmevLSMxhNSB9oLqL/ygcHsouY+0wNkDdwtKaOqRfDLxqOQ==
X-Received: by 2002:a05:620a:6126:b0:94a:5788:e842 with SMTP id af79cd13be357-94a7455c1e1mr240493885a.1.1796300530647;
        Thu, 03 Dec 2026 04:22:10 -0800 (PST)
X-Received: by 2002:a05:620a:6126:b0:94a:5788:e842 with SMTP id af79cd13be357-94a7455c1e1mr240486985a.1.1796300530082;
        Thu, 03 Dec 2026 04:22:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370cc257sm16346323a12.13.2026.12.03.04.22.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:22:09 -0800 (PST)
Message-ID: <a180b505-4af0-4dd0-95b9-959266e0d8f9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:22:06 +0100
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
Subject: Re: [PATCH v5 2/2] arm64: dts: qcom: shikra-iqs-evk: Add CC
 orientation-gpios for usb1 port
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261126104201.1613183-1-akash.kumar@oss.qualcomm.com>
 <20261126104201.1613183-3-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126104201.1613183-3-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXybwEXwX/4CH1
 oBAiWNSOa8d6P081L+n8yzN9D8ANJUTqpXBHz6QJ/19f+pVNB8ctyZj3zh56N+flAzx9i5Z0fsN
 uC7wJBJfJyNNAnnYi533Jprjqvoilr75OCor7IAONxdC6WNdPiETnM/4Fyw+2GZVhWie/XMHEis
 jjLTZttRcSukaM9x5upF5JABmd5tnTe+kHVP96K86heo+a0bNXjkl8j59PA/xzdxdYPt+Cjd/OP
 1q/AzTW8TtZGlrEs4h9a+2R4BFYAOv7OzH7wC7XG/aIWTYiDcfhbaX5iQDji4nCwxLjc3yu+QS1
 PNrXN792BYYpSYr6+w/OKvaHD9nwtUYUgZ0AyJwVpN4POKfpKYVRUqq/ucRd7sItNIQeXq+3uLM
 KjkoNfRCmH9K1APBcqXlZ8FRRnqDyy+nqiXI1WQhmSFxbx1+w0p1ybFcAsURi8KxNEtawNDeh2l
 xMMJKqQz360MwhBzIMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX7Gv/JcuPQnNk
 jDJ+MhnwIdjP3F/eLLhqXst0oU+JkUG0pf0uRc//i4hWKZ6hNUA/BaXYTul//quGYmACwixcuMS
 d5WuXzsVMMQmPw9WTXUKHEA8rtHpaDw=
X-Proofpoint-GUID: u1KsCdLZgm5OOf0FBm3io_OBSMpfV0Da
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b115ef3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_FkR5APwJVU4maYg3-wA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: u1KsCdLZgm5OOf0FBm3io_OBSMpfV0Da
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

On 11/26/26 11:42 AM, Akash Kumar wrote:
> The CYPD6229 PD controller has no HPI register exposing CC polarity,
> so the usb1 (usb_1/QMP-SS-connected) Type-C port on IQS has no way to
> report orientation through typec_set_orientation() from UCSI status
> alone. Since this is the SuperSpeed-capable port, correct orientation
> reporting matters for lane polarity, so IQS wires a board-level
> CC-sense line for it to TLMM GPIO90.
> 
> CQM and CQS get CC orientation from their TPMS instead, so they don't
> need this property.
> 
> Add orientation-gpios to the typec@40 node, using the ucsi_ccg
> CC-orientation-sensing support added by:
> https://lore.kernel.org/all/20261124-ucsi-ccg-cc-orientation-v3-0-73cd114e5393@oss.qualcomm.com/
> 
> typec@40 has two connectors on IQS; the orientation-gpios list is
> ordered by connector reg, so the entry for connector@0 (usb0,
> HS-only) is left as <0> since that port has no sense line wired.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

You shouldn't be immediately fixing a preceding patch

Konrad
