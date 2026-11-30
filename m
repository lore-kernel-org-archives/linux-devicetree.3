Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038671;
	b=Gr/4SaxQoE3YxdqzeavaHOY3AEsQUpFSqUyNoz7uaR5TNMf8EvBAAg6O5LNZXXGzhTme
	 crQIr6BOp4RI9iA4R41fG6PRWlBmB83t/SWt952uwyHyRLEShG2OTKvsEk4a+HjUEJc1h
	 hPWl+AtpKkaNAcmKjMxzftEHgGnixeritfM4wK9KB2lLi8ckR6MDo1sctwOaIQzsApYPd
	 N53fEc0LSjfI0co91Ff5c6ObbnIGItLgCMlxOu84v9FPj3/ICzUADIER0Czg7aXm4tGp2
	 ehuVZDpNRSyvcgyPMTnzjGVf4qf/9izW8u0ZLNrNyKzPtvHjHHGlAmCIwBFTLwgam0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=;
	b=oq0q7GjfT2DsLQSGkihtfPqDSIVQ4ZeDEMxWKWEIG9/VYvJ7UG+WY0T8rgbZ87mc5Waw
	 oWJ17uzdGJ0n1Zp9k8UpjB+0FvP37Hn9loO8aCX/GkcHv1K6XckJAgjP3YRCU8zm0sQS4
	 qWHpqu6NM5xN1Nnaa339W36PZD8jHrh/VVdIxyp/3Oki8fK6JVO4I4lFoVWFW/6/to/3O
	 pmQZaI+eQHYLpyx2j1qNDKNEnYS5a9PUrUtsqTHmFv5e+RyoHjjQQilUlpCOErYkR9mQe
	 eiCwSxgp76BMSG0GD4xQZgFy+A7qgUudqSUdjpnR7PXx+GHIzOB6dKyYgJ/ysQm2AMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a19+Rx8K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPAVXBBG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C321606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C321606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a19+Rx8K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPAVXBBG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V9GO367230
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=; b=a19+Rx8KRCnoZ5gQ
	6AHsOnhRi+0Az3e8/BmfXNv+lRAD8pT+pvX+W6MqgDNlAAly1eb8I9NHOf51koZl
	eJCOEknzIzKKkt+BoKLgpQLlp1OYciHp+fchvWSsoFmhsuUbSQXudIBjsGtDTbvq
	e6XiML+zz6gq4DfL8i7LsuRryKZ6KLddTph4oRWLdOi9HkUKtp513UFtBXcIjZHL
	LkkDcinbkBl7ZKH7VIeM/MPwy5yh+YrFwWVRxdryJkFdl3kz/a1cDPBgdUDkTihw
	xKwXz+TwI86T35Lt4v15vC6jLFyI9vP8v3hWs6UAvx59KE7SG3Yw+w+EqCSlcX5Q
	xQyCxA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1swwh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:37:50 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-945e8a244bfso102682585a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038670; x=1796643470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=;
        b=TPAVXBBGn457LKydbIs2E7jVY1boRRzrI+J4AFkCUAPc351OEm3tJBw9MI3VMusM1K
         yXecnyAAfF3Co9OPLVnjXEr5oufHusLI1ivBQVIwlu5ipl8BPsJ/YxsFu9w9X2zqgwCL
         bFh9ctf8/5mo1HXm5W9Ojp8jujvyzRPzyR8jX6uu4TLWhRkwqWJJclAM7zT3/57FZfxy
         eXdeoI9zlr3Qy/2MgIJIDmM+3j/up5QSxJSxOkdGbzVtRDMSPaSoTA9CFhlxHsZEbw6U
         PCxl1XRIp+U/Gz7ZXzkWyUFFBeTol4IgTvc0PzD5PqSHRfXTDNJPoIRRFzK/EVwGHfbI
         dzcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038670; x=1796643470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=;
        b=LDKjF6BCzvCebg+LiiIX3R7LnhHiJB7AbaSvoiM6tbAFNcrp1k/3g8ZuHlg/Ji6Ree
         DZuBn1ZjJTaPVkbqrK3+WJx033WC3EKutG0LFphjiKAlXE+3lDnYPsDOmeKItqMLFDde
         hW4BxV/Dm8X/sXsunOk8wLYqe2WERe+8dIzIiiCiojK8GI6hLkRjAMIpR4BvUYfAIIev
         +Mq9ejMpE+oItbK8SjNVgsvYaLDBOLXCzZL0eNipcu/wqx0PIPrqoua+r3FOPErSza1h
         bi6hAXOQJD2FCIOMda0seFbUzcsnUFSv3DXpFUXIErgN5Ev5IFghQwWy+zsTAya7DOC7
         VJGA==
X-Forwarded-Encrypted: i=1; AL+hErGsk5OaHow9N4QGVqfrcxyqTvLiijj04u1A7lEwvZ86o6buTCVnVDi2bqeErKyYBvBMVGjQYILmBf3O@vger.kernel.org
X-Gm-Message-State: APuU4Z/udMdHASdzTlA4J8HmGHRBL7kXC3/mg3to77oNYVXM1ckf4YIy
	O4nOQ7mbqGRin7QLJl4oTTDLyz0x74Hbnl0lJm4o73n8xd0Io6ppjwYtFqg6C/pBEfT28bzM2+O
	iESGuudAdxnW62tfiNdrpEvb9nuPWro3PlspQjQAL/+ZusgZOhTevUtoxn+kadnny
X-Gm-Gg: AZFdTZe2WOfrZK9LYQybZdcKA+Hu4tfIatxR7I3vwAaor6yRmilHqSgKXY7kJcmBBTY
	UEfaope+kJgCqTyrAEMN2xkXO8lb/VuQaShjMultiKutj8m2cP34yTHKlsIjp7Y4HuTx8a7dkZT
	K8iL9zkInpWHBOQPUKEpgalgHfnZsHu3TqBP2g2+NsR4YmV+0P8YgrI235Qashh+fTl29h5eSuy
	rAQhywErroyzcS9y+fGZYnUHlD/RibnSkx2hp9oXBzS5y44iG+uyz2cb7kJNcNrt2GFaOj2otFP
	3P8XDD4RPbQrY+S5o2HfBde1ZPXOatK1uEGbfafuWOGopAdGhLPblzLmLDNKtnnimasHtHZAIfs
	P7UbRGcGiRuXIisFlOSN9xDbHKTofoPHMQYsoZdTThO409dT/30xZEvIeSWnHzJTgRSSmxlY=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5521105085a.3.1796038669643;
        Mon, 30 Nov 2026 03:37:49 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5521100685a.3.1796038669030;
        Mon, 30 Nov 2026 03:37:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm508622066b.14.2026.11.30.03.37.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:37:48 -0800 (PST)
Message-ID: <18365fe3-d442-43f4-847c-6b8a24ff1ebc@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:37:46 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: lemans-draco-evk: Wire up CYPD6129
 USB Type-C ports
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261119181349.2017404-1-akash.kumar@oss.qualcomm.com>
 <20261119181349.2017404-3-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119181349.2017404-3-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d600e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=AZDBgoECcVDTfTEhCL8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: ZTiq7j8OaMqRVieuMAp3Arq_G8WXvhtI
X-Proofpoint-GUID: ZTiq7j8OaMqRVieuMAp3Arq_G8WXvhtI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX/Pp9rAfQ6Vny
 T/71si79KLIiJImGabFb3SGqenz7e0jnuIBWHR06Um1ajSS81QYIV30+4myEX4h26zCQn9Jrrp9
 VmZueYY+M6fbvg+2MsnNCyt1mUeZ9rLtEIuQwUlOTtdbmh0rKSNt9GgUpMYLLztpI0gRgybDTDf
 HtkLRo7WLNKnH6wCWjHvU9bOjHe7EW6kojSm8ldKZ7N9Kwa0P4GTliAaTu3tU8nBJ9pwn83JKSr
 J427f8KrqJJBbJpn2wfnklXbBOZ0Nqgwnzu0trmyae2CCOKiR1NOUgbTYOBll9o96+CTelZaklH
 amREAaVrSHOdhvyY7yHGKgC0SeH26nS5iSnFWT+ANqRIF2ILYyJiucNK9u58q1WmJ9PV1hBY2Cg
 3yZwtQX+E60AyLBFqWS3rN0zg9i/SV5PszYe6+fg9AbqOD2tz4Sz+6kWwit+yIPOpbbEvspibH5
 fB2iH2qmanI9OQozWPg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX4SPia5nU6MKH
 yRm0yhESz6xCyWmeScjDNZdsRi9gbd+hXI5RJV4aq90UpzF7jSlgWwZ5E5pd0XfdG3EBj+P9Ow5
 9J5l9SaTgHdCabCpdzVlFgAcjwf79PU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300046

On 11/19/26 7:13 PM, Akash Kumar wrote:
> Add the CYPD6129 UCSI PD controller, reached through a PCA9546 I2C
> mux on i2c11, for the two USB Type-C connectors on the Draco EVK
> carrier board. Hook up its OF graph connectors to the usb_1 HS/SS
> endpoints to drive Type-C role switching and SuperSpeed/HS muxing.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

This patch depends on another patch which depends on another patch..

What are we supposed to do with it?

Konrad
