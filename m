Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322792;
	b=dWgqIxyKVKTlqrN4OElhUJ3iJrYJ1wMQG3xp44luNE4bsSS32LktT7S1fs9Iy6VBzrpZ
	 ZWmtdfHd3IsZkWIFzWaiY0TOCYR7UBLSypXHN5KSxTPnRnL+aPR7dqE/EKpCQt5ZDjFrp
	 DZrgFB7cNI6C+hUuzg4wsn8B3PXvm0Z6ijhW1WFlUc/KyRgfLhoZZVXRl6Wvl4tN0koKx
	 x8dgGznZU7y9jVOCww7rhUaXNOkUaIIQwBsjJaXlWFvxXohTTmXfBMt8kLAglK30HVyaO
	 Jeq58heWVdIROaSO5fB8QFiLr/s54ePZ4Gn/c120jGrVhsRn70yNZlGunR5JP0/vn6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
	b=XrwV9+fherj2GGYe3sDvQpB9tIezpelgIhB1PizqVybFLwX9oJl1LVcOLHXoNBq9a0um
	 /jot2UXuC0b7JXXOTxqzM7NpLSpxz7+s10DjhW+HL0SLwz6NjF49T8i7ECOX0vWToxchc
	 BQpmUERVj7NN5mmGk1sXN4SBQfn2Bw2zUw+X+yZHcJ0d7Z4C+WHqt1Hm2o0FbIpQoXfc8
	 NrX/YEadBRlyMrSV+6PLkpmxMb3bD/z4w9WLqK5gIAOh6jUEL6JBTbvdgMspfqgYHDTWR
	 ymk8bIGDBzPKtv5GP0obLp92QPXiX1CcNtQn9491WT2kPY+nNvin/ohagjufP5kgYXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iop4zsPS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTf2wo1F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD55B606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD55B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iop4zsPS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTf2wo1F
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GK7P2763120
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=; b=Iop4zsPSQ0RxUg/u
	zz2awY9+SlyJqH5RPDF66+t/8KVRCCnXr22tqLZTuDl+7wEOPfDiSzVjX0q/pzOF
	+4n2mpfClkx7bHR6QZCZ6JSaoLuz0+EQpyKEYGgvv01hQaaSmZ2iwUmGKG+dYTCF
	LeWlp7i1O5gXFlnxLoy+XD0Q8zgbRT9mWPpSn8q/w64RUhrveXVZKbPeeK4O2eFp
	dO5RNd87xHf6Zi7rwpEnsFcSHKzlaCRFtmi/8m9qF9G2LFqe3UIcRI+0ahpFbgXL
	+55dHumq2afY9oWYOqoJTsLAJMJkhb+CYuNpIx9+XNnmUu7xjv1mlrb6FIp3HTCX
	n5kAyw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa543-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:19:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b036d5778so15815385a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322790; x=1797927590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
        b=KTf2wo1FO/LFjnOCttCwd9TdGd1sxpbJHxykugMYXYerqeNANY7B+Ei+EGTW3lsI0f
         tLiLFZC/7sQJcXRkXo5PxCQlb/DQmBmyYqRSWI/nXGxJeCh5DCqY1wSZHveKf7omTt+T
         0HVbMl8v4QelGVb+8zxcH3vD9a/G/vROpUmmLjxQzoh29YufcOJIughdQD0HJssDHykk
         lLIfdTGyrgNy4CrddUplZivWhpDgkL2G4ovxSZ5Fcchnl9CxnTnpuuXAiCVMhigX/+WG
         Y2Lnd+miehntwqLrXdAAVoNIqjZlRsOCgolVR0dpgckR/rnBhHiBsqp5DmSLD/MMEV07
         MH3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322790; x=1797927590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
        b=1odMy2OeskBikpT0yo6iAXt84XAhRCe0rezy2W78yqMoacUpQqmmdTynZgaIA4nlBr
         gs6Zzb/0RaqabbZYq1wFTs34AIkIcFt1jt9RLxRnI8Zz6Np1yRnqrnbAdpPE2cK/dFMX
         WM9ZzFd5UGMMAAPvWC701HLEaF+LrJS3px2k+MQPfrQ+9HfO92I5iljhnEiUrWIqXk7n
         Ek8+zkf4hMUpyFWtijTWaD1Fk++82rj0/+YjqMMJlSAVoT4ugXOL1ObidCNs4y4VG5kZ
         nKWDJsHGUI/D7ZfnoTbzg5qacAJzAMnySc5rLgtLzcAY5v/28eAVsjmi3lWPrSeGdwIA
         FSAg==
X-Forwarded-Encrypted: i=1; AL+hErHoh5372aAL0X44KRz67c7FZlh3rsYVa5v4RLBfGh/jQThSN4v2HazM4mLtr59+eQ+Zxjs5eVh4SpYi@vger.kernel.org
X-Gm-Message-State: APuU4Z/bQqeFKCQgyZ/DPzNWCEfi8aWdA7dM5djr72IMYitMPqy6s8A1
	D/TVF5NLLJ36ciDgsKI3XU4q6IAhFkyR3NhkjcsY4D4vPgLtwgCz198nVa4MAnaaU5ekgiR6JBQ
	NTBrv1LQbjVbWIEeSPGXjfC/qOkNfsnac7q7sa6MfcDF/oFot+4L95fdZ+lSJfVYyf9FtOjbn
X-Gm-Gg: AZFdTZczyHLLmZMjAvwmXZpFsrullUgRYpa/5IYZ2dm/c8X+qEO2x5YinCzqiptgI8Y
	oX7bEYeVeYJHxvXfVFsFG4+CgmaXScD5OHYA+MdPEeoGyfFuH4mR9JnfmzzoViP5sWDUWFiOFmP
	bGm5T6R6hVpF4dWwJ+MElH2L77A/a+NR4W7fdNb644OVALabDvwu1nbx9jWWUx/BR2mYj1GREuz
	j9gzp/HFLSD2m5GUyo2Uhytk8m5Q1xCLmJO5Mp6Rm4+cRYSmU6fGy82hp38R2KJHQdM4MtxAPOr
	F7sMuvJtWgns9zwVoH3v23og2F/EHKjBy1up+kzCkSlZicwDABgXmk3UQOYugB0gZTAZmI2gdXY
	GQMWuYxhE5TOiLtm35werc3P1R+YOd9FOAwEcQDswnz+H2Kk56eIuITK+hb9yHTzs2SEEF5c=
X-Received: by 2002:a05:620a:5395:10b0:94b:7909:b201 with SMTP id af79cd13be357-94caea5efcfmr214539285a.4.1797322790077;
        Tue, 15 Dec 2026 00:19:50 -0800 (PST)
X-Received: by 2002:a05:620a:5395:10b0:94b:7909:b201 with SMTP id af79cd13be357-94caea5efcfmr214535185a.4.1797322789379;
        Tue, 15 Dec 2026 00:19:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm466333a12.5.2026.12.15.00.19.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:19:48 -0800 (PST)
Message-ID: <c11f48e9-9efc-4641-8735-3ece2cae2ee7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:19:46 +0100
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
Subject: Re: [PATCH v2 2/2] interconnect: qcom: Add Camano interconnect
 provider driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
 <20261214-camano-icc-v2-2-50874871a9c4@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v2-2-50874871a9c4@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX+r3Wka56oBoy
 ftC4pBvSz47KKCo2N4MZGMobKRd+umoID8JIA5y6VQhmdWWDRh+JEDgqdNOFURws6UbJUm2zjN5
 2xVQiiDeH/TRSDKsUqP0RRoeCwvpqGQ=
X-Proofpoint-GUID: vbXQhy2-ZMkArv317wbxzj8-63JwUOUP
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20f826 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=fHhi9T83INmymEYXuBwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: vbXQhy2-ZMkArv317wbxzj8-63JwUOUP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX4uvV1NqLuR59
 E5BKn1Vw5hNXbunNdL+PxEHQYPzvdnEik6tEDUp0kWMh+CklwYUEc5V2bF8XCerEyFDlk9Hy+3h
 r8o4/eUCKOHqjMSz4dnTdxVP3XVWvVPJmBAAMareyRQI/cEXmN4uMdh3qx4f3MnRFQQ3kRG9aT7
 HlheKeuS1YeIqx/XHgN41450t+cBCrA7DHpEx7sHRSd063hwEZx+uPtOPpLZcuJnP7jDmWNDLhx
 HtDcpdM15UVsPTsFs0vc4oa0rtjcTkk7X7EXDdzaV6PE28V/+wuO8SWBh7L9oJejimHlKMaqokN
 S1GSC5cqvTufMmYGnGUtapKExYvb3SPMqdqRVdasp6WxElZFK0rmSFItpbekJ7mlWiHHZwjHwPH
 iSYz12LEFICTf3Vs19ZFf/CNBrH/NXFCPUKvWcHHtfZHMaTdog/lyLKFR9sR8yUOYpg6Taz++6b
 d3wyrHuJr4JXy3GXXvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150032

On 12/14/26 6:36 PM, Aditya Choudhury wrote:
> Add driver for the Qualcomm interconnect buses found in Camano based
> platforms. The topology consists of several NoCs that are controlled by
> a remote processor that collects the aggregated bandwidth for each
> master-slave pairs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
