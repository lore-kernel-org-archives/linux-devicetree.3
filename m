Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097550;
	b=q0W/1kvmLVZjSf9hOSkelGOAj8elF0BvfiJ0NVoTdLUJNcS4rve8/3pQRwm4AR9lQe8z
	 lOBYzt2yta6W6362AWoiE2P3oAecLfawS874QbnWt06Ab5WLtxk49tF8/b5ZlsVpA59GC
	 10U6rgaDY3XSeSwub61z0sHbob+oaF/cvACpnWjvROO2HBR7KrssrPjI0jIA9YnypIQFu
	 56haBqnOZfqvB4y91rp8SjIcK+gjV2bjuFY1djDAbKFrORfdEBoFBvk652mq9VGcUpRyR
	 JyJbUG/6cM7Dn+jD4M81jUIbjzkoj1cY80G+fVcdxyGYwyuB3nyHNAFAtyfsRpf5eOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
	b=og14jKbxXaALDbChlNjzQdqZDhCdG1Vkxi0R5KKHtyxLWjnzbMFe9B+qw2JbWgziKcUM
	 zddGklrHpqLeLSWIHusD3XPo8CcBuSWXWBtvlnHv7YprkJvVa8oM5nEflaOoheMx3wKdX
	 tYKAb3D86FMO/AHOjoqwtyhiVa/aO9lLoK/ymFOHJ0B9I+WLC/lDGOiQwoPuyEs0s9A1s
	 A8N8GMM0BmGcwmzO/cA1+Ic/TIeJYC6jzIvTVS7rW1jVFLfzpZmmChGw1il97sf9CENEa
	 b0dialEuh1wE62qwXg1kXNo+Hg8yZNi5n6w/LTmNnCUXotVk8hJ00abI0R1RkpUnOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XL7Nzcrc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFFnsDvG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882A4606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XL7Nzcrc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFFnsDvG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58XFW1828338
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:references
	:subject:to; s=qcppdkim1; bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH
	9UUH9+CU=; b=XL7NzcrcGCsNY40ntzKgA87WnC7ZVGP35sBUiLVAV9L0oqIASfG
	NUFiXkn38/B4C0m0YHXIaTk1Cox411FdaeFUJ8VEe8wmtKxNJduUQuvDzYXCrXFw
	oQlJtmnSS1FHQ2zUlaijxpxaRhpGKJVghCyDo99/nPWSB6/EZ3wq+OcAgPTrXGOV
	QS3L2z14wGmWguT3kIiRHTyZNlWII0Vb1/6pGyE+cpJvPCFgq61Lvqto4lA/aLH+
	5qb1zgxzoqNraHSlwxqEkaDnG/SHKRktZWaWxvud2iLREYq2xSXKw0Vc6UAJcsnV
	vV1qB8zj8PRe8zvLHMH/wmZgO0GRhBsQWrg==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd95cu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:45:48 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b2fb1f981fso28508937b3.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 09:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797097548; x=1797702348; darn=vger.kernel.org;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=HFFnsDvGM6DlX/9xHUeBp6GBwKYw8CgHRGyFoy2IvwiKpSOlZGaIyBPo9Z+jgZ1ud/
         DGW4rJpV6P7eoHEN4ChJGO3x8EfIrJRMLhmVivO5vVAHKa+fZqlra+wf7UYRn1Dr++cA
         n2OhL0UPNqTWoft4lH63CJeTl2LBRvnrBvzfCa3ImCYOij5m3vFVtfovAJZAb61KMJtD
         5Ap1jEign/3Cd61ClTmx1g+3kjqYArgXPIMYqviRwxDDCS5EBgKHHC4d55rjT47fNeNA
         4DpZiKr3nG+U+CFh1GXOex7/1Qf94UY8hAxhD3osSg/75wv70t+F5TJSGTflseJ7jxNu
         rn8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097548; x=1797702348;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=SxuGJMMKPR5kVxQ0HUY7aIFZwQ6x/CiKAvXcqQ71gtwXSsTMV0h+RnDZvwE4ZB73hq
         oj6jBjdszGMy/tIJAFU5AjEfa/ZdbY0BUptQrg19kvBk7Qi19vaxUSYAU8V4i9Ej21h4
         kl39Oyum44mj0Ub1JDAXwfSl0vaRwY0mBVo1duR6LtaPDA1ptfzYDgKRMTque94iMPPz
         nnS8gd2RP/Yjoy2+oWBaRdZgzPX4AWAjd7tViSUidJAm9cng8+N7xnnPaVWMmxcVycDU
         kOPaom+ikVylldLEptgMIFBt4D3UC6bU+IUda8zzyrEHyU25Oeg1YArqURlmxWypJZcP
         ENzw==
X-Forwarded-Encrypted: i=1; AL+hErHC8zWjguRe+36eLo529JAWP6sIQAfBUgLLvSUAGljqoSNyFKBeUjwiTAF6QHfT1WN+RYHiHHyyCzNn@vger.kernel.org
X-Gm-Message-State: AB4q+uHKPW+XuC/UjUOZBDarxAX0NjZBlBDUaDpOFffIPYjiEHP9Dc+4
	imVRMT88q1wmPc9mvoSSayBrW8IKA1SGn/X0QLRgNeA5rLTkfzdOmiBxu3gKpPyGVg3u09tQNl/
	JOJ17z8qnCeZslwDGNyk01iR5PUbcYkVAgetxnuW4O2fUxXB0itxShWEB2bm+Vj+A
X-Gm-Gg: AZFdTZd1DIxI9OmkfOsFyUeK1O6lGbHzbzgqfQbK9Zeas6rzhz0iOqwsjxi5Ll1aict
	di8sICQFvBLv3Vzik5K1z9xmwnMtU+P0SE7IYha4msWNEcK9F1PaZV0Gnqy6jlXyi128BCHP2Mj
	TCkWQoBSdC5ETC8bGQtdR2GRtjEEnR6OIg7oI/8G8gSRj5CHmb/6o6cUnmx+z1lKUlEbXBVVqSI
	KHURdDY39q4gYFeI8fUhOkj2HAAc2BVl/wujwqcOhqVmliFJng+t1XfusQVpU7CFqYPFOlaRUjO
	OPWslvfRfY2WMUTWJo4KJt9Ml8rAaH9t05ptPRO7ASjqSTwjqJlxRThWLMOVh8t2GNF6q9qBapM
	O3wqJHT+YiQPLzxJFEs0bJdQMXKYI9SjuzJooqGph/cjKI5+AMgJCPqO5KhmDZQKz5gJN9vsPmX
	J0QD0QeMOWUTW9k44hvPOksXzZyAF1+z02Mnp3IpKu96iO
X-Received: by 2002:a05:690c:f15:b0:8b4:cba5:fd6c with SMTP id 00721157ae682-8b77746b8bdmr4994597b3.22.1797097547829;
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
X-Received: by 2002:a05:690c:f15:b0:8b4:cba5:fd6c with SMTP id 00721157ae682-8b77746b8bdmr4994447b3.22.1797097547084;
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b7fac42sm3616127b3.7.2026.12.12.09.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:45:46 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 4/8] arm64: dts: qcom: hawi: add LPASS audio subsystem nodes
In-Reply-To: <20260923084627.748920-5-prasad.kumpatla@oss.qualcomm.com>
References: <20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com> <20260923084627.748920-5-prasad.kumpatla@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:45:45 -0000
Message-ID: <179709754593.1586321.7819471941943711324@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX6vzryzqrw8+M
 wbqVHo2sNosrS3YCrYphTGd4f6hUC4hPVJZR5QeAkrQ+HSYs03GhhbH1BKnE19AEqb8tireJRho
 cyViFwUw+0XgtIXZ58e/p6CB0+5g+gMUTVHvK1QcXtP1nHrpQHkFiR/giV/EVsX3/OzWoPRfBhi
 N40xvMWtqD0gBzXEa1timeDjPckyNgqPxkR+eGP5zMazqFodV5HmE4Wxq3PkriMfpCiqYpavxRI
 IOXUw9mcKUMYaZuAeggFfUd9FuPnwiieVbUeMGFNXH0kEuYR+7ZDMv3HqyMC6T7mrt6hd6dndYf
 pBGIqmWV3n7vCOmCIY+tpFuObqAuuF5X7fPKC68eaGh8O6cB0Fr6VmtwBZQ1jPbbRQd6SNpzjSe
 g+fUQsIFJqbbEOIoFfzrbYmzpg3/4DaGSnOGOj1LnEhE1NTYg+3/xsZPe9znIpF7UAdL3qw3OuV
 c5qmHhMVvX+ID2P1o7A==
X-Proofpoint-ORIG-GUID: Pq5v1lPUboHeNUgY_0Ie0smp03lt0-mq
X-Proofpoint-GUID: Pq5v1lPUboHeNUgY_0Ie0smp03lt0-mq
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1d884c cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=sOnDfXEmMANyBQqeG2kA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX0sY/2Fx45PBb
 uyx1kqBLBQeDsyy+Sav5AcqzvtW/iQ7l5wUNDt22ur9gdXwfkb1gmHiaapUgdf3aQGbXNejQ1wA
 MEvVE1cdrT8Al4l203svvjTouhtRUtY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120070
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
