Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326603;
	b=2VT2mu2l8EXMkPbAY9OVDETE8FXx2jZZ6nIE5EUbPwFEENHrTrUGSmn9DpwOeZdRj5N5
	 BRhIY+r6zF9kWbhTprqIj6teS2DKwCeaQr1u1+yLvfn6H3fv5iwqb6+S1+RfbZyzoBQje
	 uEGKB3XS1Zg/e+nIE/8f8O/h9cPlh69n+KGxQ0Ra1rI2mW6gDDcZihUpH8zZ7P//TXpMo
	 wDOYOy3bAkzAMcAe+4g8b0zn8mMkgBrv3OWYSkAq2NpxYcM+xOLhECacBCVbP3rhLNfiZ
	 REf0q5oGSUFjL3GK9ca2QXWqEsfgeo/bMnZOjIzJKQcwpCkg5ZYohfYzITD/WQRJKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
	b=r39DIvxAp3I7loH99Y2yqJB5PZRmLZQxVHWIGBu71c3uKT2WmmCMEGHkm5wJykptRFSn
	 jBjv9R5jmOGAIolGz9YCIK7AMPQ/EKiCcF3myICtQYse2ERILOImQDWzvVAbpj3NFBr2U
	 s7tzSX09UdW7+HVrB0BOUI+IG8b2ExCNLQDOT1AufO1wwdc474ag3f2gzffPJZFPkqUoE
	 p7hOrJFDYOYKDtnzCyUv+APOJAVTI42yL10gzeTMrH2Bsb8Hg/BPilK1yiEAHUpkw+8ud
	 6maMAYuraBXJaCRQ4D/PKpC7O9Ffcm9wKTh7qPgkBdJ34NMAXDjn6l8CRG69YhdpkSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hv/pub8L";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20D6606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20D6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hv/pub8L
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9LgFF2170369
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=; b=KGpKj+loEElJQSeD
	W0WyPJ6UK/kc3/KSy1Xd0IgY7HV+5L4NN6D8bkdk7CgY4e/06Pwri8kWZdLL0/2W
	PO1nEwrEdlKBi1wnxGGK0KRGAzMOGb0+i1BUmmJIpi9imonZmnhCre8QglySjfR7
	YGc/zxqimMFuse/67bGskhaq1X4KDyHfVY7pCKe9VcGCF/x5YU4tbZfS5kmbXAM6
	l3sQkpYw4A7IyIM84ciMH+wrItXICw9NdhePv/s5Q2i3mffIwq7TeG5mO20h4h92
	qLiwlisD3Y+uPYerI8KBTuCW9/hQ6dRdqqr6EgYPY6hydQikRWr1eb4TgFFzV1p2
	R/AUfQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9gqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:23:21 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so560601cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326601; x=1797931401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=Hv/pub8LVTAkKq7D7F74B7J5FSbIM8ZWNmiWzIs/xJwUlSgw66GMJBRdbRSZc4uFKu
         Bb1cqFyLOCM0Lqc8Vxgk+RRCNvvCN/Yq7SLVEEm8T0pu1RPU8uN5i9D8s1VDkC97U8Mv
         W1a4PST3i1X4yjkVxKfSC7ZahZbFWE8pktHMYmq3yMKPdtchW7lrSemzbktna1F22zRz
         UpnqvVGN+oHLKXpxE+JlJQXYIqMM8N4VuqPPzYiVqhR7Ooat/gQErKv9jq+ptmPtNalY
         VEAle3wGASG6aEDa4DugCwHIL2iLppuefurMHjaH6JD3EHpUyoHX02MfqhPxUKAY1caw
         44hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326601; x=1797931401;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=nC1eIXVXsA+tQZ4Xk3HXjxfkDNWrESsbwJlqmkRGOaHFeLpKno4GqkSdbbx10x4/hm
         k9S+/2SH6QtKDN42kzhIfMcgKM7G+C70sXvPnViC6LUTYIBj5JFMTvrUpZjbMr2rxeg6
         PlQTA2hC9bMm2QaTmI+EFzakdal6k6p3AXLh3yNLfUTNZNc4RNCJuJ0LrMIUjqhqC0j9
         BaHTDyKcQ1PT9Tlh/RzMxWynsm28HxWAMXkad2fKwsyo7BB8XeJzxcnNVxaPAlrCoaMw
         k1kEUNjHedmeYyF85CUWNLWm5qLngxK+LGhk2eFNbqw5bzneECGS31VFuP9U4jIdNCBP
         QJ5Q==
X-Forwarded-Encrypted: i=1; AL+hErGB/y+CqY7oF2wPVmXWcD9vgA+uorDxYJ7Yt0sFXe7QmPef5DA0NtCId3HI5I0KyuBvTOisNOFhGInF@vger.kernel.org
X-Gm-Message-State: APuU4Z9SaXPwdoBUaFKenfmoXHuVJOYpJv9dpGpVqMKQtHnswnEl0g4P
	+hBG/AWxZEdzzSBycbXWDBEof0GldDt/GH7BdhS+zUS7B1e0iwsYfi8oAyGycmBMhW8G0F3BRqT
	s2F9+RKKxNZfggL3GkD+e3gD/JMh4a4IRpWWzi/SsDEEGABoRYYZ7e23/MTMdwpU0
X-Gm-Gg: AZFdTZfL7eLtIlhMtD8l+m/FA9zVNiOkkltOqFFGHID4tXv3wkNwjvhfYvv7sU0MN1f
	6mON+umytyoVBJs7DqUysahUMJWVD44IFiBrC7dUIMV4lYU6BL047uUPHa2kPWGBkOTFIUlu+vy
	O7Mmp5b6uJPUdWQh0F08O7mh336pwCBSduytVPVgekXsi6xvoL9nCixY8k/jCN2gb3ybvWHkaLB
	C2Tq+DfinHvHNZ1P7nBbuSQon4x0JEXiPAjbubzaQnX9XVPVdVF6i8xgXSGusf92O/zb4fWsU/h
	Td+Uvde8rjvfpiuju1t/Bb0VcHpOtvaj9nzsb9pxOfz+YZVTDFSAyv/ToedblcCoD0xi8wfMLBo
	mmtDWE1lIQp1FNhPsHMgPlA25u/a+RCpZ0inO40kWGXQu+tfFlLwO8oKH2jItx1rnX0neUWc=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30376281cf.5.1797326600835;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30375781cf.5.1797326600227;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892d14sm36801866b.55.2026.12.15.01.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:23:19 -0800 (PST)
Message-ID: <f955a731-45e4-4bb8-8fb3-2ec5b04e676a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:23:17 +0100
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
Subject: Re: [PATCH 06/10] arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable
 fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/zFlYEBgDG5v
 9EDUSkPmNHHkFe29oB4pIbvTZFCup3Hyg8VbrQj52R+ECeb9cn+Boi/+THXxpMwH6BM7HPHxRpf
 aPpAdyZDo7hurarzC6oJGH/TkAz/35w=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b210709 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=69U_lPUpYA5-crLnOr4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: csLUgjqnWHpZo_orlmiZFK-Hw_qUFKsk
X-Proofpoint-GUID: csLUgjqnWHpZo_orlmiZFK-Hw_qUFKsk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXz5u+eED3nkB5
 AKnrvUTQJAlHObEfLYgihecAYjgqiEf2+0J8i6zST2xoYIznJSIP5RCbsyl8XViFtLYzuZjvRwR
 29efFjL/RENA3+jBZYqiY/czrEvya7ibF7zd0NhdIQSR6sLzERxhdg2Zm0e7CkCmy42ei5qpBnB
 EUevuJ0F6AVDNErm58AZxKAY4zJIFN0UJYwxSPs0bJrXC5RnUYFBU7FVDGsA0JlCprRw2o/1NDd
 8Jij5EaW81sIaZTTj7kswMy63P6tvwcejCDCl/wYFLzP19hSkBy6wSMA7mlEl5MoJUEfQS6z4XR
 9o/ff7rFxTJdsZYFS7uN04IEf63L0PBxJeLIXl0Ng4/nycFUjUWpVCedRk0KyrlLZUI9X9SQjoP
 25cVJOLIsrcatxSZ+EjqhIqcX8rDh7yajSObWXes/2YsuEW9Lz9s/cxEyUm6pVY/ScmAQlkfcoV
 4iBN40X3qkpAhdZ7j8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Xiaomi Pocophone F1 (beryllium),
> configure parallel SMB current sensing, and populate charge termination
> current and JEITA temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
