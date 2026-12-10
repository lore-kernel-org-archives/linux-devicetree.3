Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908555;
	b=T2AyYFSap2kChiOWPH4irjX5Gut/k7rh1GyHolxp6iUDHG8OzD+qs9jGrlKZQx8aIrXb
	 8QCqjkyHsR6xs/mQJJIbYheAevphQFudqu1lSxMNIEc4MYW8M9m2ANpgC5sqspSIb4lJd
	 a3UUPPKtvTrFD1CyzHmpXxH+hkaVij0xTnLLRBV/F+IryFQomtdVp3Dh07oF9clVxrrwN
	 fp14y2Fh2ZLuAv8XIPq2gteibczBgA3aFDqXaMiGEhgeQK6zvbBOIdtOb2kufqoRlIa7F
	 UAzfpY/Wkw3PwNSxj2iFceqVDsOq/ps5kh6zRQ5UoquDPPZA3yS1FxPXRIWKHc3Nq9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=;
	b=4tCmzeD5rTzLWk2ipdRkGtJypSXLYSEfV9/OyXSipf+7Ok2gma4YUWByPbfwMSjC66K4
	 Su4COjoKhkxi48uapFxCNCSlyEZrxC5p9xs8XdoaWfjg0geLXMnxjwPFQMjL5PGKwMehm
	 5Mirst3g7UNI94QI13jr60EzK+G+/HTxXMonpBxJYAXHQTdKmaQSjo2P0eUT2l63yqI32
	 H8PKYZTmrLHDyi4kYKs+KMtIoJphRE602hrmZxgSxUDni6OYYf1LUONsdYEFeifou4aLq
	 pfcY389V+NDnLHkemYp7S4A2AGMRuu4MCvlWmp+ODbH0pr1KkusdcDALjZ7dA7LH8Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBaMmGt1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkY7zoMa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8C6606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBaMmGt1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkY7zoMa
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8hfQu513402
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:15:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=; b=DBaMmGt1VAeUa4ny
	q/+KCKAETL2Phbxm3POhKBUDrGW1I9vA0JAyZtc/9bFKUqzmlB8NKK9oWXSu7yuK
	vBEstrH/K+l3zEPryhhK5CxrwruCKrBozX8Fg6yWJcSxCYV2mgp34KKtNnvCyamu
	fhFe7vNZQQJNS0AOiip8vqSnrQ9vfDk+zzMVuhgSnXqbVEatBdF7pDmvT1l8XVbW
	Wp4cXrbqSH0dbFpLWwNHKmBTm1ReZYNPAbJMm7jazrJcPT+yZ0Dgs2tt+r+ycONg
	tR5/g1MUAC+Jqi0/wCeQrmAMEp9z1DJITuyPSROErwIq07OG+BQ0EcJ3srvONh8b
	WkMUXQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3vtb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:15:53 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f15942731so27166241.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908553; x=1797513353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=;
        b=YkY7zoMaJ5CCGnXeJ6doLaEco68WcvgnSFfIjhKI3bjl2XKxcq1gCaL4TfNaP1i95W
         NBP2aNcr/x3wwgFRKYT9zyNCQoBfh9BblpMy6tjI8tBaMkpkMBia+1wU6yk+hMLllva9
         p3KJUwcQyfgRVX1PhbHedqGrRcV6U78uODL/V/qByfj5lfP3VGiqtezoJyXwWdZ0v4ek
         vsMFLdIWV1FQ26uUfRqApgPN9V8MphuS61Ae5U5y0LOsSE6B43AdP0pjNzzpxQ5qeHN5
         ADAwV9d/psrStdB/J3jMGYwG6P0RCJKxue6lQ2MQll3w1NxwAhbpf+a2W5Blat/0jCIx
         Mbhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908553; x=1797513353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=;
        b=R1zkfs5hLwUHnLJHLLZ9DrYvwmkDtbjdb9PI3Mpy21eihgA3mPfOYwtM+f9Ofp/N8l
         y3ViTcjGSfqCAao1QY/+5FUTwF2aEFSiMi9Kd+TunKVMOL4DL5RsVlet9eDRLEzag1u+
         ihcfJKGY4G6VnVIsAhUt5Kv+36Rkir3i/R4Y/L2CWpQQ5wj8qbBvvmMEdKybgcTTfoGg
         Ny8kcaaGapjmoJxBaJVmlMqcIpPuwSJseiHnTMSmlmB2eE58HWEiKdtvUjiXbBex+CQF
         8U+wMQY/mswujoHf1KGDxJQdra7LG9ISk3TMKndETMZdXN9jwqYHzjlA3jxYToW2l+2U
         CWxA==
X-Forwarded-Encrypted: i=1; AL+hErEsgwWq1pxfonRLA4NPwtURaK2WF3868+jZldfn3arZFWiAmZ/8u7YUzmIi2xIjFVGeKABNRFN0p1tG@vger.kernel.org
X-Gm-Message-State: AB4q+uFJOt+sI7kk/vLwIRuZn5H/33O2NEiV5J89skfzGiLo0CdvTqzi
	2rzR294nhnCPpgz/JmU/57356J08l0UbRfWSTxNCKN/4uXT5I7DeyjCp8BxVz69344Gvm5++URM
	ojmOCMbyDPUEVA48/h/qtqfkkFsxpTRMcHTP9PRJiHAwA1epk8cderPLtTXCmQuYl
X-Gm-Gg: AZFdTZfKU3QAgu7VjaeI7/WFw0ejJnP13qvWkEEXyofHy0jlS681lcgptP49xpsuJza
	1DMD+QXRb7v8oHTfU5+fsdZnwcY05K3+Z37Tjw4W+Bi/TKkKV/ROGLquJChnilnIC8+nDZok6ul
	sKNpIT5lGDushvXJzWbFQ/qjuKY1lxoa9U345iW8e1aaMEIBNC0eXQxsDBT5xOPhhcNrRGqWKp2
	jZWUloDyftNY5fGI2Ltiaie7c6ccNIhYAbJbEh1oH6QD3XG+C0VhgFqQ4NX3ysfD6sJCo5paBpr
	fuw2qKljWoUh7R0FHpXwC5JlW62wka/ckCM3gYGVHQcm0e+Sj/Ug6mCRRQPiLI1/MwccdGufmJo
	NIH6PwcKD8tHj/99Sb567Gggp9+BaynsdOZmKtvR+E7YJI3ROnCSQKeyN1EoWvT7dI8EvHJw=
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr2653031e0c.2.1796908552659;
        Thu, 10 Dec 2026 05:15:52 -0800 (PST)
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr2652999e0c.2.1796908552160;
        Thu, 10 Dec 2026 05:15:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm187541766b.74.2026.12.10.05.15.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:15:51 -0800 (PST)
Message-ID: <7afbc9c9-6964-4987-a4a3-d8c34b0599c5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:15:49 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8250-xiaomi-elish: add BT
 swctrl-gpios to qca6390 PMU
To: me@dawidwrobel.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jianhua Lu <lujianhua000@gmail.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210-sm8250-xiaomi-elish-pmu-swctrl-v1-1-09645897922e@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm8250-xiaomi-elish-pmu-swctrl-v1-1-09645897922e@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 5LN3Xs4zv81pRDI_E6mqeZbbAQvwRYPU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX77KTr5PlPsdq
 QlQpOGpKbEsFvLkFge1Bn5/Vw8TBltdMrKptA0lp1Rt1Ilqm7HMbbKQOX1Exzf27qyqQAXk8thI
 KfEam+DQpVqw1WKCbXl+YjvEpwZQDM0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX+gOl1pVDqCvu
 ovkNup1/52TB+9+lpW6WpaWpNLg1WoyoeOe5zqNTfbMy3pEiAJ9aXohLOb7g/Yg2pWo/3tIPnhe
 BWnPiumUflg+CCOYH9Ghmh1mISsdUVXfhFS+QzMwjdk3e0GeuM/Otq896bzg8DchDI82YkfNaCW
 vf/d/eEzNGlfHQLEun69VQaFCTdKMLqzx3gldxVeKHV0488aAMuimLE5C32S67NnwCCqKLLIAYi
 RuhbH/eb+eGxNy0hyEImGprHR9pBOGrwTiKVRjzRaXLqYrigJeDGcxZx0w5P8dEat6BwF/fO8FZ
 fEMxhH/mwG/aTsv7JteMkFiDHAJMrz6ArZgaq10IdC9mcCC7d4/M+eiGx80mwtFCSSJ8ewYQ3vq
 BxY/h6A4nTFyfBJtZyG/KeTRkU6IlMCj8700oJfulGMa+MzZ6KIrQ1+know3HTZmyCAEPDHbT7V
 3CzaXqv2iMjpdfNtfzw==
X-Proofpoint-ORIG-GUID: 5LN3Xs4zv81pRDI_E6mqeZbbAQvwRYPU
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1aa609 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=br21HGidAAAA:8 a=EUspDBNiAAAA:8 a=0SEgsm-Y3Fq4g8QQ6cIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100052

On 12/10/26 2:11 PM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Add the swctrl GPIO used by the qca6390 power management unit, following
> the vendor device tree.
> 
> Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
