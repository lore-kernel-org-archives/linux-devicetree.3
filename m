Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589800;
	b=taPFmSWwfr/o1SprF+QB9qBhtFQpquEoHTBtnXXZaX4iRxJ3HrUxzryOoI8zOAxvKt5E
	 a7uNdAnu/Wr8hRxobazB3xq06mrJ1ey1KYhaoynxOiLOi/SEe06j1LuUJTJ3BFN1+LIKx
	 oVKOBQeJDvTzRRxC3F4ZFCPbMDtzGIuGMe8wqzV5gFfytLW4cUiihlFa8c9JAWgOUy0X4
	 f+WF4ExUOYzNGWzKa0b0hFlTmxJJYyVuDr3dKMkPDrgspOPzyB78PPS+3vDQ5hI4XckkW
	 HgM958B/6s6B4y8wXOH2Wwq7LYpQJxltk3TQ5Qw71u3r3lKPbm6RYhLUOzPbpO1ZT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
	b=MvUY2eG7Ql35xHwIK3RWsiX5Zr3BgpAlhEj6+4ZsGXFIFvb6PQVkhTiOJ0Q7zLkzTHMb
	 9zoPuuX6dh62ILUbkl3BNKPZ/ovIXKfBxQi9G6UzdXWZeAfN9zrBMrhaTylx+QhgY47N4
	 3Zi+EmDPClJ380qxMmRF9hYWi/bHTjwK9VG9q1S7EPzHY5eKzke+Id7JCYeI2ONfqrQqa
	 W63gjoqH/i+Umh5xhn+FVCHPlsyJKGMkArLQYKiRawqUQwMvGpjMlX+tksUGiA9YtWqNP
	 5dxksn6CfDr9HKH8ywxQ5FLXi5o4lJTyKMXSH19L9zzX1t4JHlr22nKtLfoxlbhqtkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jtbg/nIH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilsrB3S7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FED606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FED606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jtbg/nIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilsrB3S7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5iY1844718
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=; b=jtbg/nIHmsMyIPpC
	DN1rGikNXuSNQAeWS54uFAfiV5M4TpVC8fvR8cbtjWrf/6u0ouNqAwPHZAo6XRrF
	MazzsXfsNJCozpjlNhthyaFOABvq6LGlBWYyeWWzOjkkdzLhVnphRRbuJM64QFk2
	PjCuTLjJfAN6Xhm22b1mM+dMWWlsRp1YfshTaJq6+p39fDbHLc0H/6VJw327OXNt
	PWK4jd79QBYZ7WY+ztcOfvOEJc0+uuLaVDZdjZbN+CVATFQyt73tDT85uCBfP4PO
	IZw7IHicl6TpWIHpJyNVSD3bxxS9lyZpS9nSS7jYlO4/B9IWSqjtAx4ZWVviKExy
	uXp6gg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp114e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso51466685a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589798; x=1798194598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
        b=ilsrB3S7iRa8Jqumpyy4S0WnyOvplMDpbtuRSNBXqNZPBlPs0VFeHU+hwWVNsVdEZO
         vdY6/cYu+vHDuiY/RtU+vtk1XaDAIbV/vw/etw2XOFwWUZfsROzABZ36E3jk3pHDSxb4
         xQ/+91Fp/ggPl+QNE8igxG/udHRejBdui4mvy3lcB7nUFRXVHWNWv86uPEQ76SBlagWC
         ceIDQRkjShapnEJ3AXEUX0oXm0AaHmy+AuXY6FoP6nYvClgzvmhnMsfOL8OypuQDaNed
         2Oh4Q9aK6OUw0u7Sxyn1JFinUUPMVV82wXOpPt7KUOcMIWPXSIOrsqheGsxCXttJV5Zg
         j0Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589798; x=1798194598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
        b=UwEbgVxs2LOPoaNTYo94oqkriY+tzFCrmCeZd5riczpZbEtqDaOCK+adO79hHnXu8t
         /UaKvIqVeF3G6c+FIjzATdITD1k1v1EQ6sFiMMua28SVFDzqttUn0sXCv+FyZaTDcM5e
         iPlIApUqVKOk088+FNfU4SX/d1Rd2//ec2Hn+TkpRUPNq1xVnocy79KpWRo1j+B0Tc+y
         7ByLDGDlhn4FjL1Gpx+n/I11y2DvsJCT8nh5POxu81ytFZENqWmk04PFcpcjr5r8+x9s
         HrC1Zufj7C2Jf0jFaJO7oI7cricAEwp6uCToooIHwpDLn7nWiDswnaOcwDfMflgC3h1L
         TWgg==
X-Forwarded-Encrypted: i=1; AL+hErGCBwSFCeGCLuZ6eTB6W6zgIDTTvY5JGtdi/xhI/WhJ3tyuUqkaey4JzUVaXIxRlx9xS117bXDv0DZy@vger.kernel.org
X-Gm-Message-State: AB4q+uHmHkWJbdDgtNlKzdMbUXPls813IW6GvuF+JlC3DMUtHI87gOAR
	JDqXe39/oV/1WdBoThhWphZ8OBWt2GRWUKFLak7zLON6vnCisyilXf1twnt+DQtRFeR+4n594cw
	gvJo5/eNWKVrCd7Q47m7OeKOM5y5mTP6jcsG0tpFvs0xMPXdorDyV9odQaWX+E9VD
X-Gm-Gg: AZFdTZfXtxVQMsTR0eNatdGHSJ9QRnKkihnAlUO5x1O/yNzQXjUL8VIrgt1jQ2Rf4FP
	T1/BMdd8d91dRZVUYyuLjnPeaSqgSTq3a+59U2fGGmXfgM30cyWZeDm+ouKVR763UYFoC5vXwv8
	kDximxnDJNRIRKs1yP3AMpEcvvdM0AmXXDax96gAFSOhXDXBECc1fFNAjP0H5B6gCq8W0S4O7uf
	3oc8qBbQIjoqawY+mXy78r6BnPE3qdc0SU9/KB9NYbNSUvGl8Rs3e0SXNFlPhb7LHvlGLj+7gHH
	MuIQJqckzYoOBsWRmHF8v/VXYqjBywxvQA5VwvRhDRcROmCVHV8ULtPH6aIB1siv9N8Ez3EYy/u
	i0xTTvtCmX6xWd5+w9Z/ZZpvINP4Vur71BGv4XF9GXwYCErCq2YlU/4P7UcLG/geUUYN+Y7TFXJ
	+MVpkDCP1JyPpir3X4Rw==
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr917540185a.0.1797589798019;
        Fri, 18 Dec 2026 02:29:58 -0800 (PST)
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr917537985a.0.1797589797601;
        Fri, 18 Dec 2026 02:29:57 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3895627a12.29.2026.12.18.02.29.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:29:56 -0800 (PST)
Message-ID: <1b7dedd1-28dc-4479-9eff-aed2723e203d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:54 +0100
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
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v3-0-46dcecd71d78@inferno0230.in>
 <20261218-camano-pinctrl-v3-2-46dcecd71d78@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-pinctrl-v3-2-46dcecd71d78@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: i0iOLdQ6YymxQV6pmv4m8WfFxbapChME
X-Proofpoint-ORIG-GUID: i0iOLdQ6YymxQV6pmv4m8WfFxbapChME
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX/ggVuK9sVkB+
 WhG2SCOUTaAvRCxq5+ZcSnWv04zFkW+MFE8GWrfNeSOcxJ90ApBWVG7hSQsn8W+ofrdhhWXTTST
 VufRlGfT27QgevaZgbTWuv4dEGthoM0G9hyZMI5im5hTxyWrr2GsAR6TiWZUQt59vwqhVUreqtW
 bVveLRCgI7qN5YgTNMJAPdVEB3QrNTJfh8YUQt8Rv2YKAKGzQcAibHsBB8+u0hphAcYEWO8XxAD
 qjxHmHXNCFxIXslsp8JVUfMZymaYKZwqU4j4mN0Eb4WPH/WO8Ka69EAAYr6qHKCD64uiX5LegPR
 gTyZgA7tfPyG7XV3eVSOUi+5fkFRvGmued0temR2sG9QfiTqkttX6LH7PhS7lyrArcNUxdUan5K
 h62xrtYEttDxgKShqC0GP4xn1Uz2SvKjcKagimJ2wkKS7Ot8icpgqPihxYkM02SANyrC9SaZvjm
 jIlllxU0TSxQFqcDoig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX6X9cX0SyI7rr
 rlKiQb00F5vKUME4UN3YehHARKL8aZUZfEBoEoSSb/1Z4wCUsvgyx8ab0mPxkDQE5naUFevW8VM
 Nm4U4f6VZiTfrr0wPtp/4jcK47YKbDo=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b250b26 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=RIGJxbxSR6RGYj41-LIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041



On 18-Dec-26 08:46, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Please set .i2c_pull_bit = 13 in PINGROUP so the common
pinconf code can program and report the strong-pull
setting.

Konrad
